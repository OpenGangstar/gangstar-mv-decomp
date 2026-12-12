import json
import unittest

from tools.project import CONFIG, ROOT


class VehicleDoorQueriesTests(unittest.TestCase):
    unit = "vehicle-door-queries"
    expected = {
        "_ZNK7Vehicle12isDoorOpenedEb": (
            "0x346359", 28,
            "bf20108b93c41e2e4e1dcdde9771e299219eb1c395e814b9db40591b9e022b59",
        ),
        "_ZNK7Vehicle13isDoorOpeningEb": (
            "0x346375", 24,
            "c5e8b829814e0623c268a7d284326e7456b2f8aca3ce7ef8a1c3de6eb651b4f5",
        ),
    }

    def test_default_vehicle_accessor_profile(self):
        units = CONFIG["units"]
        spec = units[self.unit]
        self.assertEqual(spec["source"], "src/game/vehicles/VehicleDoorQueries.cpp")
        self.assertEqual(spec["flags"], units["vehicle-left-eject-animation"]["flags"])
        self.assertEqual(spec.get("verification_mode", "default"), "default")
        self.assertFalse(spec.get("external_functions"))
        self.assertFalse(spec.get("external_globals"))
        self.assertEqual(spec["symbols"], {
            name: {"address": address, "kind": "code"}
            for name, (address, _, _) in self.expected.items()
        })

    def test_complete_retail_extents(self):
        evidence = json.loads((ROOT / "config/android-arm-evidence.json").read_bytes())
        self.assertEqual(evidence["symbols"][self.unit], {
            name: {"origin": "game", "section": ".text", "size": size, "sha256": digest}
            for name, (_, size, digest) in self.expected.items()
        })

    def test_stock_comparison_paths(self):
        project = json.loads((ROOT / "objdiff.json").read_bytes())
        row, = (item for item in project["units"] if item["name"] == self.unit)
        self.assertEqual(row["target_path"], "build/android-arm/target/vehicle-door-queries.o")
        self.assertEqual(row["base_path"], "build/android-arm/base/vehicle-door-queries.o")
