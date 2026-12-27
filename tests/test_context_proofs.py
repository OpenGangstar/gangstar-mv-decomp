"""Shared checks of the remaining closed profiles: typed dependencies, live input, maps."""

from pathlib import Path
from tempfile import TemporaryDirectory
from types import SimpleNamespace
import unittest
from unittest.mock import patch
from zipfile import ZipFile

from tools import context_proofs, project
from tools.elf import SHN_ABS, Symbol
from tools.got_build import _hashes
from tools.statistics_constructor_link import map_proof


class ContextProofTests(unittest.TestCase):
    def test_base_record_pin(self):
        raw = (project.ROOT / context_proofs.BASE).read_bytes()
        self.assertEqual(project.digest(raw), context_proofs.BASE_SHA)

    def test_typed_comparison_distinguishes_bool_float_and_missing_keys(self):
        expected = {"size": 1, "rows": [0, {"value": "x"}]}
        self.assertTrue(context_proofs._same_typed({"size": 1, "rows": [0, {"value": "x"}]}, expected))
        for actual in ({"size": True, "rows": [0, {"value": "x"}]}, {"size": 1.0, "rows": [0, {"value": "x"}]},
                       {"size": 1, "rows": [False, {"value": "x"}]}, {"size": 1, "rows": [0]},
                       {"size": 1}, {"size": 1, "rows": [0, {"value": "x"}], "extra": 0}):
            with self.subTest(actual=actual):
                self.assertFalse(context_proofs._same_typed(actual, expected))

    def test_absolute_helpers_require_both_exact_typed_symbols(self):
        name = '_ZN9ResStreamC1EPKci'
        address, size = 0x369ef5, 72
        static = Symbol(name, address, size, 0x12, 0, SHN_ABS, '.symtab')
        dynamic = Symbol(name, address, size, 0x12, 0, SHN_ABS, '.dynsym')
        context_proofs.absolute_pair(SimpleNamespace(symbols=[static, dynamic]), name, address, size, 0x12)
        for entries in ([static], [static, static], [static, Symbol(name, address, size, 0x12, 0, 4, '.dynsym')],
                        [static, Symbol(name, address & ~1, size, 0x12, 0, SHN_ABS, '.dynsym')]):
            with self.subTest(entries=entries), self.assertRaisesRegex(ValueError, 'typed absolute dependency'):
                context_proofs.absolute_pair(SimpleNamespace(symbols=entries), name, address, size, 0x12)

    def test_live_source_pins_whole_apk_and_validates_embedded_elf(self):
        payload = b'embedded ELF bytes'
        embedded = 'lib/armeabi-v7a/libGangster2.so'
        with TemporaryDirectory() as directory:
            direct = Path(directory).resolve() / 'libGangster2.so'
            direct.write_bytes(payload)
            apk = Path(directory).resolve() / 'game.apk'
            with ZipFile(apk, 'w') as archive:
                archive.writestr(embedded, payload)
            elf = SimpleNamespace(data=payload)
            settings = {'retail_sha256': project.digest(payload)}
            with patch.dict(project.CONFIG, settings):
                for path in (direct, apk):
                    context_proofs.validate_live_input(elf, path, _hashes([path]))
                expected = _hashes([apk])
                self.assertNotEqual(expected[str(apk)], settings['retail_sha256'])
                with self.assertRaisesRegex(ValueError, 'retail input changed'):
                    context_proofs.validate_live_input(SimpleNamespace(data=b'wrong'), apk, expected)
                # The library remains byte-identical while the APK archive changes.
                with ZipFile(apk, 'a') as archive:
                    archive.writestr('unrelated.txt', b'changed')
                with self.assertRaisesRegex(ValueError, 'changed'):
                    context_proofs.validate_live_input(elf, apk, expected)


class MapProofTests(unittest.TestCase):
    """tools.statistics_constructor_link.map_proof, which three closed profiles use."""

    def rejects(self, lines, row, reason):
        with self.assertRaisesRegex(ValueError, reason):
            map_proof('\n'.join(lines).encode('ascii'), [row], {}, None)

    def fixture(self, display):
        row = {'output': '.selected', 'input': '.text.selected', 'owner': 'unit.o',
               'address': 0x310000, 'size': 0x54, 'display': display, 'kind': 'code'}
        return row, ['Linker script and memory map', '.selected 0x310000 0x54',
                     ' unit.o(.text.selected)', ' .text.selected 0x310000 0x54 unit.o']

    def test_code_map_rejects_extra_fill_veneer_and_wrong_owner(self):
        row, lines = self.fixture('Example::method()')
        symbol = ' 0x310000 Example::method()'
        for extra in (' *fill* 0x310054 0x4', ' .text.stub 0x310054 0x4 linker stubs'):
            with self.subTest(extra=extra):
                self.rejects([*lines, extra, symbol], row, 'Unexpected symbol map lines')
        self.rejects([*lines[:3], lines[3].replace('unit.o', 'copy.o'), symbol], row, 'map contribution differs')
        self.rejects([*lines, ' 0x310002 Example::method()'], row, 'Wrong map symbol address')
        # The selected contribution itself is accepted; only the absent seed block then fails.
        self.rejects([*lines, symbol], row, 'Missing or repeated map block .seeds')

    def test_data_map_rejects_padding_and_foreign_owner(self):
        row, lines = self.fixture(None)
        self.rejects([*lines, ' *fill* 0x310054 0x4'], row, 'Unexpected string map lines')
        self.rejects([*lines[:3], lines[3].replace('unit.o', 'foreign.o')], row, 'map contribution')


if __name__ == '__main__':
    unittest.main()
