"""Self-call metadata boundaries and actual compiler/linker resolution."""
import contextlib
import copy
import io
import os
from pathlib import Path
import shutil
import struct
import subprocess
import tempfile
from types import SimpleNamespace
import unittest
from unittest.mock import patch

from tools import build, self_calls, thumb_calls
from tools.elf import (ElfFile, Section, Symbol, EM_ARM, ET_REL, ET_EXEC, SHN_ABS,
                       SHT_NULL, SHT_PROGBITS, SHT_SYMTAB, SHT_STRTAB, SHT_REL, SHT_RELA)
from tools.project import Relocation, address, digest, relocations, select, symbol_bytes


ENTRIES = {"dependency": {"address": "0x4101", "size": 4, "sha256": "a" * 64}}


def fixture():
    def section(index, name, kind, flags=0, size=0, offset=0, link=0, info=0, align=4, entsize=0):
        return Section(index, name, kind, flags, 0, offset, size, link, info, align, entsize)

    caller = Symbol("recursive", 1, 10, 0x12, 0, 1)
    rows = [Symbol("", 0, 0, 0, 0, 0), caller,
            Symbol("dependency", 0, 0, 0x12, 0, 0), Symbol("$t", 0, 0, 0, 0, 1)]
    sections = [section(0, "", SHT_NULL), section(1, ".text.recursive", SHT_PROGBITS, 6, 12),
                section(2, ".symtab", SHT_SYMTAB, size=64, offset=16, link=3, entsize=16),
                section(3, ".strtab", SHT_STRTAB, size=1, offset=80, align=1),
                section(4, ".rel.text.recursive", SHT_REL, size=16, offset=84, link=2, info=1, entsize=8)]
    image = SimpleNamespace(e_machine=EM_ARM, e_type=ET_REL, e_flags=0x05000000,
                            sections=sections, symbols=rows,
                            data=bytes.fromhex("fff7fefffff7feff7047c046") + bytes(244))
    image.defined_symbols = lambda table: [s for s in image.symbols if s.table == table and not s.is_undefined]
    sites = [Relocation(".rel.text.recursive", ".symtab", 1, 0, 10, 1, None),
             Relocation(".rel.text.recursive", ".symtab", 1, 4, 10, 2, None)]
    return image, caller, sites


def linked_fixture(original):
    image = copy.deepcopy(original)
    image.e_type = ET_EXEC
    image.sections[1].sh_addr = 0x3000
    image.sections[4].sh_type = SHT_NULL
    image.sections[4].sh_size = 0
    image.symbols[1].st_value = 0x3001
    image.symbols[2].st_value = 0x4101
    image.symbols[2].st_shndx = SHN_ABS
    image.symbols[3].st_value = 0x3000
    return image


class SelfCallValidationTests(unittest.TestCase):
    def validate(self, image, caller, sites, **kwargs):
        with patch.object(thumb_calls, "relocations", side_effect=lambda elf: iter(sites)):
            thumb_calls.validate_object(image, [caller], ENTRIES, **kwargs)

    def test_self_call_requires_explicit_default_path_opt_in(self):
        image, caller, sites = fixture()
        with self.assertRaisesRegex(ValueError, "unsupported external"):
            self.validate(image, caller, sites)
        self.validate(image, caller, sites, allow_self_calls=True)
        with self.assertRaisesRegex(ValueError, "boolean"):
            self.validate(image, caller, sites, allow_self_calls=1)
        with self.assertRaisesRegex(ValueError, "compiled definition"):
            with patch.object(thumb_calls, "relocations", side_effect=lambda elf: iter(sites)):
                thumb_calls.validate_object(image, [caller], {"recursive": ENTRIES["dependency"]},
                                            allow_self_calls=True)

    def test_self_definition_identity_rejects_aliases_and_malformed_metadata(self):
        cases = ["weak", "hidden", "ARM", "interior", "duplicate", "alias", "notype_alias",
                 "machine", "EABI", "section"]
        for case in cases:
            with self.subTest(case=case):
                image, caller, sites = fixture()
                if case == "weak": caller.st_info = 0x22
                elif case == "hidden": caller.st_other = 2
                elif case == "ARM": caller.st_value = 0
                elif case == "interior": caller.st_value = 3
                elif case in ("duplicate", "alias", "notype_alias"):
                    other = copy.deepcopy(caller)
                    if case != "duplicate": other.name = "other"
                    if case == "notype_alias": other.st_info = 0x10
                    image.symbols.append(other)
                    image.sections[2].sh_size += 16
                elif case == "machine": image.e_machine = 3
                elif case == "EABI": image.e_flags = 0x04000000
                elif case == "section": image.sections[1].sh_flags = 2
                with self.assertRaises(ValueError):
                    self.validate(image, caller, sites, allow_self_calls=True)

    def test_self_relocation_authenticates_table_index_and_thumb_mapping(self):
        for case in ("duplicate_table", "wrong_link", "wrong_type", "duplicate_rel", "data", "split", "data_entry"):
            with self.subTest(case=case):
                image, caller, sites = fixture()
                if case == "duplicate_table": image.sections.append(copy.deepcopy(image.sections[2]))
                elif case == "wrong_link": image.sections[4].sh_link = 3
                elif case == "wrong_type": image.sections[2].sh_type = SHT_PROGBITS
                elif case == "duplicate_rel": image.sections.append(copy.deepcopy(image.sections[4]))
                elif case == "data": image.symbols[3].name = "$d"
                elif case == "split":
                    image.symbols.append(Symbol("$d", 2, 0, 0, 0, 1))
                    image.sections[2].sh_size += 16
                elif case == "data_entry":
                    image.symbols[3].name = "$d"
                    image.symbols.append(Symbol("$t", 4, 0, 0, 0, 1))
                    image.sections[2].sh_size += 16
                    sites[0] = Relocation(sites[0].section, ".symtab", 1, 4, 10, 1, None)
                    sites[1] = Relocation(sites[1].section, ".symtab", 1, 0, 10, 2, None)
                with self.assertRaises(ValueError):
                    self.validate(image, caller, sites, allow_self_calls=True)
        image, caller, sites = fixture()
        with self.assertRaisesRegex(ValueError, "exact selected"):
            self_calls.validate_target(image, caller, caller, Relocation(
                sites[0].section, ".symtab", 1, 0, 10, 2, None))

    def test_canonical_call_and_overlap_rules_still_apply_to_self_calls(self):
        for case in ("RELA", "addend", "BLX", "overlap", "other_defined"):
            with self.subTest(case=case):
                image, caller, sites = fixture()
                if case == "RELA": sites[0] = Relocation(sites[0].section, ".symtab", 1, 0, 10, 1, 0)
                elif case == "addend": image.data = bytes.fromhex("00f000f8") + image.data[4:]
                elif case == "BLX": image.data = bytes.fromhex("fff7feef") + image.data[4:]
                elif case == "overlap": sites.insert(1, sites[0])
                elif case == "other_defined":
                    other = Symbol("other", 1, 10, 0x12, 0, 1)
                    image.symbols.append(other)
                    image.sections[2].sh_size += 16
                    sites[0] = Relocation(sites[0].section, ".symtab", 1, 0, 10, 4, None)
                with self.assertRaises(ValueError):
                    self.validate(image, caller, sites, allow_self_calls=True)

    def linked(self, original, caller, sites, linked):
        with (patch.object(thumb_calls, "relocations", side_effect=lambda elf: iter(sites)),
              patch.object(self_calls, "relocations", side_effect=lambda elf: iter(sites))):
            return self_calls.validate_linked(original, [caller], ENTRIES, linked)

    def test_post_link_target_storage_and_relocations_are_independently_checked(self):
        original, caller, sites = fixture()
        linked = linked_fixture(original)
        before = original.data, linked.data
        self.assertEqual(self.linked(original, caller, sites, linked), [dict(
            caller="recursive", object_offset=0, call_address=0x3000, target_address=0x3000)])
        self.assertEqual((original.data, linked.data), before)
        for case in ("BLX", "interior", "relocations", "same_section_veneer", "other_section", "duplicate", "data_entry"):
            with self.subTest(case=case):
                trial = linked_fixture(original)
                if case == "BLX": trial.data = bytes.fromhex("fff7feef") + trial.data[4:]
                elif case == "interior": trial.data = bytes.fromhex("fff7ffff") + trial.data[4:]
                elif case == "relocations": trial.sections[4].sh_type = SHT_RELA
                elif case == "same_section_veneer": trial.sections[1].sh_size = 16
                elif case == "other_section":
                    trial.sections.append(Section(5, ".helper", SHT_PROGBITS, 6, 0x4000, 100, 4, 0, 0, 4, 0))
                elif case == "duplicate":
                    trial.symbols.append(copy.deepcopy(trial.symbols[1]))
                    trial.sections[2].sh_size += 16
                elif case == "data_entry":
                    trial.symbols[3].name = "$d"
                    trial.symbols.append(Symbol("$t", 0x3004, 0, 0, 0, 1))
                    trial.sections[2].sh_size += 16
                with self.assertRaises(ValueError):
                    self.linked(original, caller, sites, trial)

    def test_post_link_validation_detects_input_mutation(self):
        original, caller, sites = fixture()
        linked = linked_fixture(original)
        method = self_calls._thumb_site

        def corrupt_after_mapping(image, *args, **kwargs):
            method(image, *args, **kwargs)
            if image is linked:
                image.data = image.data[:-1] + b"x"

        with patch.object(self_calls, "_thumb_site", side_effect=corrupt_after_mapping):
            with self.assertRaisesRegex(ValueError, "changed input bytes"):
                self.linked(original, caller, sites, linked)

    def test_mixed_defined_arm_context_is_rejected_before_linking(self):
        image, caller, sites = fixture()
        name = "__aeabi_f2uiz"
        image.symbols.append(Symbol(name, 0, 0, 0x12, 0, 0))
        image.sections[2].sh_size += 16
        entries = copy.deepcopy(ENTRIES)
        entries[name] = dict(address=hex(thumb_calls.ARM_CODE_ADDRESS), size=thumb_calls.ARM_CODE_SIZE,
                             sha256=thumb_calls.ARM_CODE_SHA256, arm_code=thumb_calls.ARM_CODE_PROFILE)
        with patch.object(thumb_calls, "relocations", side_effect=lambda elf: iter(sites)):
            with self.assertRaisesRegex(ValueError, "defined ARM dependencies require separate"):
                thumb_calls.validate_object(image, [caller], entries, allow_self_calls=True)


PREFIX = os.environ.get("ARM_PREFIX", "arm-eabi-")
READY = all(shutil.which(PREFIX + name) for name in ("gcc", "as", "ld"))


@unittest.skipUnless(READY or os.environ.get("REQUIRE_ARM_COMPARE_FIXTURE") == "1", "needs ARM gcc/as/ld")
class SelfCallIntegrationTests(unittest.TestCase):
    def test_real_gcc_self_relocation_and_production_link_at_both_thumb_alignments(self):
        self.assertTrue(READY, "ARM gcc/as/ld must be available")
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            source = root / "recursive.c"
            source.write_text("extern int dependency(int);\n"
                              "__attribute__((noinline)) int recursive(int value) {\n"
                              " if (value <= 8) return dependency(value);\n"
                              " return dependency(recursive(value - 1) + recursive(value - 8));\n}\n", encoding="ascii")
            # Distinct recursive arguments exercise both call-site alignments
            # inside one normally aligned compiler function, without assembly.
            flags = ["-O2", "-march=armv5te", "-mthumb", "-fPIC", "-ffunction-sections",
                     "-fdata-sections", "-fno-unwind-tables", "-fno-asynchronous-unwind-tables"]
            obj = root / "original.o"
            subprocess.run([PREFIX + "gcc", *flags, "-c", source, "-o", obj], check=True)
            compiled = ElfFile.load(str(obj))
            caller = select(compiled, "recursive", kind="code")
            table = [s for s in compiled.symbols if s.table == ".symtab"]
            calls = [r for r in relocations(compiled) if r.type_id == 10
                     and table[r.symbol_index].name == "recursive"]
            self.assertTrue(calls, "GCC must emit a real relocation to the defined recursive entry")
            self.assertTrue(all(not table[r.symbol_index].is_undefined for r in calls))
            thumb_calls.validate_object(compiled, [caller], ENTRIES, allow_self_calls=True)
            with self.assertRaisesRegex(ValueError, "unsupported external"):
                thumb_calls.validate_object(compiled, [caller], ENTRIES)
            asm = root / "binding.s"
            asm.write_text(".syntax unified\n.thumb\n.global dependency\n"
                           ".type dependency,%function\n.thumb_set dependency,0x4100\n", encoding="ascii")
            binding = root / "binding.o"
            subprocess.run([PREFIX + "as", "-march=armv5te", "-o", binding, asm], check=True)
            self.assertFalse(any(s.is_alloc and s.sh_size for s in ElfFile.load(str(binding)).sections))
            alignments = set()
            original_bytes = obj.read_bytes()
            placement = 0x3000
            script = root / "reference.ld"
            script.write_text(f"SECTIONS {{ .text.recursive 0x{placement:x} : {{ KEEP(*(.text.recursive)) }} }}\n",
                              encoding="ascii")
            output = root / "reference.elf"
            subprocess.run([PREFIX + "ld", "-T", script, "-o", output, obj, binding,
                            "--gc-sections"], check=True)
            reference = ElfFile.load(str(output))
            selected = select(reference, "recursive", placement | 1, kind="code")
            expected = symbol_bytes(reference, selected)
            for call in calls:
                first, second = struct.unpack_from("<HH", expected, call.location)
                self.assertEqual((first & 0xf800, second & 0xf800), (0xf000, 0xf800))
                displacement = ((first & 0x7ff) << 12) | ((second & 0x7ff) << 1)
                if displacement & 0x400000:
                    displacement -= 0x800000
                self.assertEqual(placement + call.location + 4 + displacement, placement)
                alignments.add((placement + call.location) % 4)
            spec = dict(source=source.name, flags=flags,
                        symbols={"recursive": dict(kind="code", address=hex(placement | 1))},
                        external_functions=copy.deepcopy(ENTRIES))
            record = dict(origin="unknown", section=".text", size=len(expected),
                          sha256=digest(expected), verification="linked_code",
                          external_functions=copy.deepcopy(ENTRIES))
            with (patch.object(build, "ROOT", root),
                  patch.object(build, "CONFIG", {"units": {"recursive-fixture": spec}}),
                  contextlib.redirect_stdout(io.StringIO())):
                build.verify({"recursive-fixture": {"recursive": record}}, out=root / "verified")
            actual = ElfFile.load(str(root / "verified/base/recursive-fixture.elf"))
            self.assertEqual(symbol_bytes(actual, select(actual, "recursive", placement | 1, kind="code")), expected)
            self.assertTrue(self_calls.validate_linked(compiled, [caller], ENTRIES, actual))
            self.assertEqual(obj.read_bytes(), original_bytes)
            self.assertEqual(alignments, {0, 2})


if __name__ == "__main__":
    unittest.main()
