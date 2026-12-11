"""Focused portable and optional retained-image tests for HitWarning destructors."""
from copy import deepcopy
import os
from pathlib import Path
import struct
from unittest import TestCase

from tools import hit_warning_destructors as profile


class HitWarningDestructorTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.record = profile.context_record()
        cls.spec = profile.unit_spec(cls.record)

    def test_exact_unit_and_no_context_credit(self):
        self.assertEqual(profile.validate_spec(self.spec), self.record)
        self.assertEqual(tuple(self.spec["symbols"]), profile.SELECTED)
        self.assertEqual(self.spec["external_globals"], {})
        self.assertEqual(set(self.spec["external_functions"]), {profile.BASE_DTOR, profile.DELETE})
        self.assertEqual(self.record["credit"], profile.ZERO)
        for change in (
            {"verification_mode":"default"},
            {"verification_mode":"miami_got_v1"},
            {"symbols":{profile.D1:self.spec["symbols"][profile.D1]}},
            {"symbols":self.spec["symbols"] | {profile.VTABLE:{"kind":"data","address":"0x643460"}}},
            {"flags":self.spec["flags"] + ["-fdump-rtl-all"]},
            {"flags":self.spec["flags"][1:] + self.spec["flags"][:1]},
        ):
            with self.subTest(change=change), self.assertRaisesRegex(ValueError, "ownership or ordered flags"):
                profile.validate_spec(self.spec | change)

    def test_record_does_not_grant_data_or_dependency_credit(self):
        for row in self.record["selected"].values():
            recorded = {"origin":"game","section":".text","size":row["size"],"sha256":row["sha256"],
                        "verification":"got_linked_code","external_functions":self.spec["external_functions"],
                        "external_globals":{},"context_profile":profile.PROFILE,"context_sha256":profile.CONTEXT_SHA}
            self.assertEqual(profile.validate_unit_record(self.spec,recorded,self.record),
                             self.spec["external_functions"])
            for update in ({"section":".data.rel.ro"},{"credit":124},{"sha256":"0"*64},{"size":row["size"]+2}):
                with self.assertRaisesRegex(ValueError,"recorded proof"):
                    profile.validate_unit_record(self.spec,recorded | update,self.record)

    def test_context_omits_owned_payload_and_regenerates_stock_inputs(self):
        context = profile.expand(self.record)
        self.assertEqual(len(context["context_symbols"]),26624)
        names = {row[0] for row in context["context_symbols"]}
        self.assertTrue({*profile.SELECTED,profile.VTABLE}.isdisjoint(names))
        self.assertIn(profile.BASE_DTOR,names)
        for name,data in profile.render(context,self.record).values():
            if name in self.record["artifacts"]:
                self.assertEqual(profile.identity(data.encode("ascii")),self.record["artifacts"][name])
        changed = deepcopy(self.record)
        changed["got_context_declarations"]["sha256"] = "0"*64
        with self.assertRaisesRegex(ValueError,"typed declaration"):
            profile.expand(changed)

    def actual_fixture(self):
        location = os.environ.get("HIT_WARNING_DTORS_RETAINED_FIXTURE")
        if not location:
            self.skipTest("Set HIT_WARNING_DTORS_RETAINED_FIXTURE to the reviewed normal-link work directory")
        return Path(location)

    def altered(self,elf,offset,value):
        old = elf.data[offset:offset+len(value)]
        self.assertNotEqual(old,value)
        data = elf.data[:offset]+value+elf.data[offset+len(value):]
        return profile.ElfFile.parse("in-memory negative control",data)

    def test_original_rel32_targets_and_padding(self):
        path = self.actual_fixture()
        original = profile.ElfFile.load(str(path/"original.o"))
        selected = profile.validate_object(original,self.record)
        section = original.sections[selected[profile.T1].st_shndx]
        role = original.section(".rel"+section.name)
        syms = [s for s in original.symbols if s.table==".symtab"]
        crossed = next(index for index,s in enumerate(syms) if s.name==".LTHUNK1")
        with self.assertRaisesRegex(ValueError,"original REL roles"):
            profile.validate_object(self.altered(original,role.sh_offset+4,struct.pack("<I",crossed<<8|3)),self.record)
        with self.assertRaisesRegex(ValueError,"original REL roles"):
            profile.validate_object(self.altered(original,section.sh_offset+16,bytes((4,))),self.record)
        d0 = original.sections[selected[profile.D0].st_shndx]
        with self.assertRaisesRegex(ValueError,"uncredited tail"):
            profile.validate_object(self.altered(original,d0.sh_offset+18,b"\0"),self.record)
        table = original.section(profile.TABLE_INPUT)
        with self.assertRaisesRegex(ValueError,"uncredited table tail"):
            profile.validate_object(self.altered(original,table.sh_offset+127,b"\x01"),self.record)

    def test_linked_loader_header_and_dynamic_zero_tail(self):
        path = self.actual_fixture()
        linked = profile.ElfFile.load(str(path/"linked.elf"))
        expected = self.record["observed_normal"]["loader"]
        self.assertEqual(len(profile.validate_loader(linked,expected)),8)
        with self.assertRaisesRegex(ValueError,"canonical ELF header"):
            profile.validate_loader(self.altered(linked,9,b"\x01"),expected)
        for index in (21,25):
            section = linked.section(".dynamic")
            bad = self.altered(linked,section.sh_offset+index*8,struct.pack("<II",12,0xb00001))
            with self.assertRaisesRegex(ValueError,"complete linked LOAD bytes"):
                profile.validate_loader(bad,expected)
        with self.assertRaisesRegex(ValueError,"program headers"):
            profile.validate_loader(self.altered(linked,52+24,struct.pack("<I",7)),expected)

    def test_linked_table_relative_role_and_map_owner(self):
        path = self.actual_fixture()
        linked = profile.ElfFile.load(str(path/"linked.elf"))
        context = profile.expand(self.record)
        seeds = {name:profile.ElfFile.load(str(path/name)) for name in ("global-seed.o","import-seed.o")}
        original_map = (path/"context.map").read_bytes()
        proof = profile.validate_linked(linked,self.record,context,seeds,original_map)
        self.assertEqual((proof["code_bytes"],proof["owned_context_vtable_bytes"],proof["uncredited_tail_bytes"]),
                         (146,124,6))
        self.assertEqual(proof["credit"],profile.ZERO)
        changed = original_map.replace(b"*original.o(",b"*foreign.o(",1)
        self.assertNotEqual(changed,original_map)
        with self.assertRaisesRegex(ValueError,"map input selector"):
            profile.validate_map(changed,self.record,seeds,linked)
        rel = linked.section(".rel.dyn")
        sites = list(struct.iter_unpack("<II",profile.section_bytes(linked,rel)))
        index = next(i for i,row in enumerate(sites) if row == (profile.TABLE+8,23))
        with self.assertRaisesRegex(ValueError,"vtable RELATIVE roles"):
            profile.check_table(self.altered(linked,rel.sh_offset+index*8,struct.pack("<I",profile.TABLE)),
                                self.record,linked=True)


    def test_diagnostic_mapping_batches_never_duplicate_destinations(self):
        batches = profile.diagnostic_mapping_batches(self.record)
        self.assertEqual([len(batch) for batch in batches],[3,3,2,1])
        for batch in batches:
            destinations = [rename.rsplit("=",1)[-1] for rename in batch]
            self.assertEqual(len(destinations),len(set(destinations)))

    def test_retained_diagnostic_view_keeps_arm_mappings_and_only_d0_tail(self):
        location = os.environ.get("HIT_WARNING_DTORS_DIAGNOSTIC_FIXTURE")
        if not location:
            self.skipTest("Set HIT_WARNING_DTORS_DIAGNOSTIC_FIXTURE to the reviewed mixed-mode diagnostic output")
        path = Path(location)
        for name,linked in (("retail.o",False),("linked.objdiff.elf",True)):
            image = profile.ElfFile.load(str(path/name))
            proof = profile.validate_diagnostic_view(image,self.record,linked=linked)
            self.assertEqual((proof["selected_code_bytes"],proof["uncredited_tail_bytes"],proof["credit"]),
                             (146,2,profile.ZERO))
            strings = image.section(".strtab")
            raw = profile.section_bytes(image,strings)
            index = raw.index(b"\0$a\0")
            changed = self.altered(image,strings.sh_offset+index+2,b"x")
            with self.assertRaisesRegex(ValueError,"diagnostic mapping"):
                profile.validate_diagnostic_view(changed,self.record,linked=linked)
