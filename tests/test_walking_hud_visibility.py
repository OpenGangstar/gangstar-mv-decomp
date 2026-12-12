import json
import unittest

from tools.build import verification_mode
from tools.project import CONFIG, ROOT


UNIT = "walking-hud-visibility"
EXPECTED = {
    "_ZN11CWalkingHud12showMinisaveEb": (
        "0x2b7ea1", 60, "85ebecd1cc6e0ac445da64340a0335e0da84c2806d686bb2bfb7f6c87d41623e"),
    "_ZN11CWalkingHud8showCashEb": (
        "0x2b7f19", 32, "1b1ed1d5b4a0bb955d05b689af338bae04adf8339c05ff22f270539005f579ee"),
    "_ZN11CWalkingHud10showSprintEb": (
        "0x2b7f39", 60, "77e8e9e4c2487d07e22005c14fd387f575cccd5407ceba342eef456c2b525fc1"),
}


class WalkingHudVisibilityTests(unittest.TestCase):
    def test_default_thumb_registration(self):
        spec = CONFIG["units"][UNIT]
        self.assertEqual(verification_mode(spec), "default")
        self.assertEqual(spec["source"], "src/game/hud/CWalkingHudVisibility.cpp")
        self.assertEqual(spec["flags"], CONFIG["units"]["walking-hud-show-spy-gauge"]["flags"])
        self.assertFalse(spec.get("external_functions"))
        self.assertFalse(spec.get("external_globals"))
        self.assertEqual(spec["symbols"], {
            name: {"kind": "code", "address": entry}
            for name, (entry, _, _) in EXPECTED.items()
        })
        project = json.loads((ROOT / "objdiff.json").read_text(encoding="utf-8"))
        row, = (item for item in project["units"] if item["name"] == UNIT)
        self.assertEqual(row["base_path"], f"build/android-arm/base/{UNIT}.o")
        self.assertEqual(row["target_path"], f"build/android-arm/target/{UNIT}.o")

    def test_complete_retail_spans_exclude_spy_gauge(self):
        path = ROOT / "config/android-arm-evidence.json"
        records = json.loads(path.read_text(encoding="utf-8"))["symbols"]
        self.assertEqual(records[UNIT], {
            name: {"origin": "game", "section": ".text", "size": size, "sha256": digest}
            for name, (_, size, digest) in EXPECTED.items()
        })
        sibling = "walking-hud-show-spy-gauge"
        gauge = "_ZN11CWalkingHud12showSpyGaugeEb"
        start = int(CONFIG["units"][sibling]["symbols"][gauge]["address"], 16) & ~1
        self.assertEqual((start, start + records[sibling][gauge]["size"]), (0x2b7edc, 0x2b7f18))
        for name in EXPECTED:
            owners = [unit for unit, entries in records.items() if name in entries]
            self.assertEqual(owners, [UNIT])
