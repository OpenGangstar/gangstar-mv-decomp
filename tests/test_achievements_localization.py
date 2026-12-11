import json
import struct
from types import SimpleNamespace
import unittest
from unittest.mock import patch

from tools import achievements_localization as profile
from tools.project import digest


def specification(record):
    return {'source': profile.SOURCE, 'flags': list(profile.FLAGS),
            'symbols': {profile.SELECTED: {'kind': 'code', 'address': hex(profile.START | 1)}},
            'external_functions': record['external_functions'], 'external_globals': record['external_globals'],
            'verification_mode': profile.MODE, 'context': profile.CONTEXT, 'context_sha256': profile.CONTEXT_SHA}


class AchievementsLocalizationTests(unittest.TestCase):
    def setUp(self):
        self.record = json.loads((profile.ROOT / profile.CONTEXT).read_bytes())

    def test_closed_source_unit_and_context(self):
        spec = specification(self.record)
        record = profile.validate_spec(spec)
        context = profile.expand(record)
        self.assertEqual(context['retail'], record['retail'])
        self.assertEqual(context['credit'], {'code_bytes': 0, 'data_bytes': 0, 'complete_units': 0})
        rendered = profile.render(context, record)
        self.assertEqual({r: {'name': name, 'size': len(text), 'sha256': digest(text.encode('ascii'))}
                          for r, (name, text) in rendered.items()}, record['artifacts'])
        for key, value in (('source', 'src/game/ui/AchievementsLocalization.cpp'),
                           ('symbols', {profile.SELECTED: {'kind': 'code', 'address': hex(profile.START)}}),
                           ('flags', spec['flags'][:-1])):
            with self.subTest(key=key), self.assertRaisesRegex(ValueError, 'closed verification specification'):
                profile.validate_spec({**spec, key: value})
        with self.assertRaisesRegex(ValueError, 'closed GOT identity'):
            profile.expand({**record, 'credit': {'code_bytes': False, 'data_bytes': 0, 'complete_units': 0}})

    def test_record_credit_uses_only_the_540_byte_function(self):
        spec = specification(self.record)
        runtime = {'origin': 'game', 'section': '.text', 'size': profile.SIZE, 'sha256': profile.RETAIL_BODY_SHA,
                   'verification': 'got_linked_code', 'external_functions': self.record['external_functions'],
                   'external_globals': self.record['external_globals'], 'context_profile': profile.PROFILE,
                   'context_sha256': spec['context_sha256']}
        self.assertEqual(profile.validate_unit_record(spec, runtime, self.record), runtime['external_functions'])
        with self.assertRaisesRegex(ValueError, 'verification record differs'):
            profile.validate_unit_record(spec, {**runtime, 'size': 844}, self.record)

    def test_exact_string_terminator_and_compiler_padding(self):
        empty = next(row for row in self.record['readonly_strings'] if row['string_size'] == 1)
        profile.validate_readonly(bytes(4), empty)
        for raw in (b'X\0\0\0', b'\0\0\0X', bytes(3), bytes(5)):
            with self.subTest(raw=raw), self.assertRaisesRegex(ValueError, 'readonly string or padding differs'):
                profile.validate_readonly(raw, empty)

    def test_compare_fixed_bytes_masks_only_the_37_expected_words(self):
        original = bytes(profile.SIZE)
        good = bytearray(original)
        for off, _, _, _ in self.record['first_object']['relocations']:
            good[off:off + 4] = b'\x01\x02\x03\x04'
        profile.validate_fixed_bytes(original, good, self.record)
        for fixed in (0, 104, 492, 496):
            bad = bytearray(good)
            bad[fixed] ^= 1
            with self.subTest(fixed=fixed), self.assertRaisesRegex(ValueError, 'fixed bytes differ'):
                profile.validate_fixed_bytes(original, bad, self.record)

    def test_consumers_require_got_literal_and_all_imported_plt_joins(self):
        body = bytearray(profile.SIZE)
        body[20:22] = b'\xf8\x44'
        for off, value in self.record['literal_words']:
            struct.pack_into('<I', body, off, value)
        elf = SimpleNamespace(section=lambda name: SimpleNamespace(sh_addr=profile.GOT))
        slots = {row['slot']: row['rows'] for row in self.record['got_slots']}
        calls = {off: int(self.record['external_functions'][name]['address'], 16) & ~1
                 for off, name, _ in self.record['call_sites']}
        with (patch.object(profile.retail_got, 'normalize_relocations', side_effect=lambda elf, address, size: slots[address]),
              patch.object(profile, 'retail_branch', side_effect=lambda data, off, site, kind: calls[off]),
              patch.object(profile, 'validate_plt') as plt):
            profile.validate_consumers(elf, body, self.record)
            self.assertEqual(plt.call_count, 3)
        changed = bytearray(body)
        changed[536] ^= 1
        with self.assertRaisesRegex(ValueError, 'fixed literal words differ'):
            profile.validate_consumers(elf, changed, self.record)
        with patch.object(profile.retail_got, 'normalize_relocations', return_value=[]):
            with self.assertRaisesRegex(ValueError, 'guard or singleton GOT join'):
                profile.validate_consumers(elf, body, self.record)

    def test_elf_header_program_coverage_and_alignment_gaps(self):
        sections = [
            SimpleNamespace(name='', sh_offset=0, sh_size=0),
            SimpleNamespace(name='.plt', sh_offset=116, sh_size=12, sh_addr=0x1074),
            SimpleNamespace(name='.example', sh_offset=272, sh_size=16, sh_addr=0x2110),
            SimpleNamespace(name='.shstrtab', sh_offset=304, sh_size=8, sh_type=3),
            SimpleNamespace(name='.symtab', sh_offset=560, sh_size=32, sh_type=2, sh_entsize=16, sh_link=5),
            SimpleNamespace(name='.strtab', sh_offset=592, sh_size=4, sh_type=3, index=5),
        ]
        allocated = sections[1:3]
        raw = bytearray(596)
        ident = b'\x7fELF\x01\x01\x01' + bytes(9)
        header = [ident, 3, 40, 1, 0x2120, 52, 320, 0x05000002, 52, 32, 2, 40, len(sections), 3]
        struct.pack_into('<16sHHIIIIIHHHHHH', raw, 0, *header)
        phdrs = [[1, 0, 0x1000, 0x1000, 128, 128, 5, 4096],
                 [1, 272, 0x2110, 0x2110, 16, 16, 4, 4096]]
        for index, row in enumerate(phdrs):
            struct.pack_into('<8I', raw, 52 + index * 32, *row)
        linked = {'header': [ident.hex(), *header[1:]], 'program_headers': phdrs,
                  'section_names': [s.name for s in sections],
                  'load_sha256': [digest(raw[:128]), digest(raw[272:288])]}
        record = {'linked': linked}

        def compare(data):
            elf = SimpleNamespace(data=data, sections=sections, section=lambda name: next(s for s in sections if s.name == name))
            return profile.linked_loads(elf, record, allocated)

        self.assertEqual(compare(raw), linked['load_sha256'])
        for at, reason in ((7, 'ELF32 header'), (24, 'ELF32 header'), (28, 'ELF32 header'),
                           (32, 'ELF32 header'), (52 + 24, 'program headers'),
                           (320, 'section header inventory'), (129, 'file gap')):
            edited = bytearray(raw)
            edited[at] ^= 1
            with self.subTest(at=at), self.assertRaisesRegex(ValueError, reason):
                compare(edited)


if __name__ == '__main__':
    unittest.main()
