"""Closed FileStream Load context, relocation consumer and file-layout controls."""

from dataclasses import replace
import struct
from types import SimpleNamespace
import unittest
from unittest.mock import patch

from tools import file_stream_load as profile
from tools.elf import Symbol
from tools.project import Relocation, digest


class FileStreamLoadTests(unittest.TestCase):
    def setUp(self):
        self.spec = profile.unit_spec()
        self.record = profile.validate_spec(self.spec)

    def test_literal_runtime_credit_boundary_and_exact_types(self):
        expected = {"origin": "game", "section": ".text", "size": profile.SIZE, "sha256": profile.RETAIL_SHA,
                    "verification": "got_linked_code", "external_functions": self.record["external_functions"],
                    "external_globals": {}, "context_profile": profile.PROFILE,
                    "context_sha256": profile.CONTEXT_SHA}
        self.assertEqual(profile.validate_unit_record(self.spec, expected, self.record),
                         self.record["external_functions"])
        for change in ({"size": 148.0}, {"external_globals": {profile.GUARD: {"size": 4}}},
                       {"data_bytes": 20}, {"external_functions": {}}):
            with self.subTest(change=change), self.assertRaisesRegex(ValueError, "verification record"):
                profile.validate_unit_record(self.spec, expected | change, self.record)
        with self.assertRaisesRegex(ValueError, "closed unit specification"):
            profile.validate_spec(self.spec | {"verification_mode": "default"})

    def test_context_anchor_and_rendered_seed_identity(self):
        context = profile.expand(self.record)
        names = {row[0] for row in context["context_symbols"]}
        self.assertNotIn(profile.SELECTED, names)
        self.assertIn("_ZN6Stream5WriteERS_i", names)
        self.assertEqual(len(names), 26629)
        self.assertEqual((len(context["global_references"]), len(context["plt_imports"])), (3194, 303))
        self.assertEqual(context["credit"], profile.ZERO)
        for key, (name, source) in profile.render(context).items():
            raw = source.encode("ascii")
            self.assertEqual(self.record["artifacts"][key], {"name": name, "size": len(raw), "sha256": digest(raw)})
        with self.assertRaisesRegex(ValueError, "declaration order"):
            profile.expand(self.record | {"restored_counterparts": list(reversed(self.record["restored_counterparts"]))})

    def guard_fixture(self):
        body = bytearray(profile.SIZE)
        for offset, literal in ((8, 128), (12, 132), (16, 136), (18, 140), (98, 140), (112, 144)):
            base = ((profile.START + offset + 4) & ~3) - profile.START
            struct.pack_into("<H", body, offset, 0x4800 | (literal - base)//4)
        struct.pack_into("<iIIII", body, 128, -0x57c, 0x2ec8, profile.GOT-profile.START-26, 0x574, 0x57c)
        guard = Symbol(profile.GUARD, 0, 0, 0x11, 0, 0, ".dynsym")
        elf = SimpleNamespace(section=lambda _: SimpleNamespace(sh_addr=profile.GOT),
                              symbols=[guard], read_at=lambda *_: bytes(4))
        site = Relocation(".rel.dyn", ".dynsym", None, profile.GUARD_SLOT, 21, 0, None)
        return elf, body, site

    def test_real_guard_import_and_frame_literals(self):
        elf, body, site = self.guard_fixture()

        def branch(_body, offset, _pc, kind):
            name = profile.CALL_SITES[offset]
            self.assertEqual(kind, "blx" if name == profile.FAILURE else "bl")
            return int(self.record["external_functions"][name]["address"], 16) & ~1

        with patch.object(profile, "retail_branch", side_effect=branch), \
             patch.object(profile, "validate_plt"), patch.object(profile, "relocations", return_value=[site]) as rels:
            profile.validate_consumers(elf, body, self.record)
            rels.return_value = [replace(site, type_id=23)]
            with self.assertRaisesRegex(ValueError, "undefined GLOB_DAT"):
                profile.validate_consumers(elf, body, self.record)
            rels.return_value = [site]
            elf.symbols = [replace(elf.symbols[0], st_shndx=0xfff1)]
            with self.assertRaisesRegex(ValueError, "undefined GLOB_DAT"):
                profile.validate_consumers(elf, body, self.record)
            elf.symbols = [replace(elf.symbols[0], st_shndx=0)]
            struct.pack_into("<I", body, 140, 0x570)
            with self.assertRaisesRegex(ValueError, "frame or real guard GOT"):
                profile.validate_consumers(elf, body, self.record)

    def layout_fixture(self):
        strings = b"\0.comment\0.shstrtab\0.symtab\0.strtab\0"
        names_at = 0x90
        sht = (names_at + len(strings) + 3) & ~3
        symtab = sht + 5*40
        strtab = symtab + 16
        raw = bytearray(strtab + 1)
        struct.pack_into("<II", raw, 28, 52, sht)
        struct.pack_into("<6H", raw, 40, 52, 32, 1, 40, 5, 2)
        raw[names_at:names_at+len(strings)] = strings
        sections = [
            SimpleNamespace(index=0, name="", sh_type=0, sh_offset=0, sh_size=0, sh_addralign=0),
            SimpleNamespace(index=1, name=".comment", sh_type=1, sh_offset=0x88, sh_size=4, sh_addralign=1),
            SimpleNamespace(index=2, name=".shstrtab", sh_type=3, sh_offset=names_at,
                            sh_size=len(strings), sh_addralign=1),
            SimpleNamespace(index=3, name=".symtab", sh_type=2, sh_offset=symtab, sh_size=16,
                            sh_addralign=4, sh_link=4, sh_entsize=16),
            SimpleNamespace(index=4, name=".strtab", sh_type=3, sh_offset=strtab, sh_size=1, sh_addralign=1),
        ]
        for section in sections:
            section.is_alloc = False
            section.is_nobits = False
            struct.pack_into("<I", raw, sht + section.index*40, strings.index(section.name.encode()))
        def section_by_name(name):
            return next(s for s in sections if s.name == name)
        image = SimpleNamespace(data=raw, sections=sections, section=section_by_name)
        expected = {"section_table_offset": sht, "section_table_end": symtab, "section_count": 5,
                    "file_end": len(raw), "file_backed_ranges_checked": 6}
        return image, [(1, 0, 0, 0, 120, 120, 5, 4)], {"section_file_layout": expected}

    def test_section_table_aliases_and_eof_footer(self):
        elf, headers, record = self.layout_fixture()
        self.assertEqual(profile.verify_section_layout(elf, headers, record), record["section_file_layout"])
        original = elf.sections[1].sh_offset
        for offset, error in ((len(elf.data), "out of bounds"),
                              (64, "out of bounds"), (112, "aliases a LOAD"),
                              (elf.sections[2].sh_offset, "overlapping section")):
            with self.subTest(offset=offset), self.assertRaisesRegex(ValueError, error):
                elf.sections[1].sh_offset = offset
                profile.verify_section_layout(elf, headers, record)
        elf.sections[1].sh_offset = original
        elf.data.append(0)
        with self.assertRaisesRegex(ValueError, "GNU EOF"):
            profile.verify_section_layout(elf, headers, record)

    def test_wrong_canonical_filename_fails_before_launch(self):
        with self.assertRaisesRegex(ValueError, "compiler or output path"):
            profile.build_context("untouched.o", "unused.elf", self.spec,
                                  tool=lambda *_: self.fail("unexpected native call"))


if __name__ == "__main__":
    unittest.main()
