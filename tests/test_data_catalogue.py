"""The data catalogue: splitting, comparison with retail, status rules and the checks without retail."""

from pathlib import Path
import struct
import tempfile
import unittest
from types import SimpleNamespace
from unittest.mock import patch

from tools import data_catalogue as d, data_check
from tools.data_catalogue import DataItem, Piece, R_ARM_ABS32, R_ARM_RELATIVE, R_ARM_TARGET1
from tools.project import CONFIG

PROGBITS, NOBITS = 1, 8


class Image:
    def __init__(self, base, data, sh_type=PROGBITS):
        self.base, self.data = base, bytes(data)
        self.section = SimpleNamespace(sh_addr=base, sh_size=len(data), sh_type=sh_type)

    def section_for_address(self, address):
        return self.section if self.base <= address < self.base + len(self.data) else None

    def read_at(self, address, size):
        return self.data[address - self.base:address - self.base + size]


def words(*values):
    return struct.pack(f"<{len(values)}I", *values)


class CompareTests(unittest.TestCase):
    BASE = 0x1000

    def compare(self, retail, image, relocs=(), retail_relocs=None, nobits=False, size=None):
        piece = Piece("unit", ".data.x", self.BASE, size or len(retail), nobits)
        return d.compare_piece(Image(self.BASE, retail, NOBITS if nobits else PROGBITS),
                               Image(self.BASE, image), piece, list(relocs), retail_relocs or {})

    def test_bytes_and_relocations(self):
        relative = {self.BASE: (R_ARM_RELATIVE, "")}
        pure = {self.BASE: (R_ARM_ABS32, "__cxa_pure_virtual")}
        pointer = [(0, R_ARM_ABS32, "target", 0)]
        cases = [
            ("", words(1, 2), words(1, 2), [], {}),
            ("bytes differ", words(1, 2), words(1, 3), [], {}),
            # A resolved pointer needs a compiled pointer; the same integer is not one.
            ("no compiled relocation", words(0x2000), words(0x2000), [], relative),
            ("", words(0x2000), words(0x2000), pointer, relative),
            ("bytes differ", words(0x2000), words(0x2004), pointer, relative),
            ("no retail relocation", words(0x2000), words(0x2000), pointer, {}),
            # An import is compared by symbol and addend; its image word is the context's own.
            ("", words(0), words(0x27E400), [(0, R_ARM_ABS32, "__cxa_pure_virtual", 0)], pure),
            ("refers to abort", words(0), words(0), [(0, R_ARM_ABS32, "abort", 0)], pure),
            ("refers to", words(0), words(0), [(0, R_ARM_ABS32, "__cxa_pure_virtual", 4)], pure),
            ("unsupported", words(0), words(0), [(0, 99, "x", 0)], {}),
        ]
        for reason, retail, image, relocs, retail_relocs in cases:
            with self.subTest(reason=reason, relocs=relocs):
                found = self.compare(retail, image, relocs, retail_relocs)
                self.assertIn(reason, found) if reason else self.assertEqual(found, "")

    def test_storage_class_and_section_bounds(self):
        self.assertEqual(self.compare(bytes(8), bytes(8), nobits=True), "")
        self.assertIn("outside", self.compare(bytes(4), bytes(8), size=8))
        piece = Piece("unit", ".bss", self.BASE, 8, True)
        self.assertIn("storage class", d.compare_piece(Image(self.BASE, bytes(8)), None, piece, [], {}))

    def test_digest_covers_bytes_and_pointer_targets(self):
        piece, image = Piece("unit", ".data.x", self.BASE, 4, False), Image(self.BASE, words(5))
        base = d.piece_digest(image, piece, [(0, R_ARM_ABS32, "a", 0)])
        self.assertNotEqual(base, d.piece_digest(image, piece, [(0, R_ARM_ABS32, "b", 0)]))
        self.assertNotEqual(base, d.piece_digest(image, piece, []))
        self.assertNotEqual(base, d.piece_digest(Image(self.BASE, words(6)), piece, [(0, R_ARM_ABS32, "a", 0)]))

    def test_digest_does_not_depend_on_the_checkout_path(self):
        piece, image = Piece("unit", ".init_array", self.BASE, 4, False), Image(self.BASE, words(5))
        found = {d.piece_digest(image, piece, [(0, R_ARM_TARGET1, "_GLOBAL__I_" + path, 0)])
                 for path in ("C__work_src_A.cpp", "_home_runner_src_A.cpp")}
        self.assertEqual(len(found), 1)


class UnitFileTests(unittest.TestCase):
    def test_a_unit_finds_its_own_map_among_longer_names(self):
        with tempfile.TemporaryDirectory() as folder:
            base = Path(folder, "base")
            for unit in ("tu-car", "tu-car-bar"):
                (base / f"{unit}.got-generic").mkdir(parents=True)
                for path in (base / f"{unit}.elf", base / f"{unit}.o", base / f"{unit}.got-generic/context.map"):
                    path.touch()
            for unit in ("tu-car", "tu-car-bar"):
                self.assertEqual(d.unit_files(folder, unit)[2], base / f"{unit}.got-generic/context.map")


class RowTests(unittest.TestCase):
    def test_kinds(self):
        for name, kind in {"_ZTV9AIManager": "vtable", "_ZTI6IEvent": "typeinfo", "_ZTS6IEvent": "typeinfo_name",
                           "_ZTT5Moto": "vtt", "_ZGVZ1fvE1x": "guard", "s_table": "object"}.items():
            self.assertEqual(d.name_kind(name), kind)
        self.assertEqual([d.anonymous_kind(x) for x in (b"pressed\0", b"\1\2\0\0", b"\0\0")],
                         ["string", "literal", "literal"])

    def test_unnamed_ranges_split_into_strings_and_literals(self):
        data = b"car_exit\0\0\0\0" + b"open\0\0\0\0" + words(1, 2)
        self.assertEqual(d.split_anonymous(data), [(0, 12, "string"), (12, 20, "string"), (20, 28, "literal")])
        self.assertEqual(d.split_anonymous(words(0x3F800000)), [(0, 4, "literal")])

    def test_a_wide_string_is_one_row(self):
        wide = lambda text: b"".join(words(ord(c)) for c in text + "\0")
        self.assertEqual(d.split_anonymous(wide("bool") + wide("%d") + b"next\0\0\0\0"),
                         [(0, 20, "string"), (20, 32, "string"), (32, 40, "string")])
        # One-character strings without a double terminator stay separate rows.
        self.assertEqual(d.split_anonymous(b"a\0\0\0b\0\0\0next\0\0\0\0"),
                         [(0, 4, "string"), (4, 8, "string"), (8, 16, "string")])

    LAYOUT = SimpleNamespace(area={"A.cpp": "core", "B.cpp": "ui"})

    def apply(self, rows, pieces, imports=None, sources=None):
        sources = sources or {"a": "A.cpp", "b": "B.cpp"}
        d.apply_verification(rows, pieces, imports or {}, sources, self.LAYOUT)
        return [(row.status, row.link) for row in rows]

    @staticmethod
    def item(address, size=8, owner="A.cpp", symbol="s_table", zero_tail=0):
        return DataItem(address, size, ".rodata", d.name_kind(symbol), owner, symbol, origin="game", zero_tail=zero_tail)

    def test_a_row_needs_full_coverage_by_verified_pieces(self):
        rows = [self.item(0x100), self.item(0x108), self.item(0x110)]
        found = self.apply(rows, [Piece("a", ".x", 0x100, 4, False), Piece("a", ".y", 0x104, 8, False),
                                  Piece("a", ".z", 0x110, 8, False, "bytes differ")])
        self.assertEqual(found, [("matched", "linked"), ("pending", "unlinked"), ("pending", "unlinked")])

    def test_only_zero_padding_to_the_next_word_can_stay_uncovered(self):
        self.assertEqual(self.apply([self.item(0x100, zero_tail=3)], [Piece("a", ".x", 0x100, 5, False)])[0][0], "matched")
        self.assertEqual(self.apply([self.item(0x100, zero_tail=2)], [Piece("a", ".x", 0x100, 5, False)])[0][0], "pending")
        self.assertEqual(self.apply([self.item(0x100, zero_tail=4)], [Piece("a", ".x", 0x100, 4, False)])[0][0], "pending")

    def test_link_follows_the_owner_and_for_vague_objects_the_emitters(self):
        pieces = [Piece("b", ".x", 0x100, 8, False)]
        self.assertEqual(self.apply([self.item(0x100)], pieces, {"a": [(0x104, "s_table")]}), [("matched", "unlinked")])
        self.assertEqual(self.apply([self.item(0x100)], pieces, {"b": [(0x104, "s_table")]}), [("matched", "linked")])
        self.assertEqual(self.apply([self.item(0x100, symbol="_ZTV1A")], pieces, {"a": [(0x100, "_ZTV1A")]}),
                         [("matched", "linked")])

    def test_unnamed_bytes_belong_to_the_only_file_that_emits_them(self):
        row = self.item(0x100, symbol="-")
        self.apply([row], [Piece("b", ".rodata.str1.4", 0x100, 8, False)])
        self.assertEqual((row.owner, row.area), ("B.cpp", "ui"))


class CheckTests(unittest.TestCase):
    ROW = dict(zip(d.HEADER, ("0x100", "8", ".rodata", "object", "8", "A.cpp", "game", "core", "-", "matched",
                              "linked", "a", "s_table", "-")))

    def rows(self, **first):
        rows, base = [], 0x100
        for section in d.DATA_SECTIONS:
            kind, size = {".init_array": ("init_array", "4"), ".bss": ("bss", "8")}.get(section, ("object", "8"))
            rows.append({**self.ROW, "address": hex(base), "section": section, "kind": kind, "size": size})
            base += 0x100
        rows[0].update(first)
        return rows

    def test_committed_tables(self):
        self.assertGreater(len(data_check.check_tables()), 10000)

    def test_inconsistent_rows_are_reported(self):
        self.assertEqual(data_check.row_errors(self.rows(), {"a": {}}), [])
        gap = [self.ROW, {**self.ROW, "address": "0x10c"}, *self.rows()[1:]]
        self.assertIn("gap or overlap", data_check.row_errors(gap, {"a": {}})[0])
        for message, change in {"exclusion": {"origin": "glitch"}, "linked but not": {"status": "pending", "evidence": "-"},
                                "evidence disagrees": {"evidence": "-"}, "unknown evidence": {"evidence": "z"},
                                "unknown status": {"status": "done"}, "exactly the bss": {"kind": "bss"},
                                "without a source": {"source_file": "-"}}.items():
            with self.subTest(message):
                self.assertIn(message, " ".join(data_check.row_errors(self.rows(**change), {"a": {}})))
        self.assertIn("every data section", data_check.row_errors(self.rows()[1:], {"a": {}})[0])

    def test_status_and_link_follow_from_the_built_pieces(self):
        def errors(row, pieces, imports=()):
            return " ".join(data_check.derived_errors([{**self.ROW, **row}], {"a": (pieces, imports)}, {"a": "A.cpp"}))
        whole = [Piece("a", ".x", 0x100, 8, False)]
        self.assertEqual(errors({}, whole), "")
        self.assertIn("status matched", errors({}, [Piece("a", ".x", 0x100, 4, False)]))
        self.assertIn("status pending", errors({"status": "pending", "link": "unlinked", "evidence": "-"}, whole))
        self.assertIn("evidence differs", errors({"evidence": "b"}, whole))
        self.assertIn("link linked", errors({}, whole, [(0x104, "s_table")]))

    def test_a_changed_piece_fails_the_recorded_digest(self):
        unit = next(iter(CONFIG["units"]))
        one = [Piece(unit, ".x", 0x100, 8, False, "", "00")]
        other = [Piece(unit, ".x", 0x100, 8, False, "", "01")]
        self.assertNotEqual(d.unit_row(unit, "A.cpp", one, []), d.unit_row(unit, "A.cpp", other, []))
        self.assertNotEqual(d.unit_row(unit, "A.cpp", one, []), d.unit_row(unit, "A.cpp", one, [(1, "x")]))
        with patch.object(data_check, "check_tables", return_value=[]), \
             patch.object(data_check, "unit_sources", return_value={unit: "A.cpp"}), \
             patch.object(data_check, "collect_units", return_value={unit: (other, [])}), \
             patch.object(data_check, "read_table", return_value=[
                 dict(zip(d.UNIT_HEADER, map(str, d.unit_row(unit, "A.cpp", one, []))))]):
            with self.assertRaisesRegex(ValueError, "recorded digest"):
                data_check.check_build()


if __name__ == "__main__":
    unittest.main()
