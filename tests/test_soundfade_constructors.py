import json
import unittest

from tools.build import verification_mode
from tools.project import CONFIG, ROOT


UNIT = "soundfade-constructors"
SYMBOLS = {
    "_ZN9SoundFadeC2Ev": {"address": "0x36a2a1", "kind": "code"},
    "_ZN9SoundFadeC1Ev": {"address": "0x36a2a9", "kind": "code"},
}
BODY_SHA256 = "2d393fad34190c20d247d32ac3f877e2705631b55b29b9ad45c843e1bf703c1e"


class SoundFadeConstructorTests(unittest.TestCase):
    def test_ordinary_unit_and_object_comparison(self):
        units = CONFIG["units"]
        spec = units[UNIT]
        self.assertEqual(verification_mode(spec), "default")
        self.assertEqual(spec, {
            "source": "src/game/audio/SoundFadeConstructors.cpp",
            "flags": units["aspritedata-constructors"]["flags"],
            "symbols": SYMBOLS,
        })
        self.assertEqual(spec["flags"], units["soundfade-getters"]["flags"])
        self.assertEqual(list(spec["symbols"]), list(SYMBOLS))
        for name in SYMBOLS:
            self.assertEqual([k for k, v in units.items() if name in v["symbols"]], [UNIT])
        project = json.loads((ROOT / "objdiff.json").read_text(encoding="utf-8"))
        rows = [row for row in project["units"] if row["name"] == UNIT]
        self.assertEqual(rows, [{
            "name": UNIT,
            "target_path": "build/android-arm/target/soundfade-constructors.o",
            "base_path": "build/android-arm/base/soundfade-constructors.o",
        }])

    def test_record_preserves_distinct_miami_extents(self):
        evidence = json.loads((ROOT / "config/android-arm-evidence.json").read_text(encoding="utf-8"))
        records = evidence["symbols"][UNIT]
        self.assertEqual(set(records), set(SYMBOLS))
        groups = evidence["inventory"]["game"]["units"]
        group, = [item for item in groups if item["name"] == "audio/CarSounds.cpp"]
        spans = group["verification_spans"]["code"]
        for name, entry in SYMBOLS.items():
            with self.subTest(symbol=name):
                start = int(entry["address"], 16) - 1
                self.assertEqual(start % 4, 0)
                self.assertEqual(records[name], {
                    "origin": "game", "section": ".text", "size": 8, "sha256": BODY_SHA256,
                })
                self.assertIn({"name": name, "address": start, "size": 8}, group["functions"])
                overlaps = [[a, b] for a, b in spans if a < start + 8 and start < b]
                self.assertEqual(overlaps, [[start, start + 8]])
