import hashlib
import unittest

from tools.camera_manager_update_map import INPUT, validate_map


MAP = ("Linker script and memory map\n"
       ".manager_update 0x003512e4 0x268\n"
       f" camera-manager-update.o({INPUT})\n"
       f" {INPUT} 0x003512e4 0x268 camera-manager-update.o\n"
       "                0x003512e4 CameraManager::update(int)\n"
       ".dynamic 0x00673aa0 0xe8\n").encode()


class CameraManagerUpdateMapTests(unittest.TestCase):
    def test_original_ownership_and_zero_credit(self):
        evidence = validate_map(MAP)
        self.assertEqual(evidence.map_sha256, hashlib.sha256(MAP).hexdigest())
        self.assertEqual(evidence.sections[0].input_size, 616)
        self.assertEqual(evidence.sections[0].input_object, "camera-manager-update.o")
        self.assertEqual((evidence.credit.code_bytes, evidence.credit.data_bytes,
                          evidence.credit.complete_units), (0, 0, 0))

    def test_continued_output_and_input_rows(self):
        continued = MAP.replace(b".manager_update 0x003512e4 0x268",
                                b".manager_update\n                0x003512e4 0x268")
        continued = continued.replace((" " + INPUT + " 0x003512e4").encode(),
                                      (" " + INPUT + "\n                0x003512e4").encode())
        self.assertEqual(validate_map(continued).sections[0].input_size, 616)

    def test_unknown_contributors_addresses_extents_and_labels_reject(self):
        mutations = [
            MAP.replace(b"0x268", b"0x26a", 1),
            MAP.replace(b"0x003512e4", b"0x003512e8", 1),
            MAP.replace(b"camera-manager-update.o", b"other.o"),
            MAP.replace(b"CameraManager::update(int)", b"Other::GetInstance()"),
            MAP.replace(b".dynamic", b" *fill* 0x002b51cc 0x2\n.dynamic"),
            MAP + (" " + INPUT + " 0x003512e4 0x268 camera-manager-update.o\n").encode(),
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
