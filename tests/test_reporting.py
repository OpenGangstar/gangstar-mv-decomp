import contextlib
import io
import json
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from tools import __main__ as cli
from tools.bytematch import export
from tools.project import ROOT


class ReportingTests(unittest.TestCase):
    def test_probe_report_excludes_library_matches_from_game_progress(self):
        evidence = json.loads((ROOT / "config/android-arm-evidence.json").read_text())
        with tempfile.TemporaryDirectory() as directory:
            out = Path(directory)
            with contextlib.redirect_stdout(io.StringIO()):
                export(evidence["inventory"], evidence["symbols"], out)
            progress = json.loads((out / "progress.json").read_text())
            report = json.loads((out / "report.json").read_text())
            self.assertEqual(progress["scope"], "gameloft_game_only")
            self.assertEqual(progress["verified_probe_functions"], 1)
            self.assertNotIn("decompiled_functions", progress)
            self.assertEqual(progress["linked_code_bytes"], 1090)
            self.assertEqual(progress["linked_data_bytes"], 0)
            self.assertEqual(report["measures"]["matched_functions"], 71)
            self.assertEqual(report["measures"]["complete_code"], 0)
            self.assertGreater(len(report["units"]), 1)
            self.assertEqual(report["measures"]["total_units"], len(report["units"]))
            for key in ("total_code", "matched_code", "total_data", "matched_data",
                        "total_functions", "matched_functions"):
                self.assertEqual(sum(unit["measures"][key] for unit in report["units"]),
                                 report["measures"][key])
            self.assertEqual(sum(len(unit["functions"]) for unit in report["units"]), 8045)
            boat = next(unit for unit in report["units"] if unit["name"] == "vehicles/Boat.cpp")
            self.assertEqual(len(boat["functions"]), 62)
            self.assertEqual(sum(f["fuzzy_match_percent"] == 0 for f in boat["functions"]), 61)
            for unit in report["units"]:
                self.assertEqual(len(unit["functions"]), unit["measures"]["total_functions"])
                self.assertEqual(sum(f["fuzzy_match_percent"] == 100 for f in unit["functions"]),
                                 unit["measures"]["matched_functions"])
                self.assertEqual(sum(f["size"] for f in unit["functions"]
                                     if f["fuzzy_match_percent"] == 100),
                                 unit["measures"]["matched_code"])
            self.assertFalse(any(unit["name"] == "libpng-probe" for unit in report["units"]))
            self.assertTrue(any(unit["name"] == "world/World.cpp" and
                                unit["measures"]["matched_code"] == 4
                                for unit in report["units"]))
            for key in ("total_units", "total_code", "matched_code", "total_functions",
                        "matched_functions", "total_data", "matched_data"):
                self.assertEqual(sum(category["measures"][key] for category in report["categories"]),
                                 report["measures"][key])
            input_category = next(c for c in report["categories"] if c["id"] == "input")
            self.assertEqual(input_category["measures"]["matched_code"], 34)
            self.assertEqual(input_category["measures"]["matched_functions"], 5)

    def test_failed_ci_removes_stale_reports(self):
        with tempfile.TemporaryDirectory() as directory:
            out = Path(directory)
            for name in ("report.json", "progress.json"):
                (out / name).write_text("{}")
            with (patch.object(cli, "BUILD", out),
                  patch.object(cli, "verify", side_effect=ValueError("probe mismatch")),
                  patch("sys.argv", ["tools", "ci"]),
                  contextlib.redirect_stderr(io.StringIO())):
                self.assertEqual(cli.main(), 1)
            self.assertFalse((out / "report.json").exists())
            self.assertFalse((out / "progress.json").exists())

    def test_mismatched_evidence_does_not_publish_report(self):
        with tempfile.TemporaryDirectory() as directory:
            out = Path(directory)
            with (patch.object(cli, "BUILD", out),
                  patch.object(cli, "load_retail"),
                  patch.object(cli, "inventory", return_value={}),
                  patch.object(cli, "split_sections"),
                  patch.object(cli, "retail_records", return_value={}),
                  patch.object(cli, "prepare_targets"),
                  patch.object(cli, "verify") as verify,
                  patch.object(cli, "export") as publish,
                  patch("sys.argv", ["tools", "build"]),
                  contextlib.redirect_stderr(io.StringIO())):
                self.assertEqual(cli.main(), 1)
            verify.assert_not_called()
            publish.assert_not_called()


if __name__ == "__main__":
    unittest.main()
