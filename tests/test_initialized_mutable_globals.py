"""Pure fixed-table storage/replay fixtures; no retail image or ARM tools."""

import copy
from dataclasses import replace
from pathlib import Path
import struct
import tempfile
import unittest
from unittest.mock import patch
from zipfile import ZipFile

from tools import initialized_mutable_globals as im
from tools import project
from tools.elf import ElfFile, Section, Symbol
from tools.project import Relocation, digest


def fixture():
    # Synthetic framing and initializer, not copied retail payload. Other ELF
    # tables are represented by the same simple parsed objects as legacy tests.
    raw = bytearray(0x681000)
    raw[:7] = b'\x7fELF\x01\x01\x01'
    struct.pack_into('<HH', raw, 16, 3, 40)
    struct.pack_into('<I', raw, 28, 52)
    struct.pack_into('<I', raw, 36, 0x05000002)
    struct.pack_into('<HH', raw, 42, 32, 5)
    struct.pack_into('<8I', raw, 52 + 2 * 32, *im._LOAD_ROW)
    raw[0x6763f8] = 0xff
    sections = [Section(i, '' if i == 0 else f'.unused{i}',
                        0, 0, 0, 0, 0, 0, 0, 0, 0) for i in range(16)]
    sections[3] = Section(3, '.symtab', 2, 0, 0, 0, 0, 0, 0, 4, 16)
    sections[4] = Section(4, '.dynsym', 11, 2, 0x2000, 0, 16, 0, 0, 4, 16)
    sections[15] = Section(15, '.data', 1, 3, 0x677238, 0x676238,
                           40472, 0, 0, 4, 0)
    symbols = [Symbol(im.GLOBAL, 0x6773f8, 256, 0x11, 0, 15, table=table)
               for table in ('.symtab', '.dynsym')]
    return ElfFile('synthetic-retail.so', bytes(raw), e_type=3, e_machine=40,
                   e_flags=0x05000002, sections=sections, symbols=symbols)


def change_load(elf, index=2, **values):
    fields = ('kind', 'fileoff', 'va', 'physical', 'stored', 'memory', 'flags', 'alignment')
    raw = bytearray(elf.data)
    row = list(struct.unpack_from('<8I', raw, 52 + index * 32))
    for name, value in values.items():
        row[fields.index(name)] = value
    struct.pack_into('<8I', raw, 52 + index * 32, *row)
    elf.data = bytes(raw)


class InitializedMutableGlobalsTests(unittest.TestCase):
    def setUp(self):
        self.elf = fixture()
        self.disk = self.elf.data
        self.pin = patch.object(im, 'RETAIL_SHA256', digest(self.elf.data))
        self.pin.start()
        self.addCleanup(self.pin.stop)
        self.reader = patch.object(im, 'retail_blob', side_effect=lambda path: self.disk).start()
        self.addCleanup(patch.stopall)
        self.reloc = patch.object(im, 'relocations', return_value=iter(())).start()

    def describe(self, elf=None, **kwargs):
        return im.describe_global(self.elf if elf is None else elf, im.GLOBAL, **kwargs)

    def deep_reject(self, elf, message):
        # Test-only whole-image/extraction pins let structural guards execute.
        # Raw load-header and initializer pins remain real and unmodified.
        with patch.object(im, 'RETAIL_SHA256', digest(elf.data)), \
             patch.object(im, 'retail_blob', return_value=elf.data):
            with self.assertRaisesRegex(ValueError, message):
                self.describe(elf)

    def test_positive_deterministic_unmodified_closed_record_no_payload(self):
        before = copy.deepcopy(self.elf)
        with patch.object(ElfFile, 'read_at', side_effect=AssertionError('use proved file offset')):
            result = self.describe()
        self.assertEqual(self.elf, before)
        self.assertEqual(result['address'], '0x6773f8')
        self.assertEqual(result['size'], 256)
        self.assertEqual(result['relocations'], [])
        self.assertEqual(result['storage']['kind'], 'initialized_mutable')
        self.assertEqual(result['storage']['runtime_values'], 'unasserted')
        self.assertEqual(result['storage']['symbol_offset'], '0x1c0')
        self.assertEqual(result['storage']['load_segment']['index'], 2)
        self.assertEqual(self.reader.call_count, 2)
        self.assertIsNone(im.validate_descriptor(im.GLOBAL, result))
        self.assertEqual(result, self.describe())
        self.assertFalse(any(k in result for k in ('payload', 'runtime_value', 'credit')))
        result['storage']['load_segment']['index'] = 99
        self.assertEqual(self.describe()['storage']['load_segment']['index'], 2)

    def test_unknown_names_profiles_and_cross_storage_registration_reject(self):
        result = self.describe()
        for name, profile in [(im.GLOBAL, 'application_instance_nobits_v1'),
                              ('gApplication', im.PROFILE), ('same-value-alias', im.PROFILE),
                              (im.GLOBAL, None), (im.GLOBAL, {}), (False, im.PROFILE)]:
            with self.subTest(name=name, profile=profile):
                with self.assertRaises(ValueError):
                    im.describe_global(self.elf, name, profile=profile)
                with self.assertRaises(ValueError):
                    im.validate_descriptor(name, result, profile=profile)

    def test_replay_has_no_file_or_payload_dependency(self):
        result = self.describe()
        with patch.object(im, 'retail_blob', side_effect=AssertionError('no retail access')), \
             patch.object(im, '_describe_global', side_effect=AssertionError('no ELF proof')):
            im.validate_descriptor(im.GLOBAL, result)

    def test_descriptor_rejects_every_extra_or_wrong_typed_field(self):
        result = self.describe()
        def walk(value, route=()):
            for key, item in value.items():
                yield route + (key,), item
                if type(item) is dict:
                    yield from walk(item, route + (key,))
        for route, item in walk(result):
            replacements = [None]
            if type(item) is int:
                replacements += [float(item), bool(item)]
            for replacement in replacements:
                trial = copy.deepcopy(result)
                container = trial
                for key in route[:-1]:
                    container = container[key]
                container[route[-1]] = replacement
                with self.subTest(route=route, value=replacement), self.assertRaises(ValueError):
                    im.validate_descriptor(im.GLOBAL, trial)
        for route in ((), ('storage',), ('storage', 'load_segment')):
            for key, value in [('payload', 'ff00'), ('runtime_value', 255),
                               ('credit', 256), ('expected_hash', 'self-asserted')]:
                trial = copy.deepcopy(result)
                container = trial
                for part in route:
                    container = container[part]
                container[key] = value
                with self.assertRaises(ValueError):
                    im.validate_descriptor(im.GLOBAL, trial)

    def test_changed_whole_image_rejects_before_file_read(self):
        self.elf.data += b'changed'
        with self.assertRaisesRegex(ValueError, 'pinned retail'):
            self.describe()
        self.reader.assert_not_called()

    def test_parsed_disk_mismatch_and_reader_failure_reject(self):
        self.disk += b'changed on disk'
        with self.assertRaisesRegex(ValueError, 'snapshot'):
            self.describe()
        with patch.object(im, 'retail_blob', side_effect=OSError('missing file')):
            with self.assertRaises(ValueError):
                self.describe()

    def test_final_disk_and_parsed_snapshot_joins(self):
        for target in ('disk', 'parsed', 'path'):
            elf = copy.deepcopy(self.elf)
            def mutate(_):
                if target == 'disk':
                    self.disk += b'late disk mutation'
                elif target == 'parsed':
                    elf.data += b'late parsed mutation'
                else:
                    elf.path = 'another-original.so'
                return iter(())
            with patch.object(im, 'relocations', side_effect=mutate):
                with self.subTest(target=target), self.assertRaisesRegex(ValueError, 'changed during proof'):
                    self.describe(elf)
            self.disk = self.elf.data

    def test_real_file_and_apk_extraction_snapshot_boundary(self):
        # The production extraction routine remains in use; only its fixed
        # retail image pin is replaced inside this synthetic test process.
        with tempfile.TemporaryDirectory() as folder:
            for suffix in ('.so', '.apk'):
                path = Path(folder) / ('fixture' + suffix)
                if suffix == '.apk':
                    with ZipFile(path, 'w') as archive:
                        archive.writestr('lib/armeabi/libGangster2.so', self.elf.data)
                else:
                    path.write_bytes(self.elf.data)
                elf = copy.deepcopy(self.elf)
                elf.path = str(path)
                with patch.object(im, 'retail_blob', project.retail_blob), \
                     patch.dict(project.CONFIG, {'retail_sha256': digest(elf.data)}):
                    self.describe(elf)
            with ZipFile(path, 'a') as archive:
                archive.writestr('lib/armeabi-v7a/libGangster2.so', self.elf.data)
            with patch.object(im, 'retail_blob', project.retail_blob), \
                 patch.dict(project.CONFIG, {'retail_sha256': digest(elf.data)}):
                with self.assertRaisesRegex(ValueError, 'exactly one'):
                    self.describe(elf)

    def test_actual_and_parsed_arm_headers_and_exact_flags(self):
        for field, value in [('e_type', 1), ('e_type', 3.0), ('e_machine', 8),
                             ('e_flags', 0x05000402), ('e_flags', 0x04000002)]:
            elf = copy.deepcopy(self.elf)
            setattr(elf, field, value)
            with self.subTest(field=field, value=value), self.assertRaises(ValueError):
                self.describe(elf)
        for offset, fmt, value in [(16, '<H', 1), (18, '<H', 8), (36, '<I', 0x05000402)]:
            elf = copy.deepcopy(self.elf)
            raw = bytearray(elf.data)
            struct.pack_into(fmt, raw, offset, value)
            elf.data = bytes(raw)
            self.deep_reject(elf, 'headers differ')

    def test_unique_global_in_both_actual_symbol_tables(self):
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
            elf.sections[index].name = '.substitute'
            with self.assertRaises(ValueError):
                self.describe(elf)

    def test_symbol_address_extent_binding_visibility_and_strict_types(self):
        for field, value in [('st_value', 0x6773f9), ('st_value', 0x677238),
                             ('st_size', 255), ('st_size', 257), ('st_size', 256.0),
                             ('st_info', 0x21), ('st_info', 0x12), ('st_other', False),
                             ('st_other', 2), ('st_other', 4), ('st_shndx', 0),
                             ('st_shndx', True), ('st_shndx', 0xfff1)]:
            for index in (0, 1):
                elf = copy.deepcopy(self.elf)
                setattr(elf.symbols[index], field, value)
                with self.subTest(field=field, value=value, table=index), self.assertRaises(ValueError):
                    self.describe(elf)

    def test_exact_allocated_writable_progbits_section(self):
        for field, value in [('sh_type', 8), ('sh_type', 1.0), ('sh_flags', 2),
                             ('sh_flags', 7), ('sh_addr', 0x677239), ('sh_size', 128),
                             ('sh_size', 40473), ('sh_addralign', 8), ('index', 14),
                             ('sh_link', False), ('sh_offset', -1)]:
            elf = copy.deepcopy(self.elf)
            setattr(elf.sections[15], field, value)
            with self.subTest(field=field, value=value), self.assertRaises(ValueError):
                self.describe(elf)
        elf = copy.deepcopy(self.elf)
        elf.sections.append(replace(elf.sections[15], index=16))
        with self.assertRaisesRegex(ValueError, 'unique .data'):
            self.describe(elf)

    def test_allocated_section_overlap_even_outside_selected_symbol(self):
        for address in (0x677238, 0x6773f7, 0x6773f8, 0x68104f):
            elf = copy.deepcopy(self.elf)
            elf.sections.append(Section(16, '.overlap', 1, 3, address, 0, 2, 0, 0, 1, 0))
            with self.subTest(address=address), self.assertRaisesRegex(ValueError, 'allocated section overlaps'):
                self.describe(elf)

    def test_named_alias_including_zero_size_or_cross_boundary_rejects(self):
        for address, size, kind in [(0x6773f8, 0, 0), (0x6773f7, 2, 1),
                                    (0x6774f7, 4, 2), (0x6773f8, 256, 6)]:
            elf = copy.deepcopy(self.elf)
            elf.symbols.append(Symbol('same-address-wrong-name', address, size, 0x10 | kind, 0, 15))
            with self.subTest(address=address, size=size), self.assertRaisesRegex(ValueError, 'named symbol overlaps'):
                self.describe(elf)
        self.elf.symbols += [Symbol('before', 0x6773f4, 4, 0x11, 0, 15),
                             Symbol('after', 0x6774f8, 4, 0x11, 0, 15)]
        self.describe()

    def test_all_effective_relocations_and_cross_boundary_widths(self):
        for address, width, kind in [(0x6773f8, 4, 23), (0x6773f5, 4, 21),
                                     (0x6774f7, 8, 13), (0x6773f8, 256, 20),
                                     (0x6773f8, 1, 255)]:
            site = Relocation('.rel.dyn', '.dynsym', None, address, kind, 0, None, width)
            with patch.object(im, 'relocations', return_value=iter([site])):
                with self.subTest(address=address, kind=kind), self.assertRaisesRegex(ValueError, 'effective relocation touches'):
                    self.describe()
        outside = [Relocation('.rel.dyn', '.dynsym', None, 0x6759fc, 23, 0, None),
                   Relocation('.rel.dyn', '.dynsym', None, 0x6773f4, 23, 0, None),
                   Relocation('.rel.dyn', '.dynsym', None, 0x6774f8, 23, 0, None)]
        with patch.object(im, 'relocations', return_value=iter(outside)):
            self.describe()

    def test_duplicate_and_split_loader_ownership_deep_guards(self):
        elf = copy.deepcopy(self.elf)
        change_load(elf, 1, **dict(zip(('kind', 'fileoff', 'va', 'physical', 'stored', 'memory', 'flags', 'alignment'), im._LOAD_ROW)))
        self.deep_reject(elf, 'ambiguous or missing')
        elf = copy.deepcopy(self.elf)
        change_load(elf, stored=0x677478 - 0x63cbdc, memory=0x677478 - 0x63cbdc)
        change_load(elf, 1, kind=1, fileoff=0x676478, va=0x677478, physical=0x677478,
                    stored=128, memory=128, flags=6, alignment=1)
        self.deep_reject(elf, 'ambiguous or missing')

    def test_partial_storage_zero_fill_readonly_and_missing_loader_deep_guards(self):
        for changes in [dict(stored=0x6773f8 - 0x63cbdc),
                        dict(stored=0x6774f7 - 0x63cbdc), dict(flags=4), dict(kind=0)]:
            elf = copy.deepcopy(self.elf)
            change_load(elf, **changes)
            self.deep_reject(elf, 'wholly stored|missing stored')

    def test_loader_bounds_alignment_and_program_header_framing(self):
        for changes in [dict(stored=0xffffffff), dict(memory=0xffffffff),
                        dict(alignment=3), dict(fileoff=0x63bbdd)]:
            elf = copy.deepcopy(self.elf)
            change_load(elf, **changes)
            self.deep_reject(elf, 'invalid initialized-mutable PT_LOAD')
        for offset, value in [(28, 56), (42, 31), (44, 6)]:
            elf = copy.deepcopy(self.elf)
            raw = bytearray(elf.data)
            struct.pack_into('<I' if offset == 28 else '<H', raw, offset, value)
            elf.data = bytes(raw)
            self.deep_reject(elf, 'program-header table differs')

    def test_section_to_segment_congruence_and_exact_header_pin_deep_guards(self):
        elf = copy.deepcopy(self.elf)
        elf.sections[15].sh_offset += 4
        self.deep_reject(elf, 'file offsets are incongruent')
        elf = copy.deepcopy(self.elf)
        change_load(elf, stored=im._LOAD_ROW[4] - 4)
        self.deep_reject(elf, 'load header differs')
        elf = copy.deepcopy(self.elf)
        change_load(elf, physical=im._LOAD_ROW[3] + 4)
        self.deep_reject(elf, 'load header differs')

    def test_initializer_hash_is_file_evidence_not_runtime_all_ff_substitution(self):
        elf = copy.deepcopy(self.elf)
        raw = bytearray(elf.data)
        raw[0x6763f8:0x6764f8] = b'\xff' * 256
        elf.data = bytes(raw)
        self.deep_reject(elf, 'initial-file digest differs')
        result = self.describe()
        trial = copy.deepcopy(result)
        trial['storage']['initial_file_sha256'] = digest(b'\xff' * 256)
        with self.assertRaises(ValueError):
            im.validate_descriptor(im.GLOBAL, trial)
        trial = copy.deepcopy(result)
        trial['storage']['runtime_values'] = 'equal_to_initial_file'
        with self.assertRaises(ValueError):
            im.validate_descriptor(im.GLOBAL, trial)


if __name__ == '__main__':
    unittest.main()
