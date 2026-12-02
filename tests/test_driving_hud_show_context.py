"""Small synthetic allocation/seed mutations, plus closed registration pins.

Synthetic expected hashes exercise boundary checks without embedding megabytes
of uncredited context payload. Actual fixed pins require the normal build.
"""
import copy
import json
from pathlib import Path
import struct
import unittest
from unittest.mock import patch
from tools import driving_hud_show_context as context
from tools import retail_got, got_context
from tools.elf import ElfFile, Section, Symbol
from tools.project import digest


def allocation_fixture():
    data=b'codecontext'
    sections=[Section(0,'',0,0,0,0,0,0,0,0,0),
              Section(1,'.sample',1,6,0x1000,0,len(data),0,0,4,0)]
    pin={'.sample':{k:getattr(sections[1],k) for k in (
        'sh_type','sh_flags','sh_addr','sh_size','sh_addralign','sh_entsize')}}
    pin['.sample']['sha256']=digest(data)
    return ElfFile('sample',data,sections=sections),pin


def seed_fixture(name):
    data=b'\xff\xf7\xfe\xff'+struct.pack('<II',0,2<<8|10)+bytes(16*3+2)
    symbols=[Symbol('',0,0,0,0,0),Symbol('seed_'+name,1,4,0x12,0,1),Symbol('import',0,0,0x10,0,0)]
    sections=[Section(0,'',0,0,0,0,0,0,0,0,0),Section(1,'.text',1,6,0,0,4,0,0,4,0),
              Section(2,'.rel.text',9,0,0,4,8,3,1,4,8),Section(3,'.symtab',2,0,0,12,48,4,1,4,16),
              Section(4,'.strtab',3,0,0,60,2,0,0,1,0)]
    row=[0,10,'import',0,0,0x10,0,0,'.text','fff7feff']
    pin={'size':4,'sha256':digest(data[:4]),'roles':1,'role_sha256':digest(json.dumps([row],separators=(',',':')).encode()),'public':vars(symbols[1]).copy()}
    return ElfFile('synthetic',data,e_type=1,e_machine=40,e_flags=0x05000000,sections=sections,symbols=symbols),pin


class DrivingContextBoundaryTests(unittest.TestCase):
    def test_fixed_profile_registration_and_old_defaults(self):
        self.assertEqual(retail_got.PROFILE,'miami-got-v1')
        self.assertEqual(retail_got.DRIVING_HUD_SHOW_CONTEXT_SHA256,
                         '1c994ee73eb4376e0cbad89aef4e620f925a9db28a03a081c156b49d6ec4d37a')
        self.assertEqual(got_context.DRIVING_HUD_SHOW_PROFILE['selected']['_ZN11CDrivingHud4showEv']['size'],664)
        self.assertEqual(len(context.ALLOCATED),10)
        self.assertEqual(context.ALLOCATED['.driving_show']['sh_size'],664)
        self.assertEqual(context.SEEDS['global-seed']['roles'],3195)
        self.assertEqual(context.SEEDS['import-seed']['roles'],303)
        self.assertNotIn('selected_objects',retail_got.CONTEXT_KEYS)
        self.assertNotIn('dsos',retail_got.CONTEXT_KEYS)

    def test_complete_allocation_positive_and_unknown_extra_payload_reject(self):
        elf,pins=allocation_fixture()
        with patch.object(context,'ALLOCATED',pins):
            context.validate_linked_allocations(elf)
            elf.sections.append(Section(2,'.hidden',1,3,0x2000,0,1,0,0,1,0))
            with self.assertRaises(ValueError):context.validate_linked_allocations(elf)

    def test_every_allocation_identity_and_byte_is_checked(self):
        for key,value in (('name','.other'),('sh_type',8),('sh_flags',7),('sh_addr',0x1004),
                          ('sh_size',1),('sh_addralign',2),('sh_entsize',1),('sh_size',True)):
            elf,pins=allocation_fixture();setattr(elf.sections[1],key,value)
            with self.subTest(key=key),patch.object(context,'ALLOCATED',pins),self.assertRaises(ValueError):
                context.validate_linked_allocations(elf)
        elf,pins=allocation_fixture();elf.data=b'Codecontext'
        with patch.object(context,'ALLOCATED',pins),self.assertRaises(ValueError):context.validate_linked_allocations(elf)

    def test_seed_positive_and_complete_relocation_identity(self):
        g,gpin=seed_fixture('globals');i,ipin=seed_fixture('imports')
        with patch.object(context,'SEEDS',{'global-seed':gpin,'import-seed':ipin}):
            context.validate_seed_objects(g,i)
            i.symbols[2].name='same_value_wrong_name'
            with self.assertRaises(ValueError):context.validate_seed_objects(g,i)

    def test_seed_extra_definition_payload_code_and_role_reject(self):
        mutations=[lambda e:e.symbols.append(Symbol('hidden',1,2,2,0,1)),
                   lambda e:e.sections.append(Section(5,'.data',1,3,0,0,1,0,0,1,0)),
                   lambda e:setattr(e,'data',b'\x00'+e.data[1:]),
                   lambda e:setattr(e.symbols[2],'st_other',2),
                   lambda e:setattr(e.sections[2],'sh_size',0),
                   lambda e:setattr(e,'e_flags',0x04000000)]
        for mutate in mutations:
            g,gpin=seed_fixture('globals');i,ipin=seed_fixture('imports');mutate(i)
            with patch.object(context,'SEEDS',{'global-seed':gpin,'import-seed':ipin}),self.assertRaises(ValueError):
                context.validate_seed_objects(g,i)

if __name__=='__main__':unittest.main()
