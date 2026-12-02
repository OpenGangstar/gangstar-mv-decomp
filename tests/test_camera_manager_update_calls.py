"""Captured original CameraManagerUpdate update object fixtures, no retail or compiler needed."""
import copy
from dataclasses import FrozenInstanceError
import struct
import unittest
from unittest.mock import patch
from tools import camera_manager_update_calls as calls
from tools import nobits_globals as globals_
from tools.elf import ElfFile, Section, Symbol

TEMPLATE = bytes.fromhex('f0b557464e464546e0b4914e85689cb07e44041c8846002d00d1a9e0081cfff7feff8c49fff7feff2b68071c391c9b68281c25259847635d002b00d0b1e0201c4146fff7feff2523e35c002b00d1e1e0201c391c2830fff7feff201c391c13ad5c30fff7feff4146281cfff7feffa768381cfff7feff036810a9109343684b608368381c0daf8b60fff7feff69688146606cfff7feffa9688046a06cfff7feff13998246206cfff7feff43467b6053460d90bb60a06803681b68984700285dd0654bb868191c9846fff7feff002855d04346bb602068a423391c0268d3589847276882235b003a686968a06fd3589946fff7feffa9688246e06ffff7feff13998046606ffff7feff0aad53466b604346ab60291c0a90381cc8472068b8230021026807add3589847206884235b000268d3589847071c2068a0230268d35898478046434659687868fff7feff4346196882463868fff7feff0027534607906b60af60281cfff7feff2623e35c002b39d11cb01cbc90469946a246f0bd6368012ba8d83649b868fff7feff011c4846fff7feff00289ed048463049fff7feffb86098e7236d012b00d049e7fe21e06c8905fff7feff002800d141e78423e358012b00d03ce78023fe21e0588905fff7feff002800d133e7a0680368db689847002363552ce7fff7feff1d4b04ac8046f358201c1b68191d5b68db6d9847fe2201ab92059a605f604046211c2a1c0197fff7feffade7a068fff7feff036819a9114a199343684b608368201c8b60fff7feffa068fff7feff036816a90a4a169343684b608368201c8b60fff7feff00e7c0463c0200006f12833a0000c8410000484200000000cdcccc3d')

def fixture():
    name=calls.SELECTED
    symbols=[Symbol("",0,0,0,0,0),Symbol("CameraManagerUpdate.cpp",0,0,4,0,0xfff1),
        Symbol("",0,0,3,0,1),Symbol("",0,0,3,0,2),Symbol("",0,0,3,0,3),
        Symbol("$t",0,0,0,0,1),Symbol("",0,0,3,0,4),Symbol("$t",0,0,0,0,4),
        Symbol("$d",592,0,0,0,4),Symbol("",0,0,3,0,7),Symbol("",0,0,3,0,6),Symbol("",0,0,3,0,8),
        Symbol(name,1,616,0x12,0,4)]
    symbols += [Symbol(n,0,0,0x10,0,0) for n in (*calls.EXTERNAL_FUNCTIONS,calls.GOT,calls.GLOBAL)]
    indices={symbol.name:index for index,symbol in enumerate(symbols) if symbol.name}
    roles=[(offset,10,indices[n]) for offset,n in calls.CALLS]+[(592,25,indices[calls.GOT]),(608,26,indices[calls.GLOBAL])]
    data=TEMPLATE+b"".join(struct.pack("<II",o,i<<8|t) for o,t,i in roles)+bytes(18+41+1+len(symbols)*16+1)
    tail=616+248
    sections=[Section(0,"",0,0,0,0,0,0,0,0,0),Section(1,".text",1,6,0,0,0,0,0,2,0),
        Section(2,".data",1,3,0,0,0,0,0,1,0),Section(3,".bss",8,3,0,0,0,0,0,1,0),
        Section(4,".text."+name,1,6,0,0,616,0,0,4,0),Section(5,".rel.text."+name,9,0,0,616,248,10,4,4,8),
        Section(6,".comment",1,0,0,tail,18,0,0,1,0),Section(7,".note.GNU-stack",1,0,0,tail+18,0,0,0,1,0),
        Section(8,".ARM.attributes",0x70000003,0,0,tail+18,41,0,0,1,0),Section(9,".shstrtab",3,0,0,tail+59,1,0,0,1,0),
        Section(10,".symtab",2,0,0,tail+60,len(symbols)*16,11,12,4,16),Section(11,".strtab",3,0,0,tail+60+len(symbols)*16,1,0,0,1,0)]
    elf=ElfFile("synthetic",data,e_type=1,e_machine=40,e_flags=0x05000000,sections=sections,symbols=symbols)
    return elf,[symbols[12]],copy.deepcopy(calls.EXTERNAL_FUNCTIONS),{calls.GLOBAL:globals_._descriptor(globals_._PLAYER_REGISTERED)}

def word(elf,offset,value):
    raw=bytearray(elf.data);struct.pack_into("<I",raw,offset,value);elf.data=bytes(raw)

class CameraManagerUpdateObjectTests(unittest.TestCase):
    def reject(self,mutate):
        args=fixture();mutate(*args)
        with self.assertRaises(ValueError):calls.validate_object(*args)

    def test_positive_full_original_proof_and_immutable_evidence(self):
        args=fixture();before=copy.deepcopy(args)
        result=calls.validate_object(*args)
        self.assertEqual(args,before);self.assertEqual(result.selected_size,616)
        self.assertEqual(result.proof_scope,"object_only_no_credit")
        self.assertEqual([x.type for x in result.roles],[10]*29+[25,26])
        with self.assertRaises(FrozenInstanceError):result.selected_size=1

    def test_real_canonical_call_validator_used_after_exhaustive_original_roles(self):
        with patch.object(calls,"validate_thumb_calls",wraps=calls.validate_thumb_calls) as delegated:
            calls.validate_object(*fixture());self.assertEqual(delegated.call_count,1)
            projection=delegated.call_args.args[0]
            self.assertEqual(projection.sections[5].sh_size,232)
        args=fixture();word(args[0],616+4*8+4,19<<8|26)
        with patch.object(calls,"validate_thumb_calls",wraps=calls.validate_thumb_calls) as delegated:
            with self.assertRaises(ValueError):calls.validate_object(*args)
            delegated.assert_not_called()

    def test_unknown_or_cross_profile_rejects(self):
        for value in (None,False,{},"application_instance_nobits_v1","miami-got-v1"):
            with self.subTest(value=value),self.assertRaises(ValueError):calls.validate_object(*fixture(),profile=value)

    def test_all616_template_bytes_pinned(self):
        for offset in range(616):
            with self.subTest(offset=offset):
                def change(e,*_,offset=offset):
                    b=bytearray(e.data);b[offset]^=1;e.data=bytes(b)
                self.reject(change)

    def test_decoded_consumers_independently_reject_wrong_ldr_pc_register_and_flow(self):
        calls.validate_consumers(TEMPLATE)
        for offset in (10,16,34,192,386,408,488,494,496,498,500,502,504,506,542,570,590,592,596,600,604,608,612):
            b=bytearray(TEMPLATE);b[offset]^=1
            with self.subTest(offset=offset),self.assertRaises(ValueError):calls.validate_consumers(bytes(b))

    def test_relocation_order_target_type_symbol_addend_and_extent(self):
        for index in range(31):
            for relative,value in ((0,665),(4,0),(4,13<<8|2),(4,99<<8|10)):
                with self.subTest(index=index,relative=relative,value=value):
                    self.reject(lambda e,*_,i=index,r=relative,v=value:word(e,616+i*8+r,v))
        self.reject(lambda e,*_:setattr(e.sections[5],"sh_size",32))
        self.reject(lambda e,*_:setattr(e.sections[5],"sh_type",4))
        self.reject(lambda e,*_:setattr(e.sections[5],"sh_info",1))
        self.reject(lambda e,*_:setattr(e.sections[5],"sh_link",11))

    def test_import_preemption_duplicate_alias_mapping_and_other_definition_reject(self):
        for index in range(12,33):
            self.reject(lambda e,s,*_,i=index:e.symbols.append(copy.deepcopy(e.symbols[i])))
        for index in range(13,33):
            for key,value in (("st_shndx",0xfff1),("st_other",2),("st_info",0x20),("st_value",1),("st_size",4)):
                self.reject(lambda e,s,*_,i=index,k=key,v=value:setattr(e.symbols[i],k,v))
        self.reject(lambda e,*_:setattr(e.symbols[8],"st_value",258))
        self.reject(lambda e,*_:e.symbols.append(Symbol("alias",1,616,0x12,0,4)))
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
