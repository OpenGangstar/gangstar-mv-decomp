import csv
import tempfile
import unittest
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch

from tools.catalogue import inventory
from tools.elf import STT_FILE, STT_FUNC, Symbol


class CatalogueTests(unittest.TestCase):
    def test_aliases_keep_conflicting_local_file_evidence(self):
        def symbol(name, value, size, kind, binding, section):
            return Symbol(name, value, size, binding << 4 | kind, 0, section)
        text = SimpleNamespace(index=1, name=".text", sh_addr=0x100, sh_size=8,
                               sh_offset=0, is_exec=True, is_alloc=True, is_nobits=False,
                               sh_type=1)
        comments = SimpleNamespace(index=2, name=".comment", sh_addr=0, sh_size=4,
                                   sh_offset=0, is_exec=False, is_alloc=False,
                                   is_nobits=False, sh_type=1)
        sections = [SimpleNamespace(sh_type=0), text, comments]
        elf = SimpleNamespace(
            data=b"GCC\0", sections=sections,
            symbols=[
                symbol("first.cpp", 0, 0, STT_FILE, 0, 0xfff1),
                symbol("local_first", 0x101, 4, STT_FUNC, 0, 1),
                symbol("second.cpp", 0, 0, STT_FILE, 0, 0xfff1),
                symbol("local_second", 0x101, 4, STT_FUNC, 0, 1),
                symbol("global_alias", 0x101, 4, STT_FUNC, 1, 1),
            ],
            section=lambda name: {".text": text, ".comment": comments}[name],
            needed_libraries=lambda: [],
        )
        # ELF's null section is never allocated.
        sections[0].is_alloc = False
        with tempfile.TemporaryDirectory() as directory:
            out = Path(directory)
            with patch("tools.catalogue.CONFIG", {"stored_data_sections": []}):
                summary = inventory(elf, out)
            with (out / "functions.tsv").open(newline="") as source:
                functions = list(csv.DictReader(source, delimiter="\t"))
            with (out / "symbols.tsv").open(newline="") as source:
                symbols = list(csv.DictReader(source, delimiter="\t"))
        self.assertEqual(summary["function_extents"], {"thumb": 1})
        self.assertEqual(functions[0]["symbol_indices"], "1,3,4")
        self.assertEqual(functions[0]["local_file_markers"], "0,2")
        self.assertEqual(symbols[-1]["preceding_local_file"], "")

    def test_game_inventory_excludes_library_aliases_and_merges_overlaps(self):
        from tools.attribution import Attribution
        from tools.catalogue import game_inventory
        text = SimpleNamespace(name=".text", is_exec=True, sh_addr=0x100, sh_size=32)
        symbols = [
            Symbol("game", 0x101, 8, STT_FUNC, 0, 1),
            Symbol("overlap", 0x105, 8, STT_FUNC, 0, 1),
            Symbol("library", 0x111, 4, STT_FUNC, 0, 1),
            Symbol("ambiguous", 0x111, 4, STT_FUNC, 0, 1),
        ]
        elf = SimpleNamespace(symbols=symbols, sections=[None, text])
        labels = {0: Attribution("vehicles"), 1: Attribution("vehicles"),
                  2: Attribution("libraries", component="glitch"), 3: Attribution("vehicles")}
        with patch("tools.catalogue.CONFIG", {"stored_data_sections": []}):
            result = game_inventory(elf, labels)
        self.assertEqual(result["total_code"], 12)
        self.assertEqual(result["total_functions"], 2)
        self.assertEqual(result["excluded_function_extents"], 1)


if __name__ == "__main__":
    unittest.main()
