import os
from pathlib import Path
import struct
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch
from types import SimpleNamespace

from tools import build
from tools import hud_element_destructors as profile


class HudElementDestructorsTest(unittest.TestCase):
    def setUp(self):
        self.root = Path(os.environ.get("HUD_ELEMENT_DTORS_PROPOSAL_ROOT", profile.ROOT))
        self.record = profile.context_record(self.root)
        self.spec = profile.unit_spec(self.record)

    def test_closed_registration_and_zero_context_credit(self):
        self.assertEqual(profile.validate_spec(self.spec,root=self.root),self.record)
        self.assertEqual(tuple(self.spec["symbols"]), profile.SELECTED)
        self.assertEqual(sum(row["size"] for row in self.record["selected"].values()), 154)
        self.assertEqual(len(self.record["owned"]), 12)
        self.assertEqual(len(self.record["weak_comdat"]), 6)
        self.assertEqual(sum(row["section_size"] for row in self.record["owned"].values()), 452)
        self.assertEqual(sum(len(row["input_rel"]) for row in self.record["owned"].values()), 55)
        self.assertEqual(self.record["credit"], profile.ZERO)

    def test_partial_family_added_table_auxiliary_and_flag_drift_rejected(self):
        selected = self.spec["symbols"]
        for change in (
            dict(symbols={k:v for k,v in selected.items() if k != profile.D2}),
            dict(symbols={**selected,profile.VTABLE:{"kind":"data","address":"0x6434f8"}}),
            dict(symbols={**selected,"_ZN9IDrawableD1Ev":{"kind":"code","address":"0x28dfd1"}}),
            dict(flags=[*self.spec["flags"],"-fdump-rtl-all"]),
            dict(external_functions={**self.spec["external_functions"],profile.D1:selected[profile.D1]}),
        ):
            with self.subTest(change=change), self.assertRaises(ValueError):
                profile.validate_spec({**self.spec,**change},root=self.root)

    def test_record_requires_hud_specific_context_and_no_weak_credit(self):
        row = self.record["selected"][profile.D2]
        expected = {"origin":"game","section":".text","size":row["size"],"sha256":row["sha256"],
                    "verification":"got_linked_code","external_functions":self.spec["external_functions"],
                    "external_globals":{},"context_profile":profile.PROFILE,"context_sha256":profile.CONTEXT_SHA}
        self.assertEqual(profile.validate_unit_record(self.spec,expected,self.record),self.spec["external_functions"])
        weak = self.record["owned"]["_ZN9IDrawableD1Ev"]
        for delta in ({"context_profile":"miami-hit-warning-destructors-v1"},
                      {"sha256":weak["retail_sha256"],"size":weak["retail"][2]},
                      {"external_globals":{"_ZTV10HudElement":"0x6434f8"}}):
            with self.assertRaises(ValueError):
                profile.validate_unit_record(self.spec,{**expected,**delta},self.record)

    def normal_work(self):
        path = os.environ.get("HUD_ELEMENT_DTORS_RETAINED_FIXTURE")
        if not path:
            self.skipTest("Set HUD_ELEMENT_DTORS_RETAINED_FIXTURE to the retained exact normal-link work directory")
        return Path(path)

    def inputs(self):
        work = self.normal_work()
        obj = profile.ElfFile.load(str(work/"original.o"))
        linked = profile.ElfFile.load(str(work/"linked.elf"))
        seeds = {n:profile.ElfFile.load(str(work/n)) for n in ("global-seed.o","import-seed.o")}
        return work,obj,linked,seeds

    def test_original_got_binding_alias_relocations_and_group_mutants(self):
        work,obj,_,_ = self.inputs()
        self.assertEqual(tuple(profile.validate_object(obj,self.record)),profile.SELECTED)
        symtab = obj.section(".symtab")
        symbols = [s for s in obj.symbols if s.table==".symtab"]
        got = next(i for i,s in enumerate(symbols) if s.name=="_GLOBAL_OFFSET_TABLE_")
        weak = next(i for i,s in enumerate(symbols) if s.name=="_ZTV9IDrawable")
        thunk = next(i for i,s in enumerate(symbols) if s.name==".LTHUNK0")
        rel = obj.section(".rel.text."+profile.D1)
        group = next(s for s in obj.sections if s.sh_type==17)
        for offset,patch_bytes in (
            (36,struct.pack("<I",0)),
            (symtab.sh_offset+16*got+12,b"\x20"),
            (symtab.sh_offset+16*weak+13,b"\x02"),
            (symtab.sh_offset+16*thunk+4,struct.pack("<I",0)),
            (rel.sh_offset+4,struct.pack("<I",(got<<8)|26)),
            (group.sh_offset+4,struct.pack("<I",0)),
        ):
            raw = bytearray(obj.data)
            raw[offset:offset+len(patch_bytes)] = patch_bytes
            mutant = profile.ElfFile.parse(obj.path,bytes(raw))
            with self.subTest(offset=offset),self.assertRaises(ValueError):
                profile.validate_object(mutant,self.record)

    def test_recorded_normal_exact_and_map_wrong_owner(self):
        work,_,linked,seeds = self.inputs()
        context = profile.expand(self.record)
        raw_map = (work/"context.map").read_bytes()
        proof = profile.validate_linked(linked,self.record,context,seeds,raw_map,retail=None)
        self.assertEqual((proof["code_bytes"],proof["weak_context_bytes"],proof["credit"]),(154,168,profile.ZERO))
        moved = raw_map.replace(b" original.o",b" different.o")
        self.assertNotEqual(moved,raw_map)
        with self.assertRaises(ValueError):
            profile.validate_map(moved,self.record,seeds,linked)

    def test_weak_pure_virtual_runtime_and_unowned_loader_bytes_rejected(self):
        work,_,linked,seeds = self.inputs()
        context = profile.expand(self.record)
        raw_map = (work/"context.map").read_bytes()
        section = linked.section(".data.rel.ro.hud09")
        dynamic = linked.section(".dynamic")
        for offset in (section.sh_offset+17,dynamic.sh_offset+168,9):
            raw = bytearray(linked.data)
            raw[offset] ^= 1
            with self.subTest(offset=offset),self.assertRaises(ValueError):
                profile.validate_linked(profile.ElfFile.parse(linked.path,bytes(raw)),self.record,context,seeds,raw_map)

    def test_live_retail_and_diagnostic_archive(self):
        retail_path = os.environ.get("HUD_ELEMENT_DTORS_RETAIL")
        diagnostic = os.environ.get("HUD_ELEMENT_DTORS_DIAGNOSTIC_FIXTURE")
        if not retail_path or not diagnostic:
            self.skipTest("Set HudElement retained diagnostic and live-retail paths")
        archive = Path(diagnostic)
        retail = profile.ElfFile.load(retail_path)
        self.assertEqual(profile.validate_retail(retail,self.spec,self.record),self.record)
        for linked,name,key in ((False,"retail.o","retail_reference"),(True,"linked.objdiff.elf","linked_view")):
            view = profile.ElfFile.load(str(archive/name))
            proof = profile.validate_diagnostic_view(view,self.record,linked=linked)
            self.assertEqual(proof["view"],self.record["observed_objdiff"][key])
            target = profile.select(view,profile.D0,value=1,kind="code")
            section = view.sections[target.st_shndx]
            raw = bytearray(view.data)
            raw[section.sh_offset+target.st_size] ^= 1
            with self.assertRaises(ValueError):
                profile.validate_diagnostic_view(profile.ElfFile.parse(view.path,bytes(raw)),self.record,linked=linked)
        source = profile.diagnostic_reference(retail,self.record,build.asm_symbol)
        self.assertEqual(source,(archive.parent/"retail.s").read_bytes())
        self.assertEqual([len(batch) for batch in profile.diagnostic_mapping_batches(self.record)],[3,3,2,1])

    def test_mocked_recorded_production_link_normal_entrypoint(self):
        work,_,linked,_ = self.inputs()
        sdk = os.environ.get("HUD_ELEMENT_DTORS_SDK_BIN")
        if not sdk:
            self.skipTest("Set HUD_ELEMENT_DTORS_SDK_BIN to the pinned SDK bin directory for a no-process replay")
        from shutil import copyfile

        calls = []
        binaries = {name:Path(sdk)/f"arm-eabi-{name}.exe" for name in ("gcc","as","ld")}
        fixtures = ("global-seed.o","import-seed.o","early-context.o","late-context.o","linked.elf")

        def complete(name,*args,cwd):
            output = Path(args[args.index("-o")+1]).name
            self.assertEqual(output,fixtures[len(calls)])
            calls.append((name,output))
            copyfile(work/output,cwd/output)
            if output=="linked.elf":
                copyfile(work/"context.map",cwd/"context.map")
            return SimpleNamespace(returncode=0,args=[binaries[name],*args])

        base=profile.ROOT/profile.BASE
        with TemporaryDirectory() as tmp, patch.object(profile,"validate_spec",return_value=self.record), \
            patch.object(profile,"ROOT",self.root),patch.object(profile,"expand",return_value=profile.expand(self.record)), \
            patch.object(profile,"BASE",str(base)), \
            patch.object(profile,"_binary",side_effect=binaries.__getitem__):
            # Source/context/license are read from the private proposal shadow root.
            out=Path(tmp)/"hud-element-destructors.elf"
            obj=out.with_suffix(".o")
            copyfile(work/"original.o",obj)
            product=profile.build_context(obj,out,self.spec,tool=complete,retail=None)
            self.assertEqual(product.data,linked.data)
        self.assertEqual([kind for kind,_ in calls],["gcc","gcc","as","as","ld"])


if __name__ == "__main__":
    unittest.main()
