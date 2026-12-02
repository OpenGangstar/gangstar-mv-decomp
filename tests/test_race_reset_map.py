import hashlib
import unittest

from tools.race_reset_map import INPUT, validate_map


MAP = ("Linker script and memory map\n"
       ".race_reset 0x002e715c 0x114\n"
       f" race-reset.o({INPUT})\n"
       f" {INPUT} 0x002e715c 0x114 race-reset.o\n"
       "                0x002e715c Race::reset()\n"
       ".dynamic 0x00673aa0 0xe8\n").encode()


class RaceResetMapTests(unittest.TestCase):
    def test_original_ownership_and_zero_credit(self):
        evidence = validate_map(MAP)
        self.assertEqual(evidence.map_sha256, hashlib.sha256(MAP).hexdigest())
        self.assertEqual(evidence.sections[0].input_size, 276)
        self.assertEqual(evidence.sections[0].input_object, "race-reset.o")
        self.assertEqual((evidence.credit.code_bytes, evidence.credit.data_bytes,
                          evidence.credit.complete_units), (0, 0, 0))

    def test_continued_output_and_input_rows(self):
        continued = MAP.replace(b".race_reset 0x002e715c 0x114",
                                b".race_reset\n                0x002e715c 0x114")
        continued = continued.replace((" " + INPUT + " 0x002e715c").encode(),
                                      (" " + INPUT + "\n                0x002e715c").encode())
        self.assertEqual(validate_map(continued).sections[0].input_size, 276)

    def test_unknown_contributors_addresses_extents_and_labels_reject(self):
        mutations = [
            MAP.replace(b"0x114", b"0x116", 1),
            MAP.replace(b"0x002e715c", b"0x002e7160", 1),
            MAP.replace(b"race-reset.o", b"other.o"),
            MAP.replace(b"Race::reset()", b"Other::GetInstance()"),
            MAP.replace(b".dynamic", b" *fill* 0x002b51cc 0x2\n.dynamic"),
            MAP + (" " + INPUT + " 0x002e715c 0x114 race-reset.o\n").encode(),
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
