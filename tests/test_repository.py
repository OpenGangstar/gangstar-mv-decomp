import contextlib
import io
import subprocess
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from tools import check_repository


class RepositoryChecks(unittest.TestCase):
    def test_game_listing_index_and_binary_magic(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            subprocess.run(["git", "init", "-q", str(root)], check=True)
            (root / "asm/world").mkdir(parents=True)
            manifest = root / "asm/functions.tsv"
            listing = root / "asm/world/test.s"
            manifest.write_text("value\tsize\tisa\tpath\tarea\tcomponent\n0x101\t4\tthumb\tworld/test.s\tworld\t\n")
            (root / "config").mkdir()
            functions = root / "config/functions.tsv"
            functions.write_text("address\tsize\tisa\tstatus\n0x100\t4\tthumb\tpending\n")
            listing.write_text("/* Annotated listing */\n")
            subprocess.run(["git", "-C", str(root), "add", "."], check=True)
            # The got-tools-v3.7 TU rules have their own tests (tests/test_tu_rules.py).
            with patch.object(check_repository, "ROOT", root), \
                    patch.object(check_repository, "check_tu_rules", return_value=([], [])), \
                    contextlib.redirect_stdout(io.StringIO()):
                check_repository.main()
                listing.write_bytes(b"\x7fELFsynthetic test contents")
                subprocess.run(["git", "-C", str(root), "add", "."], check=True)
                with self.assertRaisesRegex(SystemExit, "Tracked retail input or generated binary"):
                    check_repository.main()
                subprocess.run(["git", "-C", str(root), "rm", "--cached", "-q", "asm/world/test.s"], check=True)
                with self.assertRaisesRegex(SystemExit, "Indexed game listings missing"):
                    check_repository.main()
                # A matched function keeps its index row and loses its listing.
                functions.write_text("address\tsize\tisa\tstatus\n0x100\t4\tthumb\tmatched\n")
                subprocess.run(["git", "-C", str(root), "add", "config"], check=True)
                check_repository.main()
                listing.write_text("/* Annotated listing */\n")
                subprocess.run(["git", "-C", str(root), "add", "."], check=True)
                with self.assertRaisesRegex(SystemExit, "Delete the listings of matched functions: asm/world/test.s"):
                    check_repository.main()

    def test_tu_rule_errors_stop_the_check(self):
        with patch.object(check_repository, "check_tu_rules", return_value=(["tu-a: rule"], ["NOTICE: x"])), \
                patch.object(check_repository, "duplicate_selections", return_value=[]), \
                contextlib.redirect_stdout(io.StringIO()) as output:
            with self.assertRaisesRegex(SystemExit, "Translation-unit rules failed:\ntu-a: rule"):
                check_repository.main()
        self.assertEqual(output.getvalue(), "NOTICE: x\n")


if __name__ == "__main__":
    unittest.main()
