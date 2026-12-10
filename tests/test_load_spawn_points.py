import copy
import struct
from types import SimpleNamespace
import unittest
from unittest.mock import patch

from tools import build, load_spawn_points as profile


class LoadSpawnPointsTests(unittest.TestCase):
    def test_selected_symbol_cannot_fall_back_to_other_modes(self):
        spec = {'symbols': {profile.SELECTED: {'kind': 'code', 'address': '0x29f029'}}}
        for mode in ('default', build.GOT_MODE, build.LOCAL_STRING_MODE):
            with self.subTest(mode=mode), self.assertRaisesRegex(ValueError, 'dedicated verification profile'):
                build.verification_mode({**spec, 'verification_mode': mode})
        self.assertEqual(build.verification_mode({**spec, 'verification_mode': profile.MODE}), profile.MODE)
        with self.assertRaisesRegex(ValueError, 'dedicated verification profile'):
            build.verification_mode({'symbols': {'unrelated': {}}, 'verification_mode': profile.MODE})

    def test_closed_flags_dependencies_and_context(self):
        spec = build.CONFIG['units'][profile.UNIT]
        record = profile.validate_spec(spec)
        self.assertEqual(record['profile'], profile.PROFILE)
        variants = []
        reduced = copy.deepcopy(spec)
        reduced['flags'].remove('-fstack-protector')
        variants.append(reduced)
        reduced = copy.deepcopy(spec)
        reduced['external_functions'][profile.FAILURE]['plt_got'] = '0x673d14'
        variants.append(reduced)
        reduced = copy.deepcopy(spec)
        reduced['external_globals'][profile.VTABLE]['address'] = '0x651618'
        variants.append(reduced)
        for changed in variants:
            with self.subTest(spec=changed), self.assertRaisesRegex(ValueError, 'closed verification specification'):
                profile.validate_spec(changed)

    def test_guard_has_dynamic_import_identity(self):
        body = bytearray(profile.SIZE)
        struct.pack_into('<6I', body, 200, 0x3d4b48, 0x2ec8, 0xfffffbc4, 0x434, 0x2348, 0x43c)
        struct.pack_into('<HH', body, 194, 0xf7df, 0xebb2)
        image = SimpleNamespace(section=lambda name: SimpleNamespace(sh_addr=0x673b88))
        guard = {'type': 21, 'section': '.rel.dyn', 'symbol': profile.GUARD, 'symbol_type': 1,
                 'symbol_binding': 1, 'symbol_undefined': True, 'symbol_visibility':0, 'symbol_size':0,
                 'symbol_value':'0x0', 'symbol_table':'.dynsym', 'width':4, 'raw_value':'0x0', 'addend':None, 'offset':0}
        vtable = {'type': 23, 'width': 4, 'addend': None, 'section': '.rel.dyn', 'symbol_table': '.dynsym',
                  'symbol': '', 'symbol_value': '0x0', 'symbol_size': 0, 'symbol_binding': 0, 'symbol_type': 0,
                  'symbol_visibility': 0, 'symbol_undefined': True, 'raw_value': '0x651610'}
        with patch.object(profile.retail_got, 'normalize_relocations', side_effect=([guard], [vtable])):
            profile.stack_roles(image, body)
        with patch.object(profile.retail_got, 'normalize_relocations', side_effect=([{**guard, 'type':23}], [vtable])):
            with self.assertRaisesRegex(ValueError, 'undefined runtime GLOB_DAT'):
                profile.stack_roles(image, body)
        with patch.object(profile.retail_got, 'normalize_relocations', side_effect=([{**guard, 'symbol_undefined':False}], [vtable])):
            with self.assertRaisesRegex(ValueError, 'undefined runtime GLOB_DAT'):
                profile.stack_roles(image, body)
        with patch.object(profile.retail_got, 'normalize_relocations', side_effect=([guard], [{**vtable, 'raw_value':'0x651618'}])):
            with self.assertRaisesRegex(ValueError, 'vtable GOT role'):
                profile.stack_roles(image, body)
        struct.pack_into('<HH', body, 194, 0xf7df, 0xfbb2)
        with patch.object(profile.retail_got, 'normalize_relocations', side_effect=([guard], [vtable])):
            with self.assertRaisesRegex(ValueError, 'Thumb BLX'):
                profile.stack_roles(image, body)


if __name__ == '__main__':
    unittest.main()
