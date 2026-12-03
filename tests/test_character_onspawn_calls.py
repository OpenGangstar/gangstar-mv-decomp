"""Captured original OnSpawn object fixtures, no retail or compiler needed."""
import copy
from dataclasses import FrozenInstanceError
import struct
import unittest
from unittest.mock import patch
from tools import character_onspawn_calls as calls
from tools import initialized_mutable_globals as globals_
from tools.elf import ElfFile, Section, Symbol

TEMPLATE = bytes.fromhex('f0b5234b234a85b07b449a582423c35c041cd35cff2b02d00369002b32d0a2880223201c1343a380fff7feff2069012100250368c42676009b6c9847bc239b00e058012103689b6c98472268b023201cd35898472368009501950295fe229f59201c532192050023b8472368009501950295fe229d59201c5b2192050023a84705b0f0bd0368002100221b689847c6e78400000000000000')

def fixture():
    name=calls.SELECTED
    symbols=[Symbol("",0,0,0,0,0),Symbol("CharacterOnSpawn.cpp",0,0,4,0,0xfff1),
        Symbol("",0,0,3,0,1),Symbol("",0,0,3,0,2),Symbol("",0,0,3,0,3),
        Symbol("$t",0,0,0,0,1),Symbol("",0,0,3,0,4),Symbol("$t",0,0,0,0,4),
        Symbol("$d",144,0,0,0,4),Symbol("",0,0,3,0,7),Symbol("",0,0,3,0,6),Symbol("",0,0,3,0,8),
        Symbol(name,1,152,0x12,0,4)]
    symbols += [Symbol(n,0,0,0x10,0,0) for n in (*calls.EXTERNAL_FUNCTIONS,calls.GOT,calls.GLOBAL)]
    indices={symbol.name:index for index,symbol in enumerate(symbols) if symbol.name}
    roles=[(offset,10,indices[n]) for offset,n in calls.CALLS]+[(144,25,indices[calls.GOT]),(148,26,indices[calls.GLOBAL])]
    data=TEMPLATE+b"".join(struct.pack("<II",o,i<<8|t) for o,t,i in roles)+bytes(18+41+1+len(symbols)*16+1)
    tail=152+24
    sections=[Section(0,"",0,0,0,0,0,0,0,0,0),Section(1,".text",1,6,0,0,0,0,0,2,0),
        Section(2,".data",1,3,0,0,0,0,0,1,0),Section(3,".bss",8,3,0,0,0,0,0,1,0),
        Section(4,".text."+name,1,6,0,0,152,0,0,4,0),Section(5,".rel.text."+name,9,0,0,152,24,10,4,4,8),
        Section(6,".comment",1,0,0,tail,18,0,0,1,0),Section(7,".note.GNU-stack",1,0,0,tail+18,0,0,0,1,0),
        Section(8,".ARM.attributes",0x70000003,0,0,tail+18,41,0,0,1,0),Section(9,".shstrtab",3,0,0,tail+59,1,0,0,1,0),
        Section(10,".symtab",2,0,0,tail+60,len(symbols)*16,11,12,4,16),Section(11,".strtab",3,0,0,tail+60+len(symbols)*16,1,0,0,1,0)]
    elf=ElfFile("synthetic",data,e_type=1,e_machine=40,e_flags=0x05000000,sections=sections,symbols=symbols)
    return elf,[symbols[12]],copy.deepcopy(calls.EXTERNAL_FUNCTIONS),{calls.GLOBAL:globals_._descriptor()}

def word(elf,offset,value):
    raw=bytearray(elf.data);struct.pack_into("<I",raw,offset,value);elf.data=bytes(raw)

class CharacterOnSpawnObjectTests(unittest.TestCase):
    def reject(self,mutate):
        args=fixture();mutate(*args)
        with self.assertRaises(ValueError):calls.validate_object(*args)

    def test_positive_full_original_proof_and_immutable_evidence(self):
        args=fixture();before=copy.deepcopy(args)
        result=calls.validate_object(*args)
        self.assertEqual(args,before);self.assertEqual(result.selected_size,152)
        self.assertEqual(result.proof_scope,"object_only_no_credit")
        self.assertEqual([x.type for x in result.roles],[10,25,26])
        with self.assertRaises(FrozenInstanceError):result.selected_size=1

    def test_real_canonical_call_validator_used_after_exhaustive_original_roles(self):
        with patch.object(calls,"validate_thumb_calls",wraps=calls.validate_thumb_calls) as delegated:
            calls.validate_object(*fixture());self.assertEqual(delegated.call_count,1)
            projection=delegated.call_args.args[0]
            self.assertEqual(projection.sections[5].sh_size,8)
        args=fixture();word(args[0],152+1*8+4,14<<8|26)
        with patch.object(calls,"validate_thumb_calls",wraps=calls.validate_thumb_calls) as delegated:
            with self.assertRaises(ValueError):calls.validate_object(*args)
            delegated.assert_not_called()

    def test_unknown_or_cross_profile_rejects(self):
        for value in (None,False,{},"application_instance_nobits_v1","miami_camera_manager_update_v1","miami-got-v1"):
            with self.subTest(value=value),self.assertRaises(ValueError):calls.validate_object(*fixture(),profile=value)

    def test_all152_template_bytes_pinned(self):
        for offset in range(152):
            with self.subTest(offset=offset):
                def change(e,*_,offset=offset):
                    b=bytearray(e.data);b[offset]^=1;e.data=bytes(b)
                self.reject(change)

    def test_decoded_consumers_independently_reject_wrong_ldr_pc_register_and_flow(self):
        calls.validate_consumers(TEMPLATE)
        for offset in (2,4,8,10,12,14,18,20,24,28,30,38,56,58,60,62,64,70,72,76,80,82,98,104,120,126,132,134,136,138,140,144,148):
            b=bytearray(TEMPLATE);b[offset]^=1
            with self.subTest(offset=offset),self.assertRaises(ValueError):calls.validate_consumers(bytes(b))

    def test_relocation_order_target_type_symbol_addend_and_extent(self):
        for index in range(3):
            for relative,value in ((0,665),(4,0),(4,13<<8|2),(4,99<<8|10)):
                with self.subTest(index=index,relative=relative,value=value):
                    self.reject(lambda e,*_,i=index,r=relative,v=value:word(e,152+i*8+r,v))
        self.reject(lambda e,*_:setattr(e.sections[5],"sh_size",32))
        self.reject(lambda e,*_:setattr(e.sections[5],"sh_type",4))
        self.reject(lambda e,*_:setattr(e.sections[5],"sh_info",1))
        self.reject(lambda e,*_:setattr(e.sections[5],"sh_link",11))

    def test_import_preemption_duplicate_alias_mapping_and_other_definition_reject(self):
        for index in range(12,16):
            self.reject(lambda e,s,*_,i=index:e.symbols.append(copy.deepcopy(e.symbols[i])))
        for index in range(13,16):
            for key,value in (("st_shndx",0xfff1),("st_other",2),("st_info",0x20),("st_value",1),("st_size",4)):
                self.reject(lambda e,s,*_,i=index,k=key,v=value:setattr(e.symbols[i],k,v))
        self.reject(lambda e,*_:setattr(e.symbols[8],"st_value",142))
        self.reject(lambda e,*_:e.symbols.append(Symbol("alias",1,152,0x12,0,4)))
        self.reject(lambda e,*_:setattr(e.symbols[12],"st_info",0x22))

    def test_header_section_payload_and_metadata_shape_reject(self):
        for key,value in (("e_type",3),("e_type",True),("e_flags",0x05000002),("e_flags",0x04000000),("e_machine",3)):
            self.reject(lambda e,*_,k=key,v=value:setattr(e,k,v))
        for index,key,value in ((4,"sh_size",154),(4,"sh_addralign",2),(2,"sh_size",4),(3,"sh_size",4),
            (4,"sh_offset",1),(10,"sh_info",13),(10,"sh_link",9),(10,"sh_entsize",8),(4,"sh_type",3),
            (5,"sh_entsize",True),(5,"sh_addralign",2)):
            self.reject(lambda e,*_,i=index,k=key,v=value:setattr(e.sections[i],k,v))

    def test_helper_pin_and_mutable_identity_are_closed_typed_schemas(self):
        for name in calls.EXTERNAL_FUNCTIONS:
            self.reject(lambda e,s,f,g,n=name:f[n].update(size=True))
            self.reject(lambda e,s,f,g,n=name:f[n].update(address="0x1"))
        self.reject(lambda e,s,f,g:f.update(alias={}))
        self.reject(lambda e,s,f,g:g.update(differentGlobal=g.pop(calls.GLOBAL)))
        for key,value in (("size",True),("address","0x6773f9"),("binding",True),("relocations",[{}])):
            self.reject(lambda e,s,f,g,k=key,v=value:g[calls.GLOBAL].__setitem__(k,v))
        self.reject(lambda e,s,f,g:g[calls.GLOBAL]["storage"].pop("load_segment"))

class MoreOriginalBoundaryTests(unittest.TestCase):
    reject = CharacterOnSpawnObjectTests.reject
    def test_instantiated_external_table_definition_and_extra_allocated_section_reject(self):
        self.reject(lambda e,*_: e.symbols.append(Symbol(calls.GLOBAL,0,256,0x11,0,2)))
        self.reject(lambda e,*_: e.sections.append(Section(12,".data.pool",1,3,0,0,256,0,0,4,0)))

    def test_separate_selected_bool_metadata_rejects(self):
        args=list(fixture());args[1]=copy.deepcopy(args[1]);args[1][0].st_value=True
        with self.assertRaises(ValueError):calls.validate_object(*args)

    def test_original_sections_and_bytes_preserved_when_delegated_validator_rejects(self):
        args=fixture();before=copy.deepcopy(args)
        with patch.object(calls,"validate_thumb_calls",side_effect=ValueError("delegated failure")):
            with self.assertRaises(ValueError):calls.validate_object(*args)
        self.assertEqual(args,before)

    def test_typed_global_initial_file_and_runtime_boundary_rejects(self):
        self.reject(lambda e,s,f,g:g[calls.GLOBAL]["storage"].update(initial_file_sha256="0"*64))
        self.reject(lambda e,s,f,g:g[calls.GLOBAL]["storage"].update(runtime_values="fixed"))
        self.reject(lambda e,s,f,g:g[calls.GLOBAL].update(payload="ff"))

if __name__=="__main__":unittest.main()
