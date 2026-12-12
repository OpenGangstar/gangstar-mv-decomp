"""Check the stream-to-buffer overload and its single direct Thumb dependency."""

import copy
import json
import unittest

from tools import build, thumb_calls
from tools.project import CONFIG, ROOT


UNIT = "buffer-stream-write-stream"
WRITE = "_ZN12BufferStream5WriteER6Streami"
RESERVE = "_ZN12BufferStream13ReserveBufferEi"


class BufferStreamWriteStreamTests(unittest.TestCase):
    def test_isolated_stream_overload_and_linked_view(self):
        spec = CONFIG["units"][UNIT]
        self.assertEqual(build.verification_mode(spec), "default")
        self.assertEqual(spec["source"], "src/game/persistence/BufferStreamWriteStream.cpp")
        self.assertEqual(spec["symbols"], {WRITE: {"kind": "code", "address": "0x3691e1"}})
        self.assertEqual(spec["flags"], CONFIG["units"]["buffer-stream-seek"]["flags"])
        views = json.loads((ROOT / "objdiff.json").read_bytes())["units"]
        view, = (row for row in views if row["name"] == UNIT)
        self.assertEqual(view["target_path"], f"build/android-arm/target/{UNIT}.o")
        self.assertEqual(view["base_path"], f"build/android-arm/base/{UNIT}.elf")

    def test_reserve_binding_is_required_and_must_stay_thumb(self):
        spec = CONFIG["units"][UNIT]
        expected = {RESERVE: {
            "address": "0x369169",
            "size": 120,
            "sha256": "0606211adee2f17c67ea8192cd40fa5920989970a867a40e19f952de7ff2078d",
        }}
        self.assertEqual(thumb_calls.binding_specs(spec), expected)
        with self.assertRaises(ValueError):
            build.validate_unit_record(spec, {})
        arm = copy.deepcopy(spec)
        arm["external_functions"][RESERVE]["address"] = "0x369168"
        with self.assertRaises(ValueError):
            thumb_calls.binding_specs(arm)
