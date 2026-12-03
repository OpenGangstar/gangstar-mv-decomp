"""Pure OnSpawn sole-contributor map tests; no native execution or credit."""

import hashlib
import unittest

from tools.character_onspawn_map import INPUT, validate_map


MAP = ("Linker script and memory map\n"
       ".character_onspawn 0x0031067c 0x98\n"
       f" character-onspawn.o({INPUT})\n"
       f" {INPUT} 0x0031067c 0x98 character-onspawn.o\n"
       "                0x0031067c Character::OnSpawn()\n"
       ".dynamic 0x00673aa0 0xd0\n").encode()


class CharacterOnSpawnMapTests(unittest.TestCase):
    def test_canonical_sole_contribution_and_zero_credit(self):
        evidence = validate_map(MAP)
        self.assertEqual(evidence.map_sha256, hashlib.sha256(MAP).hexdigest())
        self.assertEqual(evidence.input_object, 'character-onspawn.o')
        self.assertEqual(evidence.sections[0].input_size, 152)
        self.assertEqual(evidence.sections[0].output_address, 0x31067c)
        self.assertEqual((evidence.credit.code_bytes, evidence.credit.data_bytes,
                          evidence.credit.complete_units), (0, 0, 0))

    def test_continued_rows_and_crlf_are_format_only(self):
        trial = MAP.replace(b'.character_onspawn 0x0031067c 0x98',
                            b'.character_onspawn\n                0x0031067c 0x98')
        trial = trial.replace((' ' + INPUT + ' 0x0031067c').encode(),
                              (' ' + INPUT + '\n                0x0031067c').encode())
        self.assertEqual(validate_map(trial.replace(b'\n', b'\r\n')).sections[0].input_size, 152)

    def test_wrong_address_extent_basename_path_and_demangled_identity(self):
        for old, new in [(b'0x98', b'0x9a'), (b'0x0031067c', b'0x00310680'),
                         (b'character-onspawn.o', b'other.o'),
                         (b'character-onspawn.o', b'C:/probe/character-onspawn.o'),
                         (b'Character::OnSpawn()', b'LevelObject::OnSpawn()')]:
            with self.subTest(new=new), self.assertRaises(ValueError):
                validate_map(MAP.replace(old, new))

    def test_fill_extra_contribution_duplicate_selector_and_discarded_input(self):
        extra = (' ' + INPUT + ' 0x0031067c 0x98 character-onspawn.o\n').encode()
        for trial in [MAP.replace(b'.dynamic', b' *fill* 0x00310714 0x2\n.dynamic'),
                      MAP.replace(b'.dynamic', extra + b'.dynamic'), MAP + extra,
                      MAP + (' character-onspawn.o(' + INPUT + ')\n').encode(),
                      b'Discarded input sections\n' + extra + MAP, MAP + MAP]:
            with self.subTest(trial=trial), self.assertRaises(ValueError):
                validate_map(trial)

    def test_missing_or_extra_symbol_and_unknown_block_transition(self):
        label = b'                0x0031067c Character::OnSpawn()\n'
        for trial in [MAP.replace(label, b''), MAP.replace(label, label + label),
                      MAP.replace(b'.dynamic', b'.data'),
                      MAP.replace(b'Linker script and memory map', b''), MAP + b'\0']:
            with self.assertRaises(ValueError):
                validate_map(trial)

    def test_original_byte_input_only(self):
        for trial in (MAP.decode(), bytearray(MAP), b'\xff', None):
            with self.assertRaises(ValueError):
                validate_map(trial)


if __name__ == '__main__':
    unittest.main()
