import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from tools import workflow


class WorkflowTests(unittest.TestCase):
    def test_library_records_cannot_mark_game_extent_matched(self):
        config = {"units": {
            "game": {"source": "src/game/Test.cpp", "symbols": {
                "game": {"address": "0x101", "kind": "code"}}},
            "probe": {"source": "tests/probes/test.c", "symbols": {
                "probe": {"address": "0x105", "kind": "code"}}},
        }}
        evidence = {"symbols": {"game": {"game": {"origin": "game", "size": 4}},
                                "probe": {"probe": {"origin": "libraries", "size": 4}}}}
        rows = [
            {"area": "vehicles", "component": "", "address": "0x100", "size": "4", "isa": "thumb"},
            {"area": "libraries", "component": "libpng", "address": "0x104", "size": "4", "isa": "thumb"},
        ]
        with patch.object(workflow, "CONFIG", config):
            actual = workflow.function_rows(rows, evidence)
        self.assertEqual(actual[0]["status"], "matched")
        self.assertEqual(actual[1]["status"], "excluded")
        self.assertEqual(actual[1]["source_path"], "")
        arm_alias = {"area": "vehicles", "component": "", "address": "0x100", "size": "4", "isa": "arm"}
        with patch.object(workflow, "CONFIG", config):
            self.assertEqual(workflow.function_rows([arm_alias], evidence)[0]["status"], "pending")

    def test_progress_check_detects_stale_readme(self):
        from shutil import copyfile
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "config").mkdir()
            for name in ("functions.tsv", "symbols.tsv", "files.tsv", "android-arm-evidence.json"):
                copyfile(workflow.ROOT / "config" / name, root / "config" / name)
            (root / "README.md").write_text(
                "\n".join((workflow.START, "stale", workflow.END, workflow.DATA_START, "stale", workflow.DATA_END)),
                encoding="utf-8")
            with patch.object(workflow, "ROOT", root):
                with self.assertRaisesRegex(ValueError, "progress is stale"):
                    workflow.progress(check=True)
                workflow.progress()
                workflow.progress(check=True)
                table = (root / "README.md").read_text(encoding="utf-8")
                self.assertIn("| Matched |", table)
                self.assertNotIn("Matched bytes", table)
                self.assertIn("%", table)
                self.assertIn("| **stored data** |", table)
                self.assertNotIn("stale", table)

    def test_catalogue_missing_symbol_is_rejected(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "config").mkdir()
            (root / "config/symbols.tsv").write_text(
                "index\ttype\tvalue\tsize\tisa\n1\t2\t0x101\t4\tthumb\n")
            (root / "config/files.tsv").write_text("file_symbol_index\tname\n0\tTest.cpp\n")
            with patch.object(workflow, "ROOT", root):
                with self.assertRaisesRegex(ValueError, "every sized function"):
                    workflow.check_catalogues([])


if __name__ == "__main__":
    unittest.main()
