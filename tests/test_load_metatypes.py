import json
import struct
from types import SimpleNamespace
import unittest
from unittest.mock import patch

from tools import load_metatypes as profile
from tools.elf import SHN_ABS, Symbol
from tools.project import digest


def specification(record):
    return {
        'source': profile.SOURCE,
        'flags': list(profile.FLAGS),
        'symbols': {profile.SELECTED: {'kind': 'code', 'address': hex(profile.START | 1)}},
        'external_functions': record['external_functions'],
        'external_globals': record['external_globals'],
        'verification_mode': profile.MODE,
        'context': profile.CONTEXT,
        'context_sha256': profile.CONTEXT_SHA,
    }


class LoadMetatypesTests(unittest.TestCase):
    def setUp(self):
        self.record = json.loads((profile.ROOT / profile.CONTEXT).read_bytes())

    def test_bound_source_spec_and_rendered_context(self):
        spec = specification(self.record)
        record = profile.validate_spec(spec)
        rendered = profile.render(profile.expand(record))
        self.assertEqual({key: {'name': name, 'size': len(text.encode('ascii')),
                                'sha256': digest(text.encode('ascii'))}
                          for key, (name, text) in rendered.items()}, record['artifacts'])
        for field, value in (
            ('flags', [flag for flag in spec['flags'] if flag != '-fstack-protector']),
            ('context_sha256', '0' * 64),
            ('symbols', {profile.SELECTED: {'kind': 'code', 'address': hex(profile.START)}}),
        ):
            with self.subTest(field=field), self.assertRaisesRegex(ValueError, 'closed verification specification'):
                profile.validate_spec({**spec, field: value})

    def test_verified_unit_measures_only_selected_code_bytes(self):
        spec = specification(self.record)
        existing = {
            'origin': 'game', 'section': '.text', 'size': profile.SIZE, 'sha256': profile.RETAIL_BODY_SHA,
            'verification': 'got_linked_code', 'external_functions': self.record['external_functions'],
            'external_globals': self.record['external_globals'], 'context_profile': profile.PROFILE,
            'context_sha256': profile.CONTEXT_SHA,
        }
        self.assertEqual(profile.validate_unit_record(spec, existing, self.record), self.record['external_functions'])
        with self.assertRaisesRegex(ValueError, 'verification record'):
            profile.validate_unit_record(spec, {**existing, 'size': profile.SIZE + profile.STRING_SIZE}, self.record)

    def test_readonly_strings_require_exact_nul_and_interstring_padding(self):
        filename = b'./metatypes.gmap\0'
        tag = b'..\\..\\..\\project_vs2008/..\\sources\\Game\\World\\GameObjectManager.cpp\0'
        pool = filename + bytes(3) + tag
        profile.validate_strings(pool, self.record)
        for changed in (pool[:-1], pool[:17] + b'\x01' + pool[18:], pool[:-3] + b'X' + pool[-2:],
                        pool[:-1] + b'X'):
            with self.subTest(pool=changed), self.assertRaisesRegex(ValueError, 'string'):
                profile.validate_strings(changed, self.record)

    def test_absolute_helpers_require_both_exact_typed_symbols(self):
        name = '_ZN9ResStreamC1EPKci'
        address, size = 0x369ef5, 72
        static = Symbol(name, address, size, 0x12, 0, SHN_ABS, '.symtab')
        dynamic = Symbol(name, address, size, 0x12, 0, SHN_ABS, '.dynsym')
        profile.absolute_pair(SimpleNamespace(symbols=[static, dynamic]), name, address, size, 0x12)
        for entries in ([static], [static, static], [static, Symbol(name, address, size, 0x12, 0, 4, '.dynsym')],
                        [static, Symbol(name, address & ~1, size, 0x12, 0, SHN_ABS, '.dynsym')]):
            with self.subTest(entries=entries), self.assertRaisesRegex(ValueError, 'typed absolute dependency'):
                profile.absolute_pair(SimpleNamespace(symbols=entries), name, address, size, 0x12)

    def test_both_gotoff_words_reach_the_independent_string_starts(self):
        body = bytearray(profile.SIZE)
        for offset, encoding in ((12,0x4941),(14,0x4a42),(18,0x4479),(38,0x493f),
                                 (78,0x4b36),(224,0x4b14)):
            struct.pack_into('<H', body, offset, encoding)
        struct.pack_into('<10I', body, profile.LITERAL_START, 0x3d57ca, 0x2ec8, 0xfffffbb4, 0x444,
                         0xfff456d4, 0xfff456e8, 419, 0x40c, 0x2348, 0x44c)
        elf = SimpleNamespace(section=lambda name: SimpleNamespace(sh_addr=profile.GOT))
        guard = {'offset':0, 'type':21, 'width':4, 'addend':None, 'section':'.rel.dyn', 'symbol_table':'.dynsym',
                 'symbol':profile.GUARD, 'symbol_value':'0x0', 'symbol_size':0, 'symbol_binding':1,
                 'symbol_type':1, 'symbol_visibility':0, 'symbol_undefined':True, 'raw_value':'0x0'}
        table = {**guard, 'type':23, 'symbol':'', 'symbol_binding':0, 'symbol_type':0, 'raw_value':'0x651610'}
        branch_targets = [
            int(self.record['external_functions'][role[2]]['address'], 16) & ~1
            for role in self.record['roles'] if role[1] == 10
        ]
        with (patch.object(profile.retail_got, 'normalize_relocations', side_effect=([guard], [table])),
              patch.object(profile, 'retail_branch', side_effect=branch_targets),
              patch.object(profile, 'validate_plt')):
            profile.consumers(elf, body, self.record)
        for off in (292, 296):
            changed = bytearray(body)
            changed[off] ^= 4
            with self.subTest(offset=off), self.assertRaisesRegex(ValueError, 'local GOTOFF target'):
                profile.consumers(elf, changed, self.record)

    def test_complete_file_load_records_include_padding(self):
        raw = bytearray(100)
        struct.pack_into('<I', raw, 28, 52)
        struct.pack_into('<HH', raw, 42, 32, 1)
        ph = [1, 84, 0x54, 0x54, 16, 16, 4, 0x1000]
        struct.pack_into('<8I', raw, 52, *ph)
        record = {'linked_program_headers':[ph], 'linked_full_load_sha256':[[0, digest(raw[84:100])]]}
        self.assertEqual(profile.linked_loads(SimpleNamespace(data=raw), record), record['linked_full_load_sha256'])
        changed = bytearray(raw)
        changed[87] = 1
        with self.assertRaisesRegex(ValueError, 'complete file-backed LOAD'):
            profile.linked_loads(SimpleNamespace(data=changed), record)
        changed = bytearray(raw)
        struct.pack_into('<I', changed, 52 + 24, 5)
        with self.assertRaisesRegex(ValueError, 'complete linked program headers'):
            profile.linked_loads(SimpleNamespace(data=changed), record)


if __name__ == '__main__':
    unittest.main()
