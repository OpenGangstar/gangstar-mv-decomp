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
from tools import camera_manager_update_context as context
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


def consumer_fixture():
    # Isolated postconditions only: the public outer validator separately seals
    # all756code bytes and full GOT/PLT/import/relocation metadata.
    from test_camera_manager_update_calls import TEMPLATE
    data=bytearray(TEMPLATE+bytes(14000))
    struct.pack_into('<I',data,592,0x673b88-(0x3512e4+20))
    struct.pack_into('<I',data,608,0x2844)
    struct.pack_into('<I',data,616+0x2844,0xaa6490)
    name='_ZN13CameraManager6updateEi'
    sections=[Section(0,'',0,0,0,0,0,0,0,0,0),Section(1,'.manager_update',1,6,0x3512e4,0,616,0,0,4,0),Section(2,'.got',1,3,0x673b88,616,14000,0,0,4,4)]
    from tools import nobits_globals as ng
    symbols=[Symbol(name,0x3512e5,616,18,0,1,table=t) for t in ('.symtab','.dynsym')]
    symbols += [Symbol(ng.PLAYER_GLOBAL,0xaa6490,4,17,0,0xfff1,table=t) for t in ('.symtab','.dynsym')]
    symbols += [Symbol('$t',0x3512e4,0,0,0,1),Symbol('$d',0x351534,0,0,0,1)]
    elf=ElfFile('synthetic-consumers',bytes(data),e_type=3,e_machine=40,e_flags=0x05000002,sections=sections,symbols=symbols)
    expected={'external_globals':{ng.PLAYER_GLOBAL:ng._descriptor(ng._PLAYER_REGISTERED)}}
    return elf,expected,{name},sections[2]

def check_consumers(elf,expected,names,got):
    with patch.object(context,'validate_linked_allocations') as allocation_guard:
        got_context._camera_manager_update_context(elf,expected,names,[],got,elf.data[616:])
        allocation_guard.assert_called_once_with(elf)


class CameraManagerUpdateContextBoundaryTests(unittest.TestCase):
    def test_fixed_profile_registration_and_old_defaults(self):
        self.assertEqual(retail_got.PROFILE,'miami-got-v1')
        self.assertEqual(retail_got.CAMERA_MANAGER_UPDATE_CONTEXT_SHA256,
                         '5e591c8467789344259a1646e68ec5ab07102d527b1558826b307932f6195cb2')
        self.assertEqual(got_context.CAMERA_MANAGER_UPDATE_PROFILE['selected']['_ZN13CameraManager6updateEi']['size'],616)
        self.assertEqual(len(context.ALLOCATED),10)
        self.assertEqual(context.ALLOCATED['.manager_update']['sh_size'],616)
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

    def test_camera_consumers_typed_abs_selected_pair_and_mapping(self):
        args=consumer_fixture();before=copy.deepcopy(args);check_consumers(*args);self.assertEqual(args,before)
        mutations=[lambda e:setattr(e.symbols[2],'st_shndx',2),lambda e:setattr(e.symbols[2],'name','wrong_same_value'),lambda e:setattr(e.symbols[1],'st_size',752),lambda e:setattr(e.symbols[-1],'st_value',0x351530),lambda e:e.symbols.append(copy.deepcopy(e.symbols[-1]))]
        for mutate in mutations:
            args=consumer_fixture();mutate(args[0])
            with self.assertRaises(ValueError):check_consumers(*args)
        for offset in [10,16,34,192,386,408,488,494,542,570,590,592,596,600,604,608,612,616+0x2844]:
            args=consumer_fixture();data=bytearray(args[0].data);data[offset]^=1;args[0].data=bytes(data)
            with self.subTest(offset=offset),self.assertRaises(ValueError):check_consumers(*args)
    def test_new_dispatch_is_closed_and_old_six_selected_sets_unchanged(self):
        from tools import nobits_globals as ng
        args=consumer_fixture();name=next(iter(args[2]));self.assertEqual(got_context._registered_profile('miami-camera-manager-update-v1'),got_context.CAMERA_MANAGER_UPDATE_PROFILE)
        for profile in [got_context.PROFILE,got_context.LOCAL_STRING_PROFILE,got_context.VEHICLE_LOCAL_STRING_PROFILE,got_context.APPLICATION_INSTANCE_PROFILE,got_context.DRIVING_HUD_SHOW_PROFILE,got_context.RACE_RESET_PROFILE,got_context.FOLLOW_CAMERA_UPDATE_PROFILE,got_context.CAMERA_INIT_PROFILE]:
            with self.assertRaises(ValueError):got_context._selected(args[0],[args[0].symbols[0]],profile=profile)
        for profile in [None,False,{},'unknown']:
            with self.assertRaises(ValueError):got_context._registered_profile(profile)
        args[1]['external_globals'][ng.CAMERA_GLOBAL]=ng._descriptor(ng._CAMERA_REGISTERED)
        with self.assertRaises(ValueError):check_consumers(*args)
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
