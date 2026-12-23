"""Pure profile and provenance checks for the isolated BufferStream pair."""

from copy import deepcopy
import json
from pathlib import Path
import struct
import sys
from tempfile import TemporaryDirectory
from types import SimpleNamespace
import unittest
from unittest.mock import patch

from tools import buffer_stream_ctor as ctor, build
from tools.buffer_stream_ctor_link import original_map, segment_join
from tools.elf import Symbol
from tools.project import ROOT


class BufferStreamConstructorModeTests(unittest.TestCase):
    def setUp(self):
        self.config = json.loads((ROOT / "config/android-arm.json").read_bytes())["units"]
        self.spec = self.config["buffer-stream-constructors"]
        self.record = ctor.read_context(self.spec)

    def test_only_the_two_selected_functions_use_the_new_mode(self):
        self.assertEqual(build.verification_mode(self.spec), ctor.MODE)
        self.assertEqual(tuple(self.record["selected"]), ctor.NAMES)
        self.assertEqual(build.got_manifest(self.spec), self.record)
        for legacy_mode in ("default", build.GOT_MODE):
            with self.subTest(mode=legacy_mode), self.assertRaises(ValueError):
                build.got_manifest({**self.spec, "verification_mode": legacy_mode})
        # got-tools-v3.7.8: a retired profile unit (animobject-constructors, absorbed into
        # tu-anim-object) leaves the config; cross-check the ones still configured.
        others = [u for u in ("animobject-constructors", "buffer-stream-open", "tu-anim-object") if u in self.config]
        self.assertTrue(others)
        for other in others:
            with self.subTest(unit=other), self.assertRaises(ValueError):
                build.got_manifest({**self.config[other], "verification_mode": ctor.MODE})

    def test_wrong_mode_settings_target_or_credit_reject(self):
        for key, replacement in (("context_sha256", "0" * 64), ("source", "unrelated.cpp"),
                                 ("flags", list(reversed(self.spec["flags"]))),
                                 ("context", ctor.BASE_PATH), ("unexpected", True)):
            with self.subTest(key=key), self.assertRaises(ValueError):
                ctor.read_context({**self.spec, key: replacement})
        mutated = deepcopy(self.spec)
        mutated["symbols"][ctor.NAMES[0]]["address"] = "0x3694d1"
        with self.assertRaises(ValueError):
            ctor.read_context(mutated)
        mutated = deepcopy(self.spec)
        mutated["external_globals"][ctor.VTABLE]["identity"]["binding"] = True
        with self.assertRaises(ValueError):
            ctor.read_context(mutated)

    def test_record_requires_exact_selected_hash_and_context(self):
        for row in self.record["selected"].values():
            recorded = {"origin": "game", "section": ".text", "size": 104, "sha256": row["sha256"],
                        "verification": "got_linked_code", "external_functions": self.record["external_functions"],
                        "external_globals": self.record["external_globals"],
                        "context_profile": ctor.PROFILE, "context_sha256": ctor.SHA}
            ctor.validate_unit_record(self.spec, recorded)
            for key, replacement in (("size", 104.0), ("sha256", "0" * 64), ("context_profile", "miami-got-v1")):
                with self.subTest(key=key), self.assertRaises(ValueError):
                    ctor.validate_unit_record(self.spec, {**recorded, key: replacement})

    def test_record_and_license_file_cannot_be_substituted(self):
        with TemporaryDirectory() as directory:
            root = Path(directory)
            for name in (ctor.PATH, ctor.SOURCE, ctor.LICENSE):
                dest = root / name
                dest.parent.mkdir(parents=True, exist_ok=True)
                dest.write_bytes((ROOT / name).read_bytes())
            self.assertEqual(ctor.read_context(self.spec, root=root), self.record)
            path = root / ctor.LICENSE
            path.write_bytes(b"MIT license")
            with self.assertRaisesRegex(ValueError, "complete WCH notice"):
                ctor.read_context(self.spec, root=root)
            path = root / ctor.PATH
            path.write_bytes(path.read_bytes() + b" ")
            with self.assertRaisesRegex(ValueError, "closed context pin"):
                ctor.read_context(self.spec, root=root)

    def test_replay_renderer_defers_context_without_widening_selected_inputs(self):
        context = ctor.construct_context(self.record, ctor.base_context())
        files = ctor.render(self.record, context)
        script = files["context.ld"]
        self.assertIn(b'*late-context.o(.data.rel.ro.buffer_stream_vtable)', script)
        self.assertIn(b'*global-seed.o(.text) *import-seed.o(.text)', script)
        self.assertEqual(script.count(ctor.OBJECT_ARG.encode()), 2)
        late = files["late-context.s"]
        self.assertEqual(late.count(b'_ZTV12BufferStream:\n'), 1)
        self.assertNotIn(b'.set _ZTV12BufferStream,', late)
        for name in context["vtable_slot_names"]:
            self.assertIn(("  .word " + name).encode(), late)
        with self.assertRaises(ValueError):
            ctor.render(self.record, {**context, "vtable_slot_names": list(reversed(context["vtable_slot_names"]))})

    def test_map_requires_unique_ownership_even_with_context_filename_glob(self):
        rows = ctor.placements(self.record)
        map_lines = ["Linker script and memory map"]
        for output, section, address, owner, selector, symbol, size in [
                *((out, sec, addr, ctor.OBJECT_ARG, ctor.OBJECT_ARG,
                   "BufferStream::BufferStream(int, int, void*, bool)", 104) for out, sec, addr in rows),
                (".data.rel.ro", ctor.VTABLE_INPUT, 0x651550, "late-context.o", "*late-context.o",
                 "vtable for BufferStream", 44)]:
            map_lines += [f"{output} {address:#x} {size:#x}", f" {selector}({section})",
                          f" {section}", f" {address:#x} {size:#x} {owner}", f" {address:#x} {symbol}"]
        raw = ("\n".join([*map_lines, ".dynamic"]) + "\n").encode()
        self.assertEqual(len(original_map(raw, rows)["contributions"]), 3)
        mutations = [(b"*late-context.o(", b"late-context.o("),
                     (b"0x651550 0x2c late-context.o", b"0x651550 0x2c fake-late-context.o"),
                     (b"\n.dynamic", b"\n *fill* 0x651550 0x1\n.dynamic")]
        for before, after in mutations:
            with self.subTest(mutation=after), self.assertRaises(ValueError):
                original_map(raw.replace(before, after, 1), rows)

    def test_original_object_requires_distinct_function_sections(self):
        original = self.record["original_object"]
        aliases = [Symbol(name, 1, 104, 0x12, 0, 4) for name in ctor.NAMES]
        undefined = [Symbol(name, 0, 0, 0x10, 0, 0) for name in (ctor.VTABLE, "_GLOBAL_OFFSET_TABLE_", *ctor.CALLS)]
        elf = SimpleNamespace(e_type=1, e_machine=40, e_flags=0x05000000,
                              data=b"test data", symbols=aliases+undefined)
        with patch("tools.buffer_stream_ctor.measured", return_value=original), self.assertRaisesRegex(
                ValueError, "distinct extents"):
            ctor.validate_object(elf, self.record)

    def test_section_must_be_wholly_file_backed_by_its_unique_load(self):
        raw = bytearray(256)
        section = SimpleNamespace(name=".data.rel.ro", sh_addr=0x1000, sh_size=44, sh_offset=128)
        struct.pack_into("<I", raw, 28, 52)
        struct.pack_into("<HH", raw, 42, 32, 1)
        struct.pack_into("<8I", raw, 52, 1, 128, 0x1000, 0x1000, 44, 64, 6, 4)
        result = segment_join(SimpleNamespace(data=bytes(raw)), section, 6)
        self.assertEqual(result["index"], 0)
        struct.pack_into("<I", raw, 52+20, 8)
        with self.assertRaisesRegex(ValueError, "malformed LOAD envelope"):
            segment_join(SimpleNamespace(data=bytes(raw)), section, 6)
        struct.pack_into("<I", raw, 52+20, 256)
        struct.pack_into("<I", raw, 52+16, 200)
        with self.assertRaisesRegex(ValueError, "malformed LOAD envelope"):
            segment_join(SimpleNamespace(data=bytes(raw)), section, 6)
        struct.pack_into("<I", raw, 52+20, 64)
        struct.pack_into("<I", raw, 52+16, 43)
        with self.assertRaisesRegex(ValueError, "lacks original-address file mapping"):
            segment_join(SimpleNamespace(data=bytes(raw)), section, 6)
        struct.pack_into("<I", raw, 52+16, 44)
        struct.pack_into("<H", raw, 44, 2)
        struct.pack_into("<8I", raw, 84, 1, 128, 0x1000, 0x1000, 44, 64, 6, 4)
        with self.assertRaisesRegex(ValueError, "exactly one covering LOAD"):
            segment_join(SimpleNamespace(data=bytes(raw)), section, 6)
        struct.pack_into("<8I", raw, 84, 1, 128, 0x1020, 0x1020, 16, 16, 6, 4)
        with self.assertRaisesRegex(ValueError, "lacks original-address file mapping"):
            segment_join(SimpleNamespace(data=bytes(raw)), section, 6)

    def test_actual_native_argv_must_resolve_to_pinned_executable(self):
        actual = Path(sys.executable).resolve()
        args = ("-c", "filename.cpp")
        with TemporaryDirectory() as directory:
            cwd = Path(directory)
            result = SimpleNamespace(args=[str(actual), *args], returncode=0)
            with self.assertRaisesRegex(ValueError, "invocation or executable differs"):
                ctor.run_native(lambda *_, **__: result, "gcc", args, cwd, cwd / "wrong.exe", [])
            self.assertEqual(ctor.run_native(lambda *_, **__: result, "gcc", args, cwd, actual, [])[
                "resolved_executable"], actual.as_posix())

    def test_noop_compiler_cannot_reuse_an_existing_canonical_object(self):
        actual = Path(sys.executable).resolve()
        with TemporaryDirectory() as directory:
            original = Path(directory) / ctor.OBJECT
            original.write_bytes(b"preserved previous compiler output")

            def noop(name, *args, **kwargs):
                return SimpleNamespace(args=[str(actual), *args], returncode=0)

            with patch("tools.got_build._binary", return_value=actual), self.assertRaisesRegex(
                    ValueError, "did not create fresh regular outputs"):
                ctor.compile_candidate(self.spec, original, tool=noop)
            self.assertEqual(original.read_bytes(), b"preserved previous compiler output")
            self.assertFalse(original.with_suffix(".compile.json").exists())

    def test_noop_linker_cannot_pass_with_preexisting_output(self):
        executable = Path(sys.executable).resolve()
        with TemporaryDirectory() as directory:
            cwd = Path(directory)
            already = cwd / "already-produced.elf"
            already.write_bytes(b"test fixture")
            with self.assertRaisesRegex(ValueError, "output is not fresh"):
                ctor.run_native(self.fail, "ld", (), cwd, executable, [(already, "normal_link")])
