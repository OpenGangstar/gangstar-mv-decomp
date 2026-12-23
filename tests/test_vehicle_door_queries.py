import json
import unittest

from tools.evidence import load_evidence
from tools.project import CONFIG, ROOT


class VehicleDoorQueriesTests(unittest.TestCase):
    """The door queries now live in the Vehicle.cpp TU unit."""

    unit = "tu-vehicle"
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

    def test_vehicle_tu_owns_door_queries(self):
        units = CONFIG["units"]
        self.assertNotIn("vehicle-door-queries", units)
        spec = units[self.unit]
        self.assertEqual(spec["source"], "src/game/vehicles/Vehicle.cpp")
        for name, (address, _, _) in self.expected.items():
            self.assertEqual(spec["symbols"][name], {"address": address, "kind": "code"})

    def test_complete_retail_extents(self):
        evidence = load_evidence(ROOT / "config/android-arm-evidence.json")
        symbols = evidence["symbols"][self.unit]
        self.assertNotIn("vehicle-door-queries", evidence["symbols"])
        for name, (_, size, digest) in self.expected.items():
            row = symbols[name]
            self.assertEqual(
                (row["origin"], row["section"], row["size"], row["sha256"]),
                ("game", ".text", size, digest),
            )

    def test_stock_comparison_paths(self):
        project = json.loads((ROOT / "objdiff.json").read_bytes())
        names = {item["name"] for item in project["units"]}
        self.assertNotIn("vehicle-door-queries", names)
        row, = (item for item in project["units"] if item["name"] == self.unit)
        self.assertEqual(row["target_path"], "build/android-arm/target/tu-vehicle.o")
        self.assertEqual(row["base_path"], "build/android-arm/base/tu-vehicle.objdiff.elf")
