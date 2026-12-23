"""got-tools-v3.7 per-TU rules (tools/tu_rules.py) and the miami_tu_v1 additions to got_generic."""

import hashlib
import json
import os
import struct
import subprocess
import tempfile
import unittest
from copy import deepcopy
from pathlib import Path
from unittest.mock import patch

from tools import got_generic as g
from tools import tu_rules as r
from tools.elf import ElfFile, Section, Symbol
from tools.project import Relocation
from tools.tu_layout import DataRange

A = {"name": "A.cpp", "file_symbol_index": 5}
ROWS = {
    0x100: {"tu": "A.cpp", "file_symbol_index": "5", "status": "agree"},
    0x110: {"tu": "A.cpp", "file_symbol_index": "5", "status": "conflict_comdat"},
    0x120: {"tu": "A.cpp", "file_symbol_index": "5", "status": "anchor_only"},
    0x200: {"tu": "B.cpp", "file_symbol_index": "9", "status": "agree"},
    0x210: {"tu": "A.cpp", "file_symbol_index": "7", "status": "agree"},
    0x300: {"tu": "", "file_symbol_index": "", "status": "unresolved"},
}
RANGES = [DataRange(".rodata", 0x1000, 0x1100, "A.cpp", "5", 2, ""),
          DataRange(".rodata", 0x1100, 0x1200, "B.cpp", "9", 1, ""),
          DataRange(".bss", 0x2000, 0x2100, "", "", 2, "several owners"),
          DataRange(".data.rel.ro", 0x3000, 0x3100, "A.cpp", "5", 1, "")]
SYMBOLS = {"_ZN1AC1Ev": [(".text", 0x121, 8, 2)], "_ZTV1A": [(".data.rel.ro", 0x3010, 16, 1)],
           "_ZN1BC1Ev": [(".text", 0x201, 8, 2)], "dup": [(".text", 0x101, 8, 2), (".text", 0x121, 8, 2)]}


def unit(**extra):
    spec = {"source": "src/game/a/A.cpp", "flags": [], "verification_mode": r.TU_MODE, "tu": dict(A),
            "symbols": {"_ZN1A1fEv": {"kind": "code", "address": "0x101"},
                        "_ZN1AC2Ev": {"kind": "code", "address": "0x111"}}}
    spec.update(extra)
    return spec


def legacy(address="0x201"):
    return {"source": "src/game/b/BThing.cpp", "flags": [], "symbols": {"x": {"kind": "code", "address": address}}}


def check(units, legacy_units=(), exceptions=(), source="int f();\n"):
    return r.check_units(units, ROWS, RANGES, SYMBOLS, set(legacy_units), set(exceptions), lambda path: source)


class UnitRuleTests(unittest.TestCase):
    def test_a_complete_tu_unit_passes(self):
        spec = unit(extra_definitions=["_ZN1AC1Ev", "_ZTV1A"], discarded_definitions=["_ZN1AC1Ev"],
                    local_extras={"s": {"retail_name": "s", "address": "0x121", "size": 8}},
                    local_rodata={".rodata.str1.4": {"address": "0x1010", "size": 16}},
                    jump_tables={".rodata._ZN1A1fEv": {"address": "0x1040", "size": 32}})
        self.assertEqual(check({"tu-a": spec, "b-thing": legacy()}, ["b-thing"]), [])

    def test_selection_tu_is_keyed_by_file_symbol_index(self):
        errors = check({"tu-a": unit(symbols={"f": {"kind": "code", "address": "0x211"}})})
        self.assertEqual(errors, ["tu-a: selection f belongs to A.cpp#7, not A.cpp#5"])
        errors = check({"tu-a": unit(symbols={"f": {"kind": "code", "address": "0x301"},
                                              "g": {"kind": "code", "address": "0x401"}})})
        self.assertIn("unresolved", errors[0])
        self.assertIn("not a game function", errors[1])

    def test_one_unit_per_tu_and_source_name(self):
        errors = check({"tu-a": unit(), "tu-a2": unit(source="src/game/a/Other.cpp")})
        self.assertIn("tu-a2: source src/game/a/Other.cpp is not named after its TU A.cpp", errors)
        self.assertIn("TU A.cpp#5 has several units: tu-a, tu-a2", errors)

    def test_tu_key_shape_and_mode(self):
        self.assertIn('"tu" must be', check({"u": unit(tu={"name": "A.cpp"})})[0])
        self.assertIn('"tu" must be', check({"u": unit(tu={"name": "A.cpp", "file_symbol_index": True})})[0])
        self.assertEqual(check({"u": unit(verification_mode=g.MODE)}), [f'u: a "tu" unit must use {r.TU_MODE}'])

    def test_legacy_list(self):
        self.assertEqual(check({"b-thing": legacy()}),
                         [f'b-thing: a unit without "tu" must be on {r.LEGACY_LIST}'])
        self.assertEqual(check({"tu-a": unit()}, ["tu-a"]), [f"tu-a: a TU unit cannot stay on {r.LEGACY_LIST}"])
        errors = check({"tu-a": unit(), "old": legacy("0x121")}, ["old"])
        self.assertEqual(errors, ["old: legacy selection x lies in A.cpp, which has TU unit tu-a"])

    def test_comdat_referrers_lie_in_the_tu_without_exception(self):
        spec = unit(extra_definitions=["_ZN1AC1Ev", "_ZTV1A"], comdat_referrers={"_ZTV1A": {}})
        self.assertEqual(check({"tu-a": spec}), [])
        moved = {**SYMBOLS, "_ZTV1A": [(".data.rel.ro", 0x3100, 16, 1)]}
        for exceptions in ((), {("tu-a", "_ZTV1A")}):
            with self.subTest(exceptions=exceptions):
                errors = r.check_units({"tu-a": spec}, ROWS, RANGES, moved, set(), set(exceptions),
                                       lambda path: "int f();\n")
                referrer = "tu-a: COMDAT referrer _ZTV1A: .data.rel.ro 0x3100 has no anchor below it"
                extra = "tu-a: extra _ZTV1A: .data.rel.ro 0x3100 has no anchor below it"
                # The exception list waives the extra rule, never the referrer rule.
                self.assertEqual(errors, [referrer] if exceptions else [extra, referrer])
        for bad in (unit(extra_definitions=["_ZN1AC1Ev"], comdat_referrers={"_ZTV1A": {}}),
                    unit(extra_definitions=["_ZN1AC1Ev"], comdat_referrers={"_ZN1AC1Ev": {}})):
            self.assertIn("must be one retail data object among the extras", check({"tu-a": bad})[0])

    def test_extras_outside_the_tu_need_an_exception(self):
        spec = unit(extra_definitions=["_ZN1BC1Ev", "dup"],
                    local_extras={"s": {"retail_name": "s", "address": "0x201", "size": 8}})
        errors = check({"tu-a": spec})
        self.assertEqual(errors, ["tu-a: extra _ZN1BC1Ev belongs to B.cpp#9, not A.cpp#5",
                                  "tu-a: extra dup: 2 retail globals carry this name",
                                  "tu-a: local extra s belongs to B.cpp#9, not A.cpp#5"])
        self.assertEqual(check({"tu-a": spec}, exceptions={("tu-a", "_ZN1BC1Ev"), ("tu-a", "dup"),
                                                           ("tu-a", "s")}), [])

    def test_discarded_twin_and_data_spans(self):
        spec = unit(discarded_definitions=["_ZN1BC1Ev"],
                    local_rodata={".rodata._ZL1s": {"address": "0x10f0", "size": 32}},
                    local_data={".bss": {"address": "0x2010", "size": 4}},
                    jump_tables={".rodata.t": {"address": "0x1110", "size": 4}})
        errors = check({"tu-a": spec})
        self.assertEqual(errors[0], "tu-a: discarded _ZN1BC1Ev: no selected C2/D2 twin or D1/C1 sibling (or it exists in retail)")
        self.assertIn("crosses an anchor of another object at 0x1100", errors[1])
        self.assertEqual(errors[2], "tu-a: jump_tables .rodata.t belongs to B.cpp#9, not A.cpp#5")
        self.assertIn("several owners", errors[3])

    def test_legacy_only_features_and_clone_spelling(self):
        errors = check({"tu-a": unit(section_companions=["x"], oversize_bounds={})},
                       source='void f() __asm__("_ZN1A1fEv.clone.1");\n')
        self.assertEqual(errors, ["tu-a: section_companions is allowed only on legacy units",
                                  "tu-a: oversize_bounds is allowed only on legacy units",
                                  "tu-a: a GCC clone name is spelled in source: _ZN1A1fEv.clone.1"])

    def test_merged_string_spans_are_never_tu_owned(self):
        # ld keeps one copy of a merged string, here in B.cpp's run: exempt, still byte-verified.
        merged = unit(local_rodata={".rodata.str1.4": {"address": "0x1110", "size": 8},
                                    ".rodata.cst8": {"address": "0x1120", "size": 8}})
        self.assertEqual(check({"tu-a": merged}), [])
        plain = unit(local_rodata={".rodata._ZL1k": {"address": "0x1110", "size": 8}})
        self.assertEqual(check({"tu-a": plain}), ["tu-a: local_rodata .rodata._ZL1k belongs to B.cpp#9, not A.cpp#5"])

    def test_merged_section_names_are_exact(self):
        for name in (".rodata.str1.4", ".rodata.str1.1", ".rodata.cst8", ".rodata.cst16"):
            self.assertTrue(r.MERGED_SECTION.match(name), name)
        for name in (".rodata.str2table", ".rodata.cst4_lookup", ".rodata.str1.4.x", ".rodata.cst", ".rodata"):
            self.assertIsNone(r.MERGED_SECTION.match(name), name)
        # A named section that only starts like a merged one keeps the same-TU rule.
        spec = unit(local_rodata={".rodata.str2table": {"address": "0x1110", "size": 8},
                                  ".rodata.cst4_lookup": {"address": "0x1120", "size": 8}})
        self.assertEqual(check({"tu-a": spec}), [
            "tu-a: local_rodata .rodata.str2table belongs to B.cpp#9, not A.cpp#5",
            "tu-a: local_rodata .rodata.cst4_lookup belongs to B.cpp#9, not A.cpp#5"])

    def test_retail_section(self):
        self.assertEqual([r.retail_section(n) for n in (".rodata.str1.4", ".bss._ZL1x", ".data.rel.ro.local",
                                                        ".data.x", ".rodata")],
                         [".rodata", ".bss", ".data.rel.ro", ".data", ".rodata"])


class SymbolTableTests(unittest.TestCase):
    HEADER = "name\tbinding\tsection\tvalue\tsize\ttype\n"

    def test_symbols_are_read_again_when_the_file_changes_and_cannot_be_modified(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "symbols.tsv"
            path.write_text(self.HEADER + "f\t1\t.text\t0x101\t4\t2\n", encoding="utf-8")
            first = r.read_symbols(path)
            self.assertEqual(first["f"], ((".text", 0x101, 4, 2),))
            self.assertIs(r.read_symbols(path), first)
            with self.assertRaises(TypeError):
                first["g"] = ()
            path.write_text(self.HEADER + "f\t1\t.text\t0x201\t4\t2\n", encoding="utf-8")
            self.assertEqual(r.read_symbols(path)["f"], ((".text", 0x201, 4, 2),))


class ListAndTableTests(unittest.TestCase):
    def test_lists_may_only_shrink(self):
        self.assertEqual(r.check_shrink(["a"], None, "L"), [])
        self.assertEqual(r.check_shrink(["a"], ["a", "b"], "L"), [])
        self.assertEqual(r.check_shrink(["a", "c"], ["a"], "L"), ["L may only shrink; added: c"])
        self.assertEqual(r.read_list("# note\na\n\n b \n"), ["a", "b"])

    def test_record_checks_against_retail_before_pinning(self):
        with patch("tools.tu_layout.run") as run, patch.object(r, "table_digests", return_value={"x": "y"}):
            self.assertEqual(r.record_digests("elf", "root"), {"x": "y"})
        self.assertTrue(run.call_args.args[3])  # check=True: record never rewrites the tables
        with patch("tools.tu_layout.run", side_effect=ValueError("config/tu.tsv is stale")):
            with self.assertRaisesRegex(ValueError, "stale"):
                r.record_digests("elf", "root")

    def test_previous_text_without_a_ref(self):
        with tempfile.TemporaryDirectory() as directory:
            self.assertIsNone(r.previous_text(directory, r.LEGACY_LIST, "no-such-ref"))

    def git(self, root, *args):
        subprocess.run(["git", "-C", str(root), "-c", "user.name=t", "-c", "user.email=t@t", *args],
                       check=True, stdout=subprocess.DEVNULL)

    def base_repo(self, directory, lists):
        root = Path(directory)
        self.git(root, "init", "-q")
        (root / "config").mkdir()
        (root / "README").write_text("x\n", encoding="utf-8")
        for path, text in lists.items():
            (root / path).write_text(text, encoding="utf-8")
        self.git(root, "add", ".")
        self.git(root, "commit", "-q", "-m", "base")
        return root

    def test_unresolvable_base_ref_is_an_error(self):
        with tempfile.TemporaryDirectory() as directory:
            root = self.base_repo(directory, {})
            for bootstrap in (False, True):
                errors = r.check_lists_against_base(root, "origin/main", bootstrap, {r.LEGACY_LIST: ["a"]})
                self.assertEqual(len(errors), 1)
                self.assertIn("does not resolve to a commit", errors[0])

    def test_bootstrap_only_while_the_base_has_no_lists(self):
        current = {r.LEGACY_LIST: ["a"], r.EXCEPTION_LIST: []}
        with tempfile.TemporaryDirectory() as directory:
            root = self.base_repo(directory, {})
            self.assertEqual(r.check_lists_against_base(root, "HEAD", True, current), [])
            errors = r.check_lists_against_base(root, "HEAD", False, current)
            self.assertEqual(len(errors), 2)
            self.assertIn("absent at HEAD; only the commit that creates it may set TU_BOOTSTRAP=1", errors[0])
        with tempfile.TemporaryDirectory() as directory:
            root = self.base_repo(directory, {r.LEGACY_LIST: "a\nb\n", r.EXCEPTION_LIST: ""})
            self.assertIn("TU_BOOTSTRAP is only for the commit that first creates the lists",
                          r.check_lists_against_base(root, "HEAD", True, current)[0])
            self.assertEqual(r.check_lists_against_base(root, "HEAD", False, current), [])
            self.assertEqual(r.check_lists_against_base(root, "HEAD", False, {**current, r.LEGACY_LIST: ["a", "c"]}),
                             [f"{r.LEGACY_LIST} may only shrink; added: c"])
            # The list exists on the base, so a base that resolves but lacks the list now fails.
            self.assertIn("absent at HEAD", r.check_lists_against_base(
                root, "HEAD", False, {**current, "config/new-list.txt": []})[0])

    def test_recorded_files_changed_since_the_base_are_noticed(self):
        with tempfile.TemporaryDirectory() as directory:
            evidence = json.dumps({"tu_layout": {"config/tu.tsv": "a"}})
            root = self.base_repo(directory, {"config/tu.tsv": "t\n", "config/tu-data.tsv": "d\n",
                                              "config/android-arm-evidence.json": evidence})
            self.assertEqual(r.recorded_changes(root, "HEAD"), [])
            (root / "config/tu.tsv").write_text("t2\n", encoding="utf-8")
            (root / "config/android-arm-evidence.json").write_text(
                json.dumps({"tu_layout": {"config/tu.tsv": "b"}, "symbols": {}}), encoding="utf-8")
            self.assertEqual(r.recorded_changes(root, "HEAD"),
                             ["config/tu.tsv", "config/android-arm-evidence.json#tu_layout"])
            self.assertEqual(r.recorded_changes(root, "no-such-ref"), [])

    def write(self, root, tu_rows, game, evidence):
        (root / "config").mkdir()
        (root / "config/tu.tsv").write_text("address\tsize\tsymbol\ttu\tfile_symbol_index\tstatus\tevidence\n" + "".join(
            f"{a:#x}\t4\ts\tA.cpp\t5\tagree\te\n" for a in tu_rows), encoding="utf-8")
        (root / "config/tu-data.tsv").write_text("section\tstart\tend\ttu\tfile_symbol_index\tanchors\tevidence\n",
                                                 encoding="utf-8")
        (root / "config/functions.tsv").write_text("address\torigin\n" + "".join(
            f"{a:#x}\t{o}\n" for a, o in game), encoding="utf-8")
        if evidence == "actual":
            evidence = {"tu_layout": r.table_digests(root)}
        return evidence

    def test_tables_match_recorded_digests_and_game_rows(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            evidence = self.write(root, [0x100], [(0x100, "game"), (0x200, "zlib")], "actual")
            self.assertEqual(r.check_tables(root, evidence), [])
            self.assertEqual(r.check_tables(root, {}), [
                "config/android-arm-evidence.json records no tu_layout digests; run record"])
            (root / "config/tu-data.tsv").write_text("changed\n", encoding="utf-8")
            self.assertEqual(r.check_tables(root, evidence),
                             ["config/tu-data.tsv differs from its recorded SHA-256; run tu-layout and record"])
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            evidence = self.write(root, [0x100], [(0x100, "game"), (0x104, "game")], "actual")
            self.assertEqual(r.check_tables(root, evidence),
                             ["config/tu.tsv addresses differ from the game rows of config/functions.tsv"])


def sec(index, name, sh_type=1, size=0, offset=0):
    return Section(index, name, sh_type, 6, 0, offset, size, 0, 0, 4, 0)


def comdat_object(grouped=True, weak=True):
    group = struct.pack("<II", 1, 2) if grouped else struct.pack("<I", 1)
    sections = [sec(0, ""), sec(1, ".text._ZN1A1fEv", size=8), sec(2, ".text._ZN1A1gEv", size=8, offset=8),
                sec(3, ".group", 17, len(group), 16)]
    symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol("_ZN1A1fEv", 1, 8, 0x12, 0, 1),
               Symbol("_ZN1A1gEv", 1, 8, 0x22 if weak else 0x12, 0, 2)]
    return ElfFile("unit.o", bytes(16) + group, 1, 40, 0, 0x05000000, sections, symbols)


STEP, DTOR1, DTOR0 = "_ZN7Vehicle4stepEv", "_ZN18EvVehicleDestroyedD1Ev", "_ZN18EvVehicleDestroyedD0Ev"
VTABLE, EVTABLE, KEY = "_ZTV7Vehicle", "_ZTV18EvVehicleDestroyed", "_ZN7Vehicle13grabSceneNodeEiPPPv"


def vtable_object(clone=False, padding=bytes(4), extra_symbols=()):
    """Retail-WEAK inline virtuals reached only through vtables: Vehicle::step (2 bytes) through
    _ZTV7Vehicle (424 bytes), and EvVehicleDestroyed D1/D0 through _ZTV18EvVehicleDestroyed
    (20 bytes in a 24-byte section: *padding* fills its last 4 bytes)."""
    group = struct.pack("<IIII", 1, 1, 3, 4)
    data = lambda index, name, offset, size: Section(index, name, 1, 3, 0, offset, size, 0, 0, 8, 0)
    sections = [sec(0, ""), sec(1, ".text." + STEP, size=2), data(2, ".data.rel.ro." + VTABLE, 8, 424),
                sec(3, ".text." + DTOR1, size=8, offset=432), sec(4, ".text." + DTOR0, size=8, offset=440),
                data(5, ".data.rel.ro." + EVTABLE, 448, 24), data(6, ".data.rel.ro.local._ZL5other", 472, 8),
                sec(7, ".text." + KEY, size=8, offset=480), Section(8, ".group", 17, 0, 0, 488, 16, 0, 0, 4, 4)]
    step = STEP + ".clone.1" if clone else STEP
    symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol(step, 1, 2, 0x22, 0, 1), Symbol(VTABLE, 0, 424, 0x11, 0, 2),
               Symbol(DTOR1, 1, 8, 0x22, 0, 3), Symbol(DTOR0, 1, 8, 0x22, 0, 4), Symbol(EVTABLE, 0, 20, 0x21, 0, 5),
               Symbol("_ZL5other", 0, 8, 0x01, 0, 6), Symbol(KEY, 1, 8, 0x12, 0, 7), *extra_symbols]
    image = bytearray(488)
    image[468:472] = padding
    return ElfFile("unit.o", bytes(image) + group, 1, 40, 0, 0x05000000, sections, symbols)


def reference(section, symbol):
    return Relocation(".rel", ".symtab", section, 0, 2, symbol, None)


def vtable_extra(name, section=None, address=0x64fe30, size=424, compiled=None, retail=None):
    retail = size if retail is None else retail
    return {"name": name, "section": section or ".data.rel.ro." + name, "address": address, "size": size,
            "retail_size": retail, "compiled_size": retail if compiled is None else compiled, "nobits": False}


class Image:
    """A linked or retail image of one span: bytes, .rel.dyn sites and .dynsym rows."""

    def __init__(self, start, words, relative=(), imports=None):
        imports = imports or {}
        self.start, self.data = start, struct.pack(f"<{len(words)}I", *words)
        self.symbols = [Symbol("", 0, 0, 0, 0, 0, ".dynsym"),
                        *(Symbol(name, 0, 0, 0x12, 0, 0, ".dynsym") for name in imports)]
        self.sites = [Relocation(".rel.dyn", ".dynsym", None, start + 4 * i, 23, 0, None) for i in relative]
        self.sites += [Relocation(".rel.dyn", ".dynsym", None, start + 4 * i, 2, n + 1, None)
                       for n, i in enumerate(imports.values())]

    def read_at(self, address, size):
        return self.data[address - self.start:address - self.start + size]


def image_digests(image, size):
    with patch.object(g, "relocations", return_value=image.sites):
        data, rows = g.referrer_image(image, image.start, size)
    return {"sha256": hashlib.sha256(data).hexdigest(),
            "relocations_sha256": hashlib.sha256(json.dumps(rows).encode("ascii")).hexdigest()}


class VtableComdatTests(unittest.TestCase):
    """got-tools-v3.7.3/v3.7.4: a reference from a declared COMDAT referrer (a data extra proven
    equal to retail) also counts; any other extra justifies nothing."""
    SPEC = {"verification_mode": r.TU_MODE, "tu": {"name": "Vehicle.cpp", "file_symbol_index": 14083},
            "symbols": {STEP: {"kind": "code", "address": "0x3459c5"},
                        DTOR1: {"kind": "code", "address": "0x3459d5"},
                        DTOR0: {"kind": "code", "address": "0x346bf9"}},
            "extra_definitions": sorted([EVTABLE, KEY, VTABLE]),
            "comdat_referrers": {EVTABLE: {"sha256": "0" * 64, "relocations_sha256": "0" * 64},
                                 VTABLE: {"sha256": "0" * 64, "relocations_sha256": "0" * 64}}}
    REMOVED = {STEP: [STEP, "0x3459c5", 2, 2], DTOR1: [DTOR1, "0x3459d5", 24, 2], DTOR0: [DTOR0, "0x346bf9", 32, 2]}
    # selected_layout is keyed by section index: {index: (section, address, size, symbols)}.
    LAYOUT = ({1: (".text." + STEP, 0x3459c4, 2, []), 3: (".text." + DTOR1, 0x3459d4, 8, []),
               4: (".text." + DTOR0, 0x346bf8, 8, [])}, {})
    EXTRAS = [vtable_extra(VTABLE), vtable_extra(EVTABLE, address=0x64fe18, size=24, retail=20),
              {"name": KEY, "section": ".text." + KEY, "address": 0x34bcac, "size": 8, "retail_size": 588,
               "compiled_size": 8, "nobits": False}]
    SITES = [reference(2, 1), reference(5, 3), reference(5, 4)]

    def comdat(self, sites, spec=None, extras=None, compiled=None):
        with patch.object(g, "selected_layout", return_value=self.LAYOUT), \
                patch.object(g, "relocations", return_value=sites):
            return g.check_comdat_emission(compiled or vtable_object(), spec or self.SPEC, self.REMOVED,
                                           self.EXTRAS if extras is None else extras)

    def test_declared_referrers_emit_inline_virtuals_and_event_destructors(self):
        self.assertEqual(self.comdat(self.SITES), {STEP: [".data.rel.ro." + VTABLE],
                                                   DTOR1: [".data.rel.ro." + EVTABLE],
                                                   DTOR0: [".data.rel.ro." + EVTABLE]})

    def test_unemitted_undeclared_or_code_references_do_not_count(self):
        others = [reference(5, 3), reference(5, 4)]
        with self.assertRaisesRegex(ValueError, f"{STEP}: retail WEAK .* not emitted by a matched caller"):
            self.comdat(others)  # no reference at all
        with self.assertRaisesRegex(ValueError, "not emitted by a matched caller"):
            self.comdat([reference(6, 1), *others])  # a data object that is not an extra
        with self.assertRaisesRegex(ValueError, "not emitted by a matched caller"):
            self.comdat([reference(7, 1), *others])  # an executable extra (uncredited code stand-in)
        with self.assertRaisesRegex(ValueError, "not emitted by a matched caller"):
            self.comdat([reference(1, 1), *others])  # its own section
        # v3.7.4: a declared data extra that is not a COMDAT referrer justifies nothing.
        spec = {**self.SPEC, "comdat_referrers": {EVTABLE: self.SPEC["comdat_referrers"][EVTABLE]}}
        with self.assertRaisesRegex(ValueError, "not emitted by a matched caller"):
            self.comdat(self.SITES, spec=spec)
        with self.assertRaisesRegex(ValueError, "declared COMDAT referrer is not an analysed extra"):
            self.comdat(self.SITES, extras=self.EXTRAS[1:])

    def test_referrer_static_conditions(self):
        g.check_referrer_static(self.SPEC, vtable_extra(VTABLE))
        g.check_referrer_static(self.SPEC, vtable_extra(EVTABLE, address=0x64fe18, size=24, retail=20))
        for extra, message in (
                (vtable_extra(VTABLE, compiled=420), "compiled size must equal its retail size"),
                (vtable_extra(VTABLE, size=432, retail=424), "compiled size must equal its retail size"),
                (vtable_extra(VTABLE, section=".data.rel.ro.vtables"), "default section name"),
                (vtable_extra(VTABLE, section=".data.rel.ro.local." + VTABLE), "default section name"),
                (vtable_extra(VTABLE, address=0x64fe34), "retail span must lie in the unit's TU")):
            with self.subTest(message=message), self.assertRaisesRegex(ValueError, message):
                g.check_referrer_static(self.SPEC, extra)
        # The retail span of _ZTV7Vehicle lies in Vehicle.cpp: a unit of another TU may not use it.
        other = {**self.SPEC, "tu": {"name": "Car.cpp", "file_symbol_index": 1}}
        with self.assertRaisesRegex(ValueError, "retail span must lie in the unit's TU"):
            g.check_referrer_static(other, vtable_extra(VTABLE))
        with self.assertRaisesRegex(ValueError, "default section name"):
            self.comdat(self.SITES, extras=[vtable_extra(VTABLE, section=".data.rel.ro.vtables"), *self.EXTRAS[1:]])

    def test_referrer_padding_is_plain_zero(self):
        extra = self.EXTRAS[1]
        g.check_referrer_static(self.SPEC, extra, compiled=vtable_object())
        local = Symbol("_ZL6hidden", 20, 4, 0x01, 0, 5)  # a LOCAL static placed into the padding
        for compiled, sites, message in (
                (vtable_object(extra_symbols=[local]), [], "a symbol starts in the COMDAT referrer padding"),
                (vtable_object(extra_symbols=[Symbol("$d", 20, 0, 0, 0, 5)]), [], "a symbol starts in"),
                (vtable_object(padding=b"\x01\0\0\0"), [], "COMDAT referrer padding is not zero"),
                (vtable_object(), [Relocation(".rel", ".symtab", 5, 20, 2, 1, None)],
                 "COMDAT referrer padding carries a relocation"),
                (vtable_object(), [Relocation(".rel", ".symtab", 5, 18, 2, 1, None)],
                 "COMDAT referrer padding carries a relocation")):
            with self.subTest(message=message), patch.object(g, "relocations", return_value=sites), \
                    self.assertRaisesRegex(ValueError, message):
                g.check_referrer_static(self.SPEC, extra, compiled=compiled)
        # Through the COMDAT check: the LOCAL static's relocation would otherwise justify DTOR1.
        sites = [reference(2, 1), Relocation(".rel", ".symtab", 5, 20, 2, 3, None), reference(5, 4)]
        with self.assertRaisesRegex(ValueError, "padding carries a relocation"):
            self.comdat(sites, compiled=vtable_object(extra_symbols=[local]))

    def evtable_proof(self, linked, retail, slot=0):
        compiled = vtable_object()
        extra = vtable_extra(EVTABLE, address=0x64fe18, size=24, retail=20)
        spec = {**self.SPEC, "comdat_referrers": {EVTABLE: image_digests(linked, 24)},
                "symbols": {DTOR1: {"kind": "code", "address": "0x3459d5"}}}
        sites = {id(compiled): [Relocation(".rel", ".symtab", 5, slot, 2, 3, None)], id(linked): linked.sites,
                 id(retail): retail.sites}
        with patch.object(g, "relocations", side_effect=lambda elf: sites[id(elf)]):
            return g.check_comdat_referrers(linked, compiled, spec, [extra],
                                            {DTOR1: [".data.rel.ro." + EVTABLE]}, retail)

    def test_retail_gap_and_slots_stay_inside_the_object(self):
        good = Image(0x64fe18, [0, 0, 0x3459d5, 0, 0, 0], relative=[2])
        self.assertIn(EVTABLE, self.evtable_proof(good, good, slot=8))
        for retail, message in (
                (Image(0x64fe18, [0, 0, 0x3459d5, 0, 0, 9], relative=[2]), "retail padding after"),
                (Image(0x64fe18, [0, 0, 0x3459d5, 0, 0, 0], relative=[2, 5]), "retail padding after")):
            with self.subTest(retail=retail.sites), self.assertRaisesRegex(ValueError, message):
                self.evtable_proof(good, retail, slot=8)
        named = Image(0x64fe18, [0, 0, 0x3459d5, 0, 0, 0], relative=[2])
        named.symbols.append(Symbol("_ZL4next", 0x64fe2c, 4, 0x01, 0, 9))
        with self.assertRaisesRegex(ValueError, "retail padding after"):
            self.evtable_proof(good, named, slot=8)
        mapping = Image(0x64fe18, [0, 0, 0x3459d5, 0, 0, 0], relative=[2])
        mapping.symbols.append(Symbol("$d", 0x64fe2c, 0, 0, 0, 9))
        self.assertIn(EVTABLE, self.evtable_proof(good, mapping, slot=8))
        tail = Image(0x64fe18, [0, 0, 0, 0, 0, 0x3459d5], relative=[5])
        with self.assertRaisesRegex(ValueError, "retail padding after"):
            self.evtable_proof(tail, tail, slot=20)
        with self.assertRaisesRegex(ValueError, "whole words"):
            g.resolved_words(good, 0x64fe18, 22)

    def test_justifying_slot_must_lie_inside_the_retail_object(self):
        # Even with a (hypothetically) matching retail gap, a slot past the retail size never counts.
        tail = Image(0x64fe18, [0, 0, 0, 0, 0, 0x3459d5], relative=[5])
        compiled = vtable_object()
        extra = vtable_extra(EVTABLE, address=0x64fe18, size=24, retail=20)
        spec = {**self.SPEC, "comdat_referrers": {EVTABLE: image_digests(tail, 24)},
                "symbols": {DTOR1: {"kind": "code", "address": "0x3459d5"}}}
        sites = {id(compiled): [Relocation(".rel", ".symtab", 5, 20, 2, 3, None)], id(tail): tail.sites}
        with patch.object(g, "relocations", side_effect=lambda elf: sites[id(elf)]), \
                self.assertRaisesRegex(ValueError, "does not resolve to its retail address"):
            g.check_comdat_referrers(tail, compiled, spec, [extra], {DTOR1: [".data.rel.ro." + EVTABLE]})

    def linked_proof(self, linked, retail, digests=None, target=0x3459c5):
        compiled = vtable_object()
        extra = vtable_extra(VTABLE, size=8)
        spec = {**self.SPEC, "comdat_referrers": {VTABLE: digests or image_digests(linked, 8)}}
        spec["symbols"] = {STEP: {"kind": "code", "address": hex(target)}}
        sites = {id(compiled): [reference(2, 1)], id(linked): linked.sites}
        if retail is not None:
            sites[id(retail)] = retail.sites
        with patch.object(g, "relocations", side_effect=lambda elf: sites[id(elf)]):
            return g.check_comdat_referrers(linked, compiled, spec, [extra], {STEP: [".data.rel.ro." + VTABLE]},
                                            retail)

    def test_referrer_must_equal_retail_and_point_at_the_selection(self):
        good = Image(0x64fe30, [0x3459c5, 7], relative=[0])
        self.assertEqual(self.linked_proof(good, good)[VTABLE], image_digests(good, 8))
        self.assertEqual(self.linked_proof(good, None)[VTABLE], image_digests(good, 8))  # replay
        changed = Image(0x64fe30, [0x3459c5, 8], relative=[0])
        with self.assertRaisesRegex(ValueError, r"differs from retail: \+0x4: linked \('raw', 7\) retail \('raw', 8\)"):
            self.linked_proof(good, changed)
        unrelocated = Image(0x64fe30, [0x3459c5, 7])
        with self.assertRaisesRegex(ValueError, r"differs from retail: \+0x0"):
            self.linked_proof(good, unrelocated)
        imported = Image(0x64fe30, [0x3459c5, 0], relative=[0], imports={"__cxa_pure_virtual": 1})
        self.assertIn(VTABLE, self.linked_proof(imported, imported))
        renamed = Image(0x64fe30, [0x3459c5, 0], relative=[0], imports={"abort": 1})
        with self.assertRaisesRegex(ValueError, "differs from retail: \\+0x4"):
            self.linked_proof(imported, renamed)
        with self.assertRaisesRegex(ValueError, "digests differ from the recorded"):
            self.linked_proof(good, None, digests=image_digests(changed, 8))  # replay: recorded digests
        elsewhere = Image(0x64fe30, [0x3459c1, 7], relative=[0])
        with self.assertRaisesRegex(ValueError, f"{STEP}: a slot of COMDAT referrer {VTABLE} does not resolve"):
            self.linked_proof(elsewhere, elsewhere)

    def test_referrer_spec_shape(self):
        units = json.loads((Path(__file__).resolve().parents[1] / "config/android-arm.json").read_bytes())["units"]
        spec = deepcopy(units["tu-vehicle"])
        spec["symbols"].pop(KEY, None)
        spec["extra_definitions"] = sorted({*spec["extra_definitions"], VTABLE, KEY})
        digests = {"sha256": "1" * 64, "relocations_sha256": "2" * 64}
        g.validate_spec(spec | {"comdat_referrers": {VTABLE: digests}})
        self.assertEqual(g.record_fields(spec | {"comdat_referrers": {VTABLE: digests}})["comdat_referrers"],
                         {VTABLE: digests})
        for referrers in ({}, {KEY: digests}, {"_ZTV3Car": digests}, {VTABLE: {"sha256": "1" * 64}},
                          {VTABLE: digests | {"sha256": "X"}}):
            with self.subTest(referrers=referrers), self.assertRaisesRegex(ValueError, "comdat_referrers|COMDAT referrer"):
                g.validate_spec(spec | {"comdat_referrers": referrers})
        legacy = {key: value for key, value in spec.items() if key != "tu"} | {"verification_mode": g.MODE}
        with self.assertRaisesRegex(ValueError, "comdat_referrers is allowed only in"):
            g.validate_tu_key(legacy | {"comdat_referrers": {VTABLE: digests}})

    def test_selected_destructors_may_sit_in_an_extra_vtable(self):
        units = json.loads((Path(__file__).resolve().parents[1] / "config/android-arm.json").read_bytes())["units"]
        spec = deepcopy(units["tu-vehicle"])
        dtors = {DTOR1: "0x3459d5", DTOR0: "0x346bf9",
                 "_ZN20EvVehicleDeactivatedD1Ev": "0x3459ed", "_ZN20EvVehicleDeactivatedD0Ev": "0x346bd9"}
        spec["extra_definitions"] = sorted({*spec["extra_definitions"], VTABLE} - set(dtors))
        spec["symbols"] |= {name: {"kind": "code", "address": address} for name, address in dtors.items()}
        spec["symbols"][STEP] = {"kind": "code", "address": "0x3459c5"}
        g.validate_spec(spec)  # vtables are extras, D0/D1 and the inline virtual are selections
        for name in (DTOR0, STEP):
            with self.subTest(name=name), \
                    self.assertRaisesRegex(ValueError, "extra definition must be an unselected defined retail global"):
                g.validate_spec(spec | {"extra_definitions": sorted([*spec["extra_definitions"], name])})

    def test_clone_names_are_never_comdat_selections(self):
        name = STEP + ".clone.1"
        spec = {**self.SPEC, "symbols": {name: {"kind": "code", "address": "0x3459c5"}}}
        with patch.object(self, "REMOVED", {name: [name, "0x3459c5", 2, 2]}), \
                self.assertRaisesRegex(ValueError, "a GCC clone is never a COMDAT selection"):
            self.comdat(self.SITES, spec=spec, compiled=vtable_object(clone=True))


RETAIL_PATH = Path(os.environ.get("MIAMI_RETAIL_SO", "baselib/libGangster2.so"))
# Digests of the linked (and retail) vtables from the scratch tu-vehicle run (got-tools v3.7.4).
RETAIL_REFERRERS = {
    VTABLE: (0x64fe30, 424, {"sha256": "7a96a18c6abfd562d6d51af93d5ddce470185a87bf73fc353c145563bdba7172",
                             "relocations_sha256": "10df7f50728d324fb688059a127006e3d3f4557cfaa85eab91e10e794206faf7"}),
    EVTABLE: (0x64fe18, 24, {"sha256": "31eadde1c6a04f093ce6560c3bc18e6f9aa79bf5975e63edc51100e3c716b2a5",
                             "relocations_sha256": "72de5ae30495e145519526cd635a107e92e898456328a152b52a6c31092541c5"}),
}


@unittest.skipUnless(RETAIL_PATH.is_file(), "needs the pinned retail libGangster2.so (MIAMI_RETAIL_SO)")
class RetailReferrerTests(unittest.TestCase):
    def test_real_vehicle_and_event_vtables_justify_their_comdats(self):
        from tools.project import load_retail
        retail = load_retail(RETAIL_PATH)
        compiled = vtable_object()
        selections = {STEP: (2, 1, 0x3459c5), DTOR1: (5, 3, 0x3459d5), DTOR0: (5, 4, 0x346bf9)}
        extras, sites, comdat = [], [], {}
        for name, (start, size, _) in RETAIL_REFERRERS.items():
            extras.append(vtable_extra(name, address=start, size=size, retail=424 if size == 424 else 20))
        for selection, (section, symbol, target) in selections.items():
            start, size, _ = RETAIL_REFERRERS[VTABLE if section == 2 else EVTABLE]
            words = struct.unpack(f"<{size // 4}I", retail.read_at(start, size))
            slots = [4 * i for i, word in enumerate(words) if word == target]
            self.assertEqual(len(slots), 1, selection)
            sites.append(Relocation(".rel", ".symtab", section, slots[0], 2, symbol, None))
            comdat[selection] = [compiled.sections[section].name]
        spec = {**VtableComdatTests.SPEC,
                "comdat_referrers": {name: entry for name, (_, _, entry) in RETAIL_REFERRERS.items()}}
        for extra in extras:
            g.check_referrer_static(spec, extra)
        real = list(g.relocations(retail))
        with patch.object(g, "relocations", side_effect=lambda elf: sites if elf is compiled else real):
            proof = g.check_comdat_referrers(retail, compiled, spec, extras, comdat, retail)
        self.assertEqual(proof, {name: entry for name, (_, _, entry) in RETAIL_REFERRERS.items()})


class TuModeTests(unittest.TestCase):
    SPEC = {"verification_mode": r.TU_MODE, "tu": dict(A),
            "symbols": {"_ZN1A1fEv": {"kind": "code", "address": "0x101"},
                        "_ZN1A1gEv": {"kind": "code", "address": "0x111"}}}
    REMOVED = {"_ZN1A1fEv": ["_ZN1A1fEv", "0x101", 8, 1], "_ZN1A1gEv": ["_ZN1A1gEv", "0x111", 8, 2]}
    LAYOUT = ({1: (".text._ZN1A1fEv", 0x100, 8, []), 2: (".text._ZN1A1gEv", 0x110, 8, [])}, {})

    def comdat(self, compiled, sites):
        with patch.object(g, "selected_layout", return_value=self.LAYOUT), \
                patch.object(g, "relocations", return_value=sites):
            return g.check_comdat_emission(compiled, self.SPEC, self.REMOVED)

    def test_tu_key_is_required_exactly_in_tu_mode(self):
        g.validate_tu_key(self.SPEC)
        g.validate_tu_key({"verification_mode": g.MODE})
        with self.assertRaisesRegex(ValueError, "required in miami_tu_v1"):
            g.validate_tu_key({"verification_mode": r.TU_MODE})
        with self.assertRaisesRegex(ValueError, "allowed only there"):
            g.validate_tu_key({"verification_mode": g.MODE, "tu": dict(A)})
        for key in ("section_companions", "oversize_bounds"):
            with self.assertRaisesRegex(ValueError, f"{key} is allowed only on legacy units"):
                g.validate_tu_key({**self.SPEC, key: {}})

    def test_record_fields_carry_the_tu(self):
        with patch.object(g, "validate_spec", return_value=({}, {}, {})):
            self.assertEqual(g.record_fields(self.SPEC)["tu"], A)
            self.assertNotIn("tu", g.record_fields({"verification_mode": g.MODE}))

    def test_comdat_selection_needs_a_group_and_a_matched_caller(self):
        call = Relocation(".rel", ".symtab", 1, 4, 10, 2, None)
        self.assertEqual(self.comdat(comdat_object(), [call]), {"_ZN1A1gEv": [".text._ZN1A1fEv"]})
        with self.assertRaisesRegex(ValueError, "not emitted by a matched caller"):
            self.comdat(comdat_object(), [])
        with self.assertRaisesRegex(ValueError, "not a hand-written one"):
            self.comdat(comdat_object(grouped=False), [call])
        with self.assertRaisesRegex(ValueError, "not a hand-written one"):
            self.comdat(comdat_object(weak=False), [call])
        self.assertEqual(g.check_comdat_emission(comdat_object(), {**self.SPEC, "verification_mode": g.MODE},
                                                 self.REMOVED), {})

    def test_tu_mode_source_cannot_spell_a_clone(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "src").mkdir()
            (root / "src/A.cpp").write_text('void h() __asm__("_ZN1A1hEv.clone.2");\n', encoding="utf-8")
            spec = {**self.SPEC, "source": "src/A.cpp", "flags": []}
            with self.assertRaisesRegex(ValueError, "spells the GCC clone name _ZN1A1hEv.clone.2"):
                g.check_source(spec, root)


if __name__ == "__main__":
    unittest.main()
