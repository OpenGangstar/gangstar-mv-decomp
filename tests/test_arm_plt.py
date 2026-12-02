"""Synthetic ARM PLT identity checks and real Thumb-to-ARM interworking."""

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
from tools.elf import ElfFile, Symbol
from tools.project import Relocation, digest, relocations, select, symbol_bytes


PLT_BYTES = struct.pack("<III", 0xe28fca01, 0xe28cc020, 0xe5bcf004)


def plt_context():
    entry = {"address": "0x1014", "size": 12, "sha256": digest(PLT_BYTES), "plt_got": "0x2040"}
    sections = {
        ".plt": SimpleNamespace(sh_addr=0x1000, sh_size=32, is_exec=True, is_alloc=True),
        ".got": SimpleNamespace(sh_addr=0x2000, sh_size=0x100, is_alloc=True, is_nobits=False),
    }
    imported = Symbol("imported", 0, 0, 0x12, 0, 0, ".dynsym")
    elf = SimpleNamespace(section=sections.get, symbols=[imported],
                          read_at=lambda address, size: PLT_BYTES)
    site = Relocation(".rel.plt", ".dynsym", None, 0x2040, 22, 0, None)
    return elf, sections, entry, site


class ArmPltTests(unittest.TestCase):
    def test_manifest_requires_explicit_aligned_plt_context(self):
        _, _, entry, _ = plt_context()
        spec = {"symbols": {"caller": {"kind": "code"}}, "external_functions": {"imported": entry}}
        self.assertEqual(thumb_calls.binding_specs(spec), {"imported": entry})
        for change in ({"address": "0x1015"}, {"address": "0x1016"}, {"size": 8},
                       {"plt_got": "0x2041"}, {"plt_got": "0x100000000"}):
            with self.subTest(change=change):
                trial = copy.deepcopy(spec)
                trial["external_functions"]["imported"].update(change)
                with self.assertRaises(ValueError):
                    thumb_calls.binding_specs(trial)
        text = thumb_calls.binding_assembly({"imported": entry})
        self.assertIn(".type imported, %function", text)
        self.assertIn(".set imported, 0x00001014", text)
        self.assertNotIn(".thumb_set imported", text)

    def test_decodes_entry_to_unique_loader_import(self):
        elf, _, entry, site = plt_context()
        with patch.object(thumb_calls, "relocations", return_value=[site]):
            thumb_calls.validate_plt(elf, "imported", entry)

    def test_rejects_wrong_framing_hash_opcodes_and_decoded_slot(self):
        for label in ("resolver", "interior", "truncated", "hash", "condition", "register",
                      "writeback", "slot", "got_bounds", "got_bss"):
            with self.subTest(label=label):
                elf, sections, entry, site = plt_context()
                if label == "resolver": entry["address"] = "0x1000"
                elif label == "interior": entry["address"] = "0x1018"
                elif label == "truncated": sections[".plt"].sh_size = 28
                elif label == "hash": entry["sha256"] = "0" * 64
                elif label in ("condition", "register", "writeback"):
                    words = list(struct.unpack("<III", PLT_BYTES))
                    if label == "condition": words[0] ^= 0x10000000
                    elif label == "register": words[0] ^= 0x10000
                    else: words[2] ^= 0x200000
                    changed = struct.pack("<III", *words)
                    elf.read_at = lambda address, size: changed
                    entry["sha256"] = digest(changed)
                elif label == "slot": entry["plt_got"] = "0x2044"
                elif label == "got_bounds": sections[".got"].sh_size = 0x40
                elif label == "got_bss": sections[".got"].is_nobits = True
                with patch.object(thumb_calls, "relocations", return_value=[site]):
                    with self.assertRaises(ValueError):
                        thumb_calls.validate_plt(elf, "imported", entry)

    def test_rejects_missing_duplicate_wrong_and_rela_import_relocations(self):
        elf, _, entry, site = plt_context()
        trials = [[], [site, site],
                  [site, Relocation(".rel.dyn", ".dynsym", None, 0x203e, 23, 0, None)],
                  [site, Relocation(".rel.dyn", ".dynsym", None, 0x2042, 23, 0, None)],
                  [site, Relocation(".rel.dyn", ".dynsym", None, 0x1010, 13, 0, None, 8)],
                  [Relocation(".rel.plt", ".dynsym", None, 0x2040, 21, 0, None)],
                  [Relocation(".rel.plt", ".symtab", None, 0x2040, 22, 0, None)],
                  [Relocation(".rela.plt", ".dynsym", None, 0x2040, 22, 0, 0)]]
        for sites in trials:
            with self.subTest(sites=sites), patch.object(thumb_calls, "relocations", return_value=sites):
                with self.assertRaises(ValueError):
                    thumb_calls.validate_plt(elf, "imported", entry)

    def test_rejects_wrong_defined_weak_or_nonfunction_import(self):
        for name, info, section in (("different", 0x12, 0), ("imported", 0x12, 1),
                                    ("imported", 0x22, 0), ("imported", 0x10, 0)):
            with self.subTest(name=name, info=info, section=section):
                elf, _, entry, site = plt_context()
                elf.symbols = [Symbol(name, 0, 0, info, 0, section, ".dynsym")]
                with patch.object(thumb_calls, "relocations", return_value=[site]):
                    with self.assertRaises(ValueError):
                        thumb_calls.validate_plt(elf, "imported", entry)


PREFIX = os.environ.get("ARM_PREFIX", "arm-eabi-")
READY = all(shutil.which(PREFIX + name) for name in ("gcc", "as", "ld"))


@unittest.skipUnless(READY or os.environ.get("REQUIRE_ARM_COMPARE_FIXTURE") == "1", "needs ARM gcc/as/ld")
class ArmPltIntegrationTests(unittest.TestCase):
    def test_real_c_caller_uses_blx_and_rejects_wrong_target_mode(self):
        self.assertTrue(READY, "ARM gcc/as/ld must be available")
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            source = root / "caller.c"
            source.write_text("extern int imported(int);\nint caller(int x) { return imported(x) * 3; }\n")
            flags = ["-O2", "-march=armv5te", "-mthumb", "-fPIC", "-ffunction-sections",
                     "-fdata-sections", "-fno-unwind-tables", "-fno-asynchronous-unwind-tables"]
            obj = root / "reference.o"
            subprocess.run([PREFIX + "gcc", *flags, "-c", source, "-o", obj], check=True)
            compiled = ElfFile.load(str(obj))
            # Independent typed ARM absolute reference contains no implementation.
            asm = root / "arm.s"
            asm.write_text(".global imported\n.type imported,%function\n.set imported,0x4100\n")
            binding = root / "arm.o"
            subprocess.run([PREFIX + "as", "-o", binding, asm], check=True)
            self.assertFalse(any(s.is_alloc and s.sh_size for s in ElfFile.load(str(binding)).sections))
            script = root / "reference.ld"
            script.write_text("SECTIONS { .text.caller 0x3000 : { KEEP(*(.text.caller)) } }\n")
            image = root / "reference.elf"
            subprocess.run([PREFIX + "ld", "-T", script, "-o", image, obj, binding, "--gc-sections"], check=True)
            reference = ElfFile.load(str(image))
            expected = symbol_bytes(reference, select(reference, "caller", 0x3001, kind="code"))
            call, = (site for site in relocations(compiled) if site.type_id == 10)
            first, second = struct.unpack_from("<HH", expected, call.location)
            self.assertEqual((first & 0xf800, second & 0xf800), (0xf000, 0xe800))
            displacement = ((first & 0x7ff) << 12) | ((second & 0x7fe) << 1)
            if displacement & (1 << 22): displacement -= 1 << 23
            self.assertEqual(((0x3000 + call.location + 4) & ~3) + displacement, 0x4100)
            dependency = {"address": "0x4100", "size": 12, "sha256": digest(PLT_BYTES), "plt_got": "0x2040"}
            spec = {"source": "caller.c", "flags": flags, "symbols": {"caller": {"address": "0x3001", "kind": "code"}},
                    "external_functions": {"imported": dependency}}
            record = {"origin": "game", "section": ".text", "size": len(expected), "sha256": digest(expected),
                      "verification": "linked_code", "external_functions": copy.deepcopy(spec["external_functions"])}

            def verify(candidate, evidence):
                with (patch.object(build, "ROOT", root), patch.object(build, "CONFIG", {"units": {"fixture": candidate}}),
                      contextlib.redirect_stdout(io.StringIO())):
                    build.verify({"fixture": {"caller": evidence}}, out=root / "verify")

            verify(spec, record)
            wrong_mode = copy.deepcopy(spec)
            wrong_mode["external_functions"]["imported"].pop("plt_got")
            wrong_mode["external_functions"]["imported"]["address"] = "0x4101"
            wrong_record = copy.deepcopy(record)
            wrong_record["external_functions"] = copy.deepcopy(wrong_mode["external_functions"])
            with self.assertRaisesRegex(ValueError, "linked bytes differ"):
                verify(wrong_mode, wrong_record)


if __name__ == "__main__":
    unittest.main()
