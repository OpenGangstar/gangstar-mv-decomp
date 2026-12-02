"""Vehicle build orchestration fixtures; no compiler, linker or retail payload."""

import copy
import json
import os
from pathlib import Path
import subprocess
import unittest
from unittest.mock import patch

from tools import got_build, local_string_calls
from tools.project import digest
import test_got_build as legacy
from test_vehicle_string_calls import fixture as object_fixture
from test_vehicle_string_map import fixture as map_fixture


class VehicleStringBuildTests(unittest.TestCase):
    def setUp(self):
        # Reuse only the constructor fixture setup, leaving its tests unchanged.
        legacy.GotBuildTests.setUp(self)
        self.obj = self.root / 'structs-vehicle-read.o'
        self.compiled, _, _ = object_fixture()
        self.compiled.path = str(self.obj)
        self.obj.write_bytes(self.compiled.data)
        self.linked = copy.deepcopy(self.compiled)
        self.linked.e_type = 3
        self.linked.e_flags = 0x05000002
        self.linked.symbols[1].st_value = 0x29df79
        self.manifest['selected_objects'] = [{
            'name': self.obj.name, 'sha256': digest(self.compiled.data),
            'definitions': [local_string_calls.VEHICLE_SELECTED]}]
        self.manifest['profile'] = 'miami-vehicle-local-string-v1'
        self.kwargs = []
        self.map_bytes = map_fixture()

    load = legacy.GotBuildTests.load

    def generate(self, *args, **kwargs):
        self.assertEqual(kwargs, {'profile': 'miami-vehicle-local-string-v1'})
        return legacy.GotBuildTests.generate(self, *args)

    def tool(self, name, *args, **kwargs):
        self.kwargs.append(kwargs)
        result = legacy.GotBuildTests.tool(self, name, *args, **kwargs)
        if name == 'ld' and '-shared' in args:
            self.output.write_bytes(self.linked.data)
            if self.map_bytes is not None:
                Path(args[args.index('-Map') + 1]).write_bytes(self.map_bytes)
        return result

    def build(self, **kwargs):
        return got_build.build_context(
            self.obj, self.output, {'.text.' + local_string_calls.VEHICLE_SELECTED: 0x29df78},
            self.manifest, tool=self.tool, profile='miami-vehicle-local-string-v1', **kwargs)

    def test_fixed_replay_basename_cwd_recipe_and_context_validation(self):
        original = self.obj.read_bytes()
        with patch.object(local_string_calls, 'validate_object',
                          wraps=local_string_calls.validate_object) as object_check:
            self.assertIs(self.build(), self.linked)
        object_check.assert_called_once_with(
            self.compiled, [self.compiled.symbols[1]], local_string_calls.VEHICLE_FUNCTION_PINS,
            profile=local_string_calls.VEHICLE_PROFILE)
        self.assertEqual(self.obj.read_bytes(), original)
        self.replay.assert_called_once()
        self.assertEqual(self.replay.call_args.kwargs, {'profile': 'miami-vehicle-local-string-v1'})
        self.fresh.assert_not_called()
        self.validator.assert_called_once_with(
            self.linked, self.manifest, [self.linked.symbols[1]],
            profile='miami-vehicle-local-string-v1')
        self.assertEqual([name for name, _ in self.calls],
                         ['as', 'ld', 'gcc', 'gcc', 'as', 'as', 'ld'])
        for name, args in self.calls:
            if name == 'gcc':
                self.assertEqual(args[:len(got_build.retail_got.HARNESS_FLAGS)],
                                 got_build.retail_got.HARNESS_FLAGS)
            if name == 'as' and '--version' not in args:
                self.assertEqual(args[:2], ['-march=armv5te', '-meabi=5'])
        arguments = self.calls[-1][1]
        self.assertEqual(arguments[:2], ['-shared', '-Bsymbolic'])
        self.assertEqual(self.kwargs[-1], {'cwd': self.obj.parent})
        self.assertIn(self.obj.name, arguments)
        self.assertNotIn(str(self.obj), arguments)
        self.assertEqual([Path(arg).name for arg in arguments[
            arguments.index(str(self.output)) + 1:]],
            ['early-context.o', *[name for name, _ in self.pins],
             'global-seed.o', 'import-seed.o', self.obj.name, 'late-context.o'])
        directory = self.output.parent / 'result.context'
        script = (directory / 'context.ld').read_text()
        self.assertIn('"structs-vehicle-read.o"(.text.' + local_string_calls.VEHICLE_SELECTED + ')', script)
        self.assertIn('.vehicle_read 0x29df78', script)
        self.assertIn('.vehicle_filename 0x5b9218', script)
        self.assertIn('"structs-vehicle-read.o"(.rodata.str1.4)', script)
        self.assertIn('*(.got.plt) *(.got)', script)
        self.assertNotIn('. =', script)
        provenance = json.loads((directory / 'provenance.json').read_text())
        self.assertEqual(provenance['profile'], 'miami-vehicle-local-string-v1')
        self.assertEqual(provenance['working_directory'], str(self.obj.parent))
        self.assertEqual(provenance['input_sha256'][str(self.obj)], digest(original))
        self.assertEqual(provenance['credit'],
                         {'code_bytes': 0, 'data_bytes': 0, 'complete_units': 0})
        self.assertEqual(provenance['local_string_map']['map_sha256'], digest(self.map_bytes))
        self.assertEqual(provenance['local_string_map']['input_object'], self.obj.name)
        self.assertEqual([row['output_size'] for row in provenance['local_string_map']['sections']],
                         [464, 68])
        self.assertEqual(provenance['local_string_map']['credit'],
                         {'code_bytes': 0, 'data_bytes': 0, 'complete_units': 0})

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
        self.assertEqual(self.fresh.call_args.kwargs, {'profile': 'miami-vehicle-local-string-v1'})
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

    def test_unknown_default_and_wrong_placement_or_basename_reject_before_tools(self):
        placement = {'.text.' + local_string_calls.VEHICLE_SELECTED: 0x29df78}
        for profile in ('unknown', None, 'spawnpoint_read_local_string_v1'):
            with self.subTest(profile=profile), self.assertRaises(ValueError):
                got_build.build_context(self.obj, self.output, placement, self.manifest,
                                        tool=self.tool, profile=profile)
        with self.assertRaises(ValueError):
            got_build.build_context(self.obj, self.output, placement, self.manifest, tool=self.tool)
        with self.assertRaisesRegex(ValueError, 'placements'):
            got_build.build_context(self.obj, self.output, {}, self.manifest,
                                    tool=self.tool, profile='miami-vehicle-local-string-v1')
        wrong = self.root / 'spawn.o'
        wrong.write_bytes(self.compiled.data)
        with self.assertRaisesRegex(ValueError, 'basename'):
            got_build.build_context(wrong, self.output, placement, self.manifest,
                                    tool=self.tool, profile='miami-vehicle-local-string-v1')
        self.assertEqual(self.calls, [])

    def test_spawn_profile_extra_payload_and_66byte_pool_cannot_accept_vehicle(self):
        with self.assertRaises(ValueError):
            got_build.build_context(self.obj, self.output,
                {'.text.' + local_string_calls.VEHICLE_SELECTED: 0x29df78},
                self.manifest, tool=self.tool, profile='miami-local-string-v1')
        extra = copy.deepcopy(self.compiled.sections[2])
        extra.name = '.unrelated_payload'
        extra.index = len(self.compiled.sections)
        self.compiled.sections.append(extra)
        with self.assertRaisesRegex(ValueError, 'unrelated allocated payload'):
            self.build()
        self.compiled.sections.pop()
        self.compiled.sections[2].sh_size = 66
        with self.assertRaises(ValueError):
            self.build()
        self.assertEqual(self.calls, [])
        self.validator.assert_not_called()

    def test_original_object_validator_rejects_changed_literal_and_roles(self):
        for offset in (464, 456, 532):
            original = self.compiled.data
            changed = bytearray(original)
            changed[offset] ^= 1
            self.compiled.data = bytes(changed)
            self.obj.write_bytes(self.compiled.data)
            self.manifest['selected_objects'][0]['sha256'] = digest(self.compiled.data)
            with self.subTest(offset=offset), self.assertRaises(ValueError):
                self.build()
            self.assertEqual(self.compiled.data, bytes(changed))
            self.compiled.data = original
        self.assertEqual(self.calls, [])
        self.assertFalse(self.output.exists())

    def test_sole_definition_extent_pins_and_tool_failures_reject(self):
        original = self.compiled.symbols[1].st_size
        self.compiled.symbols[1].st_size = 462
        with self.assertRaises(ValueError):
            self.build()
        self.compiled.symbols[1].st_size = original
        duplicate = copy.deepcopy(self.compiled.symbols[1])
        duplicate.name = 'extra_helper'
        self.compiled.symbols.append(duplicate)
        with self.assertRaisesRegex(ValueError, 'only the pinned'):
            self.build()
        self.compiled.symbols.pop()
        self.manifest['selected_objects'][0]['sha256'] = '0' * 64
        with self.assertRaisesRegex(ValueError, 'object bytes'):
            self.build()
        self.manifest['selected_objects'][0]['sha256'] = digest(self.compiled.data)
        self.assertEqual(self.calls, [])
        original_bytes = self.obj.read_bytes()
        def failure(*args, **kwargs):
            raise subprocess.CalledProcessError(1, list(args))
        with self.assertRaises(subprocess.CalledProcessError):
            got_build.build_context(self.obj, self.output,
                {'.text.' + local_string_calls.VEHICLE_SELECTED: 0x29df78},
                self.manifest, tool=failure, profile='miami-vehicle-local-string-v1')
        self.assertEqual(self.obj.read_bytes(), original_bytes)
        self.validator.assert_not_called()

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

    def test_compiler_or_linker_input_changes_reject_without_acceptance(self):
        def mutate_compile(name, args):
            if name == 'gcc':
                self.obj.write_bytes(b'changed')
        self.event = mutate_compile
        with self.assertRaisesRegex(ValueError, 'input changed'):
            self.build()
        self.assertFalse(any(name == 'ld' and '-shared' in args for name, args in self.calls))
        self.validator.assert_not_called()
        self.obj.write_bytes(self.compiled.data)
        self.calls.clear()
        def mutate_link(name, args):
            if name == 'ld' and '-shared' in args:
                self.binaries['ld'].write_bytes(b'changed')
        self.event = mutate_link
        with self.assertRaisesRegex(ValueError, 'input changed'):
            self.build()
        self.validator.assert_not_called()

    def test_metadata_or_full_context_failure_propagates_without_mutating_object(self):
        original = self.obj.read_bytes()
        self.early.sections.append(copy.deepcopy(self.compiled.sections[1]))
        with self.assertRaisesRegex(ValueError, 'allocates bytes'):
            self.build()
        self.early.sections.pop()
        self.validator.side_effect = ValueError('full context mismatch')
        with self.assertRaisesRegex(ValueError, 'full context mismatch'):
            self.build()
        self.assertEqual(self.obj.read_bytes(), original)

    def test_wrong_missing_or_extra_contributor_maps_reject_before_context_validation(self):
        maps = [None,
                map_fixture().replace(b'0x005b9218', b'0x005b9219'),
                map_fixture().replace(b'structs-vehicle-read.o', b'other.o'),
                map_fixture().replace(b'\n.dynamic',
                    b' .rodata.extra 0x005b925c 0x0 other.o\n\n.dynamic')]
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


if __name__ == '__main__':
    unittest.main()
