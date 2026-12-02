
import struct
import tempfile
import unittest
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch
from zipfile import ZipFile

from tools.elf import ET_EXEC, ET_REL, SHT_DYNSYM, SHT_REL, SHT_RELA
from tools.project import Relocation, assert_relocation_free, digest, relocation_sites, retail_blob


class RetailInputTests(unittest.TestCase):
    def test_apk_reads_only_matching_entry_and_checks_hash(self):
        with tempfile.TemporaryDirectory() as directory:
            parent = Path(directory) / "package"
            parent.mkdir()
            apk = parent / "sample.apk"
            expected = b"test contents"
            with ZipFile(apk, "w") as package:
                package.writestr("lib/armeabi-v7a/libGangster2.so", expected)
                package.writestr("../outside", b"unrelated contents")
            with patch.dict("tools.project.CONFIG", {"retail_sha256": digest(expected)}):
                self.assertEqual(retail_blob(apk), expected)
                self.assertFalse((apk.parent.parent / "outside").exists())
            with self.assertRaisesRegex(ValueError, "retail SHA-256 mismatch"):
                retail_blob(apk)


class RelocationTests(unittest.TestCase):
    def test_dynamic_copy_and_tls_descriptor_overlap_more_than_one_word(self):
        relocations = struct.pack("<IIII", 0x100, (1 << 8) | 20, 0x200, (1 << 8) | 13)
        symbols = bytes(16) + struct.pack("<IIIBBH", 0, 0x100, 12, 0, 0, 0)
        dynsym = SimpleNamespace(name=".dynsym", sh_type=SHT_DYNSYM, sh_entsize=16,
                                 sh_offset=len(relocations), sh_size=len(symbols))
        table = SimpleNamespace(name=".rel.dyn", sh_type=SHT_REL, sh_offset=0,
                                sh_size=len(relocations), sh_entsize=8, sh_link=1)
        elf = SimpleNamespace(e_type=ET_EXEC, data=relocations + symbols,
                              sections=[SimpleNamespace(sh_type=0), dynsym, table])
        sites = relocation_sites(elf)
        for start, width in ((0x100, 12), (0x200, 8)):
            symbol = SimpleNamespace(name="data", is_func=False, st_size=4,
                                     st_value=start + width - 4)
            with self.subTest(width=width):
                with self.assertRaisesRegex(ValueError, f"overlap width {width}"):
                    assert_relocation_free(elf, symbol, sites)
                symbol.st_value += 4
                assert_relocation_free(elf, symbol, sites)

    def test_rejects_relocation_overlapping_start_of_thumb_symbol(self):
        elf = SimpleNamespace(e_type=ET_REL)
        thumb = SimpleNamespace(is_func=True, st_shndx=1, st_size=4, st_value=0x25, name="thumb")
        overlap = Relocation(".rel.text", ".symtab", 1, 0x22, 2, 7, None)
        adjacent = Relocation(".rel.text", ".symtab", 1, 0x28, 2, 7, None)
        with self.assertRaisesRegex(ValueError, r"relocation touches symbol at 0x22.*ARM type 2"):
            assert_relocation_free(elf, thumb, {1: [overlap]})
        assert_relocation_free(elf, thumb, {1: [adjacent], 2: [overlap]})

    def test_relocation_entries_keep_type_symbol_and_signed_addend(self):
        data = struct.pack("<IIIIi", 8, 0, 12, (7 << 8) | 2, -4)
        null = SimpleNamespace(sh_type=0)
        symtab = SimpleNamespace(name=".symtab", sh_type=2, sh_entsize=16, sh_size=128)
        rel = SimpleNamespace(name=".rel.text", sh_type=SHT_REL, sh_offset=0,
                              sh_size=8, sh_entsize=8, sh_link=1, sh_info=4)
        rela = SimpleNamespace(name=".rela.text", sh_type=SHT_RELA, sh_offset=8,
                               sh_size=12, sh_entsize=12, sh_link=1, sh_info=4)
        elf = SimpleNamespace(e_type=ET_REL, data=data, sections=[null, symtab, rel, rela, SimpleNamespace(sh_type=1, sh_size=16)])
        self.assertEqual(relocation_sites(elf), {
            4: [Relocation(".rela.text", ".symtab", 4, 12, 2, 7, -4)]
        })
    def test_malformed_relocations_fail_with_actionable_errors(self):
        null = SimpleNamespace(sh_type=0)
        symbols = SimpleNamespace(name=".symtab", sh_type=2, sh_entsize=16, sh_size=32)
        text = SimpleNamespace(sh_type=1, sh_size=16)
        section = SimpleNamespace(name=".rel.text", sh_type=SHT_REL, sh_offset=0,
                                  sh_size=8, sh_entsize=8, sh_link=1, sh_info=2)
        elf = SimpleNamespace(e_type=ET_REL, data=struct.pack("<II", 0, 2),
                              sections=[null, symbols, text, section])
        cases = [
            ("truncated", b"short", {}, {}, "invalid relocation table"),
            ("bad link", elf.data, {"sh_link": 2}, {}, "invalid linked symbol table"),
            ("bad entry size", elf.data, {}, {"sh_entsize": 8}, "invalid linked symbol table"),
            ("bad symbol index", struct.pack("<II", 0, (2 << 8) | 2), {}, {},
             "symbol index 2 out of range"),
            ("bad target offset", struct.pack("<II", 16, 2), {}, {},
             "relocation offset 0x10 outside target section"),
        ]
        for label, data, relocation_changes, symbol_changes, message in cases:
            with self.subTest(label=label):
                trial_section = SimpleNamespace(**(vars(section) | relocation_changes))
                trial_symbols = SimpleNamespace(**(vars(symbols) | symbol_changes))
                trial = SimpleNamespace(e_type=ET_REL, data=data,
                                        sections=[null, trial_symbols, text, trial_section])
                with self.assertRaisesRegex(ValueError, message):
                    relocation_sites(trial)




if __name__ == "__main__":
    unittest.main()
