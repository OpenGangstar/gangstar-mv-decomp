"""Closed local-string context fixtures; no compiler or proprietary bytes."""
import copy
import struct
import unittest
from unittest.mock import patch

from tools import got_context
from tools.elf import Section, Symbol, SHN_ABS
from tools.project import digest
from test_got_context import fixture as constructor_fixture, replace_relocations

SPAWN = "_ZN7Structs10SpawnPoint4ReadER10DataStream"


def fixture():
    elf, manifest, profile, symbols = constructor_fixture()
    profile['name'] = 'miami-local-string-v1'
    code = bytearray(108)
    for offset, value in {24:0x4c12,26:0x4913,28:0x229b,30:0x447c,
                          34:0x2302,36:0x0080,38:0x1861,40:0x0052}.items():
        struct.pack_into('<H', code, offset, value)
    displacement = 0x281520 - (0x3000 + 46)
    struct.pack_into('<HH', code, 42, 0xf000 | ((displacement >> 12) & 0x7ff),
                     0xf800 | ((displacement >> 1) & 0x7ff))
    struct.pack_into('<II', code, 100, (0x1000 - 0x3022) & 0xffffffff, 0x7000)
    section = elf.sections[3]
    section.sh_offset, section.sh_size = len(elf.data), 108
    elf.data += code
    symbol = symbols[0]
    symbol.name, symbol.st_size, symbol.st_info = SPAWN, 108, 0x22
    profile['selected'] = {SPAWN: {'address':0x3001,'size':108,'binding':2,'sha256':digest(code)}}
    payload = b'x' * 75 + b'\0'
    section = Section(len(elf.sections), '.spawn_filename', 1, 50, 0x8000,
                      len(elf.data), 76, 0, 0, 4, 1)
    elf.sections.append(section)
    elf.symbols.append(Symbol("", section.sh_addr, 0, 3, 0, section.index))
    elf.data += payload
    descriptor = copy.deepcopy(got_context.LOCAL_STRING_DESCRIPTOR)
    descriptor.update(address='0x8000', sha256=digest(payload))
    profile['local_strings'] = {'.LC0': descriptor}
    manifest.update(profile=profile['name'],local_strings=copy.deepcopy(profile['local_strings']))
    return elf, manifest, profile, symbols


class LocalStringContextTests(unittest.TestCase):
    def validate(self, state):
        elf, manifest, profile, symbols = state
        with patch.object(got_context, 'LOCAL_STRING_PROFILE', profile):
            return got_context.validate_linked_context(elf,manifest,symbols,profile='miami-local-string-v1')

    def test_positive_absent_or_retained_local_label(self):
        state = fixture()
        self.assertIsNone(self.validate(state))
        state[0].symbols.append(Symbol('.LC0',0x8000,0,0,0,len(state[0].sections)-1))
        self.assertIsNone(self.validate(state))

    def test_surviving_filename_section_symbol_is_exact(self):
        state=fixture();state[0].symbols.pop()
        with self.assertRaises(ValueError):self.validate(state)
        state=fixture();state[0].symbols.append(copy.deepcopy(state[0].symbols[-1]))
        with self.assertRaises(ValueError):self.validate(state)
        for key,value in [('table','.dynsym'),('st_info',0x13),('st_info',0),
                          ('st_value',0x8004),('st_size',76),('st_other',2),
                          ('st_other',4),('st_shndx',3),('st_shndx',SHN_ABS),
                          ('st_shndx',0),('name','.spawn_filename')]:
            state=fixture();setattr(state[0].symbols[-1],key,value)
            with self.subTest(key=key,value=value),self.assertRaises(ValueError):self.validate(state)

    def test_new_profile_credit_is_strict_integer_zero(self):
        for field in ('code_bytes','data_bytes','complete_units'):
            for value in (False,0.0,1):
                state=fixture();state[1]['credit'][field]=value
                with self.subTest(field=field,value=value),self.assertRaises(ValueError):self.validate(state)

    def test_closed_dispatch_and_descriptor(self):
        for name in ('unknown', {}, None):
            with self.subTest(name=name), self.assertRaises(ValueError):
                got_context.validate_linked_context(*fixture()[:2],fixture()[3],profile=name)
        for key in got_context.LOCAL_STRING_DESCRIPTOR:
            state=fixture()
            state[1]['local_strings']['.LC0'][key]=None
            with self.subTest(key=key),self.assertRaises(ValueError):self.validate(state)
        state=fixture();state[1]['local_strings']['.LC0']['entry_size']=True
        with self.assertRaises(ValueError):self.validate(state)
        state=fixture();state[1]['local_strings']['extra']={}
        with self.assertRaises(ValueError):self.validate(state)

    def test_filename_storage_identity(self):
        for key,value in [('sh_type',8),('sh_flags',2),('sh_flags',51),('sh_flags',54),
                          ('sh_addr',0x8004),('sh_size',75),('sh_addralign',1),
                          ('sh_entsize',0),('sh_offset',999999),('name','.other')]:
            state=fixture();setattr(state[0].sections[-1],key,value)
            with self.subTest(key=key,value=value),self.assertRaises(ValueError):self.validate(state)
        state=fixture();state[0].data=state[0].data[:-1]+b'y'
        with self.assertRaises(ValueError):self.validate(state)
        for name in ('.spawn_filename','.alias'):
            state=fixture();section=copy.deepcopy(state[0].sections[-1]);section.name=name
            state[0].sections.append(section)
            with self.assertRaises(ValueError):self.validate(state)

    def test_label_cannot_be_fabricated_absolute_or_exported(self):
        for key,value in [('st_value',0x8004),('st_size',76),('st_info',0x10),
                          ('st_info',1),('st_other',2),('st_shndx',SHN_ABS),
                          ('st_shndx',0),('table','.dynsym')]:
            state=fixture();label=Symbol('.LC0',0x8000,0,0,0,len(state[0].sections)-1)
            setattr(label,key,value);state[0].symbols.append(label)
            with self.subTest(key=key,value=value),self.assertRaises(ValueError):self.validate(state)
        state=fixture();label=Symbol('.LC0',0x8000,0,0,0,len(state[0].sections)-1)
        state[0].symbols.extend([label,copy.deepcopy(label)])
        with self.assertRaises(ValueError):self.validate(state)

    def test_relocations_cannot_touch_literal_storage(self):
        for location,kind in [(0x8000,23),(0x7ffe,23),(0x804b,0)]:
            state=fixture()
            replace_relocations(state[0],[(0x1010,23),(0x1014,(2<<8)|21),(location,kind)])
            with self.subTest(location=location),self.assertRaises(ValueError):self.validate(state)

    def test_decoder_independent_of_complete_code_hash(self):
        for offset in (24,26,28,30,34,36,38,40,42,44,100,104):
            state=fixture();elf,_,profile,_=state;section=elf.sections[3]
            payload=bytearray(elf.data);payload[section.sh_offset+offset]^=1;elf.data=bytes(payload)
            code=elf.data[section.sh_offset:section.sh_offset+108]
            profile['selected'][SPAWN]['sha256']=digest(code)
            with self.subTest(offset=offset),self.assertRaises(ValueError):self.validate(state)

    def test_selected_weak_extent_and_common_context_remain_strict(self):
        for key,value in [('st_info',0x12),('st_value',0x3000),('st_size',106)]:
            state=fixture();setattr(state[3][0],key,value)
            with self.subTest(key=key),self.assertRaises(ValueError):self.validate(state)
        for mutation in ('imports','relocations','flags'):
            state=fixture()
            if mutation=='imports':state[1]['imports'].append(copy.deepcopy(state[1]['imports'][0]))
            elif mutation=='relocations':state[1]['got']['relocations'].append(copy.deepcopy(state[1]['got']['relocations'][0]))
            else:state[0].e_flags=0x04000002
            with self.subTest(mutation=mutation),self.assertRaises(ValueError):self.validate(state)

if __name__ == '__main__':unittest.main()
