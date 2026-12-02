"""Vehicle map ownership fixtures; no compilation or game/data credit."""

from dataclasses import asdict, FrozenInstanceError
import hashlib
import unittest

from tools import local_string_map as maps
from test_local_string_map import fixture as spawn_fixture


def fixture(*, output_continued=True, input_continued=True):
    result = 'Memory Configuration\n\nLinker script and memory map\n\n'
    for output, source, address, size in maps.VEHICLE_EXPECTED:
        result += output + ('\n                ' if output_continued else '    ')
        result += f'0x{address:08x} 0x{size:x}\n'
        result += f' {maps.VEHICLE_INPUT_OBJECT}({source})\n'
        result += f' {source}' + ('\n                ' if input_continued else '    ')
        result += f'0x{address:08x} 0x{size:x} {maps.VEHICLE_INPUT_OBJECT}\n'
        if output == '.vehicle_read':
            result += f'                0x{address:08x} Structs::Vehicle::Read(DataStream&)\n'
        result += '\n'
    return (result + '.dynamic 0x00673aa0 0xd0\n *(.dynamic)\n').encode()


class VehicleStringMapTests(unittest.TestCase):
    def validate(self, data):
        return maps.validate_map(data, profile=maps.VEHICLE_PROFILE)

    def reject(self, before, after):
        data = fixture()
        self.assertIn(before, data)
        with self.assertRaises(ValueError):
            self.validate(data.replace(before, after))

    def test_all_inline_continued_forms_and_frozen_zero_credit(self):
        for output in (False, True):
            for input_ in (False, True):
                raw = fixture(output_continued=output, input_continued=input_)
                evidence = self.validate(raw)
                self.assertEqual(evidence.map_sha256, hashlib.sha256(raw).hexdigest())
                self.assertEqual(evidence.profile, maps.VEHICLE_PROFILE)
                self.assertEqual(evidence.input_object, 'structs-vehicle-read.o')
                self.assertEqual([s.output_size for s in evidence.sections], [464, 68])
                self.assertEqual([s.output_address for s in evidence.sections], [0x29df78, 0x5b9218])
                self.assertEqual(asdict(evidence.credit),
                                 {'code_bytes': 0, 'data_bytes': 0, 'complete_units': 0})
                with self.assertRaises(FrozenInstanceError):
                    evidence.profile = 'other'
                with self.assertRaises(FrozenInstanceError):
                    evidence.sections[1].input_size = 66

    def test_spawn_defaults_and_profiles_stay_separate(self):
        self.assertEqual(maps.PROFILE, 'miami-local-string-v1')
        self.assertEqual(maps.INPUT_OBJECT, 'structs-spawnpoint-read.o')
        self.assertEqual(maps.EXPECTED[0][2:], (0x29dd94, 108))
        self.assertEqual(maps.EXPECTED[1][2:], (0x5b91cc, 76))
        self.assertEqual(maps.validate_map(spawn_fixture()).profile, maps.PROFILE)
        with self.assertRaises(ValueError):
            maps.validate_map(fixture())
        with self.assertRaises(ValueError):
            self.validate(spawn_fixture())
        for profile in ('', None, {}, 'vehicle', 'vehicle_read_local_string_v1'):
            with self.subTest(profile=profile), self.assertRaises(ValueError):
                maps.validate_map(fixture(), profile=profile)

    def test_mixed_profiles_reject_even_after_dynamic_output(self):
        for first, second, profile in [(fixture(), spawn_fixture(), maps.VEHICLE_PROFILE),
                                       (spawn_fixture(), fixture(), maps.PROFILE)]:
            # Strip the second header so rejection specifically proves profile isolation.
            second = second.split(b'Linker script and memory map\n\n', 1)[1]
            with self.assertRaisesRegex(ValueError, 'mixed'):
                maps.validate_map(first + second, profile=profile)

    def test_crlf_and_optional_local_label(self):
        self.validate(fixture().replace(b'\n', b'\r\n'))
        self.validate(fixture().replace(b'\n.dynamic', b' 0x005b9218 .LC0\n\n.dynamic'))
        self.reject(b'\n.dynamic', b' 0x005b9219 .LC0\n\n.dynamic')

    def test_exact_addresses_and_complete68byte_pool_extent(self):
        for before, after in [(b'0x0029df78', b'0x0029df7a'),
                              (b'0x005b9218', b'0x005b91cc'),
                              (b'0x1d0', b'0x1ce'), (b'0x44', b'0x42'),
                              (b'0x44', b'0x46')]:
            self.reject(before, after)

    def test_only_canonical_basename_not_research_paths_archives_or_wildcards(self):
        for value in (b'vehicle.o', b'structs-spawnpoint-read.o', b'other.o',
                      b'path/structs-vehicle-read.o', b'C:\\tmp\\structs-vehicle-read.o',
                      b'archive.a(structs-vehicle-read.o)', b'*',
                      b'structs-vehicle-read.o.extra'):
            self.reject(b'structs-vehicle-read.o', value)

    def test_no_extra_zero_sized_contributors_fill_or_duplicate_rows(self):
        for row in (b' .rodata.extra 0x005b925c 0x0 other.o\n',
                    b' *fill* 0x005b925a 0x2 00\n',
                    b' .rodata.str1.4 0x005b9218 0x44 structs-vehicle-read.o\n',
                    b' structs-vehicle-read.o(.rodata.str1.4)\n',
                    b'.vehicle_filename 0x005b9218 0x44\n'):
            self.reject(b'\n.dynamic', row + b'\n.dynamic')

    def test_exact_selected_section_and_public_symbol_identity(self):
        for before, after in [(b'.vehicle_read', b'.vehicle_read.extra'),
                              (b'.vehicle_filename', b'.spawn_filename'),
                              (b'.rodata.str1.4)', b'.rodata.str1.4*)'),
                              (b'.text._ZN7Structs7Vehicle4ReadER10DataStream)', b'.text.other)'),
                              (b'Structs::Vehicle::Read(DataStream&)', b'Structs::SpawnPoint::Read(DataStream&)'),
                              (b' .rodata.str1.4\n', b' .rodata.other\n')]:
            self.reject(before, after)
        self.reject(b'                0x0029df78 Structs::Vehicle::Read(DataStream&)\n', b'')

    def test_bad_input_type_encoding_marker_and_partial_rows(self):
        for value in (None, fixture().decode(), bytearray(fixture()), b'\xff', b'\0' + fixture(),
                      fixture().replace(b'Linker script and memory map', b'other'),
                      fixture().replace(b'                0x005b9218 0x44 structs-vehicle-read.o', b'')):
            with self.assertRaises(ValueError):
                self.validate(value)


if __name__ == '__main__':
    unittest.main()
