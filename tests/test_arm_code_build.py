"""Prove build.verify cannot replace the ARM transfer proof with a body hash.

Only compiler/linker I/O and compiler discovery are substituted. The actual
binding schema, original relocation validation, record checks, byte comparison
and new post-link ARM checker run normally. Malformed linked bytes deliberately
have matching recorded caller hashes, so an omitted hook makes these tests fail.
"""

import contextlib
import copy
import io
from pathlib import Path
import struct
import subprocess
import tempfile
import unittest
from unittest.mock import patch

from tools import build, thumb_calls
from tools.elf import Section
from tools.project import digest, select, symbol_bytes
from test_arm_code import object_fixture, linked_fixture, encode_blx


class ArmCodeBuildTests(unittest.TestCase):
    def setUp(self):
        self.assertTrue(hasattr(thumb_calls, "validate_linked_arm_calls"),
                        "defined ARM module must be integrated before this build regression")
        self.original, self.selected, self.entries = object_fixture()
        self.linked = linked_fixture(self.original, 2)
        self.events = []

    def run_build(self):
        # Matching this full hash intentionally cannot prove the branch state,
        # helper identity, no-preemption or output ABI assertions by itself.
        raw = symbol_bytes(self.linked, select(self.linked, "caller", kind="code"))
        spec = {"source": "src/caller.cpp", "flags": ["-O2", "-march=armv5te", "-mthumb"],
                "symbols": {"caller": {"address": "0x347be9", "kind": "code"}},
                "external_functions": self.entries}
        records = {"arm-caller": {"caller": {"size": len(raw), "sha256": digest(raw),
            "verification": "linked_code", "external_functions": copy.deepcopy(self.entries)}}}
        output = io.StringIO()

        def tool(name, *args, **kwargs):
            self.events.append("compiler_io")
            self.assertEqual(name, "gcc")
            return subprocess.CompletedProcess([name, *args], 0, "", "")

        def checked(path, expected):
            self.events.append("parsed_compiler_object")
            self.assertEqual(expected, 1)
            return self.original

        def link(*args, **kwargs):
            self.events.append("normal_link_io")
            self.assertEqual(kwargs.get("bindings"), self.entries)
            return self.linked

        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            with (patch.object(build, "ROOT", root),
                  patch.object(build, "CONFIG", {"units": {"arm-caller": spec}}),
                  patch.object(build, "check_compiler"),
                  patch.object(build, "tool", side_effect=tool),
                  patch.object(build, "checked_elf", side_effect=checked),
                  patch.object(build, "link_object", side_effect=link),
                  contextlib.redirect_stdout(output)):
                try:
                    result = build.verify(records, out=root / "build")
                except Exception:
                    self.assertNotIn("OK caller:", output.getvalue(),
                                     "a failed ARM proof must not report selected-function success")
                    raise
        return result, output.getvalue()

    def test_valid_arm_link_passes_actual_core_checks_and_reports_success(self):
        before = copy.deepcopy(self.original)
        result, output = self.run_build()
        self.assertIsNone(result)
        self.assertIn("normal_link_io", self.events)
        self.assertIn("OK caller: 8 bytes", output)
        self.assertEqual(self.original, before)

    def test_bad_blx_state_or_target_rejects_despite_matching_complete_caller_hash(self):
        for kind in ("thumb_bl", "shifted_arm_target"):
            with self.subTest(kind=kind):
                self.original, self.selected, self.entries = object_fixture()
                self.linked = linked_fixture(self.original, 2)
                code = bytearray(self.linked.data)
                if kind == "thumb_bl":
                    struct.pack_into("<H", code, 4, struct.unpack_from("<H", code, 4)[0] | 0x1000)
                    message = "canonical direct Thumb BLX"
                else:
                    code[2:6] = encode_blx(0x347bea, thumb_calls.ARM_CODE_ADDRESS + 4)
                    message = "BLX target differs"
                self.linked.data = bytes(code)
                self.events.clear()
                with self.assertRaisesRegex(ValueError, message):
                    self.run_build()
                self.assertIn("normal_link_io", self.events)

    def test_arm_metadata_header_or_allocated_preemption_rejects_before_success(self):
        for kind in ("nonabsolute_binding", "wrong_header", "allocated_helper"):
            with self.subTest(kind=kind):
                self.original, self.selected, self.entries = object_fixture()
                self.linked = linked_fixture(self.original, 2)
                if kind == "nonabsolute_binding":
                    self.linked.symbols[1].st_shndx = 1
                    message = "zero-byte absolute FUNC metadata"
                elif kind == "wrong_header":
                    self.linked.e_flags = 0x04000002
                    message = "requires ARM EABI5 output"
                else:
                    self.linked.sections.append(Section(2, ".fake-helper", 8, 3,
                        thumb_calls.ARM_CODE_ADDRESS, 0, 84, 0, 0, 4, 0))
                    message = "must not allocate dependency storage"
                self.events.clear()
                with self.assertRaisesRegex(ValueError, message):
                    self.run_build()
                self.assertIn("normal_link_io", self.events)

    def test_noncanonical_original_bl_stops_before_link(self):
        data = bytearray(self.original.data)
        struct.pack_into("<H", data, 4, 0xfffd)
        self.original.data = bytes(data)
        with self.assertRaisesRegex(ValueError, "canonical -4 addend"):
            self.run_build()
        self.assertNotIn("normal_link_io", self.events)

    def test_old_thumb_and_plt_bindings_preserve_existing_build_path(self):
        for kind in ("thumb", "plt"):
            with self.subTest(kind=kind):
                self.original, self.selected, _ = object_fixture()
                self.linked = linked_fixture(self.original, 2)
                self.original.symbols[2].name = "dependency"
                self.linked.symbols[1].name = "dependency"
                if kind == "thumb":
                    self.entries = {"dependency": {"address": "0x4101", "size": 4, "sha256": "a" * 64}}
                    self.linked.symbols[1].st_value = 0x4101
                    delta = 0x4100 - (0x347bea + 4)
                    instruction = struct.pack("<HH", 0xf000 | ((delta >> 12) & 0x7ff),
                                              0xf800 | ((delta >> 1) & 0x7ff))
                else:
                    self.entries = {"dependency": {"address": "0x27efdc", "size": 12,
                        "sha256": "b" * 64, "plt_got": "0x673c00"}}
                    self.linked.symbols[1].st_value = 0x27efdc
                    instruction = encode_blx(0x347bea, 0x27efdc)
                code = bytearray(self.linked.data); code[2:6] = instruction; self.linked.data = bytes(code)
                result, output = self.run_build()
                self.assertIsNone(result)
                self.assertIn("OK caller:", output)


if __name__ == "__main__":
    unittest.main()
