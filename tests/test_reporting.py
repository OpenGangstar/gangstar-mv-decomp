from collections import Counter, defaultdict
import contextlib
import csv
import io
import json
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from tools import __main__ as cli
from tools.bytematch import attach_data, demangled_names, export, member_sources, source_units, unit_reports
from tools.data_check import check_tables
from tools.evidence import load_evidence
from tools.project import CONFIG, ROOT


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
        evidence = load_evidence(ROOT / "config/android-arm-evidence.json")
        with tempfile.TemporaryDirectory() as directory:
            out = Path(directory)
            with (contextlib.redirect_stdout(io.StringIO()),
                  patch("tools.bytematch.shutil.which", return_value=None)):
                export(evidence["inventory"], evidence["symbols"], out)
            progress = json.loads((out / "progress.json").read_text())
            report = json.loads((out / "report.json").read_text())
            self.assertEqual(progress["scope"], "gameloft_game_only")
            self.assertEqual(progress["verified_probe_functions"], 1)
            self.assertNotIn("decompiled_functions", progress)
            self.assertEqual(progress["linked_code_bytes"], 915850)
            data = [row for row in check_tables() if row["status"] != "excluded"]
            stored = [row for row in data if row["section"] != ".bss"]
            data_bytes = lambda rows: sum(int(row["size"]) for row in rows)
            self.assertEqual(report["measures"]["total_data"], data_bytes(stored))
            self.assertEqual(report["measures"]["matched_data"], data_bytes(r for r in stored if r["status"] == "matched"))
            self.assertEqual(progress["linked_data_bytes"], data_bytes(r for r in stored if r["link"] == "linked"))
            self.assertEqual(report["measures"]["matched_functions"], 8016)
            # Every function is matched, so all code is fully linked; units also need all of their data.
            self.assertEqual(report["measures"]["complete_code"], 915850)
            unlinked = {row["source_file"] for row in data if row["link"] != "linked"}
            for unit in report["units"]:
                measures = unit["measures"]
                self.assertEqual(unit["metadata"]["complete"], bool(measures["complete_units"]))
                self.assertIn(measures["complete_data"], (0, measures["total_data"]))
                self.assertLessEqual(measures["complete_data"], measures["matched_data"])
                if Path(unit["name"]).name in unlinked:
                    self.assertFalse(unit["metadata"]["complete"], unit["name"])
                self.assertEqual(sum(s["size"] for s in unit["sections"] if s["name"] != ".bss"),
                                 measures["total_data"])
            bss, = [c for c in report["categories"] if c["id"] == "bss"]
            self.assertEqual(bss["measures"]["total_data"], data_bytes(r for r in data if r["section"] == ".bss"))
            self.assertEqual(bss["measures"]["total_code"], 0)
            areas = [c for c in report["categories"] if c["id"] != "bss"]
            self.assertGreater(len(report["units"]), 1)
            self.assertEqual(report["measures"]["total_units"], len(report["units"]))
            for key in ("total_code", "matched_code", "total_data", "matched_data",
                        "total_functions", "matched_functions", "complete_code", "complete_data", "complete_units"):
                self.assertEqual(sum(unit["measures"][key] for unit in report["units"]),
                                 report["measures"][key])
            self.assertEqual(sum(len(unit["functions"]) for unit in report["units"]), 8016)
            boat = next(unit for unit in report["units"] if unit["name"] == "vehicles/Boat.cpp")
            self.assertFalse(any("(retail)" in unit["name"] for unit in report["units"]))
            selected = {int(symbol["address"], 16) & ~1 for spec in CONFIG["units"].values()
                        for symbol in spec["symbols"].values() if symbol["kind"] == "code"}
            with (ROOT / "config/tu.tsv").open(encoding="utf-8", newline="") as handle:
                boat_open = {int(row["address"], 16) for row in csv.DictReader(handle, delimiter="\t")
                             if row["tu"] == "Boat.cpp"} - selected
            open_functions = [f for f in boat["functions"] if f["fuzzy_match_percent"] == 0]
            self.assertEqual({int(f["metadata"]["virtual_address"]) & ~1 for f in open_functions}, boat_open)
            self.assertFalse(any(f["name"].startswith("_ZN7Vehicle") for f in open_functions))
            pending_owners = {f["name"]: unit["name"] for unit in report["units"]
                              for f in unit["functions"] if f["fuzzy_match_percent"] == 0}
            # Every open function is reported under its retail translation unit (config/tu.tsv). Rows whose
            # name and position disagree (inlined copies and clones) are reported by name instead.
            with (ROOT / "config/tu.tsv").open(encoding="utf-8", newline="") as handle:
                retail_tu = {int(row["address"], 16): row["tu"] for row in csv.DictReader(handle, delimiter="\t")
                             if row["tu"] and not row["status"].startswith("conflict_")}
            misplaced = [(f["name"], unit["name"]) for unit in report["units"] for f in unit["functions"]
                         if f["fuzzy_match_percent"] == 0
                         and int(f["metadata"]["virtual_address"]) & ~1 in retail_tu
                         and Path(unit["name"]).name
                         != retail_tu[int(f["metadata"]["virtual_address"]) & ~1]]
            self.assertEqual(misplaced, [])
            self.assertNotIn("rendering/<unresolved-source>", pending_owners.values())
            for unit in report["units"]:
                self.assertEqual(len(unit["functions"]), unit["measures"]["total_functions"])
                self.assertEqual(sum(f["fuzzy_match_percent"] == 100 for f in unit["functions"]),
                                 unit["measures"]["matched_functions"])
                self.assertEqual(sum(f["size"] for f in unit["functions"]
                                     if f["fuzzy_match_percent"] == 100),
                                 unit["measures"]["matched_code"])
            self.assertFalse(any(unit["name"] == "libpng-probe" for unit in report["units"]))
            for key in ("total_units", "total_code", "matched_code", "total_functions",
                        "matched_functions", "total_data", "matched_data"):
                self.assertEqual(sum(category["measures"][key] for category in areas),
                                 report["measures"][key])
            input_category = next(c for c in report["categories"] if c["id"] == "input")
            input_members = [u for u in report["units"] if u["metadata"]["progress_categories"] == ["input"]]
            self.assertEqual(input_category["measures"]["matched_code"],
                             sum(u["measures"]["matched_code"] for u in input_members))
            self.assertEqual(input_category["measures"]["matched_functions"],
                             sum(u["measures"]["matched_functions"] for u in input_members))
            units = {unit["name"]: unit for unit in report["units"]}
            self.assertEqual(len(units), len(report["units"]))
            world = units["world/World.cpp"]
            self.assertEqual(world["metadata"]["source_path"], "src/game/world/World.cpp")
            sizes = {f["address"] & ~1: f["size"] for group in evidence["inventory"]["game"]["units"]
                     for f in group["functions"]}
            world_code = sum(sizes[int(symbol["address"], 16) & ~1] for spec in CONFIG["units"].values()
                             if spec["source"] == "src/game/world/World.cpp"
                             for symbol in spec["symbols"].values() if symbol["kind"] == "code")
            self.assertEqual(world["measures"]["matched_code"], world_code)
            # A unit without a reconstructed source never claims a match.
            for name, unit in units.items():
                if "source_path" not in unit["metadata"]:
                    self.assertEqual(unit["measures"]["matched_code"], 0, name)
                    self.assertTrue(all(f["fuzzy_match_percent"] == 0 for f in unit["functions"]), name)
            inventory = evidence["inventory"]["game"]["units"]
            self.assertEqual(
                Counter((f["metadata"]["virtual_address"], f["size"])
                        for unit in units.values() for f in unit["functions"]),
                Counter((f["address"], f["size"]) for group in inventory for f in group["functions"]),
            )

            owners = {(kind, start, end - start): group["area"]
                      for group in inventory for kind, spans in group["verification_spans"].items()
                      for start, end in spans}
            expected_code = {}
            for key, spec in CONFIG["units"].items():
                for name, symbol in spec["symbols"].items():
                    record = evidence["symbols"][key][name]
                    if record["origin"] != "game":
                        continue
                    kind = symbol["kind"]
                    size = record["size"]
                    start = int(symbol["address"], 0) & (~1 if kind == "code" else -1)
                    path = spec["source"]
                    area = owners[kind, start, size]
                    if kind == "code":
                        expected_code[name, start, size] = (path, area)
            actual_code = {}
            path_areas = defaultdict(set)
            for unit in units.values():
                if unit["metadata"].get("source_path"):
                    path_areas[unit["metadata"]["source_path"]].update(unit["metadata"]["progress_categories"])
            for unit in units.values():
                path = unit["metadata"].get("source_path")
                area, = unit["metadata"]["progress_categories"]
                if path:
                    self.assertTrue((ROOT / path).is_file())
                    expected_name = path.removeprefix("src/game/")
                    if path == "src/game/world/WarmUpFamily.cpp":
                        expected_name = {"meta": "meta/WarmUpFamily.cpp",
                                         "ai": "ai/WarmUpFamily.cpp",
                                         "vehicles": "vehicles/WarmUpFamily.cpp"}[area]
                    elif len(path_areas[path]) > 1 and expected_name.split("/")[0] != area:
                        # A multi-area translation unit reports each share under its area.
                        expected_name = f"{area}/{Path(path).name}"
                    self.assertEqual(unit["name"], expected_name)
                for f in unit["functions"]:
                    self.assertTrue(f["metadata"]["demangled_name"])
                    if f["fuzzy_match_percent"] == 100:
                        actual_code[f["name"], f["metadata"]["virtual_address"], f["size"]] = (path, area)
            self.assertEqual(actual_code, expected_code)
            self.assertEqual(units["audio/AnimObject.cpp"]["metadata"]["progress_categories"], ["audio"])
            self.assertEqual(units["hud/HitWarning.cpp"]["metadata"]["progress_categories"], ["hud"])

            # The data of a file is in the same unit as its matched functions.
            level_object = units["world/LevelObject.cpp"]
            self.assertEqual(level_object["measures"]["total_data"],
                             data_bytes(r for r in stored if r["source_file"] == "LevelObject.cpp"))
            self.assertEqual(level_object["metadata"]["source_path"], "src/game/world/LevelObject.cpp")
            self.assertEqual({f["fuzzy_match_percent"] for f in level_object["functions"]}, {100.0})
            batch_grid = units["rendering/CCustomBatchGridSceneNode.cpp"]
            self.assertEqual({f["fuzzy_match_percent"] for f in batch_grid["functions"]}, {100.0})

            # GameObjectManager.cpp spans three areas; each share holds exactly its own verified functions.
            manager_path = "src/game/world/GameObjectManager.cpp"
            shares = Counter(area for path, area in expected_code.values() if path == manager_path)
            self.assertEqual(set(shares), {"world", "core", "characters"})
            for area, count in shares.items():
                share = units[f"{area}/GameObjectManager.cpp"]
                self.assertEqual(share["measures"]["matched_functions"], count)
                self.assertEqual(share["metadata"]["source_path"], manager_path)
            # Structs::SVector3::Read is verified in GameObjectManager.cpp's TU unit, core share.
            reader, = [f for f in units["core/GameObjectManager.cpp"]["functions"]
                       if f["name"] == "_ZN7Structs8SVector34ReadER10DataStream"]
            self.assertEqual(reader["fuzzy_match_percent"], 100.0)

    def test_pending_source_fragments_keep_their_inventory_categories(self):
        def group(area, source, address):
            return {"area": area, "source_file": source, "total_code": 4,
                    "total_data": 0, "total_functions": 1,
                    "functions": [{"name": str(address), "address": address, "size": 4}],
                    "verification_spans": {"code": [[address, address + 4]], "data": []}}

        result = source_units([group("audio", "Unknown.cpp", 4),
                               group("core", "Unknown.cpp", 8),
                               group("audio", "", 12), group("core", "", 16)], {})
        self.assertEqual([u["name"] for u in result],
                         ["audio/<unresolved-source>", "audio/Unknown.cpp",
                          "core/<unresolved-source>", "core/Unknown.cpp"])
        self.assertTrue(all(u["total_code"] == 4 and "source_path" not in u for u in result))

    def test_open_functions_join_the_unit_of_their_reconstructed_source(self):
        functions = [{"name": "matched", "address": 4, "size": 8}, {"name": "open", "address": 12, "size": 24}]
        group = {"area": "core", "source_file": "File.cpp", "total_code": 32, "total_data": 16, "total_functions": 2,
                 "functions": functions, "verification_spans": {"code": [[4, 12]], "data": [[100, 104]]}}
        unit, = source_units([group], {(4, 8): ("matched", "src/game/core/File.cpp")})
        self.assertEqual(unit["name"], "core/File.cpp")
        self.assertEqual(unit["source_path"], "src/game/core/File.cpp")
        self.assertEqual([(f["name"], matched) for f, matched in unit["functions"]], [("matched", True), ("open", False)])
        self.assertEqual({key: unit[key] for key in ("total_code", "matched_code")},
                         {"total_code": 32, "matched_code": 8})

    def test_data_completes_a_file_only_when_every_row_is_linked(self):
        def row(address, source, section=".rodata", status="matched", link="linked", area="core"):
            return {"address": hex(address), "size": "4", "section": section, "status": status, "link": link,
                    "source_file": source, "area": area}

        def unit(name, path, *functions):
            return {"name": name, "area": name.split("/")[0], "source_path": path, "total_code": 4 * len(functions),
                    "matched_code": 4 * sum(m for _, m in functions),
                    "functions": [({"address": a, "size": 4, "name": str(a)}, m) for a, m in functions]}

        def complete(rows, matched=True):
            units = [unit("core/A.cpp", "src/game/core/A.cpp", (4, matched)),
                     unit("ui/A.cpp", "src/game/core/A.cpp", (8, True)), unit("core/B.cpp", "src/game/core/B.cpp", (12, True))]
            return {u["name"]: u for u in unit_reports(attach_data(
                units, rows, {"A.cpp": "src/game/core/A.cpp", "B.cpp": "src/game/core/B.cpp"},
                {4: "A.cpp", 8: "A.cpp", 12: "B.cpp"}))}

        good = [row(100, "A.cpp"), row(200, "A.cpp", ".bss"), row(104, "B.cpp"),
                row(300, "C.cpp", status="excluded", link="excluded")]
        done = complete(good)
        self.assertEqual(set(done), {"core/A.cpp", "ui/A.cpp", "core/B.cpp"})
        self.assertTrue(all(u["metadata"]["complete"] for u in done.values()))
        self.assertEqual((done["core/A.cpp"]["measures"]["total_data"], done["ui/A.cpp"]["measures"]["total_data"]), (4, 0))
        self.assertEqual([s["name"] for s in done["core/A.cpp"]["sections"]], [".rodata", ".bss"])
        # Open .bss keeps both reported parts of A.cpp open; its code stays complete.
        open_bss = complete([good[0], row(200, "A.cpp", ".bss", "matched", "unlinked"), good[2]])
        self.assertEqual({n for n, u in open_bss.items() if u["metadata"]["complete"]}, {"core/B.cpp"})
        self.assertEqual(open_bss["core/A.cpp"]["measures"]["complete_code"], 4)
        self.assertEqual(open_bss["core/A.cpp"]["measures"]["complete_data"], 0)
        open_code = complete(good, matched=False)
        self.assertEqual([open_code[n]["measures"]["complete_code"] for n in ("core/A.cpp", "ui/A.cpp")], [0, 0])
        # A file with data only gets a unit of its own.
        alone = complete([*good, row(400, "D.cpp", status="pending", link="unlinked")])["core/D.cpp"]
        self.assertEqual((alone["measures"]["total_data"], alone["metadata"]["complete"]), (4, False))

    def test_verified_symbols_require_exact_inventory_extents(self):
        summary = [{"area": "core", "source_file": "Original.cpp", "total_code": 8,
                    "total_data": 0, "total_functions": 1,
                    "functions": [{"name": "Original", "address": 4, "size": 8}],
                    "verification_spans": {"code": [[4, 12]], "data": []}}]
        with self.assertRaisesRegex(ValueError, "lack exact inventory extents"):
            source_units(summary, {(4, 4): ("Partial", "src/game/core/Reconstructed.cpp")})

    def test_pending_class_placement_preserves_helpers_data_and_verified_sources(self):
        functions = [
            ("_ZN7Vehicle4tickEv", 4),
            ("_ZThn8_N7Vehicle4tickEv", 8),
            ("_ZN7Vehicle4tickEv.clone.0", 12),
            ("_ZZN7Vehicle4tickEvEN5Local4callEv", 16),
            ("_ZL7Vehiclev", 20),
            ("_ZN12MissingClass4tickEv", 24),
            ("_ZN7Vehicle5matchEv", 28),
        ]
        group = {"area": "vehicles", "source_file": "Boat.cpp", "total_code": 28,
                 "total_data": 12, "total_functions": len(functions),
                 "functions": [{"name": name, "address": start, "size": 4}
                               for name, start in functions],
                 "verification_spans": {"code": [[28, 32]], "data": []}}
        with patch("tools.bytematch.member_sources", return_value={"Vehicle": "Vehicle.cpp"}):
            result = source_units([group], {
                (28, 4): ("_ZN7Vehicle5matchEv", "src/game/vehicles/VehicleTick.cpp"),
            })
        units = {unit["name"]: unit for unit in result}
        self.assertEqual([f["address"] for f, _ in units["vehicles/Vehicle.cpp"]["functions"]], [4, 8, 12])
        self.assertEqual([f["address"] for f, _ in units["vehicles/Boat.cpp"]["functions"]], [16, 20, 24])
        self.assertEqual(units["vehicles/VehicleTick.cpp"]["matched_code"], 4)
        self.assertEqual(sum(unit["total_code"] for unit in result), 28)
        self.assertEqual(group["source_file"], "Boat.cpp")

    def test_missing_thunk_source_uses_exact_target_not_class_or_function_order(self):
        def group(source, names, start):
            return {"area": "rendering", "source_file": source,
                    "total_code": 4 * len(names), "total_data": 0,
                    "total_functions": len(names),
                    "functions": [{"name": n, "address": start + 4 * i, "size": 4}
                                  for i, n in enumerate(names)],
                    "verification_spans": {"code": [], "data": []}}
        groups = [group("", ["_ZTv0_n12_N6BlenderD0Ev", "_ZThn8_N6BlenderD1Ev",
                             "_ZTv0_n12_N6Blender4tickEv", "_ZN6Blender3runEv"], 4),
                  group("Animator.cpp", ["_ZN6BlenderD0Ev", "_ZN6BlenderD1Ev",
                                         "_ZN6Blender4tickEv"], 20),
                  group("Tree.cpp", ["_ZN6BlenderC1Ev", "_ZN6Blender4tickEv"], 32),
                  group("Existing.cpp", ["_ZThn16_N6BlenderD0Ev"], 40)]
        with patch("tools.bytematch.member_sources", return_value={}):
            units = {u["name"]: u for u in source_units(groups, {})}
        owners = {f["name"]: name for name, unit in units.items() for f, _ in unit["functions"]}
        self.assertEqual(owners["_ZTv0_n12_N6BlenderD0Ev"], "rendering/Animator.cpp")
        self.assertEqual(owners["_ZThn8_N6BlenderD1Ev"], "rendering/Animator.cpp")
        self.assertEqual(owners["_ZTv0_n12_N6Blender4tickEv"], "rendering/<unresolved-source>")
        self.assertEqual(owners["_ZN6Blender3runEv"], "rendering/<unresolved-source>")
        self.assertEqual(owners["_ZThn16_N6BlenderD0Ev"], "rendering/Existing.cpp")
        self.assertEqual(sum(u["total_code"] for u in units.values()), 40)

    def test_class_candidates_require_unique_recognized_cpp_manifest_names(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "config").mkdir()
            (root / "config/files.tsv").write_text(
                "file_symbol_index\tname\n1\ta/Vehicle.cpp\n2\tb/Vehicle.cpp\n"
                "3\tSoundManager.cpp\n4\tSoundManager.cpp\n5\tUnknownClass.cpp\n"
                "6\tBoat.c\n", encoding="utf-8")
            with patch("tools.bytematch.ROOT", root):
                self.assertEqual(member_sources(), {"SoundManager": "SoundManager.cpp"})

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
