"""Pure Python positive and rejection fixtures for the narrow GOT caller profile."""

import copy
import struct
import unittest

from tools.elf import ElfFile, Section, Symbol
from tools import got_calls


def fixture():
    name = "_ZN10AnimObjectC1Ev"
    symbols = [Symbol("", 0, 0, 0, 0, 0),
               Symbol(name, 1, 44, 0x12, 0, 1),
               Symbol(got_calls.RESET, 0, 0, 0x10, 0, 0),
               Symbol(got_calls.GOT, 0, 0, 0x10, 0, 0),
               Symbol(got_calls.VTABLE, 0, 0, 0x10, 0, 0),
               Symbol("$t", 0, 0, 0, 0, 1),
               Symbol("$d", 36, 0, 0, 0, 1)]
    data = got_calls.OBJECT_BYTES + b"".join(struct.pack("<II", offset, index << 8 | kind)
                                           for offset, index, kind in [(20, 2, 10), (36, 3, 25), (40, 4, 26)])
    data += b"\0" * (16 * len(symbols))
    sections = [Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0),
                Section(1, ".text." + name, 1, 6, 0, 0, 44, 0, 0, 4, 0),
                Section(2, ".rel.text." + name, 9, 0, 0, 44, 24, 3, 1, 4, 8),
                Section(3, ".symtab", 2, 0, 0, 68, 16 * len(symbols), 0, 0, 4, 16)]
    elf = ElfFile("fixture", data, e_type=1, e_machine=40, e_flags=0x05000000,
                  sections=sections, symbols=symbols)
    functions = {got_calls.RESET: {"address": "0x363021", "size": 32, "sha256": "a" * 64}}
    role = {"offset": 8, "type": 23, "width": 4, "addend": None,
            "section": ".rel.dyn", "symbol_table": ".dynsym", "symbol": "",
            "symbol_value": "0x0", "symbol_size": 0, "symbol_binding": 0,
            "symbol_type": 0, "symbol_visibility": 0, "symbol_undefined": True,
            "raw_value": "0x363329"}
    globals_ = {got_calls.VTABLE: {"address": "0x651198", "size": 12,
                "sha256": "b" * 64, "binding": 1, "type": 1,
                "visibility": 0, "relocations": [role]}}
    return elf, [symbols[1]], functions, globals_


def patch_word(elf, offset, value):
    data = bytearray(elf.data)
    struct.pack_into("<I", data, offset, value)
    elf.data = bytes(data)


class GotCallerTests(unittest.TestCase):
    def test_two_complete_constructor_sections(self):
        elf, selected, functions, globals_ = fixture()
        second_name = "_ZN10AnimObjectC2Ev"
        second = Symbol(second_name, 1, 44, 0x12, 0, 4)
        elf.symbols.extend([second, Symbol("$t", 0, 0, 0, 0, 4),
                            Symbol("$d", 36, 0, 0, 0, 4)])
        old_rels = elf.data[44:68]
        elf.data = elf.data[:68] + got_calls.OBJECT_BYTES + old_rels + b"\0" * (16 * len(elf.symbols))
        elf.sections[3].sh_offset = 136
        elf.sections[3].sh_size = 16 * len(elf.symbols)
        elf.sections.extend([
            Section(4, ".text." + second_name, 1, 6, 0, 68, 44, 0, 0, 4, 0),
            Section(5, ".rel.text." + second_name, 9, 0, 0, 112, 24, 3, 4, 4, 8)])
        selected.append(second)
        result = got_calls.validate_object(elf, selected, functions, globals_)
        self.assertEqual(len(result["symbols"]), 2)
        # Omitting a real body cannot hide uncredited payload in the caller.
        with self.assertRaises(ValueError):
            got_calls.validate_object(elf, selected[:1], functions, globals_)

    def test_complete_profile_records_roles_without_mutation(self):
        args = fixture()
        before = copy.deepcopy(args[0])
        result = got_calls.validate_object(*args)
        self.assertEqual(result["profile"], "animobject_ctor_v1")
        self.assertEqual(result["symbols"][0]["gotpc_consumer_pc_offset"], 12)
        self.assertEqual([r["type"] for r in result["symbols"][0]["roles"]], [10, 25, 26])
        self.assertEqual(args[0], before)

    def reject(self, mutate):
        args = fixture()
        mutate(*args)
        with self.assertRaises(ValueError):
            got_calls.validate_object(*args)

    def test_rejects_instructions_literals_and_consumer_mutations(self):
        for offset in (0, 2, 4, 8, 10, 18, 20, 22, 32, 34, 36, 40, 43):
            with self.subTest(offset=offset):
                def mutate(e, *_, offset=offset):
                    data = bytearray(e.data); data[offset] ^= 1; e.data = bytes(data)
                self.reject(mutate)

    def test_rejects_relocation_role_type_target_location_and_order(self):
        cases = [(44, 19), (44, 22), (48, 2 << 8 | 26),
                 (52, 35), (52, 38), (56, 4 << 8 | 25),
                 (60, 36), (60, 42), (64, 3 << 8 | 26), (64, 4 << 8 | 2)]
        for offset, value in cases:
            with self.subTest(offset=offset, value=value):
                self.reject(lambda e, *_, o=offset, v=value: patch_word(e, o, v))

    def test_rejects_rela_and_truncated_relocation_tables(self):
        for field, value in (("sh_type", 4), ("sh_size", 16), ("sh_size", 32),
                             ("sh_entsize", 12), ("sh_info", 0), ("sh_link", 1)):
            with self.subTest(field=field, value=value):
                self.reject(lambda e, *_, f=field, v=value: setattr(e.sections[2], f, v))

    def test_rejects_compiler_import_metadata_changes(self):
        for index in (2, 3, 4):
            for field, value in (("st_shndx", 0xfff1), ("st_value", 4),
                                 ("st_size", 4), ("st_info", 0x20),
                                 ("st_info", 0x11), ("st_other", 2), ("st_other", 4)):
                with self.subTest(index=index, field=field, value=value):
                    self.reject(lambda e, *_, i=index, f=field, v=value: setattr(e.symbols[i], f, v))

    def test_rejects_incomplete_selected_symbol_or_section(self):
        for field, value in (("st_size", 42), ("st_value", 0), ("st_value", 3),
                             ("st_info", 0x22), ("st_other", 4), ("st_other", 2)):
            with self.subTest(field=field):
                self.reject(lambda e, s, *_, f=field, v=value: setattr(s[0], f, v))
        for field, value in (("sh_size", 46), ("sh_flags", 7), ("sh_addralign", 2),
                             ("sh_addr", 4), ("sh_type", 8), ("sh_offset", 10000)):
            with self.subTest(section_field=field):
                self.reject(lambda e, *_, f=field, v=value: setattr(e.sections[1], f, v))

    def test_rejects_mapping_missing_or_moved(self):
        self.reject(lambda e, *_: e.symbols.pop())
        self.reject(lambda e, *_: setattr(e.symbols[-1], "st_value", 34))
        self.reject(lambda e, *_: e.symbols.append(copy.copy(e.symbols[-1])))

    def test_rejects_extra_allocated_bytes_and_definitions(self):
        self.reject(lambda e, *_: e.sections.append(Section(4, ".padding", 1, 2, 0, 0, 4, 0, 0, 4, 0)))
        self.reject(lambda e, *_: e.symbols.append(Symbol("alias", 1, 44, 0x12, 0, 1)))
        self.reject(lambda e, *_: e.symbols.append(Symbol("foreign_absolute", 4, 0, 0x10, 0, 0xfff1)))
        self.reject(lambda e, *_: e.symbols.append(Symbol("foreign_import", 0, 0, 0x10, 0, 0)))

    def test_rejects_truncated_file_duplicate_import_and_wrong_identity(self):
        self.reject(lambda e, *_: setattr(e, "data", e.data[:43]))
        self.reject(lambda e, *_: e.symbols.append(copy.copy(e.symbols[4])))
        self.reject(lambda e, *_: setattr(e.symbols[4], "name", "same_value_wrong_global"))
        self.reject(lambda e, *_: setattr(e, "e_type", 3))
        self.reject(lambda e, *_: setattr(e, "e_machine", 3))

    def test_rejects_wrong_globals_or_unpinned_metadata(self):
        cases = [("address", "0x651199"), ("size", True), ("size", 8),
                 ("sha256", "bad"), ("binding", 0), ("binding", True),
                 ("type", 2), ("visibility", 4), ("relocations", []),
                 ("relocations", [{"offset": 8}])]
        for field, value in cases:
            with self.subTest(field=field, value=value):
                self.reject(lambda e, s, f, g, k=field, v=value: g[got_calls.VTABLE].update({k: v}))
        self.reject(lambda e, s, f, g: g.update({"other": g.pop(got_calls.VTABLE)}))

    def test_rejects_wrong_data_relocation_identity(self):
        for field, value in (("offset", 4), ("type", 21), ("width", 8),
                             ("addend", 0), ("symbol", "wrong"),
                             ("symbol_visibility", 4), ("symbol_undefined", 1),
                             ("raw_value", "0x100000000")):
            with self.subTest(field=field):
                self.reject(lambda e, s, f, g, k=field, v=value:
                            g[got_calls.VTABLE]["relocations"][0].update({k: v}))

    def test_retail_weak_definition_does_not_change_compiler_reference_role(self):
        args = fixture(); args[3][got_calls.VTABLE]["binding"] = 2
        got_calls.validate_object(*args)

    def test_rejects_unknown_profile_and_binding_sets(self):
        with self.assertRaises(ValueError):
            got_calls.validate_object(*fixture(), profile="anything")
        self.reject(lambda e, s, f, g: f.update({"unused": copy.copy(f[got_calls.RESET])}))
        self.reject(lambda e, s, f, g: f[got_calls.RESET].update({"plt_got": "0x673d00"}))
        self.reject(lambda e, s, f, g: s.append(s[0]))

    def test_rejects_wrong_eabi_and_float_abi_flags(self):
        for flags in (0, 0x04000000, 0x06000000, 0x05000400, 0x05000200, 0x05000001):
            with self.subTest(flags=hex(flags)):
                self.reject(lambda e, *_, value=flags: setattr(e, "e_flags", value))


if __name__ == "__main__":
    unittest.main()
