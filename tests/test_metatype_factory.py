import copy
from pathlib import Path
import struct
from tempfile import TemporaryDirectory
from types import SimpleNamespace
import unittest
from unittest.mock import patch
from zipfile import ZipFile

from tools import build, metatype_factory as factory, project


class MetatypeFactoryTests(unittest.TestCase):
    def test_selected_symbol_requires_exact_dedicated_unit(self):
        spec = {'symbols': {factory.SELECTED: {'kind': 'code', 'address': '0x29edb1'}}}
        for mode in ('default', build.GOT_MODE, build.LOAD_SPAWN_POINTS_MODE):
            with self.subTest(mode=mode), self.assertRaisesRegex(ValueError, 'dedicated verification profile'):
                build.verification_mode({**spec, 'verification_mode': mode})
        self.assertEqual(build.verification_mode({**spec, 'verification_mode': factory.MODE}), factory.MODE)
        spec['symbols']['unrelated'] = {}
        with self.assertRaisesRegex(ValueError, 'dedicated verification profile'):
            build.verification_mode({**spec, 'verification_mode': factory.MODE})

    def test_exact_guard_vtable_and_literal_operands(self):
        body = bytearray(factory.SIZE)
        for offset, halfword in ((10, 0x4b1f), (16, 0x4c1f), (22, 0x447c), (86, 0x4b10),
                                 (128, 0xf7df), (130, 0xed0e)):
            struct.pack_into('<H', body, offset, halfword)
        struct.pack_into('<7I', body, 132, 0xfffffbc4, 0x2ec8, 0x434, 0x3d4dbe, 0x40c, 0x2348, 0x43c)
        image = SimpleNamespace(section=lambda name: SimpleNamespace(sh_addr=0x673b88))
        guard = {'type': 21, 'section': '.rel.dyn', 'symbol': factory.GUARD, 'symbol_type': 1,
                 'symbol_binding': 1, 'symbol_undefined': True, 'symbol_visibility': 0, 'symbol_size': 0,
                 'symbol_value': '0x0', 'symbol_table': '.dynsym', 'width': 4, 'raw_value': '0x0',
                 'addend': None, 'offset': 0}
        table = {'type': 23, 'width': 4, 'addend': None, 'section': '.rel.dyn', 'symbol_table': '.dynsym',
                 'symbol': '', 'symbol_value': '0x0', 'symbol_size': 0, 'symbol_binding': 0,
                 'symbol_type': 0, 'symbol_visibility': 0, 'symbol_undefined': True, 'raw_value': '0x651610'}
        with patch.object(factory.retail_got, 'normalize_relocations', side_effect=([guard], [table])):
            factory.stack_roles(image, body)
        for guard_row, table_row, reason in (
            ({**guard, 'type': 23}, table, 'undefined runtime GLOB_DAT'),
            ({**guard, 'symbol_undefined': False}, table, 'undefined runtime GLOB_DAT'),
            (guard, {**table, 'raw_value': '0x651618'}, 'vtable GOT role'),
        ):
            with patch.object(factory.retail_got, 'normalize_relocations', side_effect=([guard_row], [table_row])):
                with self.assertRaisesRegex(ValueError, reason):
                    factory.stack_roles(image, body)
        struct.pack_into('<H', body, 10, 0x4b1e)
        with self.assertRaisesRegex(ValueError, 'literal operand'):
            factory.stack_roles(image, body)

    def test_live_source_pins_whole_apk_and_validates_embedded_elf(self):
        payload = b'embedded ELF bytes'
        embedded = 'lib/armeabi-v7a/libGangster2.so'
        with TemporaryDirectory() as directory:
            direct = Path(directory) / 'libGangster2.so'
            direct.write_bytes(payload)
            apk = Path(directory) / 'game.apk'
            with ZipFile(apk, 'w') as archive:
                archive.writestr(embedded, payload)
            elf = SimpleNamespace(data=payload)
            settings = {'retail_sha256': project.digest(payload)}
            with patch.dict(project.CONFIG, settings):
                for path in (direct.resolve(), apk.resolve()):
                    expected = factory._hashes([path])
                    factory.validate_live_input(elf, path, expected)
                apk = apk.resolve()
                expected = factory._hashes([apk])
                self.assertNotEqual(expected[str(apk)], settings['retail_sha256'])
                with self.assertRaisesRegex(ValueError, 'retail input changed'):
                    factory.validate_live_input(SimpleNamespace(data=b'wrong'), apk, expected)
                # The library remains byte-identical while the APK archive changes.
                with ZipFile(apk, 'a') as archive:
                    archive.writestr('unrelated.txt', b'changed')
                with self.assertRaisesRegex(ValueError, 'changed'):
                    factory.validate_live_input(elf, apk, expected)

if __name__ == '__main__':
    unittest.main()
