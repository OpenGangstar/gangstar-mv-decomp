import csv
import tempfile
import unittest
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch

from tools.disasm import generate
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
                self.assertEqual(generate(elf, root / "asm"), 2)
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
                with self.assertRaisesRegex(ValueError, "zero or positive"):
                    generate(elf, root / "asm", -1)


if __name__ == "__main__":
    unittest.main()
