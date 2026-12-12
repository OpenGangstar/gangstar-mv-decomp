"""Verify the isolated skybox accessors and preserve the existing weak getter."""
import json
from pathlib import Path
import unittest


ROOT = Path(__file__).resolve().parents[1]
UNIT = "custom-skybox-accessors"
OLD = "custom-skybox-type"
TYPE = "_ZNK21CustomSkyBoxSceneNode7getTypeEv"
EXPECTED = {
    "_ZNK21CustomSkyBoxSceneNode14getBoundingBoxEv": (
        "0x2dcf0d", 8, "a73dbd1e933cb678d6a2451514b318cc1b41ae50cb4b8453faf6bb96811d411a"
    ),
    "_ZNK21CustomSkyBoxSceneNode16getMaterialCountEv": (
        "0x2dcf29", 4, "05d3139ac6e259b40e1e6f8f351cdfa813fc1ee75d253c299ce67f07e78d4454"
    ),
}


class CustomSkyBoxAccessorsTests(unittest.TestCase):
    def test_complete_separate_game_extents(self):
        units = json.loads((ROOT / "config/android-arm.json").read_text(encoding="utf-8"))["units"]
        records = json.loads((ROOT / "config/android-arm-evidence.json").read_text(encoding="utf-8"))["symbols"]
        spec = units[UNIT]
        self.assertEqual(set(spec), {"source", "flags", "symbols"})
        self.assertEqual(spec["source"], "src/game/rendering/CustomSkyBoxSceneNodeAccessors.cpp")
        self.assertEqual(spec["flags"], units[OLD]["flags"])
        self.assertEqual(set(spec["symbols"]), set(EXPECTED))
        self.assertEqual(set(records[UNIT]), set(EXPECTED))
        for name, (address, size, digest) in EXPECTED.items():
            with self.subTest(symbol=name):
                self.assertEqual(spec["symbols"][name], {"address": address, "kind": "code"})
                self.assertEqual(records[UNIT][name], {
                    "origin": "game", "section": ".text", "size": size, "sha256": digest,
                })
        self.assertEqual(units[OLD]["symbols"], {TYPE: {"address": "0x2dcf05", "kind": "code"}})
        self.assertEqual(records[OLD][TYPE]["size"], 8)
        self.assertEqual(records[OLD][TYPE]["sha256"],
                         "5d95e6893344d23e7bc63fe3b0d73a82c143c8630c6bbe34777bb0a305343924")
