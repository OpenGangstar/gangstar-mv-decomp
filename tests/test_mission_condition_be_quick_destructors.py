import json
import os
from pathlib import Path
import shutil
import struct
from tempfile import TemporaryDirectory
from types import SimpleNamespace
import unittest
from unittest.mock import patch

from tools import build
from tools import mission_condition_be_quick_destructors as profile


class BeQuickDestructorsTest(unittest.TestCase):
    def setUp(self):
        self.source = Path(os.environ.get("BE_QUICK_PROPOSAL_ROOT", profile.ROOT))
        self.record = profile.context_record(self.source)
        self.spec = profile.unit_spec(self.record)

    def fixture(self, variable):
        path = os.environ.get(variable)
        if not path:
            self.skipTest(f"Optional retained-artifact test requires {variable}")
        return Path(path)

    def inputs(self):
        work = self.fixture("BE_QUICK_NORMAL_FIXTURE")
        image = profile.ElfFile.load(str(work/"be-quick-normal.elf"))
        seeds = {p:profile.ElfFile.load(str(work/p)) for p in ("global-seed.o","import-seed.o")}
        return work,image,seeds

    def test_closed_registration_and_ownership(self):
        self.assertEqual(profile.validate_spec(self.spec,self.source),self.record)
        self.assertEqual(tuple(self.spec["symbols"]),profile.SELECTED)
        self.assertEqual(sum(p["size"] for p in self.record["selected"].values()),130)
        self.assertEqual(sum(p["allocated_bytes"] for p in self.record["allocations"]),164)
        self.assertEqual(sum(len(p["input_relocations"]) for p in self.record["allocations"]),17)
        self.assertEqual(self.record["credit"],profile.ZERO)
        for extra in (profile.VTABLE,profile.HELPERS[-1]):
            with self.subTest(extra=extra),self.assertRaises(ValueError):
                profile.validate_spec({**self.spec,"symbols":{**self.spec["symbols"],extra:{"kind":"code","address":"0x1"}}},self.source)
        with self.assertRaises(ValueError):
            profile.validate_spec({**self.spec,"symbols":{profile.D1:self.spec["symbols"][profile.D1]}},self.source)
        with self.assertRaises(ValueError):
            profile.validate_spec({**self.spec,"flags":self.spec["flags"][::-1]},self.source)
        with self.assertRaises(ValueError):
            profile.validate_spec({**self.spec,"symbols":{n:p for n,p in self.spec["symbols"].items()
                                                         if n!=profile.D0}},self.source)

    def test_recorded_symbol_proof_includes_18_byte_d0_and_excludes_table(self):
        proof = {"origin":"game","section":".text","size":56,"sha256":self.record["selected"][profile.D1]["sha256"],
                 "verification":"got_linked_code","external_functions":self.spec["external_functions"],
                 "external_globals":{},"context_profile":profile.PROFILE,"context_sha256":profile.CONTEXT_SHA}
        self.assertEqual(profile.validate_unit_record(self.spec,proof,self.record),self.spec["external_functions"])
        d0=self.record["selected"][profile.D0]
        deleting={**proof,"size":18,"sha256":d0["sha256"]}
        self.assertEqual(profile.validate_unit_record(self.spec,deleting,self.record),self.spec["external_functions"])
        with self.assertRaises(ValueError):
            profile.validate_unit_record(self.spec,{**deleting,"size":20},self.record)
        table=self.record["allocations"][-1]
        with self.assertRaises(ValueError):
            profile.validate_unit_record(self.spec,{**proof,"size":table["symbol_bytes"],"sha256":table["sha256"]},self.record)
        with self.assertRaises(ValueError):
            profile.validate_unit_record(self.spec,{**proof,"context_profile":"other"},self.record)

    def test_original_relocation_and_tail_drift(self):
        work,_,_ = self.inputs()
        image=profile.ElfFile.load(str(work/"original.o"))
        profile.validate_object(image,self.record)
        rel=image.section(".rel.text."+profile.D1)
        table=image.section(".data.rel.ro."+profile.VTABLE)
        d0=image.section(".text."+profile.D0)
        # Alter the first selected REL type, or either auxiliary payload's last byte.
        for offset in (rel.sh_offset+4,table.sh_offset+31,d0.sh_offset+19):
            raw=bytearray(image.data)
            raw[offset]^=1
            with self.subTest(offset=offset),self.assertRaises(ValueError):
                profile.validate_object(profile.ElfFile.parse(image.path,bytes(raw)),self.record)

    def test_full_loader_and_exact_map_owner(self):
        work,image,seeds=self.inputs()
        ctx=profile.expand(self.record)
        raw_map=(work/"be-quick-normal.map").read_bytes()
        proof=profile.validate_linked(image,self.record,ctx,seeds,raw_map)
        self.assertEqual((proof["selected_bytes"],proof["original_allocation_bytes"],proof["credit"]),(130,164,profile.ZERO))
        for invalid in (raw_map.replace(b" original.o",b" foreign.o"),
                        raw_map.replace(b"OUTPUT(be-quick-normal.elf",b"OUTPUT(other.elf")):
            self.assertNotEqual(invalid,raw_map)
            with self.assertRaises(ValueError):
                profile.validate_map(invalid,self.record,seeds,image)
        offsets=[52+8*32, image.section(".dynamic").sh_offset+16, image.section(".strtab").sh_offset+7]
        for offset in offsets:
            raw=bytearray(image.data)
            raw[offset]^=1
            with self.subTest(offset=offset),self.assertRaises(ValueError):
                profile.validate_loader(profile.ElfFile.parse(image.path,bytes(raw)),self.record)
        rel=image.section(".rel.dyn")
        source=next(index for index,(address,_) in enumerate(struct.iter_unpack("<II",profile.section_bytes(image,rel)))
                    if address==0x647440)
        raw=bytearray(image.data)
        raw[rel.sh_offset+source*8+4]^=1
        with self.assertRaises(ValueError):
            profile.validate_linked(profile.ElfFile.parse(image.path,bytes(raw)),self.record,ctx,seeds,raw_map)

    def test_live_and_retained_diagnostics(self):
        retail_path=self.fixture("BE_QUICK_RETAIL")
        fixtures=self.fixture("BE_QUICK_DIAGNOSTIC_FIXTURE")
        retail=profile.ElfFile.load(str(retail_path))
        self.assertEqual(profile.validate_retail(retail,self.spec,self.record),self.record)
        for linked,name in ((False,"retail.o"),(True,"linked.objdiff.elf")):
            image=profile.ElfFile.load(str(fixtures/name))
            proof=profile.validate_diagnostic_view(image,self.record,linked=linked)
            self.assertEqual(tuple(proof["selected"]),profile.SELECTED)
            self.assertEqual((proof["selected_bytes"],proof["diagnostic_alloc_bytes"]),(130,132))
            for offset in (image.section(".text."+profile.D2).sh_offset+48,
                           image.section(".text."+profile.D0).sh_offset+18):
                raw=bytearray(image.data)
                raw[offset]^=1
                with self.assertRaises(ValueError):
                    profile.validate_diagnostic_view(profile.ElfFile.parse(image.path,bytes(raw)),self.record,linked=linked)

    def test_recorded_and_live_build_callbacks_and_drift(self):
        work,image,_=self.inputs()
        sdk=self.fixture("BE_QUICK_SDK_BIN")
        retail=profile.ElfFile.load(str(self.fixture("BE_QUICK_RETAIL")))
        calls=[]
        binaries={n:sdk/f"arm-eabi-{n}.exe" for n in ("gcc","as","ld")}
        accepted=[("gcc","global-seed.o"),("gcc","import-seed.o"),("as","early-context.o"),
                  ("as","late-context.o"),("ld","linked.elf")]

        def complete(name,*args,cwd):
            dest=Path(args[args.index("-o")+1]).name
            self.assertEqual((name,dest),accepted[len(calls)])
            calls.append((name,dest))
            fixture=work/("be-quick-normal.elf" if name=="ld" else dest)
            shutil.copyfile(fixture,cwd/dest)
            if name=="ld":
                original=(work/"be-quick-normal.map").read_bytes()
                (cwd/"context.map").write_bytes(original.replace(b"OUTPUT(be-quick-normal.elf",b"OUTPUT(linked.elf"))
            return SimpleNamespace(returncode=0,args=[binaries[name],*args])

        with TemporaryDirectory() as tmp,patch.object(profile,"_binary",side_effect=binaries.__getitem__):
            root=Path(tmp)
            for rel in (profile.SOURCE,profile.LICENSE,profile.CONTEXT,profile.BASE):
                dest=root/rel
                dest.parent.mkdir(parents=True,exist_ok=True)
                shutil.copyfile((profile.ROOT if rel==profile.BASE else self.source)/rel,dest)
            for live in (None,retail):
                builddir=root/("live" if live else "replay")
                builddir.mkdir()
                obj=builddir/(profile.UNIT+".o")
                out=builddir/(profile.UNIT+".elf")
                shutil.copyfile(work/"original.o",obj)
                out_image=profile.build_context(obj,out,self.spec,tool=complete,retail=live,root=root)
                self.assertEqual(out_image.data,image.data)
                self.assertEqual(calls,accepted)
                calls.clear()
            with obj.open("ab") as f:
                f.write(b"\0")
            with self.assertRaises(ValueError):
                profile.build_context(obj,out,self.spec,tool=complete,root=root)
            self.assertEqual(calls,[])

    def test_stock_reference_callback_and_mapping_vector(self):
        fixtures=self.fixture("BE_QUICK_DIAGNOSTIC_FIXTURE")
        retail=profile.ElfFile.load(str(self.fixture("BE_QUICK_RETAIL")))
        sequence=[]
        expected=(("as","retail.raw.o"),("objcopy","retail.stripped.o"),
                  ("objcopy","retail.maps-1.o"),("objcopy","retail.maps-2.o"),("objcopy","retail.o"))

        def complete(name,*args):
            target=Path(args[-2] if name=="as" else args[-1])
            self.assertEqual((name,target.name),expected[len(sequence)])
            sequence.append((name,target.name))
            if name=="as":
                self.assertEqual(Path(args[-1]).read_bytes(),(fixtures/"reference.s").read_bytes())
            elif target.name.startswith("retail.maps-") or target.name=="retail.o":
                symbol=profile.SELECTED[len(sequence)-3]
                marks=(f"--redefine-sym=$t.{symbol}.0=$t",)
                if symbol!=profile.D0:
                    marks=(*marks,f"--redefine-sym=$d.{symbol}.44=$d")
                self.assertEqual(args[:-2],marks)
            shutil.copyfile(fixtures/target.name,target)

        with TemporaryDirectory() as tmp:
            output=Path(tmp)/(profile.UNIT+".o")
            proof=profile.prepare_diagnostic_target(retail,output,self.spec,tool=complete,asm_symbol=build.asm_symbol,root=self.source)
            self.assertEqual(proof["view"],profile.identity((fixtures/"retail.o").read_bytes()))
            self.assertEqual(tuple(sequence),expected)


    def test_stock_linked_view_keeps_the_uncredited_d0_tail(self):
        fixtures=self.fixture("BE_QUICK_DIAGNOSTIC_FIXTURE")
        _,normal,_=self.inputs()
        calls=[]
        plan=json.loads((fixtures.parent/"combined-plan.json").read_bytes())

        def complete(name,*args):
            self.assertEqual(name,"objcopy")
            self.assertEqual(list(map(str,args[:-2])),plan["official_view_tool_vector"][:-2])
            self.assertEqual(Path(args[-2]).resolve(),Path(normal.path).resolve())
            calls.append(name)
            shutil.copyfile(fixtures/"linked.objdiff.elf",args[-1])

        with TemporaryDirectory() as tmp:
            output=Path(tmp)/(profile.UNIT+".objdiff.elf")
            proof=profile.prepare_diagnostic_view(normal,output,self.spec,tool=complete,root=self.source)
            self.assertEqual((proof["selected_bytes"],proof["diagnostic_alloc_bytes"]),(130,132))
            document=json.loads(output.with_suffix(".json").read_bytes())
            self.assertEqual(document["uncredited_d0_tail"],"c046")
            self.assertEqual(document["source_sha256"],self.record["observed_linked"]["sha256"])
            self.assertEqual(calls,["objcopy"])
            with self.assertRaises(ValueError):
                profile.prepare_diagnostic_view(normal,Path(normal.path),self.spec,tool=complete,root=self.source)
            self.assertEqual(calls,["objcopy"])
        report=fixtures/"linked-objdiff.json"
        record=self.record["observed_objdiff"]
        self.assertEqual(profile.identity(report.read_bytes()),record["linked_report"])
        self.assertEqual(record["rows_each"],53)
        self.assertEqual(record["raw"]["relocation"],25)
        self.assertFalse(record["raw"]["report_emitted"])
        self.assertTrue(all(scores=={"left":None,"right":None} for scores in record["raw"]["scores"].values()))



if __name__ == "__main__":
    unittest.main()
