import hashlib
import unittest

from tools.camera_init_map import INPUT, validate_map


MAP = ("Linker script and memory map\n"
       ".camera_init 0x00350074 0x60\n"
       f" camera-init.o({INPUT})\n"
       f" {INPUT} 0x00350074 0x60 camera-init.o\n"
       "                0x00350074 Camera::init(LevelObject*, int)\n"
       ".dynamic 0x00673aa0 0xe8\n").encode()


class CameraInitMapTests(unittest.TestCase):
    def test_original_ownership_and_zero_credit(self):
        evidence = validate_map(MAP)
        self.assertEqual(evidence.map_sha256, hashlib.sha256(MAP).hexdigest())
        self.assertEqual(evidence.sections[0].input_size, 96)
        self.assertEqual(evidence.sections[0].input_object, "camera-init.o")
        self.assertEqual((evidence.credit.code_bytes, evidence.credit.data_bytes,
                          evidence.credit.complete_units), (0, 0, 0))

    def test_continued_output_and_input_rows(self):
        continued = MAP.replace(b".camera_init 0x00350074 0x60",
                                b".camera_init\n                0x00350074 0x60")
        continued = continued.replace((" " + INPUT + " 0x00350074").encode(),
                                      (" " + INPUT + "\n                0x00350074").encode())
        self.assertEqual(validate_map(continued).sections[0].input_size, 96)

    def test_unknown_contributors_addresses_extents_and_labels_reject(self):
        mutations = [
            MAP.replace(b"0x60", b"0x62", 1),
            MAP.replace(b"0x00350074", b"0x00350078", 1),
            MAP.replace(b"camera-init.o", b"other.o"),
            MAP.replace(b"Camera::init(LevelObject*, int)", b"Other::GetInstance()"),
            MAP.replace(b".dynamic", b" *fill* 0x002b51cc 0x2\n.dynamic"),
            MAP + (" " + INPUT + " 0x00350074 0x60 camera-init.o\n").encode(),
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
