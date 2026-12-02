
import struct
import tempfile
import unittest
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch
from zipfile import ZipFile

from tools.elf import ET_REL, SHT_REL, SHT_RELA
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
        symtab = SimpleNamespace(name=".symtab", sh_type=2)
        rel = SimpleNamespace(name=".rel.text", sh_type=SHT_REL, sh_offset=0,
                              sh_size=8, sh_entsize=8, sh_link=1, sh_info=2)
        rela = SimpleNamespace(name=".rela.text", sh_type=SHT_RELA, sh_offset=8,
                               sh_size=12, sh_entsize=12, sh_link=1, sh_info=2)
        elf = SimpleNamespace(e_type=ET_REL, data=data, sections=[null, symtab, rel, rela])
        self.assertEqual(relocation_sites(elf), {
            2: [Relocation(".rela.text", ".symtab", 2, 12, 2, 7, -4)]
        })



if __name__ == "__main__":
    unittest.main()
