"""Pure closed-profile proof/rejection fixtures for Vehicle::Read objects."""

import copy
from dataclasses import FrozenInstanceError, replace
import struct
import unittest
from unittest.mock import patch

from tools import local_string_calls as calls
from tools.elf import ElfFile, Section, Symbol
from test_local_string_calls import fixture as spawn_fixture


def fixture():
    symbols = [Symbol('',0,0,0,0,0),Symbol(calls.VEHICLE_SELECTED,1,464,0x22,0,1)]
    symbols += [Symbol(name,0,0,0x10,0,0) for name in calls.VEHICLE_FUNCTION_PINS]
    symbols += [Symbol(calls.GOT,0,0,0x10,0,0),Symbol('.LC0',0,0,0,0,2),
                Symbol('$t',0,0,0,0,1),Symbol('$d',456,0,0,0,1),Symbol('',0,0,3,0,2)]
    pool=b'..\\..\\..\\project_vs2008/..\\sources/Generated/readstrct_Vehicles.h\0\0\0'
    indices={s.name:i for i,s in enumerate(symbols) if s.name}
    data=calls.VEHICLE_OBJECT_BYTES+pool
    data+=b''.join(struct.pack('<II',offset,indices[name]<<8|kind)
                  for offset,kind,name,_ in calls.VEHICLE_ROLES)
    symoff=len(data)
    data+=b'\0'*(16*len(symbols))
    sections=[Section(0,'',0,0,0,0,0,0,0,0,0),
        Section(1,'.text.'+calls.VEHICLE_SELECTED,1,6,0,0,464,0,0,4,0),
        Section(2,calls.POOL,1,0x32,0,464,68,0,0,4,1),
        Section(3,'.rel.text.'+calls.VEHICLE_SELECTED,9,0,0,532,376,4,1,4,8),
        Section(4,'.symtab',2,0,0,symoff,16*len(symbols),0,0,4,16)]
    elf=ElfFile('fixture',data,e_type=1,e_machine=40,e_flags=0x05000000,
                sections=sections,symbols=symbols)
    return elf,[symbols[1]],copy.deepcopy(calls.VEHICLE_FUNCTION_PINS)


def word(elf,offset,value):
    data=bytearray(elf.data);struct.pack_into('<I',data,offset,value);elf.data=bytes(data)


class VehicleStringCallerTests(unittest.TestCase):
    def reject(self,mutate):
        args=fixture();mutate(*args)
        with self.assertRaises(ValueError):calls.validate_object(*args,profile=calls.VEHICLE_PROFILE)

    def test_complete_closed_profile_without_mutation_or_credit(self):
        args=fixture();before=copy.deepcopy(args)
        evidence=calls.validate_object(*args,profile=calls.VEHICLE_PROFILE)
        self.assertEqual(args,before)
        row=evidence['symbols'][0]
        self.assertEqual(row['size'],464)
        self.assertEqual(len(row['roles']),47)
        self.assertEqual(sum(r['type']==10 for r in row['roles']),45)
        self.assertEqual(row['roles'][-2:], [
            {'offset':456,'type':25,'symbol':calls.GOT,'addend':358},
            {'offset':460,'type':24,'symbol':'.LC0','addend':0}])
        self.assertEqual(row['gotpc_consumer_pc_offset'],98)
        self.assertEqual(row['ldr_literal_pc_offsets'],[92,92])
        self.assertEqual(row['literal']['size'],68)
        self.assertEqual(row['literal']['string_size'],66)
        self.assertEqual(row['literal']['padding_hex'],'0000')
        self.assertNotIn('credit',evidence)
        self.assertNotIn('verification',evidence)

    def test_default_spawn_rejects_vehicle_and_vehicle_rejects_spawn(self):
        with self.assertRaises(ValueError):calls.validate_object(*fixture())
        with self.assertRaises(ValueError):calls.validate_object(*spawn_fixture(),profile=calls.VEHICLE_PROFILE)
        for profile in ('vehicle','miami-vehicle-local-string-v1','',None,{}):
            with self.assertRaises(ValueError):calls.validate_object(*fixture(),profile=profile)

    def test_exact_45_call_readonly_projection_after_full47_role_proof(self):
        args=fixture();canonical=calls.thumb_calls.validate_object
        with patch.object(calls.thumb_calls,'validate_object',wraps=canonical) as spy:
            calls.validate_object(*args,profile=calls.VEHICLE_PROFILE)
        view=spy.call_args.args[0]
        self.assertIs(view.data,args[0].data)
        self.assertEqual(view.sections[3].sh_size,360)
        self.assertEqual(args[0].sections[3].sh_size,376)
        for offset,value in ((456,356),(456,360),(460,1)):
            with patch.object(calls.thumb_calls,'validate_object') as spy:
                e,s,b=fixture();word(e,offset,value)
                with self.assertRaises(ValueError):calls.validate_object(e,s,b,profile=calls.VEHICLE_PROFILE)
                spy.assert_not_called()

    def test_every_code_string_and_padding_byte_is_pinned(self):
        for offset in range(532):
            with self.subTest(offset=offset):
                def mutate(e,*_,offset=offset):
                    data=bytearray(e.data);data[offset]^=1;e.data=bytes(data)
                self.reject(mutate)

    def test_every_original_relocation_offset_kind_and_target_is_pinned(self):
        for index in range(47):
            for delta,value in ((0,2),(4,0),(4,255<<8|10)):
                with self.subTest(index=index,delta=delta,value=value):
                    self.reject(lambda e,*_,o=532+8*index+delta,v=value:word(e,o,v))
        self.reject(lambda e,*_:word(e,532+45*8+4,9<<8|24))

    def test_exact_relocation_table_type_shape_and_no_other_records(self):
        for field,value in (('sh_type',4),('sh_size',360),('sh_size',384),('sh_entsize',12),
            ('sh_link',1),('sh_info',2),('sh_flags',2),('sh_addralign',1)):
            self.reject(lambda e,*_,f=field,v=value:setattr(e.sections[3],f,v))
        self.reject(lambda e,*_:e.sections.append(replace(e.sections[3],index=5,sh_size=0)))

    def test_weak_complete_selected_definition_and_mapping(self):
        for field,value in (('st_value',0),('st_value',3),('st_size',462),('st_size',466),
            ('st_info',0x12),('st_other',2),('st_shndx',2)):
            self.reject(lambda e,s,b,f=field,v=value:setattr(s[0],f,v))
        self.reject(lambda e,*_:e.symbols.append(Symbol(calls.VEHICLE_SELECTED,1,464,0x22,0,1)))
        self.reject(lambda e,*_:e.symbols.append(Symbol('alias',1,0,0x22,0,1)))
        self.reject(lambda e,*_:setattr(next(s for s in e.symbols if s.name=='$d'),'st_value',454))

    def test_pool_requires_full68_span_and_two_zero_padding_bytes(self):
        for field,value in (('sh_size',66),('sh_size',67),('sh_size',69),('sh_flags',0x33),
            ('sh_flags',0x36),('sh_type',8),('sh_addralign',1),('sh_entsize',0),('sh_addr',4)):
            self.reject(lambda e,*_,f=field,v=value:setattr(e.sections[2],f,v))
        self.reject(lambda e,*_:e.sections.append(replace(e.sections[2],index=5,name='.extra')))
        self.reject(lambda e,*_:e.sections.append(replace(e.sections[2],index=5,sh_size=0)))

    def test_pool_target_must_be_unique_actual_local_start(self):
        for field,value in (('st_value',1),('st_value',66),('st_size',68),('st_info',0x10),
            ('st_info',3),('st_other',2),('st_shndx',0),('st_shndx',0xfff1)):
            self.reject(lambda e,*_,f=field,v=value:setattr(next(s for s in e.symbols if s.name=='.LC0'),f,v))
        self.reject(lambda e,*_:e.symbols.append(copy.copy(next(s for s in e.symbols if s.name=='.LC0'))))

    def test_all_six_helpers_require_exact_pins_and_undefined_metadata(self):
        for name in calls.VEHICLE_FUNCTION_PINS:
            for key,value in (('size',1),('address','0x1'),('sha256','0'*64),('plt_got','0x1000')):
                self.reject(lambda e,s,b,n=name,k=key,v=value:b[n].__setitem__(k,v))
            for field,value in (('st_shndx',0xfff1),('st_value',4),('st_size',2),
                ('st_info',0x20),('st_info',0x12),('st_other',2)):
                self.reject(lambda e,*_,n=name,f=field,v=value:setattr(next(s for s in e.symbols if s.name==n),f,v))
        self.reject(lambda e,s,b:b.pop(calls.ALLOC))
        self.reject(lambda e,*_:e.symbols.append(Symbol('extra',0,0,0x10,0,0)))

    def test_internal_registered_descriptor_and_return_evidence_are_independent(self):
        shape=calls._registered_profile(calls.VEHICLE_PROFILE)
        with self.assertRaises(FrozenInstanceError):shape.pool_size=66
        pins=shape.function_pins();pins[calls.ALLOC]['size']=1
        self.assertEqual(shape.function_pins()[calls.ALLOC]['size'],72)
        args=fixture();evidence=calls.validate_object(*args,profile=calls.VEHICLE_PROFILE)
        evidence['symbols'][0]['literal']['padding_hex']='ffff'
        again=calls.validate_object(*args,profile=calls.VEHICLE_PROFILE)
        self.assertEqual(again['symbols'][0]['literal']['padding_hex'],'0000')


if __name__=='__main__':
    unittest.main()
