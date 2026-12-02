"""Vehicle-only linked-context fixtures; constructor and Spawn tests unchanged."""
import copy
import struct
import unittest
from unittest.mock import patch
from tools import got_context
from tools.elf import Symbol, SHN_ABS
from tools.project import digest
from test_local_string_context import fixture as spawn_fixture
from test_got_context import replace_relocations

VEHICLE='_ZN7Structs7Vehicle4ReadER10DataStream'
MODE='miami-vehicle-local-string-v1'


def fixture():
    elf,manifest,profile,symbols=spawn_fixture()
    profile['name']=MODE
    code=bytearray(464)
    for offset,value in {88:0x4e5b,90:0x495c,94:0x447e,96:0x2302,
                         98:0x0080,100:0x1871,102:0x22c2}.items():
        struct.pack_into('<H',code,offset,value)
    displacement=0x281520-(0x3000+108)
    struct.pack_into('<HH',code,104,0xf000|((displacement>>12)&0x7ff),
                     0xf800|((displacement>>1)&0x7ff))
    struct.pack_into('<II',code,456,(0x1000-(0x3000+98))&0xffffffff,0x7000)
    text=elf.sections[3];text.sh_offset,text.sh_size=len(elf.data),464
    elf.data+=code
    symbols[0].name,symbols[0].st_size=VEHICLE,464
    profile['selected']={VEHICLE:{'address':0x3001,'size':464,'binding':2,'sha256':digest(code)}}
    payload=b'x'*65+b'\0\0\0'
    section=elf.sections[-1];section.name='.vehicle_filename';section.sh_offset=len(elf.data);section.sh_size=68
    elf.data+=payload
    descriptor=copy.deepcopy(got_context.VEHICLE_LOCAL_STRING_DESCRIPTOR)
    descriptor.update(address='0x8000',sha256=digest(payload),string_sha256=digest(payload[:66]))
    profile['local_strings']={'.LC0':descriptor}
    manifest.update(profile=MODE,local_strings=copy.deepcopy(profile['local_strings']))
    return elf,manifest,profile,symbols


class VehicleLocalStringContextTests(unittest.TestCase):
    def validate(self,state):
        elf,manifest,profile,symbols=state
        with patch.object(got_context,'VEHICLE_LOCAL_STRING_PROFILE',profile):
            return got_context.validate_linked_context(elf,manifest,symbols,profile=MODE)

    def mutate_code(self,state,offset):
        elf,_,profile,_=state;text=elf.sections[3];raw=bytearray(elf.data)
        raw[text.sh_offset+offset]^=1;elf.data=bytes(raw)
        profile['selected'][VEHICLE]['sha256']=digest(elf.data[text.sh_offset:text.sh_offset+464])

    def test_positive_with_and_without_optional_lc0(self):
        state=fixture();self.assertIsNone(self.validate(state))
        state[0].symbols.append(Symbol('.LC0',0x8000,0,0,0,state[0].sections[-1].index))
        self.assertIsNone(self.validate(state))

    def test_closed_profiles_cannot_accept_vehicle_by_default(self):
        state=fixture()
        for mode in ('miami-got-v1','miami-local-string-v1',None,{},'vehicle_any'):
            with self.subTest(mode=mode),self.assertRaises(ValueError):
                got_context.validate_linked_context(state[0],state[1],state[3],profile=mode)
        with self.assertRaises(ValueError):got_context.validate_linked_context(state[0],state[1],state[3])
        state[1]['profile']='miami-local-string-v1'
        with self.assertRaises(ValueError):self.validate(state)

    def test_descriptor_storage_and_strict_integer_metadata(self):
        for key in got_context.VEHICLE_LOCAL_STRING_DESCRIPTOR:
            state=fixture();state[1]['local_strings']['.LC0'][key]=None
            with self.subTest(key=key),self.assertRaises(ValueError):self.validate(state)
        for key,value in [('input_offset',False),('entry_size',True),('padding_size',2.0),('string_size',66.0)]:
            state=fixture();state[1]['local_strings']['.LC0'][key]=value
            with self.assertRaises(ValueError):self.validate(state)
        for attribute,value in [('sh_size',66),('sh_size',70),('sh_flags',2),('sh_addralign',1),('sh_entsize',0),('sh_type',8),('sh_addr',0x8004)]:
            state=fixture();setattr(state[0].sections[-1],attribute,value)
            with self.subTest(attribute=attribute),self.assertRaises(ValueError):self.validate(state)

    def test_consumers_are_independent_of_complete_code_hash(self):
        for offset in (88,90,94,96,98,100,102,104,106,456,460):
            state=fixture();self.mutate_code(state,offset)
            with self.subTest(offset=offset),self.assertRaises(ValueError):self.validate(state)
        # An erroneous aligned ADD-PC anchor96 needs a different GOTPC word;
        # this must fail even if its complete-code hash was supplied as trusted.
        state=fixture();elf,_,profile,_=state;text=elf.sections[3];data=bytearray(elf.data)
        struct.pack_into('<I',data,text.sh_offset+456,(0x1000-(0x3000+96))&0xffffffff)
        elf.data=bytes(data);profile['selected'][VEHICLE]['sha256']=digest(elf.data[text.sh_offset:text.sh_offset+464])
        with self.assertRaises(ValueError):self.validate(state)

    def test_partition_rejected_independently_of_storage_hash(self):
        for offset in (65,66,67,10,0):
            state=fixture();elf,manifest,profile,_=state;section=elf.sections[-1];data=bytearray(elf.data)
            data[section.sh_offset+offset]=0 if offset==10 else ord('y');elf.data=bytes(data)
            payload=elf.data[section.sh_offset:section.sh_offset+68]
            descriptor=profile['local_strings']['.LC0'];descriptor['sha256']=digest(payload)
            if offset==10:descriptor['string_sha256']=digest(payload[:66])
            manifest['local_strings']=copy.deepcopy(profile['local_strings'])
            with self.subTest(offset=offset),self.assertRaises(ValueError):self.validate(state)

    def test_section_symbol_and_optional_label_invariants(self):
        state=fixture();state[0].symbols.pop()
        with self.assertRaises(ValueError):self.validate(state)
        for key,value in [('table','.dynsym'),('st_info',0x13),('st_value',0x8004),('st_size',68),('st_other',2),('st_shndx',SHN_ABS)]:
            state=fixture();setattr(state[0].symbols[-1],key,value)
            with self.subTest(key=key),self.assertRaises(ValueError):self.validate(state)
        state=fixture();state[0].symbols.append(copy.deepcopy(state[0].symbols[-1]))
        with self.assertRaises(ValueError):self.validate(state)
        for key,value in [('st_shndx',SHN_ABS),('table','.dynsym'),('st_info',0x10),('st_value',0x8004)]:
            state=fixture();label=Symbol('.LC0',0x8000,0,0,0,state[0].sections[-1].index)
            setattr(label,key,value);state[0].symbols.append(label)
            with self.assertRaises(ValueError):self.validate(state)

    def test_no_overlap_or_dynamic_relocation(self):
        state=fixture();alias=copy.deepcopy(state[0].sections[-1]);alias.name='.other';state[0].sections.append(alias)
        with self.assertRaises(ValueError):self.validate(state)
        for location in (0x8000,0x7ffe,0x8043):
            state=fixture();replace_relocations(state[0],[(0x1010,23),(0x1014,(2<<8)|21),(location,23)])
            with self.assertRaises(ValueError):self.validate(state)

    def test_selected_code_complete_context_and_zero_credit(self):
        for field,value in [('st_size',462),('st_info',0x12),('st_value',0x3000)]:
            state=fixture();setattr(state[3][0],field,value)
            with self.assertRaises(ValueError):self.validate(state)
        for field in ('code_bytes','data_bytes','complete_units'):
            for value in (False,0.0,1):
                state=fixture();state[1]['credit'][field]=value
                with self.assertRaises(ValueError):self.validate(state)
        for mutation in ('imports','relocations','flags'):
            state=fixture()
            if mutation=='imports':state[1]['imports'].append(copy.deepcopy(state[1]['imports'][0]))
            elif mutation=='relocations':state[1]['got']['relocations'].append(copy.deepcopy(state[1]['got']['relocations'][0]))
            else:state[0].e_flags=0x04000002
            with self.assertRaises(ValueError):self.validate(state)

if __name__=='__main__':unittest.main()
