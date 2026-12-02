import unittest
from dataclasses import dataclass

from tools.instruction_shape import score, shape


@dataclass
class Instruction:
    address: int
    size: int = 2
    mnemonic: str = "movs"
    op_str: str = "r0, #1"


class Decoder:
    def disasm(self, data, address):
        for offset, operand in enumerate(data[::2]):
            yield Instruction(address + 2 * offset, op_str=f"r0, #{operand}")


class InstructionShapeTests(unittest.TestCase):
    def test_shape_ignores_immediates_and_data_but_tracks_local_edges(self):
        code = bytes(16) + b"data"
        regions = [(0, "thumb"), (16, "data"), (20, None)]

        def tokens(data, base, target_offset):
            return shape(Decoder(), data, base, "thumb", regions,
                         lambda insn: base + target_offset if insn.address == base else None)

        original = tokens(code, 0x100, 4)
        self.assertEqual(original, tokens(b"\x01" * 16 + b"pool", 0x200, 4))
        self.assertNotEqual(original, tokens(code, 0x100, 6))
        self.assertIsNone(tokens(code, 0x100, 16))
        self.assertEqual(score(original, original, 0.85), ("shape", 1.0))

    def test_similarity_is_symmetric_and_respects_threshold(self):
        first, second = list("abcdefgh"), list("abcdxefgh")
        result = score(first, second, 0.85)
        self.assertEqual(result[0], "similar")
        self.assertEqual(result, score(second, first, 0.85))
        self.assertEqual(score(first, second, 0.99), (None, None))
