"""Pure closed gApplication storage fixtures; no retail bytes or toolchain."""

import copy
from dataclasses import replace
import unittest
from unittest.mock import patch

from tools import nobits_globals as ng
from tools.elf import ElfFile, Section, Symbol
from tools.project import Relocation, digest


def fixture():
    raw = b'fixture bytes are not a NOBITS payload'
    sections = [Section(0, '', 0, 0, 0, 0, 0, 0, 0, 0, 0),
        Section(1, '.bss', 8, 3, 0x681050, 0, 4593584, 0, 0, 8, 0),
        Section(2, '.text', 1, 6, 0x1000, 0, 4, 0, 0, 4, 0),
        Section(3, '.symtab', 2, 0, 0, 0, 0, 0, 0, 4, 16),
        Section(4, '.dynsym', 11, 2, 0x2000, 0, 16, 0, 0, 4, 16)]
    symbols = [Symbol('gApplication', 0x6813bc, 4, 0x11, 0, 1, table=table)
               for table in ('.symtab', '.dynsym')]
    return ElfFile('fixture', raw, e_type=3, e_machine=40, e_flags=0x05000002,
                   sections=sections, symbols=symbols)


class NobitsGlobalsTests(unittest.TestCase):
    def setUp(self):
        self.elf = fixture()
        self.pin = patch.object(ng, 'RETAIL_SHA256', digest(self.elf.data))
        self.pin.start()
        self.addCleanup(self.pin.stop)
        self.relocations = patch.object(ng, 'relocations', return_value=iter(()))
        self.relocations.start()
        self.addCleanup(self.relocations.stop)

    def describe(self, elf=None):
        return ng.describe_global(self.elf if elf is None else elf, 'gApplication')

    def test_positive_deterministic_unmodified_without_reading_payload(self):
        before = copy.deepcopy(self.elf)
        with patch.object(ElfFile, 'read_at', side_effect=AssertionError('no payload read')):
            descriptor = self.describe()
        self.assertEqual(self.elf, before)
        self.assertEqual(descriptor, {
            'address': '0x6813bc', 'size': 4, 'binding': 1, 'type': 1,
            'visibility': 0, 'relocations': [], 'storage': {
                'kind': 'elf_nobits', 'section': '.bss', 'section_type': 8,
                'section_flags': 3, 'section_address': '0x681050',
                'section_size': 4593584, 'section_alignment': 8, 'symbol_offset': '0x36c'}})
        self.assertIsNone(ng.validate_descriptor('gApplication', descriptor))
        self.assertNotIn('sha256', descriptor)
        self.assertNotIn('credit', descriptor)
        descriptor['storage']['section_size'] = 0
        self.assertEqual(self.describe()['storage']['section_size'], 4593584)
        # A meaningless file offset cannot become a NOBITS payload read.
        self.elf.sections[1].sh_offset = 999999
        self.assertEqual(self.describe(), ng.describe_global(before, 'gApplication'))

    def test_closed_name_profile_and_replay_need_no_retail(self):
        descriptor = self.describe()
        for name, profile in [('other', ng.PROFILE), ('gApplication', 'miami-got-v1'),
                              ('gApplication', 'vehicle'), ('gApplication', None),
                              ('gApplication', {}), (None, ng.PROFILE)]:
            with self.subTest(name=name, profile=profile):
                with self.assertRaises(ValueError):
                    ng.describe_global(self.elf, name, profile=profile)
                with self.assertRaises(ValueError):
                    ng.validate_descriptor(name, descriptor, profile=profile)
        with patch.object(ng, '_describe_global', side_effect=AssertionError('no retail access')):
            self.assertIsNone(ng.validate_descriptor('gApplication', descriptor))

    def test_retail_header_and_full_image_pin(self):
        for field, value in [('e_type', 1), ('e_machine', 8), ('e_flags', 0x04000002),
                             ('e_flags', 0x05000402), ('e_type', 3.0)]:
            elf = copy.deepcopy(self.elf)
            setattr(elf, field, value)
            with self.subTest(field=field), self.assertRaises(ValueError):
                self.describe(elf)
        self.elf.data += b'changed image'
        with self.assertRaisesRegex(ValueError, 'pinned'):
            self.describe()

    def test_unique_actual_symtab_and_dynsym_identity(self):
        for table in ('.symtab', '.dynsym'):
            elf = copy.deepcopy(self.elf)
            elf.symbols = [s for s in elf.symbols if s.table != table]
            with self.assertRaises(ValueError):
                self.describe(elf)
            elf = copy.deepcopy(self.elf)
            elf.symbols.append(copy.deepcopy(next(s for s in elf.symbols if s.table == table)))
            with self.assertRaises(ValueError):
                self.describe(elf)
        for index in (3, 4):
            elf = copy.deepcopy(self.elf)
            elf.sections[index].name = '.fake'
            with self.assertRaises(ValueError):
                self.describe(elf)
        self.elf.symbols[1].table = '.fake'
        with self.assertRaises(ValueError):
            self.describe()

    def test_exact_symbol_address_size_binding_type_visibility_and_extent(self):
        changes = [('st_value', 0x6813bd), ('st_value', 0x681050), ('st_value', 0x68104f),
            ('st_size', 0), ('st_size', 8), ('st_size', 4.0), ('st_info', 0x21),
            ('st_info', 0x12), ('st_info', 1), ('st_other', 2), ('st_other', False),
            ('st_shndx', 0), ('st_shndx', 0xfff1), ('st_shndx', 2), ('st_shndx', True)]
        for field, value in changes:
            for index in (0, 1):
                elf = copy.deepcopy(self.elf)
                setattr(elf.symbols[index], field, value)
                with self.subTest(field=field, value=value, table=index), self.assertRaises(ValueError):
                    self.describe(elf)

    def test_exact_nobits_section_and_canonical_indices(self):
        changes = [('name', '.other'), ('sh_type', 1), ('sh_type', 8.0), ('sh_flags', 2),
            ('sh_flags', 7), ('sh_addr', 0x681054), ('sh_addr', -1), ('sh_size', 4),
            ('sh_size', 4593588), ('sh_size', 0x100000000), ('sh_addralign', 4), ('index', 2)]
        for field, value in changes:
            elf = copy.deepcopy(self.elf)
            setattr(elf.sections[1], field, value)
            with self.subTest(field=field, value=value), self.assertRaises(ValueError):
                self.describe(elf)
        self.elf.sections.append(replace(self.elf.sections[1], index=5))
        with self.assertRaises(ValueError):
            self.describe()

    def test_no_overlapping_allocated_sections_or_symbol_aliases(self):
        for address in (0x681050, 0x6813ba, 0x6813bc, 0x6813bf):
            elf = copy.deepcopy(self.elf)
            elf.sections.append(Section(5, '.alias', 1, 3, address, 0, 4, 0, 0, 4, 0))
            with self.subTest(address=address), self.assertRaises(ValueError):
                self.describe(elf)
        for address, size, kind in [(0x6813bc, 0, 0), (0x6813bc, 0, 1),
                                    (0x6813ba, 4, 1), (0x6813bf, 4, 2)]:
            elf = copy.deepcopy(self.elf)
            elf.symbols.append(Symbol('alias', address, size, 0x10 | kind, 0, 1))
            with self.subTest(address=address, size=size), self.assertRaises(ValueError):
                self.describe(elf)
        # Adjacent real objects do not overlap the four-byte singleton.
        self.elf.symbols += [Symbol('before', 0x6813b8, 4, 0x11, 0, 1),
                             Symbol('after', 0x6813c0, 4, 0x11, 0, 1)]
        self.describe()

    def test_effective_relocations_and_cross_boundary_touches_reject(self):
        for address, width, kind in [(0x6813bc, 4, 23), (0x6813ba, 4, 23),
                                     (0x6813bf, 4, 21), (0x6813bc, 1, 255)]:
            site = Relocation('.rel.dyn', '.dynsym', None, address, kind, 0, None, width)
            with patch.object(ng, 'relocations', return_value=iter([site])):
                with self.subTest(address=address), self.assertRaises(ValueError):
                    self.describe()
        outside = [Relocation('.rel.dyn', '.dynsym', None, 0x67507c, 23, 0, None),
                   Relocation('.rel.dyn', '.dynsym', None, 0x6813b8, 23, 0, None),
                   Relocation('.rel.dyn', '.dynsym', None, 0x6813c0, 23, 0, None)]
        with patch.object(ng, 'relocations', return_value=iter(outside)):
            self.describe()

    def test_replay_rejects_fake_hash_payload_runtime_claims_and_field_mutations(self):
        base = self.describe()
        for key, value in [('sha256', digest(b'\0' * 4)), ('payload', '00000000'),
                           ('runtime_value', 0), ('credit', 4)]:
            trial = copy.deepcopy(base)
            trial[key] = value
            with self.subTest(key=key), self.assertRaises(ValueError):
                ng.validate_descriptor('gApplication', trial)
        for container in (None, 'storage'):
            original = base if container is None else base['storage']
            for key, value in original.items():
                trial = copy.deepcopy(base)
                destination = trial if container is None else trial['storage']
                destination[key] = None
                with self.subTest(container=container, key=key), self.assertRaises(ValueError):
                    ng.validate_descriptor('gApplication', trial)
        for container, key, value in [(None, 'visibility', False), (None, 'size', 4.0),
            (None, 'binding', True), ('storage', 'section_type', 8.0),
            ('storage', 'section_flags', 3.0), ('storage', 'section_alignment', 8.0),
            ('storage', 'symbol_offset', '876')]:
            trial = copy.deepcopy(base)
            (trial if container is None else trial[container])[key] = value
            with self.assertRaises(ValueError):
                ng.validate_descriptor('gApplication', trial)


if __name__ == '__main__':
    unittest.main()
