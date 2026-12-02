"""Focused singleton consumer/storage proof, independent of selected SHA.

The complete GOT/import/selected-symbol profile is checked by the caller.
These minimal models exercise the subsequent arithmetic and ownership gate
directly, so a whole-function hash cannot hide a missing consumer check.
"""

import copy
import struct
from types import SimpleNamespace
import unittest

from tools import got_context
from tools.elf import ElfFile, Section, Symbol, SHN_ABS


NAME = "_ZN11Application11GetInstanceEv"
BASE = 0x282408
GOT = 0x673b88
SLOT_OFFSET = 0x14f4
GLOBAL = 0x6813bc
RETAIL_BYTES = bytes.fromhex("024b034a7b449b581868704778173f00f4140000")


def fixture():
    data = bytearray(14000)
    struct.pack_into("<I", data, SLOT_OFFSET, GLOBAL)
    got_data = bytes(data)
    sections = [Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0),
                Section(1, ".application_instance", 1, 6, BASE, 0, 20, 0, 0, 4, 0),
                Section(2, ".got", 1, 3, GOT, 20, len(got_data), 0, 0, 4, 4)]
    symbols = [Symbol(NAME, BASE | 1, 20, 0x12, 0, 1),
               Symbol("gApplication", GLOBAL, 4, 0x11, 0, SHN_ABS)]
    elf = ElfFile("minimal-linked", RETAIL_BYTES + got_data, e_type=3,
                  e_machine=40, e_flags=0x05000002, sections=sections, symbols=symbols)
    descriptor = {"address": "0x6813bc", "size": 4, "binding": 1, "type": 1,
                  "visibility": 0, "relocations": [], "storage": {
                      "kind": "elf_nobits", "section": ".bss", "section_type": 8,
                      "section_flags": 3, "section_address": "0x681050",
                      "section_size": 4593584, "section_alignment": 8,
                      "symbol_offset": "0x36c"}}
    expected = {"external_globals": {"gApplication": descriptor},
                "global_references": [{"name": "gApplication", "slot": "0x67507c",
                    "offset": SLOT_OFFSET, "relocation_type": 23, "value": "0x6813bc"}]}
    return [elf, expected, {NAME}, [], sections[2], got_data]


def patch_code_word(args, offset, value):
    elf = args[0]
    raw = bytearray(elf.data)
    struct.pack_into("<I", raw, offset, value)
    elf.data = bytes(raw)


class ApplicationInstanceContextTests(unittest.TestCase):
    def test_actual_pc8_slot_and_readonly_context_without_allocated_bss(self):
        args = fixture()
        before = copy.deepcopy(args)
        self.assertIsNone(got_context._application_instance_context(*args))
        self.assertEqual(args, before)
        self.assertEqual((BASE + 8 + struct.unpack_from("<I", RETAIL_BYTES, 12)[0]), GOT)
        self.assertEqual(GOT + SLOT_OFFSET, 0x67507c)
        self.assertNotIn("sha256", args[1]["external_globals"]["gApplication"])
        self.assertFalse(any(s.is_nobits and s.sh_size for s in args[0].sections))

    def test_wrong_pc_anchor_and_unresolved_addend_are_not_linked_proof(self):
        # Complete SHA is deliberately not invoked: these must fail the decoded
        # relationship even if some preceding layer supplied altered code pins.
        for gotpc in (4, GOT - (BASE + 4), GOT - (BASE + 10)):
            args = fixture(); patch_code_word(args, 12, gotpc)
            with self.subTest(gotpc=gotpc), self.assertRaisesRegex(ValueError, "GOTPC"):
                got_context._application_instance_context(*args)
        args = fixture(); args[0].symbols[0].st_value += 2
        args[0].sections[1].sh_addr += 2
        with self.assertRaisesRegex(ValueError, "literal-load PC"):
            got_context._application_instance_context(*args)

    def test_slot_offset_and_origin_cannot_be_shifted(self):
        for offset in (0, SLOT_OFFSET - 4, SLOT_OFFSET + 4):
            args = fixture(); patch_code_word(args, 16, offset)
            with self.subTest(offset=offset), self.assertRaisesRegex(ValueError, "GOTPC/slot"):
                got_context._application_instance_context(*args)
        args = fixture(); args[4].sh_addr += 4
        with self.assertRaises(ValueError): got_context._application_instance_context(*args)

    def test_got_word_and_named_identity_are_separate_requirements(self):
        args = fixture(); data = bytearray(args[5])
        struct.pack_into("<I", data, SLOT_OFFSET, GLOBAL + 4); args[5] = bytes(data)
        with self.assertRaisesRegex(ValueError, "GOT word"):
            got_context._application_instance_context(*args)
        for key, value in (("name", "same_address_alias"), ("slot", "0x675080"),
                           ("offset", SLOT_OFFSET + 4), ("value", "0x6813c0"),
                           ("relocation_type", 21)):
            args = fixture(); args[1]["global_references"][0][key] = value
            with self.subTest(key=key), self.assertRaises(ValueError):
                got_context._application_instance_context(*args)
        args = fixture()
        args[1]["global_references"].append(copy.deepcopy(args[1]["global_references"][0]))
        with self.assertRaisesRegex(ValueError, "named GOT"):
            got_context._application_instance_context(*args)

    def test_descriptor_is_real_nobits_metadata_not_fabricated_body(self):
        for key, value in (("address", "0x6813c0"), ("size", True),
                           ("sha256", "0" * 64), ("relocations", [{}])):
            args = fixture(); args[1]["external_globals"]["gApplication"][key] = value
            with self.subTest(key=key), self.assertRaises(ValueError):
                got_context._application_instance_context(*args)
        args = fixture()
        args[1]["external_globals"]["gApplication"]["storage"]["section_type"] = 1
        with self.assertRaises(ValueError): got_context._application_instance_context(*args)

    def test_allocated_real_bss_or_data_cannot_replace_context_metadata(self):
        for kind, address, size in ((8, GLOBAL, 4), (1, GLOBAL, 4),
                                    (8, GLOBAL - 2, 4), (1, GLOBAL + 3, 8)):
            args = fixture()
            args[0].sections.append(Section(3, ".substitute", kind, 3, address,
                                           0, size, 0, 0, 4, 0))
            with self.subTest(kind=kind, address=address), self.assertRaisesRegex(ValueError, "retail BSS"):
                got_context._application_instance_context(*args)

    def test_substitute_nobits_elsewhere_is_forbidden_but_empty_section_is_not_storage(self):
        args = fixture()
        args[0].sections.append(Section(3, ".bss", 8, 3, 0x900000, 0, 4, 0, 0, 4, 0))
        with self.assertRaisesRegex(ValueError, "substitute BSS"):
            got_context._application_instance_context(*args)
        args[0].sections[-1].sh_size = 0
        self.assertIsNone(got_context._application_instance_context(*args))

    def test_effective_overlap_including_start_outside_bss_is_rejected(self):
        for start, width in ((GLOBAL, 4), (GLOBAL - 2, 4), (GLOBAL + 3, 8)):
            args = fixture(); args[3].append(SimpleNamespace(location=start, overlap_width=width))
            with self.subTest(start=start), self.assertRaisesRegex(ValueError, "relocation touches"):
                got_context._application_instance_context(*args)
        args = fixture()
        args[3] = [SimpleNamespace(location=GLOBAL - 4, overlap_width=4),
                   SimpleNamespace(location=GLOBAL + 4, overlap_width=4)]
        self.assertIsNone(got_context._application_instance_context(*args))

    def test_selected_set_and_unique_actual_definition_are_mandatory(self):
        for names in (set(), {"wrong"}, {NAME, "other"}):
            args = fixture(); args[2] = names
            with self.subTest(names=names), self.assertRaises(ValueError):
                got_context._application_instance_context(*args)
        args = fixture(); args[0].symbols.append(copy.deepcopy(args[0].symbols[0]))
        with self.assertRaisesRegex(ValueError, "not unique"):
            got_context._application_instance_context(*args)
        args = fixture(); args[0].symbols[0].name = "wrong"
        with self.assertRaisesRegex(ValueError, "not unique"):
            got_context._application_instance_context(*args)


if __name__ == "__main__":
    unittest.main()
