
import tempfile
import unittest
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch
from zipfile import ZipFile

from tools.elf import ET_REL
from tools.project import assert_relocation_free, digest, retail_blob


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
        with self.assertRaisesRegex(ValueError, "relocation touches symbol"):
            assert_relocation_free(elf, thumb, {1: {0x22}})
        assert_relocation_free(elf, thumb, {1: {0x28}, 2: {0x24}})


if __name__ == "__main__":
    unittest.main()
