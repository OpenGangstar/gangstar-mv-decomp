"""got-tools-v3.5.1: local_rodata alignment, and the merged string-literal diagnostic."""

import unittest
from unittest.mock import patch

from tools import got_generic as g
from tools.elf import ElfFile, Section, Symbol


def sec(index, name, sh_type=1, flags=2, size=0, offset=0, align=4):
    return Section(index, name, sh_type, flags, 0, offset, size, 0, 0, align, 0)


class MergedStringReportTests(unittest.TestCase):
    def pool(self, flags=0x32):
        sections = [sec(0, "", 0, 0), sec(1, ".rodata.str1.4", flags=flags, size=16)]
        return ElfFile("unit.o", b"sfx_\0\0\0\0vfx_\0\0\0\0", 1, 40, 0, 0x05000000, sections,
                       [Symbol("", 0, 0, 0, 0, 0)])

    def test_split_pool_is_reported_per_string(self):
        lines = g.merged_string_report(self.pool(), {1: {0: 0x5c53b4, 8: 0x5c5444}})
        self.assertIn("not contiguous", lines[0])
        self.assertEqual(lines[1:], ["  +0x0 b'sfx_': retail 0x5c53b4", "  +0x8 b'vfx_': retail 0x5c5444"])

    def test_contiguous_or_non_string_pool_is_silent(self):
        self.assertEqual(g.merged_string_report(self.pool(), {1: {0: 0x5c543c, 8: 0x5c5444}}), [])
        self.assertEqual(g.merged_string_report(self.pool(flags=0x2), {1: {0: 0x5c53b4, 8: 0x5c5444}}), [])


class RodataAlignmentTests(unittest.TestCase):
    """local_rodata now needs retail address % compiled sh_addralign == 0, as local_data does."""

    def analyze(self, address):
        name = ".rodata._ZL10kSfxPrefix"
        sections = [sec(0, "", 0, 0), sec(1, ".text._Z1fv", flags=6, size=4), sec(2, name, size=8, offset=4)]
        symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol("_Z1fv", 1, 4, 0x12, 0, 1),
                   Symbol("_ZL10kSfxPrefix", 0, 5, 0x01, 0, 2)]
        compiled = ElfFile("unit.o", bytes(12), 1, 40, 0, 0x05000000, sections, symbols)
        spec = {"source": "src/x.cpp", "flags": ["-fPIC"], "verification_mode": g.MODE,
                "symbols": {"_Z1fv": {"kind": "code", "address": "0x2c0001"}},
                "local_rodata": {name: {"address": address, "size": 8, "sha256": "0" * 64}}}
        with patch.object(g, "relocations", lambda elf: iter(())), \
                patch.object(g, "check_source", lambda *a: None):
            return g.analyze_object(compiled, spec)

    def test_alignment(self):
        self.analyze("0x5c53b4")
        with self.assertRaisesRegex(ValueError, "alignment"):
            self.analyze("0x5c53b6")


if __name__ == "__main__":
    unittest.main()
