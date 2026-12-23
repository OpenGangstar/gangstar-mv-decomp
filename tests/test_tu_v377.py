"""got-tools-v3.7.7: shared relro placement (C2), TU section attributes, verified local extras,
and the residual growth rule."""
from types import SimpleNamespace

import json
import subprocess
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from tools import got_generic as g
from tools import tu_rules as r
from tools.elf import ElfFile, Section, Symbol
from tools.project import Relocation

# GS3DStuff.cpp (ui-2): three keyed vtables in one plain .data.rel.ro, in retail order.
CB, GS, MESH = "_ZTV27SCustomBatchCompileCallback", "_ZTV9GS3DStuff", "_ZTV19CCustomBatchMeshExt"
ROWS = {CB: [CB, "0x642798", 0x18, 1, 1, 0, False], GS: [GS, "0x6427b0", 0x58, 1, 1, 0, False],
        MESH: [MESH, "0x642808", 0x10, 1, 1, 0, False]}
SPEC = {"verification_mode": r.TU_MODE, "flags": ["-O2", "-fno-data-sections"],
        "comdat_referrers": {name: {} for name in (CB, GS, MESH)}}


def relro_object(data=None, size=0x80, symbols=None, extra_symbols=()):
    data = bytes(size) if data is None else data
    sections = [Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0),
                Section(1, ".data.rel.ro", 1, 3, 0, 0, len(data), 0, 0, 4, 0)]
    table = [Symbol("", 0, 0, 0, 0, 0), Symbol("$d", 0, 0, 0, 0, 1),
             *(symbols if symbols is not None else
               [Symbol(CB, 0, 0x18, 0x11, 0, 1), Symbol(GS, 0x18, 0x58, 0x11, 0, 1),
                Symbol(MESH, 0x70, 0x10, 0x11, 0, 1)]), *extra_symbols]
    return ElfFile("unit.o", data, 1, 40, 0, 0x05000000, sections, table)


def group(compiled, spec=SPEC, rows=ROWS, sites=()):
    definitions = [s for s in compiled.symbols if s.st_bind > 0]
    with patch.object(g, "relocations", return_value=list(sites)):
        shared = g.shared_relro_groups(compiled, spec, sorted(rows), definitions)
        return {i: g.check_shared_relro_group(compiled, spec, compiled.sections[i], m, rows)
                for i, m in shared.items()}


def symbols(**moved):
    base = {CB: (0, 0x18), GS: (0x18, 0x58), MESH: (0x70, 0x10)}
    base.update({{"CB": CB, "GS": GS, "MESH": MESH}[key]: value for key, value in moved.items()})
    return [Symbol(n, v, z, 0x11, 0, 1) for n, (v, z) in base.items()]


class SharedRelroTests(unittest.TestCase):
    def test_members_tile_the_section_at_one_base(self):
        records = group(relro_object())[1]
        self.assertEqual((records["address"], records["size"]), (0x642798, 0x80))
        self.assertEqual([(m["name"], hex(m["address"]), m["size"], m["retail_size"], m["shared"]["offset"])
                          for m in records["members"]],
                         [(CB, "0x642798", 0x18, 0x18, 0), (GS, "0x6427b0", 0x58, 0x58, 0x18),
                          (MESH, "0x642808", 0x10, 0x10, 0x70)])

    def test_alignment_gap_between_members(self):
        rows = {**ROWS, MESH: [MESH, "0x64280c", 0x10, 1, 1, 0, False]}
        records = group(relro_object(symbols=symbols(MESH=(0x74, 0x10)), size=0x84), rows=rows)[1]
        self.assertEqual([m["size"] for m in records["members"]], [0x18, 0x5c, 0x10])

    def test_only_with_the_flag_in_tu_mode(self):
        for spec in ({**SPEC, "flags": ["-O2"]}, {**SPEC, "verification_mode": g.MODE}):
            self.assertEqual(group(relro_object(), spec), {})

    def test_refusals(self):
        gap_data = bytearray(0x84)
        gap_data[0x70] = 1
        gap_rows = {**ROWS, MESH: [MESH, "0x64280c", 0x10, 1, 1, 0, False]}
        gap_symbols = symbols(MESH=(0x74, 0x10))
        cases = (
            ({"spec": {**SPEC, "comdat_referrers": {CB: {}, GS: {}}}}, "must be a declared comdat_referrers object"),
            ({"compiled": relro_object(symbols=symbols(GS=(0x18, 0x50)))}, "compiled size equals its retail size"),
            ({"compiled": relro_object(extra_symbols=[Symbol("_ZL5local", 0x6c, 4, 0x01, 0, 1)])},
             "defines undeclared symbols: _ZL5local"),
            ({"compiled": relro_object(symbols=symbols(CB=(4, 0x18), GS=(0x1c, 0x58), MESH=(0x74, 0x10)), size=0x84),
              "rows": {k: [v[0], hex(int(v[1], 16) + 4), *v[2:]] for k, v in ROWS.items()}},
             "first shared relro member must start at offset 0"),
            ({"compiled": relro_object(symbols=gap_symbols, size=0x84)}, "not at one retail base"),
            ({"rows": {**ROWS, MESH: [MESH, "0x642810", 0x10, 1, 1, 0, False]},
              "compiled": relro_object(symbols=symbols(MESH=(0x78, 0x10)), size=0x88)},
             "gap after a shared relro member must be alignment padding"),
            ({"compiled": relro_object(data=bytes(gap_data), symbols=gap_symbols), "rows": gap_rows},
             "is not plain zero padding"),
            ({"compiled": relro_object(symbols=gap_symbols, size=0x84), "rows": gap_rows,
              "sites": [Relocation(".rel.data.rel.ro", ".symtab", 1, 0x70, 2, 2, None)]}, "is not plain zero padding"),
        )
        for arguments, message in cases:
            with self.subTest(message=message):
                with self.assertRaisesRegex(ValueError, message):
                    group(arguments.get("compiled", relro_object()), arguments.get("spec", SPEC),
                          arguments.get("rows", ROWS), arguments.get("sites", ()))

    def test_script_places_the_section_once_and_link_check_uses_the_base(self):
        members = group(relro_object())[1]["members"]
        script = g.render_script({}, {}, "unit.o", members)
        self.assertEqual(script.count("(.data.rel.ro)"), 1)
        self.assertIn(".ext0 0x642798 : {", script)

    def test_padding_check_is_offset_aware(self):
        rows = {**ROWS, MESH: [MESH, "0x64280c", 0x10, 1, 1, 0, False]}
        compiled = relro_object(symbols=symbols(MESH=(0x74, 0x10)), size=0x84)
        members = group(compiled, rows=rows)[1]["members"]
        # A later member's relocations are not the first member's padding (GS3DStuff, live).
        sites = [Relocation(".rel.data.rel.ro", ".symtab", 1, 0x20, 2, 2, None)]
        with patch.object(g, "relocations", return_value=sites):
            g.check_referrer_padding(compiled, members[0])
        sites = [Relocation(".rel.data.rel.ro", ".symtab", 1, 0x70, 2, 2, None)]  # GS's own gap
        with patch.object(g, "relocations", return_value=sites), \
                self.assertRaisesRegex(ValueError, "padding carries a relocation"):
            g.check_referrer_padding(compiled, members[1])


class TuSectionAttributeTests(unittest.TestCase):
    """GS3DStuff's named arrays use section("…") to keep them apart under -fno-data-sections."""

    def object_with(self, section_name, objects):
        sections = [Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0), Section(1, section_name, 1, 2, 0, 0, 20, 0, 0, 4, 0)]
        table = [Symbol("", 0, 0, 0, 0, 0), Symbol("$d", 0, 0, 0, 0, 1),
                 *(Symbol(n, v, z, 0x01, 0, 1) for n, v, z in objects)]
        return ElfFile("unit.o", bytes(20), 1, 40, 0, 0x05000000, sections, table)

    def test_default_name_only_in_tu_mode(self):
        good = self.object_with(".rodata._ZL13cityPartsFile", [("_ZL13cityPartsFile", 0, 18)])
        g.check_tu_section_attributes(good, {"verification_mode": r.TU_MODE}, [])
        for compiled, custom, message in (
                (self.object_with(".rodata.cityparts", [("_ZL13cityPartsFile", 0, 18)]), [".rodata.cityparts"],
                 "must use GCC's default name"),
                (self.object_with(".rodata._ZL13cityPartsFile", [("_ZL13cityPartsFile", 0, 12),
                                                                ("_ZL15gs3dStuffSource", 12, 8)]), [],
                 "holds more than one object")):
            with self.subTest(message=message), self.assertRaisesRegex(ValueError, message):
                g.check_tu_section_attributes(compiled, {"verification_mode": r.TU_MODE}, custom)
        legacy = self.object_with(".rodata.cityparts", [("_ZL13cityPartsFile", 0, 18)])
        g.check_tu_section_attributes(legacy, {"verification_mode": g.MODE}, [".rodata.cityparts"])


class VerifiedLocalExtraTests(unittest.TestCase):
    """audio's tu-path: a real `vector<float>` ctor clone calling _Z11CustomAllocj."""

    def test_only_verified_local_extra_callees_pass_in_tu_mode(self):
        tu = {"verification_mode": r.TU_MODE}
        g.check_extra_only_bindings(tu, ["_Z11CustomAllocj"], {"_Z11CustomAllocj"})
        with self.assertRaisesRegex(ValueError, "extra-only bindings are allowed only on legacy units, not in "
                                                "miami_tu_v1: _Z11CustomAllocj"):
            g.check_extra_only_bindings(tu, ["_Z11CustomAllocj"], set())  # an ordinary extra's callee
        with self.assertRaisesRegex(ValueError, ": memcpy"):
            g.check_extra_only_bindings(tu, ["_Z11CustomAllocj", "memcpy"], {"_Z11CustomAllocj"})
        g.check_extra_only_bindings({"verification_mode": g.MODE}, ["memcpy"], set())  # legacy unchanged

    def test_schema(self):
        spec = json.loads((g.ROOT / "config/android-arm.json").read_text(encoding="utf-8"))["units"][
            "helicopter-setup-scene-node"]
        digests = {"sha256": "0" * 64, "relocations_sha256": "0" * 64}
        entry = {"retail_name": "_ZNSt6vectorIf13GameAllocatorIfEEC1Ej.clone.1", "address": "0x3271f5", "size": 40}
        for mode, verified, message in ((g.MODE, digests, "allowed only on a miami_tu_v1"),
                                        (r.TU_MODE, {"sha256": "0" * 64}, "allowed only on a miami_tu_v1")):
            spec_ = {**spec, "verification_mode": mode, "local_extras": {"_Z9standInv": {**entry, "verified": verified}}}
            with self.subTest(mode=mode), self.assertRaisesRegex(ValueError, message):
                g.validate_local_extras(spec_)
        g.validate_local_extras({**spec, "verification_mode": r.TU_MODE,
                                 "local_extras": {"_Z9standInv": {**entry, "verified": digests}}})
        # v3.7.7.1: verified with padding (combat's SpawnPoint stand-in, padding c046).
        g.validate_local_extras({**spec, "verification_mode": r.TU_MODE,
                                 "local_extras": {"_Z9standInv": {**entry, "padding": "c046", "verified": digests}}})

    def test_linked_clone_is_compared_with_retail(self):
        class Code:
            symbols = []

            def __init__(self, data):
                self.data = data

            def read_at(self, address, size):
                return self.data[address - 0x3271f4:address - 0x3271f4 + size]
        body = bytes(range(8))
        entry = {"sha256": g.digest(body), "relocations_sha256": g.digest(b"[]")}
        extra = {"name": "_Z9standInv", "address": 0x3271f4, "size": 8, "retail_size": 8, "compiled_size": 8,
                 "local": "clone"}
        spec = {"local_extras": {"_Z9standInv": {"verified": entry}}}
        with patch.object(g, "relocations", return_value=[]):
            self.assertEqual(g.check_verified_local_extras(Code(body), spec, [extra], Code(body)),
                             {"_Z9standInv": entry})
            with self.assertRaisesRegex(ValueError, "linked bytes differ from retail"):
                g.check_verified_local_extras(Code(body), spec, [extra], Code(bytes(8)))
            with self.assertRaisesRegex(ValueError, "must compile to its retail clone's size"):
                g.check_verified_local_extras(Code(body), spec, [{**extra, "compiled_size": 6}], None)
            # Padding: the digests cover the body (retail clone size); the padding is checked apart.
            padded = {**extra, "size": 10, "padding": "c046"}
            self.assertEqual(g.check_verified_local_extras(Code(body + b"\xc0\x46"), spec, [padded],
                                                           Code(body + b"\xff\xff")), {"_Z9standInv": entry})
            for bad in ({**padded, "size": 12}, {**padded, "compiled_size": 6}):
                with self.assertRaisesRegex(ValueError, "must compile to its retail clone's size"):
                    g.check_verified_local_extras(Code(body), spec, [bad], None)


class TuExtraSectionAttributeTests(unittest.TestCase):
    """Review must-fix: a data extra's custom section name is refused in miami_tu_v1."""

    def section(self, name, is_exec=False):
        return SimpleNamespace(name=name, is_exec=is_exec)

    def spec(self, mode):
        return {"verification_mode": mode, "flags": []}

    def test_custom_extra_section_refused_in_tu_mode(self):
        with self.assertRaisesRegex(ValueError, "must use GCC's default name for its object"):
            g.check_plain_relro_extra(self.spec(g.TU_MODE), "_ZL4kTab", self.section(".mydata"), [])

    def test_default_and_plain_names_pass(self):
        for name in (".rodata._ZL4kTab", ".data._ZL4kTab", ".bss", ".data"):
            with self.subTest(name=name):
                g.check_plain_relro_extra(self.spec(g.TU_MODE), "_ZL4kTab", self.section(name), [])

    def test_legacy_keeps_provenance_rule(self):
        custom = []
        g.check_plain_relro_extra(self.spec("miami_got_generic_v1"), "_ZL4kTab", self.section(".mydata"), custom)
        self.assertEqual(custom, [".mydata"])


class DiscardedD2Tests(unittest.TestCase):
    """misc-1: SToDelete D2 emitted beside its selected D1 by a `used` inline destructor."""
    D1, D2 = "_ZN9SToDeleteD1Ev", "_ZN9SToDeleteD2Ev"
    ROWS = {0x2d5100: {"tu": "CCustomBatchGridSceneNode.cpp", "file_symbol_index": "5060"}}

    def check(self, symbols=None, discarded=None, retail=None):
        spec = {"source": "src/game/CCustomBatchGridSceneNode.cpp", "verification_mode": r.TU_MODE,
                "tu": {"name": "CCustomBatchGridSceneNode.cpp", "file_symbol_index": 5060},
                "symbols": symbols if symbols is not None else {self.D1: {"kind": "code", "address": "0x2d5101"}},
                "discarded_definitions": discarded or [self.D2]}
        return r.check_units({"tu-grid": spec}, self.ROWS, [], retail or {}, set(), set(), lambda p: "")

    def test_d2_beside_a_selected_d1(self):
        self.assertEqual(self.check(), [])

    def test_d2_beside_a_kept_weak_d1(self):
        # legacy-c tu-achievements: Stat D1 is a kept_weak selection emitted via `used`.
        rows = {0x2c0000: {"tu": "Achievements.cpp", "file_symbol_index": "77"}}
        spec = {"source": "src/game/Achievements.cpp", "verification_mode": r.TU_MODE,
                "tu": {"name": "Achievements.cpp", "file_symbol_index": 77},
                "symbols": {"_ZN4StatD1Ev": {"kind": "code", "address": "0x2c0001"}},
                "kept_weak": ["_ZN4StatD1Ev"], "discarded_definitions": ["_ZN4StatD2Ev"]}
        self.assertEqual(r.check_units({"tu-achievements": spec}, rows, [], {}, set(), set(), lambda p: ""), [])

    def test_refusals(self):
        for arguments in ({"symbols": {}}, {"retail": {self.D2: [(".text", 0x2d5201, 8, 2)]}},
                          {"discarded": ["_ZN9SToDeleteD0Ev"]}):
            with self.subTest(arguments=arguments):
                errors = self.check(**arguments)
                self.assertEqual(len(errors), 1)
                self.assertIn("no selected C2/D2 twin or D1/C1 sibling", errors[0])


class GuardRetirementTests(unittest.TestCase):
    """world's absorbed tu-hit-warning (family guard) and persist-core's FileStream (single symbol)."""

    def mode(self, symbols, mode=r.TU_MODE):
        from tools import build
        spec = {"verification_mode": mode, "symbols": {name: {"kind": "code", "address": "0x1"} for name in symbols}}
        with patch("tools.got_generic.validate_spec"):
            return build.verification_mode(spec)

    def test_family_guard_yields_to_a_whole_tu_absorption(self):
        from tools import build
        family = sorted(build.HIT_WARNING_CONSTRUCTORS)
        self.assertEqual(self.mode(family + ["_ZN3Hud4drawEv"]), r.TU_MODE)
        with self.assertRaisesRegex(ValueError, "absorbing a guarded profile must select all of it"):
            self.mode(family[:-1])
        with self.assertRaisesRegex(ValueError, "HitWarning constructors require their complete dedicated"):
            self.mode(family, "miami_got_generic_v1")

    def test_single_symbol_guard_yields_to_tu_mode(self):
        from tools import build
        self.assertEqual(self.mode([build.FILE_STREAM_LOAD, build.FILE_STREAM_EXISTS]), r.TU_MODE)
        with self.assertRaisesRegex(ValueError, "FileStream Load requires its dedicated verification profile"):
            self.mode([build.FILE_STREAM_LOAD], "miami_got_generic_v1")

    def test_every_guarded_family_is_listed(self):
        from tools import build
        labels = {label for label, _, _ in build.guarded_families()}
        for label in ("Statistics constructors", "FileManager constructors", "HitWarning constructors",
                      "HitWarning destructors", "HudElement destructors", "Weapon destructors",
                      "ProtectCar destructors", "BeQuick destructors", "FileStream Load", "Item setupSceneNode",
                      "HUD blink", "Menu focus methods"):
            self.assertIn(label, labels)
        for label, symbols, _ in build.guarded_families():
            with self.subTest(label=label):
                self.assertEqual(self.mode(sorted(symbols)), r.TU_MODE)

    def test_tu_unit_refused_while_the_profile_unit_exists(self):
        from tools import build
        from tools.check_repository import duplicate_selections
        family = {name: {"kind": "code", "address": hex(0x2c0001 + 8 * i)}
                  for i, name in enumerate(sorted(build.HIT_WARNING_CONSTRUCTORS))}
        config = {"units": {"hit-warning-constructors": {"symbols": family},
                            "tu-hit-warning": {"tu": {"name": "HitWarning.cpp", "file_symbol_index": 1},
                                               "symbols": family}}}
        self.assertTrue(duplicate_selections(config))
        errors = r.check_profile_units(config["units"], {"hit-warning-constructors": "profile"},
                                       {"hit-warning-constructors"})
        self.assertTrue(any("is also selected by TU unit tu-hit-warning" in e for e in errors))
        del config["units"]["hit-warning-constructors"]
        self.assertEqual(duplicate_selections(config), [])
        self.assertIn("not a configured unit", r.check_profile_units(
            config["units"], {"hit-warning-constructors": "profile"}, set())[0])  # the line must go too


def git(root, *args):
    subprocess.run(["git", "-C", str(root), "-c", "user.name=t", "-c", "user.email=t@t", *args],
                   check=True, stdout=subprocess.DEVNULL)


class ResidualGrowthTests(unittest.TestCase):
    """legacy-a's android-touch-event (app.cpp) added with the app.cpp TU unit."""
    ROWS = {0x100: {"tu": "app.cpp", "file_symbol_index": "9"}, 0x200: {"tu": "app.cpp", "file_symbol_index": "9"},
            0x300: {"tu": "Other.cpp", "file_symbol_index": "4"}}
    LINE = "android-touch-event\tresidual\tneeds -fno-data-sections .bss anchor"
    LEGACY = {"symbols": {"_Z5touchv": {"kind": "code", "address": "0x101"}}}
    TU = {"tu": {"name": "app.cpp", "file_symbol_index": 9}, "symbols": {"_Z4mainv": {"kind": "code", "address": "0x201"}}}

    def growth(self, line=LINE, base=None, current=None, base_lines=()):
        base = {"units": {"android-touch-event": self.LEGACY}} if base is None else base
        current = {"units": {"android-touch-event": self.LEGACY, "tu-app": self.TU}} if current is None else current
        return r.residual_growth_errors(line, current, base, list(base_lines), self.ROWS)

    def test_added_with_its_tu_unit(self):
        self.assertIsNone(self.growth())

    def test_refusals(self):
        moved = {"symbols": {"_Z5touchv": {"kind": "code", "address": "0x103"}}}
        other = {"symbols": {"_Z5touchv": {"kind": "code", "address": "0x101"},
                             "_Z5otherv": {"kind": "code", "address": "0x301"}}}
        cases = (
            ({"line": "android-touch-event\tprofile\tprofile"}, "only a residual line can be added"),
            ({"base_lines": ["android-touch-event\tresidual\tolder reason"]}, "already on the base list"),
            ({"base": {"units": {}}}, "must be a legacy unit both on the base and here"),
            ({"current": {"units": {"android-touch-event": moved, "tu-app": self.TU}}},
             "must keep exactly its base selections"),
            ({"base": {"units": {"android-touch-event": other}},
              "current": {"units": {"android-touch-event": other, "tu-app": self.TU}}},
             "do not lie in one resolved TU"),
            ({"current": {"units": {"android-touch-event": self.LEGACY}}}, "no TU unit for app.cpp#9"),
            ({"base": {"units": {"android-touch-event": self.LEGACY, "tu-app": self.TU}}},
             "already exists on the base"),
        )
        for arguments, message in cases:
            with self.subTest(message=message):
                self.assertIn(message, self.growth(**arguments))

    def test_list_check_against_the_base(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            git(root, "init", "-q")
            (root / "config").mkdir()
            base_line = "menu-focus-family\tprofile\tprofile"
            for path, text in ((r.LEGACY_LIST, ""), (r.EXCEPTION_LIST, ""), (r.PROFILE_LIST, base_line + "\n")):
                (root / path).write_text(text, encoding="utf-8")
            git(root, "add", ".")
            git(root, "commit", "-q", "-m", "base")
            lists = {r.LEGACY_LIST: [], r.EXCEPTION_LIST: []}
            allow = lambda line, base_lines: self.growth(line, base_lines=base_lines)
            self.assertEqual(r.check_lists_against_base(root, "HEAD", False,
                                                        {**lists, r.PROFILE_LIST: [base_line, self.LINE]}, allow), [])
            refuse = lambda line, base_lines: self.growth(line, base={"units": {}}, base_lines=base_lines)
            self.assertEqual(r.check_lists_against_base(root, "HEAD", False,
                                                        {**lists, r.PROFILE_LIST: [base_line, self.LINE]}, refuse),
                             [f"{r.PROFILE_LIST}: cannot add android-touch-event: android-touch-event must be a "
                              "legacy unit both on the base and here"])
            # Without the growth rule (older callers) the list stays strictly shrink-only.
            self.assertIn("may only shrink", r.check_lists_against_base(
                root, "HEAD", False, {**lists, r.PROFILE_LIST: [base_line, self.LINE]})[0])
            # Removing a line (a unit absorbed into its TU unit) is ordinary shrinking.
            self.assertEqual(r.check_lists_against_base(root, "HEAD", False, {**lists, r.PROFILE_LIST: []}, allow), [])

    def test_committed_list_checked_by_the_rules(self):
        """v3.7.7.1: the committed list is checked by the rules, not compared with PROFILE_SEED."""
        with tempfile.TemporaryDirectory() as directory, \
                patch.object(r, "read_tu_rows", return_value=self.ROWS):
            root = Path(directory)
            git(root, "init", "-q")
            (root / "config").mkdir()
            seed = sorted(r.PROFILE_SEED)
            (root / r.PROFILE_LIST).write_text("\n".join(seed) + "\n", encoding="utf-8")
            base = {"units": {"android-touch-event": self.LEGACY}}
            (root / "config/android-arm.json").write_text(json.dumps(base), encoding="utf-8")
            git(root, "add", ".")
            git(root, "commit", "-q", "-m", "base")
            current = {"units": {"android-touch-event": self.LEGACY, "tu-app": self.TU}}
            retired = [line for line in seed if line.split("\t")[1] == "profile"][0]
            kept = [line for line in seed if line != retired]
            # A seed line removed (guard retirement) and a residual added with its TU unit.
            self.assertEqual(r.profile_list_errors(root, current, kept + [self.LINE], "HEAD"), [])
            self.assertEqual(r.profile_list_errors(root, current, kept, "HEAD"), [])
            # A residual whose TU unit is not new here is refused by the growth rule.
            self.assertIn("cannot add android-touch-event",
                          " ".join(r.profile_list_errors(root, base, seed + [self.LINE], "HEAD")))
            # A non-residual added line still fails.
            errors = r.profile_list_errors(root, current, seed + ["android-touch-event\tprofile\tprofile"], "HEAD")
            self.assertIn(f"{r.PROFILE_LIST}: android-touch-event: only a residual line may be added beyond "
                          "the seed", errors)


if __name__ == "__main__":
    unittest.main()
