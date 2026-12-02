"""Captured original-template fixtures; no compiler or retail input required."""
import copy
from dataclasses import FrozenInstanceError
import struct
import unittest
from unittest.mock import patch
from tools import driving_hud_show_calls as calls
from tools import nobits_globals as globals_
from tools.elf import ElfFile, Section, Symbol

TEMPLATE = bytes.fromhex("70b5a24d836801217d44041c0171c2680b4200d02ae1990700d51fe1590700d50fe1190700d5ffe0590400d5f4e0190400d5e9e0590300d5dee0190300d5d3e0d90300d5c8e0990300d5bde0d90200d5b2e0990200d5a7e0190600d59be0d90500d58fe0d90400d583e0590500d577e0990000d56be0190160d4990455d4d90146d499013bd4d90030d4d10727d4da060cd4190209d50120fff7fefffff7feff7b4bc3589868fff7feff70bd794bed58286803685b6c984700280ed0286803685b6c9847fff7feff4a2800d1d6e0f22800d1d3e0052800d1d0e0a368d9e72369d86f03681b699847a368d0e72269c023d05803681b699847a368e268c5e72269b023d05803681b699847a368e268bae72369586f03681b6998472369986f03681b699847a368e268abe72269b423d05803681b699847a368e268a0e72269a823d05803681b699847a368e26895e72269a423d05803681b699847a368e2688ae72269a023d05803681b699847a368e2687ee72269bc23d05803681b699847a368e26872e72269d023d05803681b699847a368e26866e722699c23d05803681b699847a368e2685ae72369586e03681b699847a368e2684fe72369986e03681b699847a368e26844e72369d86d03681b699847a368e26839e72369186e03681b699847a368e2682ee72369986d03681b699847a368e26823e72369586d03681b699847a368e26818e72369186b03681b699847a368e2680de72369586b03681b699847a368e26802e72369186c03681b6998472369586c03681b699847a368e268f2e62369986b03681b6998472369d86b03681b699847a368e268e2e62369d86a03681b699847a368e268d7e60369986a03681b699847a368e268cce622699423d05803681b699847a36802e780020000e479010000000000")

def fixture():
    name = calls.SELECTED
    symbols = [Symbol("",0,0,0,0,0), Symbol("CDrivingHudShow.cpp",0,0,4,0,0xfff1),
        Symbol("",0,0,3,0,1),Symbol("",0,0,3,0,2),Symbol("",0,0,3,0,3),
        Symbol("$t",0,0,0,0,1),Symbol("",0,0,3,0,4),Symbol("$t",0,0,0,0,4),
        Symbol("$d",652,0,0,0,4),Symbol("",0,0,3,0,7),Symbol("",0,0,3,0,6),Symbol("",0,0,3,0,8),
        Symbol(name,1,664,0x12,0,4)]
    symbols += [Symbol(n,0,0,0x10,0,0) for n in (*calls.EXTERNAL_FUNCTIONS,calls.GOT,calls.GLOBAL)]
    roles = [(152,10,13),(156,10,14),(166,10,15),(196,10,16),(652,25,17),(660,26,18)]
    data=TEMPLATE+b"".join(struct.pack("<II",o,i<<8|t) for o,t,i in roles)+bytes(18+41+1+len(symbols)*16+1)
    sections=[Section(0,"",0,0,0,0,0,0,0,0,0),Section(1,".text",1,6,0,0,0,0,0,2,0),
        Section(2,".data",1,3,0,0,0,0,0,1,0),Section(3,".bss",8,3,0,0,0,0,0,1,0),
        Section(4,".text."+name,1,6,0,0,664,0,0,4,0),Section(5,".rel.text."+name,9,0,0,664,48,10,4,4,8),
        Section(6,".comment",1,0,0,712,18,0,0,1,0),Section(7,".note.GNU-stack",1,0,0,730,0,0,0,1,0),
        Section(8,".ARM.attributes",0x70000003,0,0,730,41,0,0,1,0),Section(9,".shstrtab",3,0,0,771,1,0,0,1,0),
        Section(10,".symtab",2,0,0,772,len(symbols)*16,11,12,4,16),Section(11,".strtab",3,0,0,772+len(symbols)*16,1,0,0,1,0)]
    elf=ElfFile("synthetic",data,e_type=1,e_machine=40,e_flags=0x05000000,sections=sections,symbols=symbols)
    return elf,[symbols[12]],copy.deepcopy(calls.EXTERNAL_FUNCTIONS),{calls.GLOBAL:globals_._descriptor(globals_._PLAYER_REGISTERED)}

def word(elf,offset,value):
    raw=bytearray(elf.data);struct.pack_into("<I",raw,offset,value);elf.data=bytes(raw)

class DrivingHudShowObjectTests(unittest.TestCase):
    def reject(self,mutate):
        args=fixture();mutate(*args)
        with self.assertRaises(ValueError):calls.validate_object(*args)

    def test_positive_full_original_proof_and_immutable_evidence(self):
        args=fixture();before=copy.deepcopy(args)
        result=calls.validate_object(*args)
        self.assertEqual(args,before);self.assertEqual(result.selected_size,664)
        self.assertEqual(result.proof_scope,"object_only_no_credit")
        self.assertEqual([x.type for x in result.roles],[10,10,10,10,25,26])
        with self.assertRaises(FrozenInstanceError):result.selected_size=1

    def test_real_canonical_call_validator_used_after_exhaustive_original_roles(self):
        with patch.object(calls,"validate_thumb_calls",wraps=calls.validate_thumb_calls) as delegated:
            calls.validate_object(*fixture());self.assertEqual(delegated.call_count,1)
            projection=delegated.call_args.args[0]
            self.assertEqual(projection.sections[5].sh_size,32)
        args=fixture();word(args[0],664+4*8+4,17<<8|26)
        with patch.object(calls,"validate_thumb_calls",wraps=calls.validate_thumb_calls) as delegated:
            with self.assertRaises(ValueError):calls.validate_object(*args)
            delegated.assert_not_called()

    def test_unknown_or_cross_profile_rejects(self):
        for value in (None,False,{},"application_instance_nobits_v1","miami-got-v1"):
            with self.subTest(value=value),self.assertRaises(ValueError):calls.validate_object(*fixture(),profile=value)

    def test_all664_template_bytes_pinned(self):
        for offset in range(664):
            with self.subTest(offset=offset):
                def change(e,*_,offset=offset):
                    b=bytearray(e.data);b[offset]^=1;e.data=bytes(b)
                self.reject(change)

    def test_decoded_consumers_independently_reject_wrong_ldr_pc_register_and_flow(self):
        calls.validate_consumers(TEMPLATE)
        for offset in (2,3,8,9,172,173,174,176,178,180,182,188,190,192,194,652,656,660):
            b=bytearray(TEMPLATE);b[offset]^=1
            with self.subTest(offset=offset),self.assertRaises(ValueError):calls.validate_consumers(bytes(b))

    def test_relocation_order_target_type_symbol_addend_and_extent(self):
        for index in range(6):
            for relative,value in ((0,665),(4,0),(4,13<<8|2),(4,18<<8|10)):
                with self.subTest(index=index,relative=relative,value=value):
                    self.reject(lambda e,*_,i=index,r=relative,v=value:word(e,664+i*8+r,v))
        self.reject(lambda e,*_:setattr(e.sections[5],"sh_size",40))
        self.reject(lambda e,*_:setattr(e.sections[5],"sh_type",4))
        self.reject(lambda e,*_:setattr(e.sections[5],"sh_info",1))
        self.reject(lambda e,*_:setattr(e.sections[5],"sh_link",11))

    def test_import_preemption_duplicate_alias_mapping_and_other_definition_reject(self):
        for index in range(12,19):
            self.reject(lambda e,s,*_,i=index:e.symbols.append(copy.deepcopy(e.symbols[i])))
        for index in range(13,19):
            for key,value in (("st_shndx",0xfff1),("st_other",2),("st_info",0x20),("st_value",1),("st_size",4)):
                self.reject(lambda e,s,*_,i=index,k=key,v=value:setattr(e.symbols[i],k,v))
        self.reject(lambda e,*_:setattr(e.symbols[8],"st_value",650))
        self.reject(lambda e,*_:e.symbols.append(Symbol("alias",1,664,0x12,0,4)))
        self.reject(lambda e,*_:setattr(e.symbols[12],"st_info",0x22))

    def test_header_section_payload_and_metadata_shape_reject(self):
        for key,value in (("e_type",3),("e_type",True),("e_flags",0x05000002),("e_flags",0x04000000),("e_machine",3)):
            self.reject(lambda e,*_,k=key,v=value:setattr(e,k,v))
        for index,key,value in ((4,"sh_size",666),(4,"sh_addralign",2),(2,"sh_size",4),(3,"sh_size",4),
            (4,"sh_offset",1),(10,"sh_info",13),(10,"sh_link",9),(10,"sh_entsize",8),(4,"sh_type",3),
            (5,"sh_entsize",True),(5,"sh_addralign",2)):
            self.reject(lambda e,*_,i=index,k=key,v=value:setattr(e.sections[i],k,v))

    def test_helper_pin_and_player_identity_are_closed_typed_schemas(self):
        for name in calls.EXTERNAL_FUNCTIONS:
            self.reject(lambda e,s,f,g,n=name:f[n].update(size=True))
            self.reject(lambda e,s,f,g,n=name:f[n].update(address="0x1"))
        self.reject(lambda e,s,f,g:f.update(alias={}))
        self.reject(lambda e,s,f,g:g.update(gApplication=g.pop(calls.GLOBAL)))
        for key,value in (("size",True),("address","0x6813bc"),("sha256","0"*64),("relocations",[{}])):
            self.reject(lambda e,s,f,g,k=key,v=value:g[calls.GLOBAL].__setitem__(k,v))
        self.reject(lambda e,s,f,g:g[calls.GLOBAL]["storage"].pop("load_segment"))

if __name__=="__main__":unittest.main()
