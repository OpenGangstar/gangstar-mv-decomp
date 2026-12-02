import hashlib
import unittest

from tools.driving_hud_show_map import INPUT, validate_map


MAP = ("Linker script and memory map\n"
       ".driving_show 0x002b4f34 0x298\n"
       f" driving-hud-show.o({INPUT})\n"
       f" {INPUT} 0x002b4f34 0x298 driving-hud-show.o\n"
       "                0x002b4f34 CDrivingHud::show()\n"
       ".dynamic 0x00673aa0 0xe8\n").encode()


class DrivingHudShowMapTests(unittest.TestCase):
    def test_original_ownership_and_zero_credit(self):
        evidence = validate_map(MAP)
        self.assertEqual(evidence.map_sha256, hashlib.sha256(MAP).hexdigest())
        self.assertEqual(evidence.sections[0].input_size, 664)
        self.assertEqual(evidence.sections[0].input_object, "driving-hud-show.o")
        self.assertEqual((evidence.credit.code_bytes, evidence.credit.data_bytes,
                          evidence.credit.complete_units), (0, 0, 0))

    def test_continued_output_and_input_rows(self):
        continued = MAP.replace(b".driving_show 0x002b4f34 0x298",
                                b".driving_show\n                0x002b4f34 0x298")
        continued = continued.replace((" " + INPUT + " 0x002b4f34").encode(),
                                      (" " + INPUT + "\n                0x002b4f34").encode())
        self.assertEqual(validate_map(continued).sections[0].input_size, 664)

    def test_unknown_contributors_addresses_extents_and_labels_reject(self):
        mutations = [
            MAP.replace(b"0x298", b"0x29a", 1),
            MAP.replace(b"0x002b4f34", b"0x002b4f38", 1),
            MAP.replace(b"driving-hud-show.o", b"other.o"),
            MAP.replace(b"CDrivingHud::show()", b"Other::GetInstance()"),
            MAP.replace(b".dynamic", b" *fill* 0x002b51cc 0x2\n.dynamic"),
            MAP + (" " + INPUT + " 0x002b4f34 0x298 driving-hud-show.o\n").encode(),
            MAP.replace(b"Linker script and memory map", b""),
            MAP + MAP,
            MAP + b"\0",
        ]
        for candidate in mutations:
            with self.subTest(candidate=candidate):
                with self.assertRaises(ValueError):
                    validate_map(candidate)

    def test_only_original_byte_input(self):
        for candidate in (MAP.decode(), bytearray(MAP), b"\xff"):
            with self.assertRaises(ValueError):
                validate_map(candidate)
