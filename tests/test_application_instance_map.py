import hashlib
import unittest

from tools.application_instance_map import INPUT, validate_map


MAP = ("Linker script and memory map\n"
       ".application_instance 0x00282408 0x14\n"
       f" application-instance.o({INPUT})\n"
       f" {INPUT} 0x00282408 0x14 application-instance.o\n"
       "                0x00282408 Application::GetInstance()\n"
       ".dynamic 0x00673aa0 0xe8\n").encode()


class ApplicationInstanceMapTests(unittest.TestCase):
    def test_original_ownership_and_zero_credit(self):
        evidence = validate_map(MAP)
        self.assertEqual(evidence.map_sha256, hashlib.sha256(MAP).hexdigest())
        self.assertEqual(evidence.sections[0].input_size, 20)
        self.assertEqual(evidence.sections[0].input_object, "application-instance.o")
        self.assertEqual((evidence.credit.code_bytes, evidence.credit.data_bytes,
                          evidence.credit.complete_units), (0, 0, 0))

    def test_continued_output_and_input_rows(self):
        continued = MAP.replace(b".application_instance 0x00282408 0x14",
                                b".application_instance\n                0x00282408 0x14")
        continued = continued.replace((" " + INPUT + " 0x00282408").encode(),
                                      (" " + INPUT + "\n                0x00282408").encode())
        self.assertEqual(validate_map(continued).sections[0].input_size, 20)

    def test_unknown_contributors_addresses_extents_and_labels_reject(self):
        mutations = [
            MAP.replace(b"0x14", b"0x16", 1),
            MAP.replace(b"0x00282408", b"0x0028240c", 1),
            MAP.replace(b"application-instance.o", b"other.o"),
            MAP.replace(b"Application::GetInstance()", b"Other::GetInstance()"),
            MAP.replace(b".dynamic", b" *fill* 0x0028241c 0x2\n.dynamic"),
            MAP + (" " + INPUT + " 0x00282408 0x14 application-instance.o\n").encode(),
            MAP.replace(b"Linker script and memory map", b""),
            MAP + MAP,
            MAP + b"\0",
            MAP.replace(INPUT.encode() + b")", INPUT.encode() + b"*)"),
            MAP.replace(b"application-instance.o(", b"*("),
            MAP.replace(b"application-instance.o", b"path/application-instance.o"),
            MAP.replace(b"application-instance.o", b"lib.a(application-instance.o)"),
            MAP.replace(b"application-instance.o", b"application-instance.o.extra"),
            MAP.replace(b".application_instance", b".application_instance.extra"),
            MAP.replace(b"0x14\n application", b"0x14 load address 0x7\n application"),
            MAP.replace(b"0x14 application-instance.o", b"0x14 application-instance.o extra"),
            MAP.replace(b"                0x00282408", b"                0x00282409"),
            MAP.replace(b"                0x00282408 Application::GetInstance()\n", b""),
            MAP.replace(b".dynamic", b" . = 0x0028241c\n.dynamic"),
            MAP.replace(b".dynamic", b" 0x00282408 PROVIDE (x = .)\n.dynamic"),
            MAP.replace(b".dynamic", b" .text.other 0x0028241c 0x0 other.o\n.dynamic"),
        ]
        for candidate in mutations:
            with self.subTest(candidate=candidate):
                self.assertNotEqual(candidate, MAP)
                with self.assertRaises(ValueError):
                    validate_map(candidate)

    def test_only_original_byte_input(self):
        for candidate in (MAP.decode(), bytearray(MAP), b"\xff"):
            with self.assertRaises(ValueError):
                validate_map(candidate)
