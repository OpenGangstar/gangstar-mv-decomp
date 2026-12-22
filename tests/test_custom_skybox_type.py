"""Preserve the retail-WEAK skybox getType in its residual legacy unit."""
import json
from pathlib import Path
import unittest


ROOT = Path(__file__).resolve().parents[1]
OLD = "custom-skybox-type"
TYPE = "_ZNK21CustomSkyBoxSceneNode7getTypeEv"


class CustomSkyBoxTypeTests(unittest.TestCase):
    def test_weak_getter_stays_in_its_unit(self):
        units = json.loads((ROOT / "config/android-arm.json").read_text(encoding="utf-8"))["units"]
        records = json.loads((ROOT / "config/android-arm-evidence.json").read_text(encoding="utf-8"))["symbols"]
        self.assertEqual(units[OLD]["symbols"], {TYPE: {"address": "0x2dcf05", "kind": "code"}})
        self.assertEqual(records[OLD][TYPE]["size"], 8)
        self.assertEqual(records[OLD][TYPE]["sha256"],
                         "5d95e6893344d23e7bc63fe3b0d73a82c143c8630c6bbe34777bb0a305343924")


if __name__ == "__main__":
    unittest.main()
