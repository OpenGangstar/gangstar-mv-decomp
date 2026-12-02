"""Captured original FollowCamera update object fixtures, no retail or compiler needed."""
import copy
from dataclasses import FrozenInstanceError
import struct
import unittest
from unittest.mock import patch
from tools import follow_camera_update_calls as calls
from tools import nobits_globals as globals_
from tools.elf import ElfFile, Section, Symbol

TEMPLATE = bytes.fromhex('f0b55f4656464d464446f0b42023af4dc35c9fb07d44041c002b12d146683269002a04d08e235b00d358da070ad4fff7fefffa21c06c8905fff7feff002800d02de16668002e00d1bee0a14beb581b681b6b5a889f4b9a4200d129e1216b2069fff7feff33681bad311cdb6d8146281c98471b99a068fff7feff6968061ce068fff7feffa968071c2069fff7feff311c051c301cfff7feff391c061c381cfff7feff011c301cfff7feff291c061c281cfff7feff011c301cfff7fefffff7feff854b984200dd86e001222c23e2546168824bcb5c002b2dd0814d4b59002b29d00a6894235b00d35812ae301c9a46d36d9847676879590fad281c0b68db6d984769687068fff7feffa9688046b068fff7feff0f99061c1298fff7feff0cad43460c906b60ae60281cfff7feff011c381cd04761680a6896235b00d358081c9847026846688768606892469423026809add358984761682063281c0b68db6d98476368604a9a5c002a00d07ae0301c5e49fff7feff6968fff7feff5b498046381cfff7feffa968fff7feff5749071c5046fff7feff0999fff7feff03ae434673600390311c201cb760fff7feff206b4946fff7feff291c2061201cfff7feff206b4a49fff7feffe0611fb03cbc90469946a246ab46f0bd2c25635d002b00d176e7666894235b00326818af381cd358211c019323685b6998477b68bf6880221206b8464046002193469a46fff7feffd344011c5846fff7feff80231b061590181c40440021fff7feff1899fff7feff189a80231b0615af78600021d018fff7feff002180465046fff7feff011c4046fff7feffb860391c301c019a90470023635535e706aa9046ba22920099584046fff7feffab6842469068191c9b46fff7feff1b49fff7feff804641465846fff7feffa860206b4146fff7feff206366e7606800280fd0043803685b6b00219847c8e6311c0022201cfff7feff01222c23e2546668cbe6036800205b6beee7b402000000000000fd5f000004170300760600004c060000560400000000e14300003443b4f9b642')

def fixture():
    name=calls.SELECTED
    symbols=[Symbol("",0,0,0,0,0),Symbol("FollowCameraUpdate.cpp",0,0,4,0,0xfff1),
        Symbol("",0,0,3,0,1),Symbol("",0,0,3,0,2),Symbol("",0,0,3,0,3),
        Symbol("$t",0,0,0,0,1),Symbol("",0,0,3,0,4),Symbol("$t",0,0,0,0,4),
        Symbol("$d",716,0,0,0,4),Symbol("",0,0,3,0,7),Symbol("",0,0,3,0,6),Symbol("",0,0,3,0,8),
        Symbol(name,1,756,0x12,0,4)]
    symbols += [Symbol(n,0,0,0x10,0,0) for n in (*calls.EXTERNAL_FUNCTIONS,calls.GOT,calls.GLOBAL)]
    indices={symbol.name:index for index,symbol in enumerate(symbols) if symbol.name}
    roles=[(offset,10,indices[n]) for offset,n in calls.CALLS]+[(716,25,indices[calls.GOT]),(720,26,indices[calls.GLOBAL])]
    data=TEMPLATE+b"".join(struct.pack("<II",o,i<<8|t) for o,t,i in roles)+bytes(18+41+1+len(symbols)*16+1)
    tail=756+328
    sections=[Section(0,"",0,0,0,0,0,0,0,0,0),Section(1,".text",1,6,0,0,0,0,0,2,0),
        Section(2,".data",1,3,0,0,0,0,0,1,0),Section(3,".bss",8,3,0,0,0,0,0,1,0),
        Section(4,".text."+name,1,6,0,0,756,0,0,4,0),Section(5,".rel.text."+name,9,0,0,756,328,10,4,4,8),
        Section(6,".comment",1,0,0,tail,18,0,0,1,0),Section(7,".note.GNU-stack",1,0,0,tail+18,0,0,0,1,0),
        Section(8,".ARM.attributes",0x70000003,0,0,tail+18,41,0,0,1,0),Section(9,".shstrtab",3,0,0,tail+59,1,0,0,1,0),
        Section(10,".symtab",2,0,0,tail+60,len(symbols)*16,11,12,4,16),Section(11,".strtab",3,0,0,tail+60+len(symbols)*16,1,0,0,1,0)]
    elf=ElfFile("synthetic",data,e_type=1,e_machine=40,e_flags=0x05000000,sections=sections,symbols=symbols)
    return elf,[symbols[12]],copy.deepcopy(calls.EXTERNAL_FUNCTIONS),{calls.GLOBAL:globals_._descriptor(globals_._CAMERA_REGISTERED)}

def word(elf,offset,value):
    raw=bytearray(elf.data);struct.pack_into("<I",raw,offset,value);elf.data=bytes(raw)

class FollowCameraUpdateObjectTests(unittest.TestCase):
    def reject(self,mutate):
        args=fixture();mutate(*args)
        with self.assertRaises(ValueError):calls.validate_object(*args)

    def test_positive_full_original_proof_and_immutable_evidence(self):
        args=fixture();before=copy.deepcopy(args)
        result=calls.validate_object(*args)
        self.assertEqual(args,before);self.assertEqual(result.selected_size,756)
        self.assertEqual(result.proof_scope,"object_only_no_credit")
        self.assertEqual([x.type for x in result.roles],[10]*39+[25,26])
        with self.assertRaises(FrozenInstanceError):result.selected_size=1

    def test_real_canonical_call_validator_used_after_exhaustive_original_roles(self):
        with patch.object(calls,"validate_thumb_calls",wraps=calls.validate_thumb_calls) as delegated:
            calls.validate_object(*fixture());self.assertEqual(delegated.call_count,1)
            projection=delegated.call_args.args[0]
            self.assertEqual(projection.sections[5].sh_size,312)
        args=fixture();word(args[0],756+4*8+4,19<<8|26)
        with patch.object(calls,"validate_thumb_calls",wraps=calls.validate_thumb_calls) as delegated:
            with self.assertRaises(ValueError):calls.validate_object(*args)
            delegated.assert_not_called()

    def test_unknown_or_cross_profile_rejects(self):
        for value in (None,False,{},"application_instance_nobits_v1","miami-got-v1"):
            with self.subTest(value=value),self.assertRaises(ValueError):calls.validate_object(*fixture(),profile=value)

    def test_all756_template_bytes_pinned(self):
        for offset in range(756):
            with self.subTest(offset=offset):
                def change(e,*_,offset=offset):
                    b=bytearray(e.data);b[offset]^=1;e.data=bytes(b)
                self.reject(change)

    def test_decoded_consumers_independently_reject_wrong_ldr_pc_register_and_flow(self):
        calls.validate_consumers(TEMPLATE)
        for offset in (14,15,20,21,74,75,76,77,716,720):
            b=bytearray(TEMPLATE);b[offset]^=1
            with self.subTest(offset=offset),self.assertRaises(ValueError):calls.validate_consumers(bytes(b))

    def test_relocation_order_target_type_symbol_addend_and_extent(self):
        for index in range(41):
            for relative,value in ((0,665),(4,0),(4,13<<8|2),(4,99<<8|10)):
                with self.subTest(index=index,relative=relative,value=value):
                    self.reject(lambda e,*_,i=index,r=relative,v=value:word(e,756+i*8+r,v))
        self.reject(lambda e,*_:setattr(e.sections[5],"sh_size",40))
        self.reject(lambda e,*_:setattr(e.sections[5],"sh_type",4))
        self.reject(lambda e,*_:setattr(e.sections[5],"sh_info",1))
        self.reject(lambda e,*_:setattr(e.sections[5],"sh_link",11))

    def test_import_preemption_duplicate_alias_mapping_and_other_definition_reject(self):
        for index in range(12,26):
            self.reject(lambda e,s,*_,i=index:e.symbols.append(copy.deepcopy(e.symbols[i])))
        for index in range(13,26):
            for key,value in (("st_shndx",0xfff1),("st_other",2),("st_info",0x20),("st_value",1),("st_size",4)):
                self.reject(lambda e,s,*_,i=index,k=key,v=value:setattr(e.symbols[i],k,v))
        self.reject(lambda e,*_:setattr(e.symbols[8],"st_value",258))
        self.reject(lambda e,*_:e.symbols.append(Symbol("alias",1,756,0x12,0,4)))
        self.reject(lambda e,*_:setattr(e.symbols[12],"st_info",0x22))

    def test_header_section_payload_and_metadata_shape_reject(self):
        for key,value in (("e_type",3),("e_type",True),("e_flags",0x05000002),("e_flags",0x04000000),("e_machine",3)):
            self.reject(lambda e,*_,k=key,v=value:setattr(e,k,v))
        for index,key,value in ((4,"sh_size",278),(4,"sh_addralign",2),(2,"sh_size",4),(3,"sh_size",4),
            (4,"sh_offset",1),(10,"sh_info",13),(10,"sh_link",9),(10,"sh_entsize",8),(4,"sh_type",3),
            (5,"sh_entsize",True),(5,"sh_addralign",2)):
            self.reject(lambda e,*_,i=index,k=key,v=value:setattr(e.sections[i],k,v))

    def test_helper_pin_and_camera_identity_are_closed_typed_schemas(self):
        for name in calls.EXTERNAL_FUNCTIONS:
            self.reject(lambda e,s,f,g,n=name:f[n].update(size=True))
            self.reject(lambda e,s,f,g,n=name:f[n].update(address="0x1"))
        self.reject(lambda e,s,f,g:f.update(alias={}))
        self.reject(lambda e,s,f,g:g.update(gApplication=g.pop(calls.GLOBAL)))
        for key,value in (("size",True),("address","0x6813bc"),("sha256","0"*64),("relocations",[{}])):
            self.reject(lambda e,s,f,g,k=key,v=value:g[calls.GLOBAL].__setitem__(k,v))
        self.reject(lambda e,s,f,g:g[calls.GLOBAL]["storage"].pop("load_segment"))

if __name__=="__main__":unittest.main()
