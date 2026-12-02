"""Pure original-object rejection fixtures for the closed singleton profile."""

import copy
import struct
import unittest

from tools import application_instance_calls as calls
from tools.elf import ElfFile, Section, Symbol, SHN_ABS


def descriptor():
    return {"address": "0x6813bc", "size": 4, "binding": 1, "type": 1,
            "visibility": 0, "relocations": [], "storage": {
                "kind": "elf_nobits", "section": ".bss", "section_type": 8,
                "section_flags": 3, "section_address": "0x681050",
                "section_size": 4593584, "section_alignment": 8,
                "symbol_offset": "0x36c"}}


def fixture():
    name = calls.SELECTED
    symbols = [Symbol("", 0, 0, 0, 0, 0),
               Symbol("ApplicationGetInstance.cpp", 0, 0, 4, 0, SHN_ABS),
               Symbol("", 0, 0, 3, 0, 1), Symbol("", 0, 0, 3, 0, 2),
               Symbol("", 0, 0, 3, 0, 3), Symbol("$t", 0, 0, 0, 0, 1),
               Symbol("", 0, 0, 3, 0, 4), Symbol("$t", 0, 0, 0, 0, 4),
               Symbol("$d", 12, 0, 0, 0, 4), Symbol("", 0, 0, 3, 0, 7),
               Symbol("", 0, 0, 3, 0, 6), Symbol("", 0, 0, 3, 0, 8),
               Symbol(name, 1, 20, 0x12, 0, 4),
               Symbol(calls.GOT, 0, 0, 0x10, 0, 0),
               Symbol(calls.GLOBAL, 0, 0, 0x10, 0, 0)]
    data = calls.OBJECT_BYTES + struct.pack("<4I", 12, 13 << 8 | 25, 16, 14 << 8 | 26)
    data += bytes(18 + 41 + 1 + len(symbols) * 16 + 1)
    sections = [Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0),
                Section(1, ".text", 1, 6, 0, 0, 0, 0, 0, 2, 0),
                Section(2, ".data", 1, 3, 0, 0, 0, 0, 0, 1, 0),
                Section(3, ".bss", 8, 3, 0, 0, 0, 0, 0, 1, 0),
                Section(4, ".text." + name, 1, 6, 0, 0, 20, 0, 0, 4, 0),
                Section(5, ".rel.text." + name, 9, 0, 0, 20, 16, 10, 4, 4, 8),
                Section(6, ".comment", 1, 0, 0, 36, 18, 0, 0, 1, 0),
                Section(7, ".note.GNU-stack", 1, 0, 0, 54, 0, 0, 0, 1, 0),
                Section(8, ".ARM.attributes", 0x70000003, 0, 0, 54, 41, 0, 0, 1, 0),
                Section(9, ".shstrtab", 3, 0, 0, 95, 1, 0, 0, 1, 0),
                Section(10, ".symtab", 2, 0, 0, 96, 240, 11, 12, 4, 16),
                Section(11, ".strtab", 3, 0, 0, 336, 1, 0, 0, 1, 0)]
    elf = ElfFile("synthetic", data, e_type=1, e_machine=40, e_flags=0x05000000,
                  sections=sections, symbols=symbols)
    return elf, [symbols[12]], {}, {calls.GLOBAL: descriptor()}


def word(elf, offset, value):
    raw = bytearray(elf.data)
    struct.pack_into("<I", raw, offset, value)
    elf.data = bytes(raw)


class ApplicationInstanceCallerTests(unittest.TestCase):
    def reject(self, mutate):
        args = fixture()
        mutate(*args)
        with self.assertRaises(ValueError):
            calls.validate_object(*args)

    def test_complete_positive_profile_without_input_mutation_or_credit(self):
        args = fixture()
        before = copy.deepcopy(args)
        result = calls.validate_object(*args)
        self.assertEqual(args, before)
        self.assertEqual(result["proof_scope"], "object_only_no_credit")
        self.assertEqual(result["symbols"][0]["gotpc_consumer_pc_offset"], 8)
        self.assertEqual([r["type"] for r in result["symbols"][0]["roles"]], [25, 26])
        self.assertNotIn("game_credit_bytes", result)

    def test_closed_profile_no_calls_and_only_named_global(self):
        for profile in (None, {}, "miami-got-v1", "any_got", False):
            with self.subTest(profile=profile), self.assertRaises(ValueError):
                calls.validate_object(*fixture(), profile=profile)
        for functions in (None, [], {"fake": {}}):
            args = list(fixture()); args[2] = functions
            with self.assertRaises(ValueError): calls.validate_object(*args)
        for globals_ in ({}, {"alias": descriptor()}, {calls.GLOBAL: descriptor(), "alias": descriptor()}):
            args = list(fixture()); args[3] = globals_
            with self.assertRaises(ValueError): calls.validate_object(*args)

    def test_descriptor_delegates_strict_nobits_identity_not_zero_hash(self):
        for key, value in (("address", "0x6813c0"), ("size", True),
                           ("binding", 2), ("type", 6), ("visibility", False),
                           ("sha256", "0" * 64), ("relocations", [{}])):
            self.reject(lambda e, s, f, g, k=key, v=value: g[calls.GLOBAL].__setitem__(k, v))
        for key, value in (("section_type", 1), ("section_flags", 2),
                           ("symbol_offset", "0x370"), ("section_alignment", 8.0)):
            self.reject(lambda e, s, f, g, k=key, v=value:
                        g[calls.GLOBAL]["storage"].__setitem__(k, v))

    def test_full_template_every_byte_and_literal_are_pinned(self):
        for offset in range(20):
            with self.subTest(offset=offset):
                def mutate(e, *_, offset=offset):
                    raw = bytearray(e.data); raw[offset] ^= 1; e.data = bytes(raw)
                self.reject(mutate)

    def test_header_rejects_wrong_eabi_float_flags_and_nonarm_rel(self):
        for key, value in (("e_type", 3), ("e_type", True), ("e_machine", 3),
                           ("e_flags", 0x04000000), ("e_flags", 0x05000400),
                           ("e_flags", 0x05000002)):
            with self.subTest(key=key):
                self.reject(lambda e, *_, k=key, v=value: setattr(e, k, v))

    def test_selected_actual_unique_global_thumb_definition(self):
        for key, value in (("name", "alias"), ("st_value", 0), ("st_value", 3),
                           ("st_size", 18), ("st_info", 0x22), ("st_other", 2),
                           ("st_shndx", SHN_ABS), ("table", ".dynsym")):
            self.reject(lambda e, s, *_, k=key, v=value: setattr(s[0], k, v))
        self.reject(lambda e, s, *_: s.clear())
        self.reject(lambda e, s, *_: s.append(s[0]))
        self.reject(lambda e, *_: e.symbols.append(copy.deepcopy(e.symbols[12])))

    def test_section_shape_no_allocated_data_bss_or_hidden_code(self):
        for key, value in (("sh_size", 24), ("sh_flags", 7), ("sh_type", 8),
                           ("sh_addralign", 2), ("sh_addr", 4), ("sh_entsize", 1),
                           ("sh_offset", 9999), ("index", 9)):
            self.reject(lambda e, *_, k=key, v=value: setattr(e.sections[4], k, v))
        for index in (1, 2, 3):
            self.reject(lambda e, *_, i=index: setattr(e.sections[i], "sh_size", 4))
        self.reject(lambda e, *_: e.sections.append(copy.deepcopy(e.sections[4])))
        self.reject(lambda e, *_: setattr(e.sections[6], "sh_offset", 0))
        self.reject(lambda e, *_: setattr(e.sections[6], "sh_flags", 2))

    def test_import_metadata_no_defined_or_weak_replacements(self):
        for index in (13, 14):
            for key, value in (("st_shndx", SHN_ABS), ("st_value", 4),
                               ("st_size", 4), ("st_info", 0x20),
                               ("st_info", 0x11), ("st_other", 2),
                               ("st_other", 4), ("name", "wrong")):
                with self.subTest(index=index, key=key):
                    self.reject(lambda e, *_, i=index, k=key, v=value:
                                setattr(e.symbols[i], k, v))

    def test_symbol_mappings_and_all_local_metadata_accounted(self):
        for index in (5, 7, 8):
            for key, value in (("name", "$a"), ("st_value", 2),
                               ("st_size", 2), ("st_other", 4)):
                self.reject(lambda e, *_, i=index, k=key, v=value: setattr(e.symbols[i], k, v))
        self.reject(lambda e, *_: setattr(e.symbols[1], "st_info", 0x14))
        self.reject(lambda e, *_: setattr(e.symbols[2], "st_size", 4))
        self.reject(lambda e, *_: e.symbols.append(Symbol("hidden", 0, 0, 0, 0, SHN_ABS)))
        self.reject(lambda e, *_: e.symbols.append(Symbol("fake", 0, 4, 0x11, 0, 2)))

    def test_rel_roles_names_order_overlaps_and_other_types_rejected(self):
        for offset, value in ((20, 8), (20, 16), (24, 14 << 8 | 25),
                              (24, 13 << 8 | 26), (24, 13 << 8 | 0),
                              (28, 12), (28, 18), (32, 13 << 8 | 26),
                              (32, 14 << 8 | 24), (32, 15 << 8 | 26)):
            self.reject(lambda e, *_, o=offset, v=value: word(e, o, v))
        def reverse(e, *_):
            raw = bytearray(e.data); raw[20:36] = raw[28:36] + raw[20:28]; e.data = bytes(raw)
        self.reject(reverse)

    def test_rela_truncated_missing_duplicate_and_bad_symbol_table(self):
        for key, value in (("sh_type", 4), ("sh_size", 8), ("sh_size", 24),
                           ("sh_link", 4), ("sh_info", 2), ("sh_entsize", 12),
                           ("sh_addralign", 1), ("sh_offset", 9999)):
            self.reject(lambda e, *_, k=key, v=value: setattr(e.sections[5], k, v))
        for key, value in (("sh_size", 16), ("sh_info", 13), ("sh_link", 9),
                           ("sh_addralign", 1), ("sh_entsize", 8)):
            self.reject(lambda e, *_, k=key, v=value: setattr(e.sections[10], k, v))
        self.reject(lambda e, *_: e.sections.pop())


if __name__ == "__main__":
    unittest.main()
