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
            manifest.write_text("path\tarea\tcomponent\nworld/test.s\tworld\t\n")
            listing.write_text("/* Annotated listing */\n")
            subprocess.run(["git", "-C", str(root), "add", "."], check=True)
            with patch.object(check_repository, "ROOT", root), contextlib.redirect_stdout(io.StringIO()):
                check_repository.main()
                listing.write_bytes(b"\x7fELFsynthetic test contents")
                subprocess.run(["git", "-C", str(root), "add", "."], check=True)
                with self.assertRaisesRegex(SystemExit, "Tracked retail input or generated binary"):
                    check_repository.main()
                subprocess.run(["git", "-C", str(root), "rm", "--cached", "-q", "asm/world/test.s"], check=True)
                with self.assertRaisesRegex(SystemExit, "Indexed game listings missing"):
                    check_repository.main()


if __name__ == "__main__":
    unittest.main()
