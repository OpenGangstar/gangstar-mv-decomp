"""Closed profile, loader and replay tests for the two HitWarning constructors."""
from copy import deepcopy
import json
import os
from pathlib import Path
import shutil
import struct
from tempfile import TemporaryDirectory
from types import SimpleNamespace
from unittest import TestCase, main
from unittest.mock import patch

from tools import hit_warning_constructors as hit


class HitWarningConstructorsTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.record = json.loads((hit.ROOT / hit.CONTEXT).read_bytes())
        cls.spec = hit.unit_spec(cls.record)

    def test_closed_profile_and_selected_extent(self):
        self.assertEqual(hit.validate_spec(self.spec), self.record)
        for field, value in (
            ("verification_mode", "miami_got_v1"), ("context_sha256", "0" * 64),
            ("flags", [*hit.FLAGS, "-fno-reorder-blocks"]),
            ("symbols", {hit.SELECTED[0]: self.spec["symbols"][hit.SELECTED[0]]}),
            ("external_globals", {}),
        ):
            with self.subTest(field=field), self.assertRaisesRegex(ValueError, "ownership or verification"):
                hit.validate_spec({**self.spec, field: value})

    def test_exact_record_evidence(self):
        for name in hit.SELECTED:
            record = {"origin":"game", "section":".text", "size":hit.SIZE,
                      "sha256":self.record["selected"][name]["sha256"], "verification":"got_linked_code",
                      "external_functions":self.spec["external_functions"], "external_globals":self.spec["external_globals"],
                      "context_profile":hit.PROFILE, "context_sha256":hit.CONTEXT_SHA}
            self.assertEqual(hit.validate_unit_record(self.spec, record, self.record), self.spec["external_functions"])
            for bad in ({"size":71}, {"sha256":"0"*64}, {"external_globals":{}}, {"credit":1}):
                with self.subTest(name=name, bad=bad), self.assertRaisesRegex(ValueError, "recorded proof"):
                    hit.validate_unit_record(self.spec, {**record, **bad}, self.record)

    def test_declarations_and_exact_regeneration(self):
        context = hit.expand(self.record)
        self.assertEqual(len(context["context_symbols"]),26628)
        self.assertFalse(set(hit.SELECTED) & {row[0] for row in context["context_symbols"]})
        source = hit.render(context)
        for role,(filename,text) in source.items():
            raw = text.encode("ascii")
            self.assertEqual(self.record["artifacts"][role], {"name":filename,"size":len(raw),"sha256":hit.digest(raw)})
        bad = deepcopy(self.record)
        bad["counterparts"].reverse()
        with self.assertRaisesRegex(ValueError, "declaration identity or order"):
            hit.expand(bad)

    def test_dynamic_requires_exact_terminator_tail_and_dependency_offsets(self):
        # The focused fixture uses the real tag and value layout with a short
        # dynamic string table. The retained replay also exercises PT_DYNAMIC.
        rows = deepcopy(self.record["linked"]["dynamic"]["active_rows"])
        strings = b"\0"+b"".join(name.encode("ascii")+b"\0" for name in hit.DSOS)
        for row,name in zip(rows,hit.DSOS):
            row[1] = strings.index(name.encode("ascii"))
        rows[11][1] = len(strings)
        sections = {
            ".dynamic":SimpleNamespace(sh_offset=0,sh_size=208,sh_addralign=4,sh_info=0),
            ".dynstr":SimpleNamespace(sh_offset=208,sh_size=len(strings),sh_type=3,sh_flags=2,sh_addr=rows[9][1]),
            ".hash":SimpleNamespace(sh_addr=rows[8][1]),
            ".dynsym":SimpleNamespace(sh_addr=rows[10][1],sh_entsize=16),
            ".got":SimpleNamespace(sh_addr=rows[13][1]),
            ".rel.plt":SimpleNamespace(sh_size=rows[14][1],sh_addr=rows[16][1]),
            ".rel.dyn":SimpleNamespace(sh_addr=rows[17][1],sh_size=rows[18][1],sh_entsize=8),
        }
        raw = b"".join(struct.pack("<II",*row) for row in rows)+bytes(40)+strings
        with patch.object(hit,"validate_dynamic"):
            fixture = SimpleNamespace(data=raw,section=sections.get)
            self.assertEqual(hit.validate_ordered_dynamic(fixture)["zero_rows"],5)
            for index,tag,value in ((21,12,0x2BA718),(25,13,0x2BA760),(24,0,1),
                                    (0,1,rows[0][1]+1),(1,1,rows[0][1]),(20,0,0)):
                data = raw[:index*8]+struct.pack("<II",tag,value)+raw[(index+1)*8:]
                with self.subTest(index=index,tag=tag), self.assertRaisesRegex(ValueError,"Unexpected ordered dynamic"):
                    hit.validate_ordered_dynamic(SimpleNamespace(data=data,section=sections.get))

    def test_canonical_elf_header(self):
        header = self.record["linked"]["elf_header"]
        raw = struct.pack("<16sHHIIIIIHHHHHH",bytes.fromhex(header["ident_hex"]),header["file_type"],header["machine"],
                          header["version"],header["entry"],header["program_header_offset"],header["section_header_offset"],
                          header["flags"],header["file_header_size"],header["program_header_entry_size"],
                          header["program_header_count"],header["section_header_entry_size"],header["section_header_count"],
                          header["section_names_index"])
        hit.validate_header(hit.ElfFile("fixture",raw),header)
        for offset,edit in ((9,b"\x01"),(24,bytes(4)),(28,struct.pack("<I",0x1210))):
            changed = raw[:offset]+edit+raw[offset+len(edit):]
            with self.subTest(offset=offset), self.assertRaisesRegex(ValueError,"canonical ELF header"):
                hit.validate_header(hit.ElfFile("fixture",changed),header)

    def test_retained_normal_link_fixture(self):
        location = os.environ.get("HIT_WARNING_RETAINED_FIXTURE")
        if not location:
            self.skipTest("set HIT_WARNING_RETAINED_FIXTURE to a retained HitWarning V2 work directory")
        fixture = Path(location)
        original = hit.ElfFile.load(str(fixture / "original.o"))
        self.assertEqual(set(hit.validate_object(original,self.record)),set(hit.SELECTED))
        broken = bytearray(original.data)
        second = original.section(".text."+hit.SELECTED[1])
        broken[second.sh_offset+64] ^= 1
        with self.assertRaisesRegex(ValueError,"roles or implicit addends"):
            hit.validate_object(hit.ElfFile.parse("changed addend",bytes(broken)),self.record)
        linked = hit.ElfFile.load(str(fixture / "linked.elf"))
        seeds = {name:hit.ElfFile.load(str(fixture / name)) for name in ("global-seed.o","import-seed.o")}
        context = hit.expand(self.record)
        map_raw = (fixture / "context.map").read_bytes()
        result = hit.validate_linked(linked,self.record,context,seeds,map_raw)
        self.assertEqual(result["elf_sha256"],self.record["linked"]["sha256"])
        changed_map = map_raw.replace(b"original.o(.text."+hit.SELECTED[1].encode()+b")",
                                      b"foreign.o(.text."+hit.SELECTED[1].encode()+b")")
        self.assertNotEqual(changed_map,map_raw)
        with self.assertRaisesRegex(ValueError,"map selector differs"):
            hit.validate_linked(linked,self.record,context,seeds,changed_map)

    def test_opt_in_stock_arm_rebuild(self):
        if os.environ.get("REQUIRE_HIT_WARNING_ARM_FIXTURE") != "1":
            self.skipTest("set REQUIRE_HIT_WARNING_ARM_FIXTURE=1 with the pinned ARM toolchain")
        prefix = os.environ.get("ARM_PREFIX","arm-eabi-")
        self.assertTrue(all(shutil.which(prefix+role) for role in ("gcc","as","ld")),"ARM tools required")
        from tools.build import tool
        with TemporaryDirectory() as work:
            obj = Path(work).resolve() / (hit.UNIT+".o")
            output = obj.with_suffix(".elf")
            tool("gcc",*hit.FLAGS,"-c",hit.ROOT / hit.SOURCE,"-o",obj)
            linked = hit.build_context(obj,output,self.spec,tool=tool)
            self.assertEqual(hit.digest(linked.data),self.record["linked"]["sha256"])


if __name__ == "__main__":
    main()
