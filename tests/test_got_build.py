"""Exercise fixed orchestration without invoking a compiler or linker."""

from contextlib import ExitStack
import copy
import json
import os
from pathlib import Path
import subprocess
import tempfile
import unittest
from unittest.mock import patch

from tools import got_build
from tools.elf import ElfFile, Section, Symbol, SHN_ABS
from tools.project import digest


def section(index, name, size=0, flags=0):
    return Section(index, name, 1, flags, 0, 0, size, 0, 0, 4, 0)


class GotBuildTests(unittest.TestCase):
    def setUp(self):
        self.stack = ExitStack()
        self.addCleanup(self.stack.close)
        self.root = Path(self.stack.enter_context(tempfile.TemporaryDirectory()))
        self.obj = self.root / "animobject-constructors.o"
        self.obj.write_bytes(b"selected object")
        self.output = self.root / "result.elf"
        self.binaries = {}
        for name in ("gcc", "as", "ld"):
            path = self.root / (name + ".exe")
            path.write_bytes(name.encode())
            self.binaries[name] = path
        self.dsodir = self.root / "dsos"
        self.dsodir.mkdir()
        self.pins = tuple((name, digest(name.encode())) for name in
                          ("libc.so", "libGLESv2.so", "libGLESv1_CM.so", "libstdc++.so",
                           "libm.so", "libdl.so", "liblog.so"))
        for name, _ in self.pins:
            (self.dsodir / name).write_bytes(name.encode())
        self.stack.enter_context(patch.object(got_build.os, "environ",
                                             {**os.environ, "MIAMI_GOT_DSO_DIR": str(self.dsodir)}))
        self.stack.enter_context(patch.object(got_build.retail_got, "DSO_PINS", self.pins))
        self.stack.enter_context(patch.object(got_build, "_binary", side_effect=self.binaries.__getitem__))
        self.compiled = ElfFile(str(self.obj), self.obj.read_bytes(), e_type=1, e_machine=40,
                                e_flags=0x05000000,
                                sections=[section(0, ""),
                                          section(1, ".text." + got_build.SELECTED[0], 44, 6),
                                          section(2, ".text." + got_build.SELECTED[1], 44, 6)],
                                symbols=[Symbol(name, 1, 44, 0x12, 0, index)
                                         for index, name in enumerate(got_build.SELECTED, 1)])
        self.linked = copy.deepcopy(self.compiled)
        self.linked.e_type = 3
        self.linked.e_flags = 0x05000002
        self.linked.symbols[0].st_value = 0x363041
        self.linked.symbols[1].st_value = 0x36306d
        self.early = ElfFile("early", b"", e_type=1, e_machine=40, e_flags=0x05000000,
                             sections=[section(0, "")],
                             symbols=[Symbol("runtime", 0, 0, 0x12, 0, 0)])
        self.late = ElfFile("late", b"", e_type=1, e_machine=40, e_flags=0x05000000,
                            sections=[section(0, "")],
                            symbols=[Symbol("global", 0x9000, 4, 0x11, 0, SHN_ABS)])
        self.contents = {"global_source": ("global-seed.cpp", b"ordinary global seed\n"),
                         "import_source": ("import-seed.cpp", b"ordinary import seed\n"),
                         "early_metadata": ("early-context.s", b"typed early declarations\n"),
                         "late_metadata": ("late-context.s", b"typed late declarations\n")}
        self.manifest = {
            "selected_objects": [{"name": self.obj.name, "sha256": digest(self.compiled.data),
                                  "definitions": list(got_build.SELECTED)}],
            "artifacts": {key: {"path": name, "size": len(data), "sha256": digest(data)}
                          for key, (name, data) in self.contents.items()},
            "context_symbol_fields": ["name", "address", "size", "binding", "type", "visibility", "undefined"],
            "context_symbols": [["runtime", "0x0", 0, 1, 2, 0, True],
                                ["global", "0x9000", 4, 1, 1, 0, False]],
            "global_references": [{"name": "global"}],
            "build_hints": {"harness_flags": got_build.retail_got.HARNESS_FLAGS,
                            "tool_prefix": "arm-eabi-", "link_flags": ["-shared", "-Bsymbolic"],
                            "metadata_assembler_flags": ["-march=armv5te", "-meabi=5"]},
        }
        self.replay = self.stack.enter_context(patch.object(got_build.retail_got, "generate_recorded_context",
                                                           side_effect=self.generate))
        self.fresh = self.stack.enter_context(patch.object(got_build.retail_got, "generate_context",
                                                          side_effect=self.generate))
        self.stack.enter_context(patch.object(got_build.ElfFile, "load", side_effect=self.load))
        self.validator = self.stack.enter_context(patch.object(got_build, "validate_linked_context"))
        self.calls = []
        self.version = "GNU Binutils 2.19\n"
        self.event = None

    def generate(self, *args):
        directory = args[-1]
        for name, raw in self.contents.values():
            (directory / name).write_bytes(raw)
        (directory / "context-manifest.json").write_text(json.dumps(self.manifest))
        return copy.deepcopy(self.manifest)

    def load(self, path):
        path = Path(path)
        if path == self.obj:
            return self.compiled
        if path == self.output:
            return self.linked
        return self.early if path.name == "early-context.o" else self.late

    def tool(self, name, *args, **kwargs):
        self.calls.append((name, list(map(str, args))))
        if self.event:
            self.event(name, args)
        if "--version" in args:
            return subprocess.CompletedProcess([str(self.binaries[name]), *args], 0, self.version)
        target = Path(args[args.index("-o") + 1])
        target.write_bytes(("generated " + target.name).encode())
        return subprocess.CompletedProcess([str(self.binaries[name]), *map(str, args)], 0)

    def build(self, **kwargs):
        return got_build.build_context(self.obj, self.output, got_build.PLACEMENTS,
                                       self.manifest, tool=self.tool, **kwargs)

    def test_fixed_replay_recipe_order_flags_provenance_and_validator(self):
        self.assertIs(self.build(), self.linked)
        self.replay.assert_called_once()
        self.fresh.assert_not_called()
        self.assertEqual([name for name, _ in self.calls], ["as", "ld", "gcc", "gcc", "as", "as", "ld"])
        for name, args in self.calls:
            if name == "gcc":
                self.assertEqual(args[:len(got_build.retail_got.HARNESS_FLAGS)], got_build.retail_got.HARNESS_FLAGS)
            if name == "as" and "--version" not in args:
                self.assertEqual(args[:2], ["-march=armv5te", "-meabi=5"])
        arguments = self.calls[-1][1]
        self.assertEqual(arguments[:2], ["-shared", "-Bsymbolic"])
        self.assertEqual([Path(arg).name for arg in arguments[arguments.index(str(self.output)) + 1:]],
                         ["early-context.o", *[name for name, _ in self.pins],
                          "global-seed.o", "import-seed.o", self.obj.name, "late-context.o"])
        self.validator.assert_called_once_with(self.linked, self.manifest, self.linked.symbols)
        directory = self.output.parent / "result.context"
        provenance = json.loads((directory / "provenance.json").read_text())
        self.assertEqual(provenance["credit"], {"code_bytes": 0, "data_bytes": 0, "complete_units": 0})
        self.assertIn(str(self.obj), provenance["input_sha256"])
        script = (directory / "context.ld").read_text()
        self.assertIn("*(.got.plt) *(.got)", script)
        self.assertNotIn(". =", script)

    def test_retail_generation_is_compared_without_ignored_fields(self):
        retail = type("Retail", (), {"path": str(self.root / "retail.so")})()
        self.build(retail=retail)
        self.fresh.assert_called_once()
        self.replay.assert_not_called()
        self.fresh.reset_mock()
        self.fresh.side_effect = lambda *args: {**self.generate(*args), "unexpected": 1}
        with self.assertRaisesRegex(ValueError, "versioned manifest"):
            self.build(retail=retail)

    def test_wrong_placement_object_hash_definition_or_allocated_payload(self):
        with self.assertRaisesRegex(ValueError, "placements"):
            got_build.build_context(self.obj, self.output, {}, self.manifest, tool=self.tool)
        self.manifest["selected_objects"][0]["sha256"] = "0" * 64
        with self.assertRaisesRegex(ValueError, "object bytes"):
            self.build()
        self.manifest["selected_objects"][0]["sha256"] = digest(self.compiled.data)
        self.compiled.symbols.append(Symbol("helper", 1, 2, 0x12, 0, 1))
        with self.assertRaisesRegex(ValueError, "only the pinned"):
            self.build()
        self.compiled.symbols.pop()
        self.compiled.sections.append(section(3, ".data", 4, 3))
        with self.assertRaisesRegex(ValueError, "unrelated allocated"):
            self.build()
        self.assertEqual(self.calls, [])

    def test_wrong_dso_and_binutils_fail_closed(self):
        path = self.dsodir / self.pins[0][0]
        path.write_bytes(b"wrong")
        with self.assertRaisesRegex(ValueError, "pinned DSO"):
            self.build()
        path.write_bytes(path.name.encode())
        self.version = "GNU Binutils 2.190"
        with self.assertRaisesRegex(ValueError, "binutils 2.19"):
            self.build()
        self.assertFalse(any(name == "gcc" for name, _ in self.calls))

    def test_metadata_allocation_identity_and_import_values_rejected(self):
        self.early.sections.append(section(1, ".text", 4, 6))
        with self.assertRaisesRegex(ValueError, "allocates bytes"):
            self.build()
        self.early.sections.pop()
        self.late.symbols[0].name = "same_value_wrong_name"
        with self.assertRaisesRegex(ValueError, "identity/order"):
            self.build()
        self.late.symbols[0].name = "global"
        self.early.symbols[0].st_value = 8
        with self.assertRaises(ValueError):
            self.build()

    def test_inputs_cannot_change_during_compile_or_link(self):
        def mutate_compile(name, args):
            if name == "gcc":
                self.obj.write_bytes(b"changed")
        self.event = mutate_compile
        with self.assertRaisesRegex(ValueError, "input changed"):
            self.build()
        self.obj.write_bytes(self.compiled.data)
        def mutate_link(name, args):
            if name == "ld" and "-shared" in args:
                (self.dsodir / self.pins[0][0]).write_bytes(b"changed")
        self.event = mutate_link
        with self.assertRaisesRegex(ValueError, "input changed"):
            self.build()

    def test_tool_failure_and_final_validator_failure_propagate(self):
        def failure(name, *args, **kwargs):
            raise subprocess.CalledProcessError(1, [name, *args])
        with self.assertRaises(subprocess.CalledProcessError):
            got_build.build_context(self.obj, self.output, got_build.PLACEMENTS,
                                    self.manifest, tool=failure)
        self.validator.side_effect = ValueError("full GOT mismatch")
        with self.assertRaisesRegex(ValueError, "full GOT mismatch"):
            self.build()

    def test_output_cannot_replace_pinned_dso_and_artifact_paths_are_fixed(self):
        with self.assertRaisesRegex(ValueError, "replace a pinned input"):
            got_build.build_context(self.obj, self.dsodir / self.pins[0][0], got_build.PLACEMENTS,
                                    self.manifest, tool=self.tool)
        self.manifest["artifacts"]["global_source"]["path"] = "../other.cpp"
        with self.assertRaisesRegex(ValueError, "artifact path"):
            self.build()
        self.assertEqual(self.calls, [])

    def test_default_ndk_dso_discovery_and_metadata_order(self):
        directory = self.root / "ndk/build/platforms/android-8/arch-arm/usr/lib"
        directory.mkdir(parents=True)
        for name, _ in self.pins:
            (directory / name).write_bytes(name.encode())
        compiler = self.root / "ndk/build/prebuilt/windows/arm-eabi-4.4.0/bin/arm-eabi-gcc.exe"
        with patch.object(got_build.os, "environ", {**os.environ, "MIAMI_GOT_DSO_DIR": ""}):
            self.assertEqual(got_build._dsos(compiler), [directory / name for name, _ in self.pins])
        self.late.symbols.append(Symbol("second", 0xa000, 4, 0x11, 0, SHN_ABS))
        expected = [self.manifest["context_symbols"][1], ["second", "0xa000", 4, 1, 1, 0, False]]
        got_build._metadata_object(self.root / "late-context.o", expected)
        with self.assertRaisesRegex(ValueError, "identity/order"):
            got_build._metadata_object(self.root / "late-context.o", list(reversed(expected)))


if __name__ == "__main__":
    unittest.main()
