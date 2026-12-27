"""Synthetic mutations of the shared seed-object proof, plus its fixed pins.

Synthetic expected hashes exercise boundary checks without embedding the
uncredited seed payload. The fixed pins themselves require the normal build.
Both implementations run: tools/got_generic.py imports the one in
race_reset_context, the remaining closed profiles the one in context_proofs.
"""
import json
import struct
import unittest
from unittest.mock import patch
from tools import context_proofs, race_reset_context
from tools.elf import ElfFile, Section, Symbol
from tools.project import digest


def seed_fixture(name):
    data=b'\xff\xf7\xfe\xff'+struct.pack('<II',0,2<<8|10)+bytes(16*3+2)
    symbols=[Symbol('',0,0,0,0,0),Symbol('seed_'+name,1,4,0x12,0,1),Symbol('import',0,0,0x10,0,0)]
    sections=[Section(0,'',0,0,0,0,0,0,0,0,0),Section(1,'.text',1,6,0,0,4,0,0,4,0),
              Section(2,'.rel.text',9,0,0,4,8,3,1,4,8),Section(3,'.symtab',2,0,0,12,48,4,1,4,16),
              Section(4,'.strtab',3,0,0,60,2,0,0,1,0)]
    row=[0,10,'import',0,0,0x10,0,0,'.text','fff7feff']
    pin={'size':4,'sha256':digest(data[:4]),'roles':1,'role_sha256':digest(json.dumps([row],separators=(',',':')).encode()),'public':vars(symbols[1]).copy()}
    return ElfFile('synthetic',data,e_type=1,e_machine=40,e_flags=0x05000000,sections=sections,symbols=symbols),pin


class SeedObjectTests(unittest.TestCase):
    context = race_reset_context

    def test_fixed_seed_pins(self):
        self.assertEqual(self.context.SEEDS['global-seed']['roles'], 3195)
        self.assertEqual(self.context.SEEDS['import-seed']['roles'], 303)
        self.assertEqual(race_reset_context.SEEDS, context_proofs.SEEDS)

    def test_seed_positive_and_complete_relocation_identity(self):
        g, gpin = seed_fixture('globals')
        i, ipin = seed_fixture('imports')
        with patch.object(self.context, 'SEEDS', {'global-seed': gpin, 'import-seed': ipin}):
            self.context.validate_seed_objects(g, i)
            i.symbols[2].name = 'same_value_wrong_name'
            with self.assertRaises(ValueError):
                self.context.validate_seed_objects(g, i)

    def test_seed_extra_definition_payload_code_and_role_reject(self):
        mutations = [lambda e: e.symbols.append(Symbol('hidden', 1, 2, 2, 0, 1)),
                     lambda e: e.sections.append(Section(5, '.data', 1, 3, 0, 0, 1, 0, 0, 1, 0)),
                     lambda e: setattr(e, 'data', b'\x00' + e.data[1:]),
                     lambda e: setattr(e.symbols[2], 'st_other', 2),
                     lambda e: setattr(e.sections[2], 'sh_size', 0),
                     lambda e: setattr(e, 'e_flags', 0x04000000)]
        for index, mutate in enumerate(mutations):
            g, gpin = seed_fixture('globals')
            i, ipin = seed_fixture('imports')
            mutate(i)
            with self.subTest(index=index), self.assertRaises(ValueError), \
                 patch.object(self.context, 'SEEDS', {'global-seed': gpin, 'import-seed': ipin}):
                self.context.validate_seed_objects(g, i)


class SharedSeedObjectTests(SeedObjectTests):
    context = context_proofs


if __name__ == '__main__':
    unittest.main()
