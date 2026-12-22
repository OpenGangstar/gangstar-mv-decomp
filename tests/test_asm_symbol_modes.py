"""asm_symbol must set the instruction state of every slice explicitly (no toolchain needed)."""

import unittest

from tools import build
from tools.elf import ElfFile, Section, Symbol

ARM_THUNK = bytes.fromhex("08c09fe50cc08fe0040040e21cff2fe109000000")
THUMB_BODY = bytes.fromhex("0020704700000000")


def image():
    data = ARM_THUNK + bytes(4) + THUMB_BODY
    sections = [Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0),
                Section(1, ".text", 1, 6, 0x1000, 0, len(data), 0, 0, 4, 0)]
    symbols = [Symbol("", 0, 0, 0, 0, 0),
               Symbol("_ZThn4_NK6Player9getWeaponEv", 0x1000, 20, 0x12, 0, 1),
               Symbol("_ZNK6Player9getWeaponEv", 0x1019, 4, 0x12, 0, 1),
               Symbol("$d", 0x1010, 0, 0, 0, 1)]
    return ElfFile("retail.so", data, 3, 40, 0, 0x05000002, sections, symbols)


class AsmSymbolModeTests(unittest.TestCase):
    def test_arm_function_after_thumb_function_resets_to_arm(self):
        elf = image()
        thumb, arm = elf.symbols[2], elf.symbols[1]
        source = build.asm_symbol(elf, thumb) + build.asm_symbol(elf, arm)
        lines = source.splitlines()
        label = lines.index("_ZThn4_NK6Player9getWeaponEv:")
        modes = [line for line in lines[:label] if line in (".arm", ".thumb")]
        self.assertEqual(modes[-1], ".arm")
        self.assertNotIn(".thumb_func", lines[lines.index(".global _ZThn4_NK6Player9getWeaponEv"):label])

    def test_thumb_function_keeps_thumb_func_and_data_has_no_mode(self):
        elf = image()
        text = build.asm_symbol(elf, elf.symbols[2])
        self.assertIn(".thumb\n.thumb_func\n_ZNK6Player9getWeaponEv:", text)
        self.assertNotIn(".arm", text)


if __name__ == "__main__":
    unittest.main()
