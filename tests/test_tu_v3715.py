"""got-tools-v3.7.15: occurrences of a string inside another TU's data tables, named and `C.N` parts of
a shared `.rodata`, and units whose only selection is their static initializer."""

import unittest
from unittest.mock import patch

from tools import got_generic as g
from tools import tu_rules as r
from tests.test_tu_v3713 import NoRelocations, pack, symbol
from tests.test_tu_v376 import CAR, Rodata, merged


class ForeignStringTableTests(NoRelocations):
    """Volumes::UpdateLocalization: "on" is the tail of "UseColIcon", and FreeType's
    ft_standard_glyph_names, one unmerged object of many strings, holds "colon"."""
    TABLE = b"ab\0zes\0\0"        # 0x1010; "es" 4-aligned at 0x1014, its string unaligned at 0x1013

    def tables(self, data=TABLE, name="names", size=None, kind=1, bind=0, tu=CAR, files=("other.c",), at=0x1010,
               section=".rodata", table=".symtab"):
        image = Rodata(0x1000, pack(b"perfFarHighRes") + data)
        row = symbol(name, at, len(data) if size is None else size, kind, bind)
        row.table = table
        image.symbols = [*(symbol(file, 0, 0, 4) for file in files), row]
        image.sections = [None, image.rodata]
        image.rodata.name = section
        return image, {"verification_mode": r.TU_MODE, "tu": tu}

    def found(self, **change):
        return g.foreign_string_tables(*self.tables(**change))

    def test_another_tus_table(self):
        self.assertEqual(self.found(), [(0x1010, 0x1018)])

    def test_objects_that_stay_possible_places(self):
        cases = {
            "the unit's own": {"tu": {"name": "other.c", "file_symbol_index": 0}},
            "a unit without tu": {"tu": None},
            "no file group": {"files": ()},
            "a global, which has no file group": {"bind": 1},
            "without a size": {"size": 0},
            "not an object": {"kind": 0},
            "without a name": {"name": ""},
            "another section": {"section": ".data"},
            "a dynamic symbol": {"table": ".dynsym"},
            "one string": {"data": b"zzes\0\0\0\0"},
            "one string after padding": {"data": b"\0\0\0\0zzes"},
        }
        for label, change in cases.items():
            with self.subTest(label):
                self.assertEqual(self.found(**change), [])

    def test_the_last_file_symbol_owns(self):
        own = {"name": "other.c", "file_symbol_index": 1}
        self.assertEqual(self.found(tu=own, files=("x.c", "other.c")), [])
        self.assertEqual(len(self.found(tu=own, files=("other.c", "x.c"))), 1)
        self.assertEqual(len(self.found(tu=own, files=("x.c", "y.c", "other.c"))), 1)

    def check(self, start=0x100c, **change):
        image, spec = self.tables(**change)
        text = image.read_at(start, 4)
        spec["local_rodata"] = merged(start, text, suffix=True, suffix_alignment=4)
        with patch.object(g, "own_rodata_ranges", return_value=[]):
            g.check_merged_foreign_retail(image, spec)

    def refuse(self, message, **change):
        with self.assertRaisesRegex(ValueError, message):
            self.check(**change)

    def test_an_occurrence_in_the_table_is_no_candidate(self):
        self.check()
        self.refuse("starts unaligned at 0x1013", bind=1)
        # A competitor that ld would sort first, were it a mergeable string.
        better = b"ab\0\0AAAAes\0\0"
        self.check(data=better)
        self.refuse("into another string", data=better, bind=1)

    def test_only_an_occurrence_wholly_inside(self):
        self.refuse("starts unaligned at 0x1013", size=6)   # its NUL is outside
        self.check(data=b"\0\0zzes\0x", at=0x1014, size=4)   # it is the table's first string
        self.refuse("starts unaligned at 0x1016", data=b"ab\0c\0\0zzes\0\0", size=5)   # it follows the table

    def test_a_container_in_the_table_is_still_refused(self):
        self.refuse("is not the 4-aligned tail", start=0x1014)


if __name__ == "__main__":
    unittest.main()
