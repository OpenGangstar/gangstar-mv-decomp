import contextlib
import io
import json
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from tools import __main__ as cli
from tools.bytematch import demangled_names, export, source_units
from tools.project import ROOT


class ReportingTests(unittest.TestCase):
    def test_demangled_labels_preserve_symbol_identity(self):
        symbol = "_ZN10AnimObject6UnloadEv"
        with (patch("tools.bytematch.shutil.which", return_value="arm-eabi-c++filt"),
              patch("tools.bytematch.subprocess.run") as run):
            run.return_value.stdout = "AnimObject::Unload()\n"
            self.assertEqual(demangled_names([symbol, symbol]), {symbol: "AnimObject::Unload()"})
            self.assertEqual(run.call_args.kwargs["input"], symbol + "\n")
            run.return_value.stdout = ""
            with self.assertRaisesRegex(ValueError, "unexpected number"):
                demangled_names([symbol])
        with patch("tools.bytematch.shutil.which", return_value=None):
            self.assertEqual(demangled_names([symbol]), {symbol: symbol})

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
            self.assertEqual(progress["linked_code_bytes"], 18432)
            self.assertEqual(progress["linked_data_bytes"], 256)
            self.assertEqual(report["measures"]["matched_functions"], 184)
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
            input_members = [u for u in report["units"] if u["metadata"]["progress_categories"] == ["input"]]
            self.assertEqual(input_category["measures"]["matched_code"],
                             sum(u["measures"]["matched_code"] for u in input_members))
            self.assertEqual(input_category["measures"]["matched_functions"],
                             sum(u["measures"]["matched_functions"] for u in input_members))
            # Source fragments must not hide functions in other subsystem units.
            animation = next(u for u in report["units"] if u["name"] == "characters/AnimObject.cpp")
            fragments = [u for u in evidence["inventory"]["game"]["units"]
                         if u["source_file"] == "AnimObject.cpp"]
            expected = {(f["address"], f["size"]) for u in fragments for f in u["functions"]}
            self.assertEqual({(f["metadata"]["virtual_address"], f["size"])
                              for f in animation["functions"]}, expected)
            self.assertEqual(len(animation["functions"]), sum(u["total_functions"] for u in fragments))
            self.assertEqual(sum(u["metadata"].get("source_path", "").endswith("/AnimObject.cpp")
                                 for u in report["units"]), 1)
            for unit in report["units"]:
                self.assertTrue(all(f["metadata"]["demangled_name"] for f in unit["functions"]))

    def test_unknown_source_fragments_and_unresolved_sources(self):
        def group(area, source, address):
            return {"area": area, "source_file": source, "total_code": 4,
                    "total_data": 0, "total_functions": 1,
                    "functions": [{"name": str(address), "address": address, "size": 4}],
                    "verification_spans": {"code": [[address, address + 4]], "data": []}}
        result = source_units([group("audio", "Unknown.cpp", 4),
                               group("core", "Unknown.cpp", 8),
                               group("audio", "", 12), group("core", "", 16)])
        self.assertEqual([u["name"] for u in result],
                         ["audio/<unresolved-source>", "core/<unresolved-source>", "shared/Unknown.cpp"])
        shared = result[-1]
        self.assertEqual(shared["total_code"], 8)
        self.assertEqual(shared["total_functions"], 2)
        self.assertEqual(shared["verification_spans"]["code"], [[4, 8], [8, 12]])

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
