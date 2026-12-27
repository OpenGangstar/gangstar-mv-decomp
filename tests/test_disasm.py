import csv
import tempfile
import unittest
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch

from tools.disasm import generate, listing_extent, matched_extents
from tools.attribution import Attribution
from tools.elf import STT_FILE, STT_FUNC, Symbol


class DisassemblyTests(unittest.TestCase):
    def test_duplicate_names_thumb_spans_and_zero_instructions(self):
        symbols = [
            Symbol("sample.cpp", 0, 0, STT_FILE, 0, 0xfff1),
            Symbol("__tcf_0", 0x101, 4, STT_FUNC, 0, 1),
            Symbol("__tcf_0", 0x105, 4, STT_FUNC, 0, 1),
        ]
        section = SimpleNamespace(is_exec=True, is_nobits=False,
                                  sh_addr=0x100, sh_size=8, sh_offset=0, name=".text")
        elf = SimpleNamespace(data=bytes(8), symbols=symbols, sections=[None, section])
        listing = (" 100:\t2000      \tmovs r0, #0\n"
                   " 102:\t4770      \tbx lr\n"
                   " 104:\t0000      \tmovs r0, r0\n"
                   " 106:\t4770      \tbx lr\n")
        def run_tool(name, *args, **kwargs):
            if name == "objdump":
                self.assertIn("-z", args)
                return SimpleNamespace(stdout=listing)
            self.assertEqual(name, "c++filt")
            return SimpleNamespace(stdout=kwargs["input"])
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            with patch("tools.disasm.BUILD", root / "build"), patch("tools.disasm.tool", run_tool):
                self.assertEqual(generate(elf, root / "asm", include_vendored=True), 2)
                with (root / "asm/functions.tsv").open(newline="") as source:
                    rows = list(csv.DictReader(source, delimiter="\t"))
                self.assertNotEqual(rows[0]["path"], rows[1]["path"])
                first = (root / "asm" / rows[0]["path"]).read_text()
                second = (root / "asm" / rows[1]["path"]).read_text()
                self.assertIn(" 100:", first)
                self.assertNotIn(" 104:", first)
                self.assertIn(" 104:", second)
                self.assertIn("Instruction mode: Thumb", first)
                self.assertIn("sample.cpp", first)
                matched = matched_extents(["address\tsize\tisa\tstatus\n", "0x100\t4\tthumb\tmatched\n",
                                           "0x104\t4\tthumb\tpending\n"])
                self.assertEqual([listing_extent(row) in matched for row in rows], [True, False])
                self.assertEqual(generate(elf, root / "queue", include_vendored=True, matched=matched), 2)
                self.assertEqual((root / "queue/functions.tsv").read_bytes(),
                                 (root / "asm/functions.tsv").read_bytes())
                self.assertEqual([path.name for path in (root / "queue").rglob("*.s")],
                                 [Path(rows[1]["path"]).name])
                with self.assertRaisesRegex(ValueError, "zero or positive"):
                    generate(elf, root / "asm", -1)

    def test_unassigned_listing_migrates_and_preserves_user_edits(self):
        symbol = Symbol("_ZN7Vehicle6UpdateEv", 0x101, 4, STT_FUNC, 0, 1)
        section = SimpleNamespace(is_exec=True, is_nobits=False,
                                  sh_addr=0x100, sh_size=4, sh_offset=0, name=".text")
        elf = SimpleNamespace(data=bytes(4), symbols=[symbol], sections=[None, section])
        def run_tool(name, *args, **kwargs):
            return SimpleNamespace(stdout=(" 100:\t2000      \tmovs r0, #0\n"
                                           " 102:\t4770      \tbx lr\n")
                                   if name == "objdump" else kwargs["input"])
        for edited in (False, True):
            with self.subTest(edited=edited), tempfile.TemporaryDirectory() as directory:
                root = Path(directory)
                out = root / "asm"
                with patch("tools.disasm.BUILD", root / "build"), patch("tools.disasm.tool", run_tool):
                    with patch("tools.disasm.attribute_symbols", return_value={0: Attribution()}):
                        generate(elf, out, include_vendored=True)
                    old, = (out / "unassigned").glob("*.s")
                    if edited:
                        old.write_text(old.read_text() + "// analyst note\n")
                    generate(elf, out)
                    self.assertEqual(old.exists(), edited)
                    new, = (out / "vehicles").glob("*.s")
                    self.assertIn("Gameplay area: vehicles", new.read_text())

    def test_default_filters_library_and_unknown_functions(self):
        symbols = [Symbol("png_access_version_number", 0x101, 4, STT_FUNC, 0, 1),
                   Symbol("_ZN7Vehicle6UpdateEv", 0x105, 4, STT_FUNC, 0, 1)]
        section = SimpleNamespace(is_exec=True, is_nobits=False, sh_addr=0x100,
                                  sh_size=8, sh_offset=0, name=".text")
        elf = SimpleNamespace(data=bytes(8), symbols=symbols, sections=[None, section])
        def tool(name, *args, **kwargs):
            return SimpleNamespace(stdout=" 100:\t2000      \tmovs r0, #0\n 104:\t2000      \tmovs r0, #0\n"
                                   if name == "objdump" else kwargs["input"])
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            with patch("tools.disasm.BUILD", root / "build"), patch("tools.disasm.tool", tool):
                self.assertEqual(generate(elf, root / "asm"), 1)
                self.assertEqual(generate(elf, root / "all", include_vendored=True), 2)


if __name__ == "__main__":
    unittest.main()
