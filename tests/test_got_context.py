"""Pure Python fixtures; no proprietary bytes, compilers or linker required."""

import copy
import struct
import unittest
from unittest.mock import patch

from tools import got_context
from tools.elf import ElfFile, Section, Symbol, SHN_ABS
from tools.project import digest


CTOR = "_ZN10AnimObjectC1Ev"


def metadata(name, value=0, size=0, binding=1, kind=2, undefined=True):
    return {"name": name, "address": hex(value), "size": size, "binding": binding,
            "type": kind, "visibility": 0, "undefined": undefined}


def fixture():
    """Small structurally representative ELF model, with test-only profile pins."""
    data = bytearray()
    sections = [Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0)]

    def section(name, kind, flags, address, payload, link=0, entsize=0):
        index = len(sections)
        sections.append(Section(index, name, kind, flags, address, len(data),
                                len(payload), link, 0, 4, entsize))
        data.extend(payload)

    got = struct.pack("<6I", 0x5000, 0, 0, 0x2000, 0x4000, 0)
    plt, code = bytes(range(32)), bytes.fromhex("00207047")
    section(".got", 1, 3, 0x1000, got)
    section(".plt", 1, 6, 0x2000, plt)
    section(".text", 1, 6, 0x3000, code)
    section(".dynsym", 11, 2, 0x6000, bytes(3 * 16), entsize=16)
    section(".rel.plt", 9, 2, 0x7000, struct.pack("<II", 0x100c, (1 << 8) | 22), 4, 8)
    section(".rel.dyn", 9, 2, 0x7100,
            struct.pack("<IIII", 0x1010, 23, 0x1014, (2 << 8) | 21), 4, 8)
    section(".symtab", 2, 0, 0, bytes(3 * 16), entsize=16)
    selected = Symbol(CTOR, 0x3001, 4, 0x12, 0, 3)
    symbols = [Symbol("", 0, 0, 0, 0, 0, ".dynsym"),
               Symbol("runtime", 0, 0, 0x12, 0, 0, ".dynsym"),
               Symbol("runtime_data", 0, 0, 0x11, 0, 0, ".dynsym"),
               Symbol("_GLOBAL_OFFSET_TABLE_", 0x1000, 0, 1, 2, SHN_ABS),
               Symbol("global", 0x4000, 4, 0x11, 0, SHN_ABS), selected]
    elf = ElfFile("synthetic", bytes(data), e_type=3, e_machine=40,
                  e_flags=0x05000002, sections=sections, symbols=symbols)
    profile = copy.deepcopy(got_context.PROFILE)
    profile.update(got={"address": "0x1000", "size": len(got), "sha256": digest(got),
                        "global_offset": 16, "origin": "0x1000"},
                   plt={"address": "0x2000", "size": len(plt), "sha256": digest(plt),
                        "resolver_size": 20, "entry_size": 12},
                   relocations=3, roles={23: 1, 22: 1, 21: 1}, imports=2,
                   global_references=2,
                   selected={CTOR: {"address": 0x3001, "size": 4, "sha256": digest(code)}})

    def row(offset, kind, symbol, value):
        return {"offset": offset, "type": kind, "width": 4, "addend": None,
                "section": ".rel.plt" if kind == 22 else ".rel.dyn",
                "symbol_table": ".dynsym", "symbol": symbol["name"],
                "symbol_value": symbol["address"], "symbol_size": symbol["size"],
                "symbol_binding": symbol["binding"], "symbol_type": symbol["type"],
                "symbol_visibility": symbol["visibility"],
                "symbol_undefined": symbol["undefined"], "raw_value": hex(value)}

    manifest = {"schema_version": 1, "profile": profile["name"],
                "retail": {"name": "synthetic", "sha256": profile["retail_sha256"]},
                "got": copy.deepcopy(profile["got"]), "plt": copy.deepcopy(profile["plt"]),
                "imports": [metadata("runtime"), metadata("runtime_data", kind=1)],
                "global_references": [
                    {"name": "global", "slot": "0x1010", "offset": 16, "value": "0x4000",
                     "symbol": metadata("global", 0x4000, 4, kind=1, undefined=False),
                     "relocation_type": 23},
                    {"name": "runtime_data", "slot": "0x1014", "offset": 20, "value": "0x0",
                     "symbol": metadata("runtime_data", kind=1), "relocation_type": 21}],
                "selected_objects": [{"name": "caller.o", "sha256": "0" * 64,
                                      "definitions": [CTOR]}], "dsos": [],
                "credit": {"code_bytes": 0, "data_bytes": 0, "complete_units": 0}}
    manifest["got"]["relocations"] = [
        row(12, 22, metadata("runtime"), 0x2000),
        row(16, 23, metadata("", binding=0, kind=0), 0x4000),
        row(20, 21, metadata("runtime_data", kind=1), 0)]
    return elf, manifest, profile, [selected]


def replace_relocations(elf, records, *, rela=False):
    section = elf.sections[6]
    section.sh_type, section.sh_entsize = (4, 12) if rela else (9, 8)
    payload = b"".join(struct.pack("<IIi", *record) if rela else struct.pack("<II", *record)
                       for record in records)
    section.sh_offset = len(elf.data)
    section.sh_size = len(payload)
    elf.data += payload


class LinkedGotContextTests(unittest.TestCase):
    def validate(self, elf, manifest, profile, symbols):
        with patch.object(got_context, "PROFILE", profile):
            return got_context.validate_linked_context(elf, manifest, symbols)

    def test_complete_positive_context_and_order_independent_multiset(self):
        elf, manifest, profile, symbols = fixture()
        self.assertIsNone(self.validate(elf, manifest, profile, symbols))
        manifest["got"]["relocations"].reverse()
        manifest["global_references"].reverse()
        manifest["imports"].reverse()
        self.assertIsNone(self.validate(elf, manifest, profile, symbols))
        self.assertNotIn("game_credit_bytes", manifest)

    def test_public_profile_cannot_be_replaced_by_candidate_evidence(self):
        elf, manifest, _, symbols = fixture()
        with self.assertRaisesRegex(ValueError, "profile differs"):
            got_context.validate_linked_context(elf, manifest, symbols)
        for key, value in (("schema_version", True), ("profile", "other")):
            trial = copy.deepcopy(manifest)
            trial[key] = value
            with self.subTest(key=key), self.assertRaises(ValueError):
                got_context.validate_linked_context(elf, trial, symbols)

    def test_header_flags_and_complete_section_tampering(self):
        for attribute, value in (("e_type", 2), ("e_machine", 3),
                                 ("e_flags", 0x04000002), ("e_flags", 0x05000402),
                                 ("e_flags", 0x05000003)):
            elf, manifest, profile, symbols = fixture()
            setattr(elf, attribute, value)
            with self.subTest(attribute=attribute, value=value), self.assertRaises(ValueError):
                self.validate(elf, manifest, profile, symbols)
        for index in (1, 2):
            for attribute, value in (("sh_addr", 0x9000), ("sh_size", 1), ("sh_flags", 2),
                                     ("sh_type", 8), ("sh_offset", 999999)):
                elf, manifest, profile, symbols = fixture()
                setattr(elf.sections[index], attribute, value)
                with self.subTest(index=index, attribute=attribute), self.assertRaises(ValueError):
                    self.validate(elf, manifest, profile, symbols)
            elf, manifest, profile, symbols = fixture()
            offset = elf.sections[index].sh_offset
            elf.data = elf.data[:offset] + bytes([elf.data[offset] ^ 1]) + elf.data[offset + 1:]
            with self.subTest(index=index, mutation="bytes"), self.assertRaises(ValueError):
                self.validate(elf, manifest, profile, symbols)

    def test_got_origin_and_overlapping_allocated_context_rejected(self):
        for attribute, value in (("st_value", 0x1004), ("st_bind", 1), ("st_info", 0), ("st_other", 0),
                                 ("st_shndx", 1)):
            elf, manifest, profile, symbols = fixture()
            origin = elf.symbols[3]
            if attribute == "st_bind":
                origin.st_info = 0x10
            else:
                setattr(origin, attribute, value)
            with self.subTest(attribute=attribute), self.assertRaises(ValueError):
                self.validate(elf, manifest, profile, symbols)
        elf, manifest, profile, symbols = fixture()
        duplicate = copy.deepcopy(elf.sections[1])
        duplicate.name = ".alias"
        elf.sections.append(duplicate)
        with self.assertRaisesRegex(ValueError, "overlaps"):
            self.validate(elf, manifest, profile, symbols)

    def test_missing_extra_duplicate_boundary_and_unsupported_relocations(self):
        cases = [
            [(0x1010, 23)],
            [(0x1010, 23), (0x1014, (2 << 8) | 21), (0x1010, 23)],
            [(0x0ffe, 23), (0x1014, (2 << 8) | 21)],
            [(0x1008, 23), (0x1014, (2 << 8) | 21)],
            [(0x1010, 2), (0x1014, (2 << 8) | 21)],
            [(0x1010, 0), (0x1014, (2 << 8) | 21)],
            [(0x1010, 13), (0x1014, (2 << 8) | 21)],
            [(0x1010, (1 << 8) | 23), (0x1014, (2 << 8) | 21)],
            [(0x1010, 23), (0x1014, (9 << 8) | 21)],
        ]
        for records in cases:
            elf, manifest, profile, symbols = fixture()
            replace_relocations(elf, records)
            with self.subTest(records=records), self.assertRaises(ValueError):
                self.validate(elf, manifest, profile, symbols)
        elf, manifest, profile, symbols = fixture()
        replace_relocations(elf, [(0x1010, 23, 0), (0x1014, (2 << 8) | 21, 0)], rela=True)
        with self.assertRaisesRegex(ValueError, "REL form"):
            self.validate(elf, manifest, profile, symbols)

    def test_relocation_touching_selected_code_or_plt_rejected(self):
        for location in (0x2ffe, 0x3000, 0x3002, 0x2000):
            elf, manifest, profile, symbols = fixture()
            replace_relocations(elf, [(0x1010, 23), (0x1014, (2 << 8) | 21),
                                      (location, 23)])
            with self.subTest(location=location), self.assertRaisesRegex(ValueError, "touches"):
                self.validate(elf, manifest, profile, symbols)

    def test_same_value_wrong_name_binding_or_allocated_context_rejected(self):
        for attribute, value in (("name", "impostor"), ("st_info", 0x21),
                                 ("st_size", 8), ("st_other", 1), ("st_shndx", 3)):
            elf, manifest, profile, symbols = fixture()
            setattr(elf.symbols[4], attribute, value)
            with self.subTest(attribute=attribute), self.assertRaises(ValueError):
                self.validate(elf, manifest, profile, symbols)

    def test_import_identity_and_duplicate_imports_rejected(self):
        for attribute, value in (("name", "other_runtime"), ("st_value", 4),
                                 ("st_info", 0x22), ("st_size", 4), ("st_other", 4),
                                 ("st_shndx", SHN_ABS)):
            elf, manifest, profile, symbols = fixture()
            setattr(elf.symbols[1], attribute, value)
            with self.subTest(attribute=attribute), self.assertRaises(ValueError):
                self.validate(elf, manifest, profile, symbols)
        elf, manifest, profile, symbols = fixture()
        elf.symbols.append(copy.deepcopy(elf.symbols[1]))
        with self.assertRaisesRegex(ValueError, "import identities"):
            self.validate(elf, manifest, profile, symbols)

    def test_selected_symbols_must_be_real_unique_pinned_code(self):
        for attribute, value in (("name", "unknown"), ("st_value", 0x3003),
                                 ("st_size", 2), ("st_shndx", SHN_ABS), ("st_info", 0x22)):
            elf, manifest, profile, symbols = fixture()
            setattr(symbols[0], attribute, value)
            with self.subTest(attribute=attribute), self.assertRaises(ValueError):
                self.validate(elf, manifest, profile, symbols)
        for names in ([], [0, 0]):
            elf, manifest, profile, symbols = fixture()
            with self.subTest(names=names), self.assertRaises(ValueError):
                self.validate(elf, manifest, profile, [symbols[i] for i in names])
        elf, manifest, profile, symbols = fixture()
        altered = copy.deepcopy(symbols[0])
        altered.st_other = 1
        with self.assertRaisesRegex(ValueError, "actual definition"):
            self.validate(elf, manifest, profile, [altered])
        elf, manifest, profile, symbols = fixture()
        offset = elf.sections[3].sh_offset
        elf.data = elf.data[:offset] + b"\xff" + elf.data[offset + 1:]
        with self.assertRaisesRegex(ValueError, "selected code bytes"):
            self.validate(elf, manifest, profile, symbols)

    def test_expected_multiset_metadata_and_profile_tampering_rejected(self):
        mutators = [
            lambda m: m["got"]["relocations"].append(copy.deepcopy(m["got"]["relocations"][0])),
            lambda m: m["imports"][0].update(visibility=1),
            lambda m: m["global_references"][0].update(name="impostor"),
            lambda m: m["global_references"][0].update(value="0x4004"),
            lambda m: m["global_references"][0].update(slot="0x1014"),
            lambda m: m["global_references"].pop(),
            lambda m: m["got"].update(sha256="0" * 64),
            lambda m: m["credit"].update(code_bytes=4),
            lambda m: m.pop("imports"),
        ]
        for index, mutate in enumerate(mutators):
            elf, manifest, profile, symbols = fixture()
            mutate(manifest)
            with self.subTest(index=index), self.assertRaises(ValueError):
                self.validate(elf, manifest, profile, symbols)


if __name__ == "__main__":
    unittest.main()
