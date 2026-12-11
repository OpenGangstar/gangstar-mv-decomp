from copy import deepcopy
import json
from pathlib import Path
import struct
from types import SimpleNamespace
import unittest
from unittest.mock import patch

from tools import menu_focus as profile
from tools.elf import Symbol
from tools.project import digest


class MenuFocusTests(unittest.TestCase):
    def setUp(self):
        self.record = json.loads((profile.ROOT / profile.CONTEXT).read_bytes())
        self.spec = {
            'source': profile.SOURCE, 'flags': list(profile.FLAGS), 'context': profile.CONTEXT,
            'context_sha256': profile.CONTEXT_SHA, 'verification_mode': profile.MODE,
            'external_functions': self.record['external_functions'], 'external_globals': {},
            'symbols': {name: {'kind': 'code', 'address': hex(row['start'] | 1)}
                        for name, row in self.record['selected'].items()},
        }

    def test_spec_requires_all_three_ordered_members_and_exact_flags(self):
        self.assertEqual(profile.validate_spec(self.spec), self.record)
        for changed in (
            {'symbols': dict(list(self.spec['symbols'].items())[1:])},
            {'symbols': dict(reversed(self.spec['symbols'].items()))},
            {'flags': self.spec['flags'][:-1]},
        ):
            with self.subTest(changed=changed), self.assertRaisesRegex(ValueError, 'closed verification specification'):
                profile.validate_spec({**self.spec, **changed})

    def test_retail_code_credit_is_exact_to_one_selected_identity(self):
        service, infos, _ = profile.SELECTED
        row = self.record['selected'][service]
        runtime = {
            'origin': 'game', 'section': '.text', 'size': row['size'], 'sha256': row['retail_sha256'],
            'verification': 'got_linked_code', 'context_profile': profile.PROFILE,
            'context_sha256': profile.CONTEXT_SHA, 'external_functions': self.record['external_functions'],
            'external_globals': {},
        }
        self.assertEqual(profile.validate_unit_record(self.spec, runtime, self.record, symbol=service),
                         self.record['external_functions'])
        with self.assertRaisesRegex(ValueError, 'verification record'):
            profile.validate_unit_record(self.spec, runtime, self.record, symbol=infos)
        with self.assertRaisesRegex(ValueError, 'verification record'):
            profile.validate_unit_record(self.spec, {**runtime, 'size': row['size'] + 8}, self.record)

    def test_context_is_deterministic_and_removes_only_selected_definitions(self):
        context = profile.expand(self.record)
        declarations = {row[0] for row in context['context_symbols']}
        self.assertTrue(set(profile.SELECTED).isdisjoint(declarations))
        self.assertLessEqual(set(self.record['external_functions']), declarations)
        self.assertEqual(len(context['got']['relocations']), 3497)
        self.assertEqual(len(context['imports']), 310)
        for role, (name, text) in profile.render(context, self.record).items():
            raw = text.encode('ascii')
            self.assertEqual(self.record['artifacts'][role], {'name': name, 'size': len(raw), 'sha256': digest(raw)})
        wrong = deepcopy(self.record)
        wrong['declarations_sha256'] = '0' * 64
        with self.assertRaisesRegex(ValueError, 'declaration ordering'):
            profile.expand(wrong)

    def test_shared_show4_checks_both_typed_anchor_and_zero_padding(self):
        row = self.record['string_pools']['Show4']
        section = SimpleNamespace(sh_type=1, sh_flags=2, sh_addr=0, sh_size=8, sh_addralign=4,
                                  sh_entsize=0, sh_offset=0, index=1)
        symbols = [Symbol('', 0, 0, 3, 0, 1, '.symtab'),
                   Symbol(row['symbol'], 0, 6, 1, 0, 1, '.symtab'),
                   Symbol(row['anchor'], 0, 0, 0, 0, 1, '.symtab')]
        elf = SimpleNamespace(section=lambda name: section if name == row['input'] else None,
                              data=bytes.fromhex(row['bytes']), symbols=symbols)
        self.assertIs(profile.validate_pool(elf, row, linked=False), section)
        elf.data = elf.data[:-1] + b'\x01'
        with self.assertRaisesRegex(ValueError, 'string bytes or padding'):
            profile.validate_pool(elf, row, linked=False)
        elf.data = bytes.fromhex(row['bytes'])
        elf.symbols = symbols[:-1] + [Symbol(row['anchor'], 0, 0, 0, 0, 2, '.symtab')]
        with self.assertRaisesRegex(ValueError, 'owner/anchor'):
            profile.validate_pool(elf, row, linked=False)

    def test_gotoff_joins_show4_to_exact_address(self):
        name = profile.SELECTED[0]
        row = self.record['selected'][name]
        body = bytearray(row['size'])
        start = row['start']
        for load, add, pool, target, instruction in (
            (14, 20, 140, profile.GOT_ORIGIN - start - 24, 0x447D),
            (100, 104, 168, (0x5C39A4 - profile.GOT_ORIGIN) & 0xFFFFFFFF, 0x1869),
        ):
            imm = (start + pool - ((start + load + 4) & ~3)) // 4
            struct.pack_into('<H', body, load, 0x4800 | imm)
            struct.pack_into('<H', body, add, instruction)
            struct.pack_into('<I', body, pool, target)
        branch_values = [(4, 0xF000D000, int(self.record['external_functions'][target]['address'], 16) & ~1)
                         for _, kind, target, _ in row['roles'] if kind == 10]
        with patch.object(profile, 'direct_branch', side_effect=branch_values):
            self.assertEqual(profile.consumers(body, name, row, self.record), {'Show4': '0x5c39a4'})
        body[168] ^= 1
        with self.assertRaisesRegex(ValueError, 'GOTOFF consumer differs'):
            profile.consumers(body, name, row, self.record)

    def test_raw_header_fences_entry_and_program_table_before_parse(self):
        content = bytearray(3000)
        content[:16] = profile.IDENT
        expected = [3, 40, 1, 0xB094C0, 52, 1200, 0x05000002, 52, 32, 9, 40, 21, 18]
        for index, changed, diagnostic in (
            (3, 0x12345678, 'ELF header or entry'),
            (4, 48, 'PHT/SHT framing'),
            (9, 10, 'PHT/SHT framing'),
            (12, 19, 'PHT/SHT framing'),
        ):
            values = list(expected)
            values[index] = changed
            struct.pack_into('<HHIIIIIHHHHHH', content, 16, *values)
            with self.subTest(index=index), self.assertRaisesRegex(ValueError, diagnostic):
                profile.raw_header(bytes(content))

    def test_live_input_allows_apk_container_but_requires_exact_embedded_image(self):
        path = Path('reference.apk')
        reference = SimpleNamespace(data=b'measured embedded library')
        hashes = {'archive': 'archive hash'}
        with patch.object(profile, 'retail_blob', return_value=reference.data), patch.object(profile, '_unchanged') as guard:
            profile.validate_live_input(reference, path, hashes)
            guard.assert_called_once_with(hashes)
        with patch.object(profile, 'retail_blob', return_value=b'another library'), self.assertRaisesRegex(
                ValueError, 'retail input changed'):
            profile.validate_live_input(reference, path, hashes)


if __name__ == '__main__':
    unittest.main()
