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
from tests.test_application_instance_map import MAP

PROFILE = "miami-application-instance-v1"


def section(index, name, size=0, flags=0):
    return Section(index, name, 1, flags, 0, 0, size, 0, 0, 4, 0)


class GotBuildTests(unittest.TestCase):
    def setUp(self):
        self.stack = ExitStack()
        self.addCleanup(self.stack.close)
        self.root = Path(self.stack.enter_context(tempfile.TemporaryDirectory()))
        self.obj = self.root / got_build.OBJECT_NAME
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
                                          section(1, ".text." + got_build.SELECTED, 20, 6)],
                                symbols=[Symbol(got_build.SELECTED, 1, 20, 0x12, 0, 1)])
        self.linked = copy.deepcopy(self.compiled)
        self.linked.e_type = 3
        self.linked.e_flags = 0x05000002
        self.linked.symbols[0].st_value = 0x282409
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
                                  "definitions": [got_build.SELECTED]}],
            "profile": PROFILE, "external_globals": {},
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
        # The original-object proof has its own fixtures in test_application_instance_calls.
        self.object_check = self.stack.enter_context(patch.object(got_build, "validate_object"))
        self.map_bytes = MAP
        self.calls = []
        self.kwargs = []
        self.version = "GNU Binutils 2.19\n"
        self.event = None

    def generate(self, *args, **kwargs):
        self.assertEqual(kwargs, {"profile": PROFILE})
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
        self.kwargs.append(kwargs)
        if self.event:
            self.event(name, args)
        if "--version" in args:
            return subprocess.CompletedProcess([str(self.binaries[name]), *args], 0, self.version)
        target = Path(args[args.index("-o") + 1])
        target.write_bytes(("generated " + target.name).encode())
        if name == "ld":
            target.write_bytes(self.linked.data)
            if self.map_bytes is not None:
                Path(args[args.index("-Map") + 1]).write_bytes(self.map_bytes)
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
        self.assertEqual(self.kwargs[-1], {"cwd": self.obj.parent})
        self.assertIn(self.obj.name, arguments)
        self.assertNotIn(str(self.obj), arguments)
        self.assertEqual(arguments[:2], ["-shared", "-Bsymbolic"])
        self.assertEqual([Path(arg).name for arg in arguments[arguments.index(str(self.output)) + 1:]],
                         ["early-context.o", *[name for name, _ in self.pins],
                          "global-seed.o", "import-seed.o", self.obj.name, "late-context.o"])
        self.validator.assert_called_once_with(self.linked, self.manifest, self.linked.symbols, profile=PROFILE)
        self.object_check.assert_called_once_with(self.compiled, self.compiled.symbols, {}, {})
        directory = self.output.parent / "result.context"
        provenance = json.loads((directory / "provenance.json").read_text())
        self.assertEqual(provenance["credit"], {"code_bytes": 0, "data_bytes": 0, "complete_units": 0})
        self.assertEqual(provenance["profile"], PROFILE)
        self.assertEqual(provenance["working_directory"], str(self.obj.parent))
        self.assertEqual(provenance["input_sha256"][str(self.obj)], digest(self.compiled.data))
        self.assertEqual(provenance["application_instance_map"]["map_sha256"], digest(MAP))
        self.assertEqual(provenance["application_instance_map"]["credit"], provenance["credit"])
        script = (directory / "context.ld").read_text()
        self.assertIn("*(.got.plt) *(.got)", script)
        self.assertNotIn(". =", script)
        self.assertIn('.application_instance 0x282408 : { "application-instance.o"(.text.'
                      + got_build.SELECTED + ') }', script)

    def test_live_generation_dispatch_and_exact_manifest(self):
        retail_path = self.root / 'retail.so'
        retail_path.write_bytes(b'fixture retail')
        retail = type('Retail', (), {'path': str(retail_path), 'data': retail_path.read_bytes()})()
        self.stack.enter_context(patch.object(got_build.retail_got, 'RETAIL_SHA256',
                                             digest(retail.data)))
        blob = self.stack.enter_context(patch.object(got_build, 'retail_blob',
                                                     return_value=retail.data))
        self.build(retail=retail)
        blob.assert_called_once_with(retail_path)
        self.fresh.assert_called_once()
        self.assertEqual(self.fresh.call_args.kwargs, {'profile': PROFILE})
        self.replay.assert_not_called()
        self.assertIn(str(retail_path), json.loads(
            (self.root / 'result.context/provenance.json').read_text())['input_sha256'])
        self.assertEqual(json.loads((self.root / 'result.context/provenance.json').read_text())[
            'parsed_retail_sha256'], digest(retail.data))
        self.fresh.side_effect = lambda *args, **kwargs: {
            **self.generate(*args, **kwargs), 'unexpected': True}
        with self.assertRaisesRegex(ValueError, 'versioned manifest'):
            self.build(retail=retail)

    def test_live_retail_pin_and_parsed_disk_mismatch_reject_before_generation(self):
        path = self.root / 'retail.so'
        path.write_bytes(b'actual disk image')
        retail = type('Retail', (), {'path': str(path), 'data': b'parsed image'})()
        with patch.object(got_build.retail_got, 'RETAIL_SHA256', '0' * 64):
            with self.assertRaisesRegex(ValueError, 'parsed retail bytes'):
                self.build(retail=retail)
        with patch.object(got_build.retail_got, 'RETAIL_SHA256', digest(retail.data)), \
             patch.object(got_build, 'retail_blob', return_value=path.read_bytes()):
            with self.assertRaisesRegex(ValueError, 'disk retail differs'):
                self.build(retail=retail)
        self.assertEqual(self.calls, [])
        self.fresh.assert_not_called()
        self.assertFalse(self.output.exists())

    def test_live_retail_pre_snapshot_disk_mutation_cannot_become_new_baseline(self):
        path = self.root / 'retail.so'
        original = b'parsed pinned image'
        path.write_bytes(original)
        retail = type('Retail', (), {'path': str(path), 'data': original})()
        original_hashes = got_build._hashes
        def mutate_before_snapshot(paths):
            paths = list(paths)
            if path in paths:
                path.write_bytes(b'changed before snapshot')
            return original_hashes(paths)
        with patch.object(got_build.retail_got, 'RETAIL_SHA256', digest(original)), \
             patch.object(got_build, 'retail_blob', side_effect=lambda p:p.read_bytes()), \
             patch.object(got_build, '_hashes', side_effect=mutate_before_snapshot):
            with self.assertRaisesRegex(ValueError, 'disk retail differs'):
                self.build(retail=retail)
        self.fresh.assert_not_called()
        self.assertEqual(self.calls, [])

    def test_live_retail_mutation_during_blob_read_rejects_saved_snapshot(self):
        path = self.root / 'retail.so'
        original = b'parsed pinned image'
        path.write_bytes(original)
        retail = type('Retail', (), {'path': str(path), 'data': original})()
        def mutate_during_read(_):
            path.write_bytes(b'changed after snapshot')
            return original
        with patch.object(got_build.retail_got, 'RETAIL_SHA256', digest(original)), \
             patch.object(got_build, 'retail_blob', side_effect=mutate_during_read):
            with self.assertRaisesRegex(ValueError, 'input changed'):
                self.build(retail=retail)
        self.fresh.assert_not_called()
        self.assertEqual(self.calls, [])

    def test_apk_container_digest_and_extracted_retail_digest_remain_distinct(self):
        path = self.root / 'fixture.apk'
        path.write_bytes(b'synthetic zip container')
        retail = type('Retail', (), {'path': str(path), 'data': b'extracted ELF image'})()
        with patch.object(got_build.retail_got, 'RETAIL_SHA256', digest(retail.data)), \
             patch.object(got_build, 'retail_blob', return_value=retail.data) as blob:
            self.build(retail=retail)
        blob.assert_called_once_with(path)
        provenance = json.loads((self.root / 'result.context/provenance.json').read_text())
        self.assertEqual(provenance['input_sha256'][str(path)], digest(path.read_bytes()))
        self.assertEqual(provenance['parsed_retail_sha256'], digest(retail.data))
        self.assertNotEqual(provenance['input_sha256'][str(path)],
                            provenance['parsed_retail_sha256'])

    def test_wrong_placement_object_hash_definition_or_allocated_payload(self):
        with self.assertRaisesRegex(ValueError, "placements"):
            got_build.build_context(self.obj, self.output, {}, self.manifest, tool=self.tool)
        wrong = self.root / "other.o"
        wrong.write_bytes(self.compiled.data)
        with self.assertRaisesRegex(ValueError, "basename"):
            got_build.build_context(wrong, self.output, got_build.PLACEMENTS, self.manifest, tool=self.tool)
        self.manifest["selected_objects"][0]["sha256"] = "0" * 64
        with self.assertRaisesRegex(ValueError, "object bytes"):
            self.build()
        self.manifest["selected_objects"][0]["sha256"] = digest(self.compiled.data)
        self.compiled.symbols.append(Symbol("helper", 1, 2, 0x12, 0, 1))
        with self.assertRaisesRegex(ValueError, "only the pinned"):
            self.build()
        self.compiled.symbols.pop()
        self.compiled.sections.append(section(2, ".data", 4, 3))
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

    def test_output_cannot_alias_object_dso_or_binary(self):
        for source in (self.obj, self.dsodir / self.pins[0][0], self.binaries['ld']):
            os.link(source, self.output)
            try:
                with self.subTest(source=source), self.assertRaisesRegex(ValueError, 'aliases'):
                    self.build()
                self.assertEqual(source.read_bytes(), self.output.read_bytes())
            finally:
                self.output.unlink()
        self.assertEqual(self.calls, [])

    def test_parsed_object_cannot_change_before_initial_snapshot(self):
        old_load = self.load
        def mutate(path):
            image = old_load(path)
            if Path(path) == self.obj:
                self.obj.write_bytes(b'changed after parse')
            return image
        with patch.object(got_build.ElfFile, 'load', side_effect=mutate):
            with self.assertRaisesRegex(ValueError, 'before input snapshot'):
                self.build()
        self.assertEqual(self.calls, [])

    def test_wrong_missing_or_extra_contributor_maps_reject_before_context_validation(self):
        maps = [None, MAP.replace(b"0x00282408", b"0x0028240c", 1),
                MAP.replace(b"application-instance.o", b"other.o"),
                MAP.replace(b".dynamic", b" .text.extra 0x0028241c 0x0 other.o\n.dynamic")]
        for data in maps:
            with self.subTest(map=data):
                path = self.root / 'result.context/context.map'
                if path.exists():
                    path.unlink()
                self.map_bytes = data
                with self.assertRaises((ValueError, FileNotFoundError)):
                    self.build()
                self.validator.assert_not_called()

    def test_map_output_and_input_mutations_during_final_validation_reject(self):
        for target in ('map', 'output', 'input', 'parsed'):
            with self.subTest(target=target):
                original_data = self.linked.data
                def mutate(*args, **kwargs):
                    if target == 'map':
                        (self.root / 'result.context/context.map').write_bytes(b'changed map')
                    elif target == 'output':
                        self.output.write_bytes(b'changed disk output')
                    elif target == 'input':
                        self.obj.write_bytes(b'changed selected input')
                    else:
                        self.linked.data = b'changed parsed output'
                self.validator.side_effect = mutate
                with self.assertRaisesRegex(ValueError, 'changed'):
                    self.build()
                self.linked.data = original_data
                self.obj.write_bytes(self.compiled.data)

    def test_original_object_validator_failure_rejects_before_tools(self):
        self.object_check.side_effect = ValueError("original object differs")
        with self.assertRaisesRegex(ValueError, "original object differs"):
            self.build()
        self.assertEqual(self.calls, [])
        self.assertFalse(self.output.exists())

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
