"""External Thumb binding regression tests and a synthetic linked C caller."""

import contextlib
import copy
import io
import os
import shutil
import struct
import subprocess
import tempfile
import unittest
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch

from tools import build, thumb_calls
from tools.elf import ElfFile, SHN_ABS, Symbol
from tools.project import Relocation, digest, relocations, select, symbol_bytes


def binding_spec():
    return {
        "symbols": {"caller": {"address": "0x3001", "kind": "code"}},
        "external_functions": {
            "dependency": {"address": "0x4101", "size": 4,
                           "sha256": digest(bytes.fromhex("01207047"))},
        },
    }


class ThumbBindingTests(unittest.TestCase):
    def test_binding_specs_validate_thumb_addresses_and_evidence(self):
        self.assertEqual(thumb_calls.binding_specs({"symbols": {}}), {})
        spec = binding_spec()
        self.assertEqual(thumb_calls.binding_specs(spec), spec["external_functions"])
        cases = [
            {"address": "0x4100"},
            {"address": "0x100000001"},
            {"size": 0},
            {"size": True},
            {"sha256": "bad"},
            {"sha256": "A" * 64},
            {"extra": 1},
        ]
        for changes in cases:
            with self.subTest(changes=changes):
                trial = copy.deepcopy(spec)
                trial["external_functions"]["dependency"].update(changes)
                with self.assertRaises(ValueError):
                    thumb_calls.binding_specs(trial)
        for trial in (
            {**spec, "external_functions": {}},
            {**spec, "external_functions": {"bad;name": spec["external_functions"]["dependency"]}},
            {**spec, "symbols": {"object": {"kind": "data"}}},
        ):
            with self.subTest(trial=trial), self.assertRaises(ValueError):
                thumb_calls.binding_specs(trial)

    def test_record_requires_exact_binding_context(self):
        spec = binding_spec()
        record = {"verification": "linked_code",
                  "external_functions": copy.deepcopy(spec["external_functions"])}
        self.assertEqual(thumb_calls.validate_record(spec, record), spec["external_functions"])
        with self.assertRaisesRegex(ValueError, "disagrees"):
            thumb_calls.validate_record(spec, {})
        changed = copy.deepcopy(record)
        changed["external_functions"]["dependency"]["address"] = "0x4201"
        with self.assertRaisesRegex(ValueError, "disagrees"):
            thumb_calls.validate_record(spec, changed)
        changed = copy.deepcopy(record)
        changed["external_functions"]["dependency"]["sha256"] = "0" * 64
        with self.assertRaisesRegex(ValueError, "disagrees"):
            thumb_calls.validate_record(spec, changed)
        with self.assertRaisesRegex(ValueError, "unexpected"):
            thumb_calls.validate_record({"symbols": {}}, record)

    def test_binding_assembly_has_only_sorted_absolute_declarations(self):
        entries = binding_spec()["external_functions"]
        text = thumb_calls.binding_assembly(entries)
        self.assertEqual(text, ".syntax unified\n.thumb\n.global dependency\n"
                         ".thumb_set dependency, 0x00004100\n")
        self.assertNotIn(".byte", text)
        self.assertNotIn(".word", text)

    def object_fixture(self):
        caller = Symbol("caller", 1, 8, 0x12, 0, 1)
        imported = Symbol("dependency", 0, 0, 0x12, 0, 0)
        elf = SimpleNamespace(
            symbols=[imported],
            sections=[None, SimpleNamespace(sh_size=8, sh_addr=0, sh_offset=0,
                                            is_nobits=False)],
            data=bytes.fromhex("0000fff7feff0000"),
            defined_symbols=lambda table: [caller],
        )
        relocation = Relocation(".rel.text.caller", ".symtab", 1, 2, 10, 0, None)
        return elf, caller, relocation

    def test_object_rejects_unsupported_partial_or_overlapping_relocations(self):
        elf, caller, rel = self.object_fixture()
        entries = binding_spec()["external_functions"]
        with patch.object(thumb_calls, "relocations", return_value=iter([rel])):
            thumb_calls.validate_object(elf, [caller], entries)
        cases = [
            ("type", Relocation(rel.section, rel.symbol_table, 1, 2, 2, 0, None)),
            ("RELA", Relocation(rel.section, rel.symbol_table, 1, 2, 10, 0, 0)),
            ("unaligned", Relocation(rel.section, rel.symbol_table, 1, 1, 10, 0, None)),
            ("overrun", Relocation(rel.section, rel.symbol_table, 1, 6, 10, 0, None)),
        ]
        for label, trial in cases:
            with self.subTest(label=label):
                with patch.object(thumb_calls, "relocations", return_value=iter([trial])):
                    with self.assertRaises(ValueError):
                        thumb_calls.validate_object(elf, [caller], entries)
        with patch.object(thumb_calls, "relocations", return_value=iter([rel, rel])):
            with self.assertRaisesRegex(ValueError, "overlapping"):
                thumb_calls.validate_object(elf, [caller], entries)
        with patch.object(thumb_calls, "relocations", return_value=iter([])):
            with self.assertRaisesRegex(ValueError, "not referenced"):
                thumb_calls.validate_object(elf, [caller], entries)

    def test_object_rejects_non_bl_opcode_and_noncanonical_implicit_addend(self):
        elf, caller, rel = self.object_fixture()
        entries = binding_spec()["external_functions"]
        for instruction in ("00000000", "00f000f8"):
            with self.subTest(instruction=instruction):
                elf.data = bytes.fromhex("0000" + instruction + "0000")
                with patch.object(thumb_calls, "relocations", return_value=iter([rel])):
                    with self.assertRaises(ValueError):
                        thumb_calls.validate_object(elf, [caller], entries)

    def test_object_rejects_compiled_dependency_definition_and_section_mismatch(self):
        elf, caller, rel = self.object_fixture()
        entries = binding_spec()["external_functions"]
        elf.defined_symbols = lambda table: [caller, Symbol("dependency", 1, 4, 0x12, 0, 1)]
        with self.assertRaisesRegex(ValueError, "compiled definition"):
            thumb_calls.validate_object(elf, [caller], entries)
        elf.defined_symbols = lambda table: [caller]
        elf.sections[1].sh_size = 6
        with self.assertRaisesRegex(ValueError, "in-bounds Thumb function"):
            thumb_calls.validate_object(elf, [caller], entries)
        elf.sections[1].sh_size = 10
        elf.data += bytes.fromhex("c046")
        with patch.object(thumb_calls, "relocations", return_value=iter([rel])):
            thumb_calls.validate_object(elf, [caller], entries)
        elf.defined_symbols = lambda table: [caller, Symbol("other", 9, 2, 0x12, 0, 1)]
        with self.assertRaisesRegex(ValueError, "another sized definition"):
            thumb_calls.validate_object(elf, [caller], entries)
        elf.defined_symbols = lambda table: [caller]
        elf.sections[1].sh_size = 8
        elf.symbols[0].st_info = 0x22  # weak import
        with patch.object(thumb_calls, "relocations", return_value=iter([rel])):
            with self.assertRaisesRegex(ValueError, "unsupported"):
                thumb_calls.validate_object(elf, [caller], entries)


PREFIX = os.environ.get("ARM_PREFIX", "arm-eabi-")
READY = all(shutil.which(PREFIX + name) for name in ("gcc", "as", "ld"))


@unittest.skipUnless(READY or os.environ.get("REQUIRE_ARM_COMPARE_FIXTURE") == "1",
                     "needs ARM gcc/as/ld")
class ThumbCallIntegrationTests(unittest.TestCase):
    def test_c_caller_matches_only_with_correct_linked_binding_and_bytes(self):
        self.assertTrue(READY, "ARM gcc/as/ld must be available")
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            source = root / "caller.c"
            source.write_text(
                "extern int dependency(int);\n"
                "int caller(int value) { return dependency(value) + 1; }\n",
                encoding="ascii",
            )
            flags = ["-O2", "-march=armv5te", "-mthumb", "-fPIC",
                     "-ffunction-sections", "-fdata-sections",
                     "-fno-unwind-tables", "-fno-asynchronous-unwind-tables"]
            obj = root / "reference.o"
            subprocess.run([PREFIX + "gcc", *flags, "-c", source, "-o", obj], check=True)
            compiled = ElfFile.load(str(obj))
            caller = select(compiled, "caller", kind="code")
            self.assertGreater(compiled.sections[caller.st_shndx].sh_size, caller.st_size)
            spec = binding_spec()
            spec.update(source="caller.c", flags=flags)
            thumb_calls.validate_object(compiled, [caller], spec["external_functions"])

            # Independently link the C reference with an explicit typed absolute
            # symbol. Neither this assembly nor build's binding contains code.
            asm = root / "reference-binding.s"
            asm.write_text(".syntax unified\n.thumb\n.global dependency\n"
                           ".type dependency, %function\n"
                           ".thumb_set dependency, 0x4100\n", encoding="ascii")
            binding_obj = root / "reference-binding.o"
            subprocess.run([PREFIX + "as", "-march=armv5te", "-o", binding_obj, asm], check=True)
            binding = ElfFile.load(str(binding_obj))
            self.assertFalse(any(s.is_alloc and s.sh_size for s in binding.sections))
            dependency, = (s for s in binding.defined_symbols(".symtab") if s.name == "dependency")
            self.assertEqual(dependency.st_shndx, SHN_ABS)
            self.assertTrue(dependency.is_func and dependency.is_thumb)
            self.assertEqual(dependency.st_value, 0x4101)
            script = root / "reference.ld"
            script.write_text("SECTIONS { .text.caller 0x3000 : { KEEP(*(.text.caller)) } }\n",
                              encoding="ascii")
            linked_path = root / "reference.elf"
            subprocess.run([PREFIX + "ld", "-T", script, "-o", linked_path,
                            obj, binding_obj, "--gc-sections"], check=True)
            linked = ElfFile.load(str(linked_path))
            linked_caller = select(linked, "caller", 0x3001, kind="code")
            expected = symbol_bytes(linked, linked_caller)
            call, = (entry for entry in relocations(compiled) if entry.type_id == 10)
            first, second = struct.unpack_from("<HH", expected, call.location)
            self.assertEqual((first & 0xf800, second & 0xf800), (0xf000, 0xf800))
            displacement = ((first & 0x7ff) << 12) | ((second & 0x7ff) << 1)
            if displacement & (1 << 22):
                displacement -= 1 << 23
            self.assertEqual(0x3000 + call.location + 4 + displacement, 0x4100)
            record = {"origin": "game", "section": ".text", "size": len(expected),
                      "sha256": digest(expected), "verification": "linked_code",
                      "external_functions": copy.deepcopy(spec["external_functions"])}

            def verify(trial_spec, trial_record):
                with (patch.object(build, "ROOT", root),
                      patch.object(build, "CONFIG", {"units": {"fixture": trial_spec}}),
                      contextlib.redirect_stdout(io.StringIO())):
                    build.verify({"fixture": {"caller": trial_record}}, out=root / "verify")

            verify(spec, record)
            actual = ElfFile.load(str(root / "verify/base/fixture.elf"))
            self.assertEqual(symbol_bytes(actual, select(actual, "caller", 0x3001, kind="code")),
                             expected)

            bad_binding = copy.deepcopy(spec)
            bad_binding["external_functions"]["dependency"]["address"] = "0x4201"
            bad_record = copy.deepcopy(record)
            bad_record["external_functions"] = copy.deepcopy(bad_binding["external_functions"])
            with self.assertRaisesRegex(ValueError, "linked bytes differ"):
                verify(bad_binding, bad_record)
            bad_bytes = copy.deepcopy(record)
            bad_bytes["sha256"] = digest(expected + b"wrong")
            with self.assertRaisesRegex(ValueError, "linked bytes differ"):
                verify(spec, bad_bytes)
            bad_placement = copy.deepcopy(spec)
            bad_placement["symbols"]["caller"]["address"] = "0x3101"
            with self.assertRaisesRegex(ValueError, "linked bytes differ"):
                verify(bad_placement, record)

            # A normal data-address relocation must stay unsupported.
            def validate_recompiled():
                subprocess.run([PREFIX + "gcc", *flags, "-c", source, "-o", obj],
                               check=True)
                image = ElfFile.load(str(obj))
                thumb_calls.validate_object(image, [select(image, "caller", kind="code")],
                                            spec["external_functions"])

            source.write_text("extern int dependency;\n"
                              "int caller(int value) { return dependency + value; }\n",
                              encoding="ascii")
            with self.assertRaisesRegex(ValueError, "unsupported external Thumb call relocation"):
                validate_recompiled()
            source.write_text("int dependency(int value) { return value; }\n"
                              "int caller(int value) { return dependency(value) + 1; }\n",
                              encoding="ascii")
            with self.assertRaisesRegex(ValueError, "compiled definition"):
                validate_recompiled()


if __name__ == "__main__":
    unittest.main()
