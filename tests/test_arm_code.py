"""Closed defined-ARM context and real ordinary C++ interworking fixtures."""
import copy
from dataclasses import replace
import os
from pathlib import Path
import shutil
import struct
import subprocess
import tempfile
import unittest
from unittest.mock import patch

from tools import thumb_calls as calls
from tools.elf import ElfFile, Section, Symbol
from tools.project import digest, select, relocations, symbol_bytes


def entry():
    return {"address": hex(calls.ARM_CODE_ADDRESS), "size": calls.ARM_CODE_SIZE,
            "sha256": calls.ARM_CODE_SHA256, "arm_code": calls.ARM_CODE_PROFILE}


def spec(name="__aeabi_f2uiz"):
    return {"symbols": {"caller": {"kind": "code"}}, "external_functions": {name: entry()}}


def object_fixture(offset=2):
    data = bytes.fromhex("10b5") + bytes.fromhex("001c") * ((offset-2)//2)
    data += bytes.fromhex("fff7feff10bd")
    size = len(data)
    syms = [Symbol("", 0, 0, 0, 0, 0), Symbol("caller", 1, size, 0x12, 0, 1),
            Symbol("__aeabi_f2uiz", 0, 0, 0x10, 0, 0)]
    data += struct.pack("<II", offset, 2 << 8 | 10) + bytes(16 * len(syms))
    secs = [Section(0,"",0,0,0,0,0,0,0,0,0),
        Section(1,".text.caller",1,6,0,0,size,0,0,4,0),
        Section(2,".rel.text.caller",9,0,0,size,8,3,1,4,8),
        Section(3,".symtab",2,0,0,size+8,16*len(syms),0,0,4,16)]
    obj = ElfFile("object", data, e_type=1,e_machine=40,e_flags=0x05000000,sections=secs,symbols=syms)
    return obj,[syms[1]],spec()["external_functions"]


def encode_blx(address, target):
    delta = target - ((address+4)&~3)
    return struct.pack("<HH", 0xf000|((delta>>12)&0x7ff), 0xe800|((delta>>1)&0x7ff))


def linked_fixture(original, offset, base=0x347be8):
    size=original.symbols[1].st_size
    data=bytearray(original.data[:size]);data[offset:offset+4]=encode_blx(base+offset,calls.ARM_CODE_ADDRESS)
    secs=[Section(0,"",0,0,0,0,0,0,0,0,0),Section(1,".text.caller",1,6,base,0,size,0,0,4,0)]
    syms=[Symbol("caller",base|1,size,0x12,0,1),
          Symbol("__aeabi_f2uiz",calls.ARM_CODE_ADDRESS,0,0x12,0,0xfff1)]
    return ElfFile("linked",bytes(data),e_type=2,e_machine=40,e_flags=0x05000002,sections=secs,symbols=syms)


def retail_fixture():
    data=bytes(range(84))
    syms=[Symbol(name,calls.ARM_CODE_ADDRESS,84,0x12,0,1) for name in sorted(calls.ARM_CODE_ALIASES)]
    syms.append(Symbol("$a",calls.ARM_CODE_ADDRESS,0,0,0,1))
    secs=[Section(0,"",0,0,0,0,0,0,0,0,0),
          Section(1,".text",1,6,calls.ARM_CODE_ADDRESS,0,84,0,0,4,0)]
    return ElfFile("retail",data,e_type=3,e_machine=40,e_flags=0x05000002,sections=secs,symbols=syms)


class ArmCodeTests(unittest.TestCase):
    def test_closed_registry_and_exact_record_equality(self):
        for name in calls.ARM_CODE_ALIASES:
            s=spec(name);self.assertEqual(calls.binding_specs(s),s["external_functions"])
            record={"verification":"linked_code","external_functions":copy.deepcopy(s["external_functions"])}
            calls.validate_record(s,record)
            record["external_functions"][name]["arm_code"]="unknown"
            with self.assertRaises(ValueError):calls.validate_record(s,record)
        for name in ("other", "__aeabi_f2iz"):
            with self.assertRaises(ValueError):calls.binding_specs(spec(name))
        for field,value in (("address","0x376e2d"),("address","0x376e30"),("size",80),
                ("size",True),("sha256","0"*64),("arm_code",True),("arm_code","other"),
                ("plt_got","0x673c00"),("isa","arm")):
            s=spec();s["external_functions"]["__aeabi_f2uiz"][field]=value
            with self.assertRaises(ValueError):calls.binding_specs(s)
        s=spec();del s["external_functions"]["__aeabi_f2uiz"]["arm_code"]
        with self.assertRaises(ValueError):calls.binding_specs(s)

    def test_defined_arm_retains_original_real_alias_mode_and_mapping(self):
        elf=retail_fixture();before=copy.deepcopy(elf)
        with patch.object(calls,"ARM_CODE_SHA256",digest(elf.data)):
            for name in calls.ARM_CODE_ALIASES:calls.validate_arm_code(elf,name,entry())
            calls.retail_bindings(elf,spec())
        self.assertEqual(elf,before)

    def test_retail_rejects_metadata_alias_mode_mapping_and_byte_tampering(self):
        for field,value in (("st_value",calls.ARM_CODE_ADDRESS|1),("st_size",80),("st_info",0x22),
                           ("st_info",0x11),("st_other",2),("st_shndx",0xfff1)):
            elf=retail_fixture()
            with patch.object(calls,"ARM_CODE_SHA256",digest(elf.data)):
                setattr(elf.symbols[0],field,value)
                with self.assertRaises(ValueError):calls.validate_arm_code(elf,"__aeabi_f2uiz",entry())
        for mutate in (lambda e:e.symbols.pop(1),
            lambda e:e.symbols.append(Symbol("alias",calls.ARM_CODE_ADDRESS,84,0x12,0,1)),
            lambda e:setattr(e.symbols[-1],"name","$t"),
            lambda e:setattr(e.sections[1],"sh_flags",2),
            lambda e:setattr(e.sections[1],"sh_type",8),
            lambda e:e.sections.append(Section(2,'.alias',8,3,calls.ARM_CODE_ADDRESS-2,0,4,0,0,4,0)),
            lambda e:setattr(e,"e_flags",0x04000002),
            lambda e:setattr(e,"data",b"x"+e.data[1:])):
            elf=retail_fixture();hash_=digest(elf.data)
            with patch.object(calls,"ARM_CODE_SHA256",hash_):
                mutate(elf)
                with self.assertRaises(ValueError):calls.validate_arm_code(elf,"__aeabi_f2uiz",entry())

    def test_retail_rejects_effective_wide_overlap_starting_outside_callee(self):
        elf=retail_fixture();hash_=digest(elf.data)
        elf.data+=struct.pack("<II",calls.ARM_CODE_ADDRESS-2,13)+bytes(16)
        elf.sections.extend([Section(2,".rel.dyn",9,0,0,84,8,3,0,4,8),
                             Section(3,".dynsym",11,0,0,92,16,0,0,4,16)])
        elf.symbols.append(Symbol("",0,0,0,0,0,".dynsym"))
        with patch.object(calls,"ARM_CODE_SHA256",hash_),self.assertRaises(ValueError):
            calls.validate_arm_code(elf,"__aeabi_f2uiz",entry())

    def test_zero_allocation_declaration_without_instruction_or_thumb_marker(self):
        text=calls.binding_assembly(spec()["external_functions"])
        self.assertEqual(text,".syntax unified\n.thumb\n.global __aeabi_f2uiz\n"
            ".type __aeabi_f2uiz, %function\n.set __aeabi_f2uiz, 0x00376e2c\n")
        for forbidden in (".thumb_set", ".byte", ".word", ".space", ".org", "bx lr"):
            self.assertNotIn(forbidden,text)

    def test_object_accepts_only_unique_undefined_canonical_bl_roles(self):
        args=object_fixture();before=copy.deepcopy(args);calls.validate_object(*args);self.assertEqual(args,before)
        for field,value in (("st_value",4),("st_size",4),("st_info",0x20),("st_other",2),("st_shndx",0xfff1)):
            obj,selected,entries=object_fixture();setattr(obj.symbols[2],field,value)
            with self.assertRaises(ValueError):calls.validate_object(obj,selected,entries)
        obj,selected,entries=object_fixture();obj.symbols.append(replace(obj.symbols[2]))
        with self.assertRaises(ValueError):calls.validate_object(obj,selected,entries)
        for offset in (2,3,4,5):
            obj,selected,entries=object_fixture();data=bytearray(obj.data);data[offset]^=1;obj.data=bytes(data)
            with self.assertRaises(ValueError):calls.validate_object(obj,selected,entries)
        obj,selected,entries=object_fixture();obj.e_flags=0x04000000
        with self.assertRaises(ValueError):calls.validate_object(obj,selected,entries)
        for kind in (0,2,26):
            obj,selected,entries=object_fixture();data=bytearray(obj.data)
            struct.pack_into('<I',data,12,2<<8|kind);obj.data=bytes(data)
            with self.assertRaises(ValueError):calls.validate_object(obj,selected,entries)

    def test_direct_final_blx_both_pc_alignments_and_immutable_inputs(self):
        for offset in (2,4):
            obj,selected,entries=object_fixture(offset);linked=linked_fixture(obj,offset)
            before=copy.deepcopy((obj,linked));evidence=calls.validate_linked_arm_calls(obj,selected,entries,linked)
            self.assertEqual((obj,linked),before)
            self.assertEqual(evidence[0]["consumer_pc"],hex((0x347be8+offset+4)&~3))
            self.assertEqual(evidence[0]["target_address"],"0x376e2c")

    def test_registered_alias_keeps_original_named_import_role(self):
        obj,selected,entries=object_fixture();linked=linked_fixture(obj,2)
        obj.symbols[2].name='__fixunssfsi';linked.symbols[1].name='__fixunssfsi'
        entries={'__fixunssfsi':entries['__aeabi_f2uiz']}
        evidence=calls.validate_linked_arm_calls(obj,selected,entries,linked)
        self.assertEqual(evidence[0]['target_name'],'__fixunssfsi')

    def test_linked_dependency_metadata_and_storage_cannot_preempt_context(self):
        for field,value in (('st_value',calls.ARM_CODE_ADDRESS+4),('st_size',84),('st_info',0x22),
                            ('st_other',2),('st_shndx',1)):
            obj,selected,entries=object_fixture();linked=linked_fixture(obj,2)
            setattr(linked.symbols[1],field,value)
            with self.assertRaises(ValueError):calls.validate_linked_arm_calls(obj,selected,entries,linked)
        obj,selected,entries=object_fixture();linked=linked_fixture(obj,2)
        linked.symbols.append(replace(linked.symbols[1]))
        with self.assertRaises(ValueError):calls.validate_linked_arm_calls(obj,selected,entries,linked)
        for kind,flags in ((1,6),(8,3)):
            obj,selected,entries=object_fixture();linked=linked_fixture(obj,2)
            linked.sections.append(Section(2,'.fake',kind,flags,calls.ARM_CODE_ADDRESS,0,84,0,0,4,0))
            with self.assertRaises(ValueError):calls.validate_linked_arm_calls(obj,selected,entries,linked)

    def test_linked_rejects_bl_thumb_state_wrong_alignment_target_veneer_or_pending_reloc(self):
        for mode in ("bl","odd_bit","unaligned_pc","wrong_target","veneer","binding","header","mode"):
            obj,selected,entries=object_fixture();linked=linked_fixture(obj,2)
            data=bytearray(linked.data)
            if mode=="bl":struct.pack_into("<H",data,4,struct.unpack_from("<H",data,4)[0]|0x1000)
            elif mode=="odd_bit":data[4]|=1
            elif mode=="unaligned_pc":data[2:6]=encode_blx(0x347bea,calls.ARM_CODE_ADDRESS-2)
            elif mode in ("wrong_target","veneer"):data[2:6]=encode_blx(0x347bea,calls.ARM_CODE_ADDRESS+4)
            elif mode=="binding":linked.symbols[1].st_shndx=1
            elif mode=="header":linked.e_flags=0x04000002
            elif mode=="mode":linked.symbols[0].st_value&=~1
            linked.data=bytes(data)
            with self.subTest(mode=mode),self.assertRaises(ValueError):
                calls.validate_linked_arm_calls(obj,selected,entries,linked)
        obj,selected,entries=object_fixture();linked=linked_fixture(obj,2);end=len(linked.data)
        linked.data+=struct.pack('<II',0x347bea,0<<8|10)+bytes(16)
        linked.sections.extend([Section(2,'.rel.text.caller',9,0,0,end,8,3,1,4,8),
                                Section(3,'.symtab',2,0,0,end+8,16,0,0,4,16)])
        with self.assertRaises(ValueError):calls.validate_linked_arm_calls(obj,selected,entries,linked)


    def test_linked_entry_presence_flag_does_not_change_the_registered_abi(self):
        for flags in (0x05000000,0x05000002):
            obj,selected,entries=object_fixture();linked=linked_fixture(obj,2)
            linked.e_flags=flags
            self.assertEqual(len(calls.validate_linked_arm_calls(obj,selected,entries,linked)),1)
        for flags in (0x04000000,0x04000002,0x05000200,0x05000402,0x05800002):
            obj,selected,entries=object_fixture();linked=linked_fixture(obj,2)
            linked.e_flags=flags
            with self.assertRaises(ValueError):
                calls.validate_linked_arm_calls(obj,selected,entries,linked)


class ArmCodeCompilerTests(unittest.TestCase):
    def test_real_cpp_float_to_unsigned_and_normal_link_two_call_alignments(self):
        prefix=os.environ.get("ARM_PREFIX","arm-eabi-")
        binaries={name:shutil.which(prefix+name) for name in ("gcc","as","ld")}
        if not all(binaries.values()):
            if os.environ.get("REQUIRE_ARM_COMPARE_FIXTURE")=="1":self.fail("ARM tools required")
            self.skipTest("ARM toolchain not configured")
        with tempfile.TemporaryDirectory() as temp:
            p=Path(temp);source=p/"calls.cpp";obj=p/"calls.o";bindings=p/"bindings.s";binding_obj=p/"bindings.o"
            source.write_text('extern "C" unsigned castOne(float x) { return (unsigned)x; }\n'
                              'extern "C" unsigned castTwo(float x, unsigned y) { return (unsigned)x + y; }\n')
            def run(name,*args):
                try:
                    return subprocess.run([binaries[name],*map(str,args)],check=True,capture_output=True,text=True)
                except subprocess.CalledProcessError as error:
                    raise RuntimeError(f"ARM fixture {name} failed:\n{error.stderr}") from error
            run("gcc","-O2","-march=armv5te","-mthumb","-fPIC","-ffunction-sections","-fdata-sections",
                "-fno-exceptions","-fno-unwind-tables","-fno-asynchronous-unwind-tables","-c",source,"-o",obj)
            entries=spec()["external_functions"]
            original=ElfFile.load(str(obj));selected=[select(original,name,kind="code") for name in ("castOne","castTwo")]
            calls.validate_object(original,selected,entries)
            bindings.write_text(calls.binding_assembly(entries));run("as","-march=armv5te","-meabi=5","-o",binding_obj,bindings)
            declared=ElfFile.load(str(binding_obj));self.assertFalse(any(s.is_alloc and s.sh_size for s in declared.sections))
            script=p/"calls.ld";script.write_text('SECTIONS { .text.castOne 0x347b00 : { *(.text.castOne) } '
                '.text.castTwo 0x347b20 : { *(.text.castTwo) } }\n')
            output=p/"calls.elf";before=digest(obj.read_bytes())
            run("ld","-T",script,"-o",output,obj,binding_obj)
            linked=ElfFile.load(str(output));evidence=calls.validate_linked_arm_calls(original,selected,entries,linked)
            self.assertEqual({int(row["linked_call_address"],0)%4 for row in evidence},{0,2})
            self.assertEqual(len(evidence),2)
            self.assertEqual(digest(obj.read_bytes()),before)
            self.assertEqual({row["target_address"] for row in evidence},{"0x376e2c"})
            # Exercise the real production declaration assembler and fixed link,
            # including its EABI5 metadata check and garbage-collection policy.
            from tools import build
            placements={".text.castOne":0x347b00,".text.castTwo":0x347b20}
            with patch.object(build,"tool",side_effect=run):
                produced=build.link_object(obj,p/"production.elf",placements,bindings=entries)
            actual=calls.validate_linked_arm_calls(original,selected,entries,produced)
            self.assertEqual(actual,evidence)
            for name in ("castOne","castTwo"):
                self.assertEqual(symbol_bytes(produced,select(produced,name,kind="code")),
                                 symbol_bytes(linked,select(linked,name,kind="code")))
            self.assertEqual(digest(obj.read_bytes()),before)


if __name__=="__main__":unittest.main()
