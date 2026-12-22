"""got-tools-v3.7 per-TU rules (tools/tu_rules.py) and the miami_tu_v1 additions to got_generic."""

import hashlib
import json
import struct
import subprocess
import tempfile
import unittest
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
        self.assertEqual(errors[0], "tu-a: discarded _ZN1BC1Ev: no selected C2/D2 twin")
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


class TuModeTests(unittest.TestCase):
    SPEC = {"verification_mode": r.TU_MODE, "tu": dict(A),
            "symbols": {"_ZN1A1fEv": {"kind": "code", "address": "0x101"},
                        "_ZN1A1gEv": {"kind": "code", "address": "0x111"}}}
    REMOVED = {"_ZN1A1fEv": ["_ZN1A1fEv", "0x101", 8, 1], "_ZN1A1gEv": ["_ZN1A1gEv", "0x111", 8, 2]}
    LAYOUT = ({".text._ZN1A1fEv": 0x100, ".text._ZN1A1gEv": 0x110}, {})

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
