"""Pure object fixtures for registered SpawnPoint GOT/local-string proof."""

import copy
from dataclasses import replace
import struct
import unittest
from unittest.mock import patch

from tools.elf import ElfFile, Section, Symbol
from tools import local_string_calls as calls


def fixture():
    pool = b'..\\..\\..\\project_vs2008/..\\sources/Generated/readstrct_GameplayPrimitives.h\0'
    symbols = [Symbol('', 0, 0, 0, 0, 0),
        Symbol(calls.SELECTED, 1, 108, 0x22, 0, 1),
        Symbol(calls.BASIC, 0, 0, 0x10, 0, 0),
        Symbol(calls.READ_INT, 0, 0, 0x10, 0, 0),
        Symbol(calls.ALLOC, 0, 0, 0x10, 0, 0),
        Symbol(calls.GOT, 0, 0, 0x10, 0, 0),
        Symbol('.LC0', 0, 0, 0, 0, 2),
        Symbol('$t', 0, 0, 0, 0, 1),
        Symbol('$d', 100, 0, 0, 0, 1),
        Symbol('', 0, 0, 3, 0, 2)]
    roles = [(6,2,10),(12,3,10),(20,3,10),(42,4,10),(64,3,10),
             (82,3,10),(90,3,10),(100,5,25),(104,6,24)]
    data = calls.OBJECT_BYTES + pool
    data += b''.join(struct.pack('<II', offset, target << 8 | kind)
                     for offset,target,kind in roles)
    data += b'\0' * (16 * len(symbols))
    sections = [Section(0,'',0,0,0,0,0,0,0,0,0),
        Section(1,'.text.'+calls.SELECTED,1,6,0,0,108,0,0,4,0),
        Section(2,calls.POOL,1,0x32,0,108,76,0,0,4,1),
        Section(3,'.rel.text.'+calls.SELECTED,9,0,0,184,72,4,1,4,8),
        Section(4,'.symtab',2,0,0,256,len(symbols)*16,0,0,4,16)]
    elf = ElfFile('fixture',data,e_type=1,e_machine=40,e_flags=0x05000000,
                  sections=sections,symbols=symbols)
    return elf,[symbols[1]],copy.deepcopy(calls.FUNCTION_PINS)


def word(elf, offset, value):
    data=bytearray(elf.data)
    struct.pack_into('<I',data,offset,value)
    elf.data=bytes(data)


class LocalStringCallerTests(unittest.TestCase):
    def reject(self, mutate):
        args=fixture()
        mutate(*args)
        with self.assertRaises(ValueError):
            calls.validate_object(*args)

    def test_complete_roles_and_literal_proof_without_mutation(self):
        args=fixture()
        before=copy.deepcopy(args)
        result=calls.validate_object(*args)
        self.assertEqual(args,before)
        self.assertEqual(result['profile'],calls.PROFILE)
        self.assertEqual(result['object_sha256'],calls.digest(args[0].data))
        row=result['symbols'][0]
        self.assertEqual(row['gotpc_consumer_pc_offset'],34)
        self.assertEqual(row['ldr_literal_pc_offsets'],[28,28])
        self.assertEqual([r['offset'] for r in row['roles']],[6,12,20,42,64,82,90,100,104])
        self.assertEqual(row['literal']['sha256'],calls.POOL_SHA256)
        self.assertNotIn('verification',result)
        self.assertNotIn('credit',result)

    def test_projection_calls_unchanged_validator_after_full_proof(self):
        args=fixture()
        canonical=calls.thumb_calls.validate_object
        with patch.object(calls.thumb_calls,'validate_object',wraps=canonical) as spy:
            calls.validate_object(*args)
        projected=spy.call_args.args[0]
        self.assertIs(projected.data,args[0].data)
        self.assertEqual(projected.sections[3].sh_size,56)
        self.assertEqual(args[0].sections[3].sh_size,72)
        self.assertEqual(projected.sections[:3],args[0].sections[:3])
        with patch.object(calls.thumb_calls,'validate_object') as spy:
            elf,selected,bindings=fixture()
            word(elf,100,64)  # tempting incorrect aligned ADD-PC result
            with self.assertRaises(ValueError):
                calls.validate_object(elf,selected,bindings)
            spy.assert_not_called()

    def test_rejects_every_text_and_pool_byte_mutation(self):
        for offset in range(184):
            with self.subTest(offset=offset):
                def mutate(e,*_,offset=offset):
                    b=bytearray(e.data);b[offset]^=1;e.data=bytes(b)
                self.reject(mutate)

    def test_rejects_unknown_profile_and_header(self):
        for profile in ('', 'animobject_ctor_v1', 'vehicle', None):
            with self.subTest(profile=profile):
                with self.assertRaises(ValueError):
                    calls.validate_object(*fixture(),profile=profile)
        for field,value in [('e_flags',0x04000000),('e_flags',0x05000002),('e_type',3),('e_machine',8)]:
            self.reject(lambda e,*_,f=field,v=value:setattr(e,f,v))

    def test_rejects_selected_extent_binding_type_and_visibility(self):
        for field,value in [('st_value',0),('st_value',3),('st_size',106),('st_size',110),
            ('st_info',0x12),('st_info',0x21),('st_other',2),('st_other',4),('st_shndx',2),('st_shndx',0xfff1)]:
            with self.subTest(field=field,value=value):
                self.reject(lambda e,s,b,f=field,v=value:setattr(s[0],f,v))
        self.reject(lambda e,s,b:s.clear())
        self.reject(lambda e,s,b:s.append(s[0]))

    def test_rejects_text_section_metadata_and_duplicates(self):
        for field,value in [('name','.text.other'),('sh_size',110),('sh_addr',4),('sh_flags',7),
            ('sh_flags',2),('sh_type',8),('sh_addralign',2),('sh_entsize',1),('sh_offset',-1)]:
            self.reject(lambda e,*_,f=field,v=value:setattr(e.sections[1],f,v))
        self.reject(lambda e,*_:e.sections.append(replace(e.sections[1],index=5,sh_size=0)))

    def test_rejects_pool_section_metadata_and_extra_pool(self):
        for field,value in [('name','.rodata.other'),('sh_type',8),('sh_flags',0x33),
            ('sh_flags',0x36),('sh_addr',4),('sh_size',75),('sh_size',77),('sh_addralign',1),
            ('sh_entsize',0),('sh_offset',0),('sh_offset',-1)]:
            with self.subTest(field=field,value=value):
                self.reject(lambda e,*_,f=field,v=value:setattr(e.sections[2],f,v))
        self.reject(lambda e,*_:e.sections.append(replace(e.sections[2],index=5,sh_size=0)))
        self.reject(lambda e,*_:e.sections.append(replace(e.sections[2],index=5,name='.rodata.extra')))

    def test_rejects_extra_allocated_bytes_and_file_aliases(self):
        for flags,kind in [(2,1),(3,1),(6,1),(3,8)]:
            self.reject(lambda e,*_,f=flags,k=kind:e.sections.append(
                Section(5,'.extra',k,f,0,0,4,0,0,4,0)))
        self.reject(lambda e,*_:e.sections.append(Section(5,'.alias',1,0,0,108,4,0,0,4,0)))
        self.reject(lambda e,*_:e.sections.append(Section(1,'.extra',1,2,0,500,4,0,0,4,0)))

    def test_rejects_filename_target_aliases_interior_import_or_absolute(self):
        for field,value in [('st_value',1),('st_size',76),('st_info',0x10),('st_info',0x20),
            ('st_info',3),('st_other',2),('st_shndx',0),('st_shndx',0xfff1),('st_shndx',1),
            ('name','.LC1')]:
            self.reject(lambda e,*_,f=field,v=value:setattr(e.symbols[6],f,v))
        self.reject(lambda e,*_:e.symbols.append(replace(e.symbols[6])))
        self.reject(lambda e,*_:e.symbols.append(Symbol('alias',0,0,0,0,2)))
        self.reject(lambda e,*_:e.symbols.append(Symbol('',1,0,3,0,2)))

    def test_rejects_mapping_duplicates_offsets_sizes_and_kind(self):
        for index in (7,8):
            for field,value in [('st_value',4),('st_size',1),('st_info',0x10),('st_other',2)]:
                self.reject(lambda e,*_,i=index,f=field,v=value:setattr(e.symbols[i],f,v))
        self.reject(lambda e,*_:e.symbols.append(replace(e.symbols[7])))

    def test_rejects_import_metadata_definition_and_ambiguity(self):
        for index in (2,3,4,5):
            for field,value in [('st_value',4),('st_size',4),('st_info',0x20),('st_info',0x12),
                ('st_info',0x11),('st_other',2),('st_other',4),('st_shndx',0xfff1),('st_shndx',1)]:
                with self.subTest(index=index,field=field,value=value):
                    self.reject(lambda e,*_,i=index,f=field,v=value:setattr(e.symbols[i],f,v))
            self.reject(lambda e,*_,i=index:e.symbols.append(replace(e.symbols[i])))
        self.reject(lambda e,*_:e.symbols.append(Symbol('extra',0,0,0x10,0,0)))
        self.reject(lambda e,*_:e.symbols.append(Symbol('alias',1,0,0x22,0,1)))
        self.reject(lambda e,*_:e.symbols.append(Symbol(calls.SELECTED,1,108,0x22,0,1)))

    def test_rejects_dependency_pin_change_extra_missing_and_plt(self):
        for name in calls.FUNCTION_PINS:
            for key,value in [('address','0x281523'),('size',2),('sha256','a'*64),('plt_got','0x6000')]:
                self.reject(lambda e,s,b,n=name,k=key,v=value:b[n].__setitem__(k,v))
        self.reject(lambda e,s,b:b.pop(calls.ALLOC))
        self.reject(lambda e,s,b:b.__setitem__('other',copy.deepcopy(b[calls.ALLOC])))

    def test_rejects_every_relocation_record_offset_type_and_symbol(self):
        for index in range(9):
            base=184+8*index
            for delta,value in [(0,0),(0,102),(4,0),(4,7<<8|24),(4,2<<8|25),(4,99<<8|10)]:
                with self.subTest(index=index,delta=delta,value=value):
                    self.reject(lambda e,*_,o=base+delta,v=value:word(e,o,v))
        # Correct count but changed order must not enter the seven-call view.
        self.reject(lambda e,*_:word(e,184+7*8+4,6<<8|24))

    def test_rejects_relocation_table_shape_and_truncation(self):
        for field,value in [('sh_type',4),('sh_type',1),('sh_size',64),('sh_size',80),
            ('sh_entsize',12),('sh_info',2),('sh_link',1),('sh_flags',2),('sh_addr',4),('sh_addralign',1)]:
            self.reject(lambda e,*_,f=field,v=value:setattr(e.sections[3],f,v))
        self.reject(lambda e,*_:e.sections.append(replace(e.sections[3],index=5,sh_size=0)))
        self.reject(lambda e,*_:setattr(e,'data',e.data[:190]))
        self.reject(lambda e,*_:setattr(e,'data',e.data[:-1]))
        self.reject(lambda e,*_:setattr(e.sections[4],'sh_size',0))

    def test_rejects_other_symbol_table_and_unexpected_local_definition(self):
        self.reject(lambda e,*_:setattr(e.symbols[2],'table','.dynsym'))
        self.reject(lambda e,*_:e.symbols.append(Symbol('hidden_helper',0,4,2,0,1)))
        self.reject(lambda e,*_:e.symbols.append(Symbol('zero_object',0,0,1,0,2)))
        self.reject(lambda e,*_:e.symbols.append(Symbol('',1,0,0,0,0xfff1)))
        self.reject(lambda e,*_:e.sections.append(Section(5,'.dynsym',11,0,0,0,0,0,0,4,16)))

    def test_evidence_mutation_does_not_modify_input_or_profile(self):
        args=fixture()
        result=calls.validate_object(*args)
        result['symbols'][0]['literal']['sha256']='a'*64
        result['symbols'][0]['roles'][0]['offset']=0
        again=calls.validate_object(*args)
        self.assertEqual(again['symbols'][0]['roles'][0]['offset'],6)
        self.assertEqual(again['symbols'][0]['literal']['sha256'],calls.POOL_SHA256)


if __name__ == '__main__':
    unittest.main()
