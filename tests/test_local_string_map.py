"""Pure fixtures for sole selected-section ownership in GNU ld2.19 maps."""

from dataclasses import FrozenInstanceError, asdict
import hashlib
import unittest

from tools import local_string_map as maps


def fixture(*, output_continued=True, input_continued=True):
    result = 'Memory Configuration\n\nLinker script and memory map\n\n'
    for output, source, address, size in maps.EXPECTED:
        result += output + ('\n                ' if output_continued else '    ')
        result += f'0x{address:08x} 0x{size:x}\n'
        result += f' {maps.INPUT_OBJECT}({source})\n'
        result += f' {source}' + ('\n                ' if input_continued else '    ')
        result += f'0x{address:08x} 0x{size:x} {maps.INPUT_OBJECT}\n'
        if output == '.spawn_read':
            result += f'                0x{address:08x} Structs::SpawnPoint::Read(DataStream&)\n'
        result += '\n'
    return (result + '.dynamic 0x00673aa0 0xd0\n *(.dynamic)\n').encode()


class LocalStringMapTests(unittest.TestCase):
    def reject(self, before, after):
        original=fixture()
        self.assertIn(before,original)
        with self.assertRaises(ValueError):
            maps.validate_map(original.replace(before,after))

    def test_inline_and_continued_headers_and_input_rows(self):
        for output in (False,True):
            for input_ in (False,True):
                data=fixture(output_continued=output,input_continued=input_)
                result=maps.validate_map(data)
                self.assertEqual(result.map_sha256,hashlib.sha256(data).hexdigest())
                self.assertEqual(result.input_object,maps.INPUT_OBJECT)
                self.assertEqual([s.output_size for s in result.sections],[108,76])
                self.assertEqual(asdict(result.credit),{'code_bytes':0,'data_bytes':0,'complete_units':0})
                with self.assertRaises(FrozenInstanceError):result.profile='other'
                with self.assertRaises(FrozenInstanceError):result.sections[0].input_size=0

    def test_accepts_crlf_and_optional_retained_local_label(self):
        data=fixture().replace(b'\n',b'\r\n')
        maps.validate_map(data)
        data=fixture().replace(b'\n.dynamic',b' 0x005b91cc .LC0\n\n.dynamic')
        maps.validate_map(data)

    def test_unknown_profile_type_marker_and_encoding(self):
        for profile in ('',None,'miami-got-v1','candidate2'):
            with self.assertRaises(ValueError):maps.validate_map(fixture(),profile=profile)
        for data in (fixture().decode(),bytearray(fixture()),None,b'\xff',b'\0'+fixture(),
                     fixture().replace(b'Linker script and memory map',b'other'),
                     fixture()+b'Linker script and memory map'):
            with self.assertRaises(ValueError):maps.validate_map(data)

    def test_wrong_output_names_and_suffix_or_interior_matches(self):
        for output in (b'.spawn_read',b'.spawn_filename'):
            for changed in (output+b'.extra',b'prefix'+output,output[1:]):
                self.reject(output,changed)

    def test_wrong_output_or_input_addresses_and_sizes(self):
        for before,after in ((b'0x0029dd94',b'0x0029dd96'),(b'0x005b91cc',b'0x005b91cd'),
                             (b'0x6c',b'0x6a'),(b'0x4c',b'0x4d')):
            self.reject(before,after)
        data=fixture()
        for old,new in ((b'0x0029dd94',b'0x0029dd90'),(b'0x6c',b'0x68')):
            # Change only the input contribution, leaving output extent intact.
            target=b'                '+old+b' '+(b'0x6c' if old.startswith(b'0x0029') else b'')
            if old.startswith(b'0x0029'):
                mutated=data.replace(target,target.replace(old,new),1)
            else:
                mutated=data.replace(b'0x0029dd94 0x6c '+maps.INPUT_OBJECT.encode(),
                                     b'0x0029dd94 0x68 '+maps.INPUT_OBJECT.encode())
            with self.assertRaises(ValueError):maps.validate_map(mutated)

    def test_duplicate_outputs_selectors_rows_or_symbol_lines(self):
        data=fixture()
        for row in (b'.spawn_filename\n 0x005b91cc 0x4c\n',
                    (f' {maps.INPUT_OBJECT}(.rodata.str1.4)\n').encode(),
                    (f' .rodata.str1.4 0x005b91cc 0x4c {maps.INPUT_OBJECT}\n').encode(),
                    b' 0x005b91cc .LC0\n 0x005b91cc .LC0\n'):
            mutated=data.replace(b'\n.dynamic',b'\n'+row+b'\n.dynamic')
            with self.assertRaises(ValueError):maps.validate_map(mutated)

    def test_canonical_basename_only_no_research_path_archive_or_suffix(self):
        for value in (b'spawn.o',b'other.o',b'path/structs-spawnpoint-read.o',
                      b'C:\\tmp\\structs-spawnpoint-read.o',b'lib.a(structs-spawnpoint-read.o)',
                      b'prefix-structs-spawnpoint-read.o',b'structs-spawnpoint-read.o.extra'):
            self.reject(maps.INPUT_OBJECT.encode(),value)

    def test_wrong_or_wildcard_selector_and_input_section(self):
        for before,after in ((b'.rodata.str1.4)',b'.rodata.str1.4*)'),
            (b'.rodata.str1.4)',b'.rodata.other)'),
            (b'structs-spawnpoint-read.o(',b'*('),
            (b'.text._ZN7Structs10SpawnPoint4ReadER10DataStream)',b'.text.other)'),
            (b' .rodata.str1.4\n',b' .rodata.str1.4.suffix\n')):
            self.reject(before,after)

    def test_other_contributors_even_zero_sized_and_fills_reject(self):
        for row in (b' .rodata.other 0x005b9218 0x0 other.o\n',
                    b' .rodata.str1.4 0x005b9218 0x0 structs-spawnpoint-read.o\n',
                    b' *fill* 0x005b91cc 0x4c 00\n',b' . = 0x005b9218\n',
                    b' 0x005b91cc PROVIDE (x = .)\n',b' arbitrary unknown row\n'):
            with self.assertRaises(ValueError):
                maps.validate_map(fixture().replace(b'\n.dynamic',b'\n'+row+b'\n.dynamic'))

    def test_missing_selector_row_symbol_or_continuation_rejects(self):
        data=fixture()
        for row in (f' {maps.INPUT_OBJECT}(.rodata.str1.4)\n',
                    ' .rodata.str1.4\n',
                    f'                0x005b91cc 0x4c {maps.INPUT_OBJECT}\n',
                    '                0x0029dd94 Structs::SpawnPoint::Read(DataStream&)\n'):
            with self.assertRaises(ValueError):maps.validate_map(data.replace(row.encode(),b''))
        with self.assertRaises(ValueError):maps.validate_map(data.replace(b' .rodata.str1.4\n',b' .rodata.str1.4\n\n'))

    def test_rejects_extra_tokens_or_header_shapes(self):
        self.reject(b'0x005b91cc 0x4c\n',b'0x005b91cc 0x4c load address 0x7\n')
        self.reject(b'0x005b91cc 0x4c structs-spawnpoint-read.o',b'0x005b91cc 0x4c structs-spawnpoint-read.o extra')
        self.reject(b'0x0029dd94 Structs::SpawnPoint::Read(DataStream&)',b'0x0029dd95 Structs::SpawnPoint::Read(DataStream&)')


if __name__=='__main__':
    unittest.main()
