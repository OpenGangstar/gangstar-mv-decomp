import tempfile
import unittest
from pathlib import Path
from types import SimpleNamespace

from tools.elf import STB_GLOBAL, STB_LOCAL, STB_WEAK, STT_FILE, STT_FUNC, STT_NOTYPE, STT_OBJECT, Symbol
from tools.tu_layout import (
    COLUMNS, DATA_COLUMNS, attribute, attribute_game, build_anchors, data_ranges, data_tu, read_data_ranges,
    render, render_data, run, summary,
)

TEXT = 7
DATA = 9


def source(name):
    return Symbol(name, 0, 0, STT_FILE | (STB_LOCAL << 4), 0, 0xFFF1)


def mapping(name, value, section=TEXT):
    return Symbol(name, value, 0, STT_NOTYPE | (STB_LOCAL << 4), 0, section)


def function(name, value, bind=STB_GLOBAL, size=8):
    return Symbol(name, value | 1, size, STT_FUNC | (bind << 4), 0, TEXT)


def tables(symtab):
    return build_anchors(symtab)


def one(symtab, names, address, size=8, binds=(STB_GLOBAL,), section=TEXT):
    files, sections = tables(symtab)
    return attribute(list(names), set(binds), section, address, size, files, sections)


VEHICLE = "_ZN7Vehicle6UpdateEv"


class AnchorTests(unittest.TestCase):
    def test_start_anchor_and_scope_agree(self):
        row = one([source("Vehicle.cpp"), mapping("$t", 0x100)], [VEHICLE], 0x100)
        self.assertEqual((row.status, row.tu, row.scope_agrees), ("agree", "Vehicle.cpp", True))
        self.assertEqual(row.file_symbol_index, "0")
        self.assertIn("anchor:start@0x100[$t]=Vehicle.cpp#0", row.evidence)
        self.assertIn("scope:Vehicle=Vehicle.cpp#0", row.evidence)

    def test_anchor_only_without_a_scope_file(self):
        row = one([source("Android_main.c"), mapping("$t", 0x100)], ["Java_init"], 0x100)
        self.assertEqual((row.status, row.tu, row.scope_agrees), ("anchor_only", "Android_main.c", None))

    def test_conflicts_keep_the_anchor_and_name_the_reason(self):
        symtab = [source("Vehicle.cpp"), source("Helicopter.cpp"), mapping("$t", 0x100)]
        cases = (
            ([VEHICLE], (STB_WEAK,), "conflict_comdat"),
            ([VEHICLE + ".clone.1"], (STB_LOCAL,), "conflict_clone"),
            ([VEHICLE], (STB_GLOBAL,), "conflict_scope"),
        )
        for names, binds, status in cases:
            row = one(symtab, names, 0x100, binds=binds)
            self.assertEqual((row.status, row.tu, row.scope_agrees), (status, "Helicopter.cpp", False))

    def test_anchor_below_follows_the_nearest_lower_anchor(self):
        symtab = [source("Vehicle.cpp"), mapping("$t", 0x100), source("Moto.cpp"), mapping("$t", 0x200)]
        row = one(symtab, ["_ZTv0_n24_N7VehicleD0Ev"], 0x114)
        self.assertEqual((row.status, row.tu), ("anchor_below", "Vehicle.cpp"))
        self.assertIn("anchor:below-0x14@0x100", row.evidence)
        row = one(symtab, ["_ZTv0_n24_N4MotoD0Ev"], 0x114)
        self.assertEqual((row.status, row.tu), ("unresolved", ""))
        self.assertIn("scope contradicts", row.evidence)

    def test_several_start_owners_need_the_scope(self):
        symtab = [source("AdpcmDecoder.cpp"), mapping("$t", 0x100),
                  source("AdpcmState.cpp"), mapping("$t", 0x100)]
        row = one(symtab, ["_ZN10AdpcmStateC2Ev"], 0x100)
        self.assertEqual((row.status, row.tu), ("ambiguous_scope", "AdpcmState.cpp"))
        row = one(symtab, ["free_helper"], 0x100)
        self.assertEqual((row.status, row.tu), ("unresolved", ""))
        self.assertIn("several anchor owners", row.evidence)

    def test_code_mapping_wins_over_a_data_local_at_the_same_address(self):
        symtab = [source("Vehicle.cpp"), Symbol("tail", 0x100, 0, STT_OBJECT | (STB_LOCAL << 4), 0, TEXT),
                  source("Moto.cpp"), mapping("$t", 0x100)]
        row = one(symtab, ["helper"], 0x100)
        self.assertEqual((row.status, row.tu), ("anchor_only", "Moto.cpp"))

    def test_no_anchor_and_other_sections_are_unresolved(self):
        symtab = [source("Vehicle.cpp"), mapping("$d", 0x50, DATA), mapping("$t", 0x200)]
        row = one(symtab, [VEHICLE], 0x100)
        self.assertEqual((row.status, row.tu), ("unresolved", ""))
        self.assertIn("no anchor below", row.evidence)

    def test_global_symbols_and_locals_before_any_file_are_not_anchors(self):
        symtab = [mapping("$t", 0x100), source("Vehicle.cpp"), function("global", 0x200)]
        files, sections = tables(symtab)
        self.assertEqual([item.name for item in files], ["Vehicle.cpp"])
        self.assertEqual(sections, {})

    def test_thumb_bit_is_cleared_for_local_function_anchors(self):
        symtab = [source("Vehicle.cpp"), function("helper", 0x100, STB_LOCAL)]
        row = one(symtab, ["helper"], 0x100)
        self.assertEqual((row.status, row.tu), ("anchor_only", "Vehicle.cpp"))


class TableTests(unittest.TestCase):
    def symtab(self):
        return [source("Vehicle.cpp"), mapping("$t", 0x100), function(VEHICLE, 0x100),
                function("_ZN7Vehicle4DrawEv", 0x108, STB_WEAK),
                source("Moto.cpp"), mapping("$t", 0x110), function("_ZN7Vehicle4DrawEv", 0x110, STB_WEAK),
                function("dlmalloc", 0x118)]

    def functions(self):
        return [
            {"address": "0x100", "size": "8", "symbol_indices": "2", "origin": "game"},
            {"address": "0x110", "size": "8", "symbol_indices": "6", "origin": "game"},
            {"address": "0x118", "size": "8", "symbol_indices": "7", "origin": "dlmalloc"},
        ]

    def test_game_rows_summary_and_render(self):
        rows = attribute_game(SimpleNamespace(symbols=self.symtab()), self.functions())
        self.assertEqual([row.status for row in rows], ["agree", "conflict_comdat"])
        stats = summary(rows)
        self.assertEqual((stats["functions"], stats["resolved"], stats["unresolved"]), (2, 2, 0))
        self.assertEqual((stats["both_signals"], stats["agree"], stats["agreement"]), (2, 1, 0.5))
        lines = render(rows).splitlines()
        self.assertEqual(lines[0].split("\t"), list(COLUMNS))
        self.assertEqual(lines[2].split("\t")[:6], ["0x110", "8", "_ZN7Vehicle4DrawEv", "Moto.cpp", "4",
                                                    "conflict_comdat"])

    def test_run_writes_then_checks(self):
        elf = SimpleNamespace(symbols=self.symtab())
        with tempfile.TemporaryDirectory() as directory:
            functions = Path(directory) / "functions.tsv"
            keys = ("address", "size", "symbol_indices", "origin")
            functions.write_text("\t".join(keys) + "\n" + "".join(
                "\t".join(row[key] for key in keys) + "\n" for row in self.functions()), encoding="utf-8")
            output = Path(directory) / "tu.tsv"
            with self.assertRaisesRegex(ValueError, "stale"):
                run(elf, functions, output, check=True)
            run(elf, functions, output)
            self.assertEqual(len(run(elf, functions, output, check=True)), 2)
            output.write_text(output.read_text(encoding="utf-8") + "x\n", encoding="utf-8")
            with self.assertRaisesRegex(ValueError, "stale"):
                run(elf, functions, output, check=True)


class DataRangeTests(unittest.TestCase):
    def elf(self):
        sections = {TEXT: SimpleNamespace(name=".text", sh_flags=0x6, sh_addr=0x100, sh_size=0x100),
                    DATA: SimpleNamespace(name=".rodata", sh_flags=0x2, sh_addr=0x1000, sh_size=0x200)}
        symtab = [source("A.cpp"), mapping("$t", 0x100), mapping("$d", 0x1000, DATA),
                  Symbol("_ZL1k", 0x1010, 4, STT_OBJECT | (STB_LOCAL << 4), 0, DATA),
                  source("B.cpp"), mapping("$d", 0x1100, DATA),
                  source("C.cpp"), mapping("$d", 0x1180, DATA), source("D.cpp"), mapping("$d", 0x1180, DATA)]
        return SimpleNamespace(symbols=symtab, sections=sections)

    def test_runs_skip_code_and_mark_several_owners(self):
        ranges = data_ranges(self.elf())
        self.assertEqual([(r.section, r.start, r.end, r.tu, r.file_symbol_index, r.anchors) for r in ranges],
                         [(".rodata", 0x1000, 0x1100, "A.cpp", "0", 2), (".rodata", 0x1100, 0x1180, "B.cpp", "4", 1),
                          (".rodata", 0x1180, 0x1200, "", "", 1)])
        self.assertIn("several owners=C.cpp#6,D.cpp#8", ranges[2].evidence)

    def test_lookup_and_round_trip(self):
        ranges = data_ranges(self.elf())
        self.assertEqual(data_tu(ranges, ".rodata", 0x1020, 0xe0), (("A.cpp", "0"), ""))
        self.assertIn("crosses an anchor", data_tu(ranges, ".rodata", 0x10f0, 0x20)[1])
        self.assertIn("several owners", data_tu(ranges, ".rodata", 0x1190, 4)[1])
        self.assertIn("no anchor below", data_tu(ranges, ".bss", 0x1190, 4)[1])
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "tu-data.tsv"
            text = render_data(ranges)
            self.assertEqual(text.splitlines()[0].split("\t"), list(DATA_COLUMNS))
            path.write_text(text, encoding="utf-8")
            self.assertEqual(read_data_ranges(path), ranges)


if __name__ == "__main__":
    unittest.main()
