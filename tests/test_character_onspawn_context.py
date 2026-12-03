"""Pure OnSpawn measured production and separate research boundary tests."""

import copy
from contextlib import ExitStack
from dataclasses import replace
import json
from pathlib import Path
import struct
import tempfile
import unittest
from unittest.mock import patch

from tools import character_onspawn_context as context
from tools import character_onspawn_calls as calls
from tools import initialized_mutable_globals as storage
from tools import got_context, retail_got
from tools.elf import ElfFile, Section, Symbol, SHN_ABS
from tools.project import Relocation, digest
from tests.test_character_onspawn_calls import TEMPLATE, fixture as original_fixture
from tests.test_character_onspawn_map import MAP


def linked_fixture():
    code = bytearray(TEMPLATE)
    struct.pack_into('<II', code, 144, 0x363500, 0x1e74)
    got = bytearray(14000)
    struct.pack_into('<I', got, 0x1e74, 0x6773f8)
    rows = [('.plt', 1, 6, 0x27e3c8, bytes(3656), 4, 4),
            (context.OUTPUT, 1, 6, 0x31067c, bytes(code), 4, 0),
            ('.dynamic', 6, 3, 0x673aa0, bytes(16), 4, 8),
            ('.got', 1, 3, 0x673b88, bytes(got), 4, 4),
            ('.seeds', 1, 6, 0xb00000, bytes(16), 8, 0),
            ('.hash', 5, 2, 0xc00000, bytes(16), 4, 4),
            ('.dynsym', 11, 2, 0xc00010, bytes(16), 4, 16),
            ('.dynstr', 3, 2, 0xc00020, bytes(16), 1, 0),
            ('.rel.dyn', 9, 2, 0xc00030, bytes(16), 4, 8),
            ('.rel.plt', 9, 2, 0xc00040, bytes(16), 4, 8)]
    raw = b''
    sections = [Section(0, '', 0, 0, 0, 0, 0, 0, 0, 0, 0)]
    pins = {}
    for index, (name, kind, flags, address, content, alignment, entsize) in enumerate(rows, 1):
        sections.append(Section(index, name, kind, flags, address, len(raw),
                                len(content), 0, 0, alignment, entsize))
        raw += content
        if name in context._KNOWN:
            pins[name] = (kind, flags, address, len(content), alignment, entsize, digest(content))
    symbols = [Symbol(name, value, size, info, other, index, table=table)
               for table in ('.symtab', '.dynsym')
               for name, value, size, info, other, index in
               [(context.SELECTED, 0x31067d, 152, 0x12, 0, 2),
                (storage.GLOBAL, 0x6773f8, 256, 0x11, 0, SHN_ABS)]]
    symbols += [Symbol('$t', 0x31067c, 0, 0, 0, 2),
                Symbol('$d', 0x31070c, 0, 0, 0, 2)]
    return ElfFile('fixture', raw, e_type=3, e_machine=40, e_flags=0x05000002,
                   sections=sections, symbols=symbols), pins


def seed_fixture(name):
    section = Section(1, '.text', 1, 6, 0, 0, 4, 0, 0, 4, 0)
    symbol = Symbol(name, 1, 4, 0x12, 0, 1)
    return ElfFile('seed.o', bytes(4), e_type=1, e_machine=40, e_flags=0x05000000,
                   sections=[Section(0, '', 0, 0, 0, 0, 0, 0, 0, 0, 0), section], symbols=[symbol])


class CharacterOnSpawnContextTests(unittest.TestCase):
    def setUp(self):
        self.elf, pins = linked_fixture()
        self.pins = patch.dict(context._KNOWN, pins)
        self.pins.start()
        self.addCleanup(self.pins.stop)
        self.reloc = patch.object(context, 'relocations', return_value=iter(()))
        self.reloc.start()
        self.addCleanup(self.reloc.stop)

    def inspect(self, elf=None, globals_=None):
        return context.validate_research_consumers(
            self.elf if elf is None else elf,
            {storage.GLOBAL: storage._descriptor()} if globals_ is None else globals_)

    def test_measurements_are_not_expected_pins_or_production_acceptance(self):
        before = copy.deepcopy(self.elf)
        report = self.inspect()
        self.assertEqual(self.elf, before)
        self.assertEqual(len(report['allocated']), 10)
        self.assertEqual(report['allocated'][context.OUTPUT]['sh_size'], 152)
        self.assertIn('no match credit', report['status'])
        self.assertEqual(report['credit'], {'code_bytes': 0, 'data_bytes': 0, 'complete_units': 0})
        with self.assertRaisesRegex(ValueError, 'measured allocation'):
            context.validate_linked_allocations(self.elf)
        with self.assertRaisesRegex(ValueError, 'measured seed'):
            context.validate_seed_objects(seed_fixture('seed_globals'), seed_fixture('seed_imports'))

    def test_unknown_new_profile_still_rejects_all_production_entry_points(self):
        profile = context.PROFILE + '-unregistered'
        for invoke in [lambda: retail_got.inventory(None, [], [], profile=profile),
                       lambda: retail_got.generate_context(None, [], [], '.', profile=profile),
                       lambda: retail_got.generate_recorded_context({}, [], [], '.', profile=profile),
                       lambda: got_context.validate_linked_context(None, {}, [], profile=profile)]:
            with self.assertRaisesRegex(ValueError, 'unknown'):
                invoke()

    def test_registered_profile_is_closed_to_reviewed_152_byte_caller(self):
        self.assertEqual(retail_got._profile_policy(context.PROFILE)[1],
                         '66ee569f445a9ceb4d0b586206f67ca33b098a674819c00da3ddd4900f9fb5fe')
        profile = got_context._registered_profile(context.PROFILE)
        self.assertEqual(set(profile['selected']), {context.SELECTED})
        self.assertEqual(profile['selected'][context.SELECTED]['size'], 152)
        self.assertEqual(len(context.ALLOCATED), 10)
        self.assertEqual(context.ALLOCATED['.seeds']['sh_size'], 38080)

    def test_table_must_be_exact_named_descriptor_without_payload_runtime_claim(self):
        for globals_ in [{}, {'wrong-name': storage._descriptor()},
                         {storage.GLOBAL: {**storage._descriptor(), 'payload': 'ff00'}}]:
            with self.assertRaises(ValueError):
                self.inspect(globals_=globals_)

    def test_no_allocated_table_extra_section_or_duplicate_name(self):
        for section in [Section(11, '.data', 1, 3, 0x6773f8, 0, 256, 0, 0, 4, 0),
                        Section(11, '.bss', 8, 3, 0x1000, 0, 4, 0, 0, 4, 0),
                        replace(self.elf.sections[1], index=11)]:
            elf = copy.deepcopy(self.elf)
            elf.sections.append(section)
            with self.assertRaisesRegex(ValueError, 'inventory differs'):
                self.inspect(elf)

    def test_exact_headers_selected_size_and_typed_metadata(self):
        for field, value in [('e_type', 1), ('e_flags', 0x05000402), ('e_flags', 0x04000002),
                             ('e_machine', 40.0)]:
            elf = copy.deepcopy(self.elf)
            setattr(elf, field, value)
            with self.assertRaises(ValueError):
                self.inspect(elf)
        for field, value in [('sh_size', 150), ('sh_size', 154), ('sh_flags', True),
                             ('sh_addralign', 3), ('sh_offset', -1)]:
            elf = copy.deepcopy(self.elf)
            setattr(elf.sections[2], field, value)
            with self.assertRaises(ValueError):
                self.inspect(elf)

    def test_named_abs_identity_two_tables_and_selected_mapping(self):
        for index, field, value in [(1, 'st_shndx', 2), (1, 'st_size', 4),
                                    (1, 'st_info', 0x10), (1, 'st_other', False),
                                    (3, 'name', 'same-value-wrong-name'),
                                    (0, 'st_value', 0x31067c), (5, 'st_value', 0x310710)]:
            elf = copy.deepcopy(self.elf)
            setattr(elf.symbols[index], field, value)
            with self.subTest(index=index, field=field), self.assertRaises(ValueError):
                self.inspect(elf)
        elf = copy.deepcopy(self.elf)
        elf.symbols.append(copy.deepcopy(elf.symbols[1]))
        with self.assertRaises(ValueError):
            self.inspect(elf)

    def test_got_slot_pc_arithmetic_and_unsigned_consumer_mutations(self):
        for offset in (2, 4, 8, 10, 12, 14, 18, 20, 144, 148):
            elf = copy.deepcopy(self.elf)
            data = bytearray(elf.data)
            data[elf.sections[2].sh_offset + offset] ^= 1
            elf.data = bytes(data)
            # Bypass only the independent full-body digest to reach the decoder.
            pin = list(context._KNOWN[context.OUTPUT])
            s = elf.sections[2]
            pin[-1] = digest(elf.data[s.sh_offset:s.sh_offset + s.sh_size])
            with patch.dict(context._KNOWN, {context.OUTPUT: tuple(pin)}):
                with self.subTest(offset=offset), self.assertRaises(ValueError):
                    self.inspect(elf)

    def test_dynamic_relocation_touches_code_or_original_table_reject(self):
        for address, width in [(0x31067a, 4), (0x310713, 4), (0x6773f5, 4), (0x6774f7, 4)]:
            role = Relocation('.rel.dyn', '.dynsym', None, address, 23, 0, None, width)
            with patch.object(context, 'relocations', return_value=iter([role])):
                with self.assertRaisesRegex(ValueError, 'touches selected code or table'):
                    self.inspect()

    def test_seed_measurement_records_real_text_roles_and_no_acceptance(self):
        global_, import_ = seed_fixture('seed_globals'), seed_fixture('seed_imports')
        report = context.measure_seed_objects(global_, import_)
        self.assertEqual(report['global-seed']['size'], 4)
        self.assertEqual(report['global-seed']['roles'], 0)
        self.assertEqual(report['global-seed']['sha256'], digest(bytes(4)))
        global_.sections.append(Section(2, '.data', 1, 3, 0, 0, 4, 0, 0, 4, 0))
        with self.assertRaisesRegex(ValueError, 'extra allocated'):
            context.measure_seed_objects(global_, import_)


class CharacterOnSpawnResearchGenerationTests(unittest.TestCase):
    def test_full_one_helper_guard_and_original_validator_are_both_required(self):
        args = original_fixture()
        obj = args[0]
        obj.path = 'character-onspawn.o'
        with patch('tools.thumb_calls.retail_bindings', return_value=copy.deepcopy(calls.EXTERNAL_FUNCTIONS)) as helpers, \
             patch('tools.initialized_mutable_globals.describe_global', return_value=args[3][storage.GLOBAL]):
            retail_got._validate_onspawn_research_inputs(None, [obj])
            spec = helpers.call_args.args[1]
            self.assertEqual(set(spec['symbols']), {calls.SELECTED})
            self.assertEqual(spec['external_functions'], calls.EXTERNAL_FUNCTIONS)
            obj.data = b'changed' + obj.data
            with self.assertRaises(ValueError):
                retail_got._validate_onspawn_research_inputs(None, [obj])
        for result in ({}, {'wrong': {}}, {k: {**v, 'size': True} for k, v in calls.EXTERNAL_FUNCTIONS.items()}):
            with patch('tools.thumb_calls.retail_bindings', return_value=result):
                with self.assertRaisesRegex(ValueError, 'one complete'):
                    retail_got._validate_onspawn_research_inputs(None, [obj])

    def test_canonical_sole_original_and_no_cross_profile_private_path(self):
        obj = original_fixture()[0]
        for objects in ([], [obj, obj], [obj]):
            with self.assertRaisesRegex(ValueError, 'canonical sole'):
                retail_got._validate_onspawn_research_inputs(None, objects)
        with self.assertRaisesRegex(ValueError, 'unknown OnSpawn research'):
            retail_got._inventory(None, [], [], profile='miami-got-v1', onspawn_research=True)

    def test_generation_writes_actual_derived_sources_canonical_lf_no_native_tools(self):
        manifest = {'profile': context.PROFILE, 'credit': {'code_bytes': 0, 'data_bytes': 0, 'complete_units': 0}}
        sources = {key: (name, 'ordinary source\n') for key, name in
                   [('global_source', 'global-seed.cpp'), ('import_source', 'import-seed.cpp'),
                    ('early_metadata', 'early-context.s'), ('late_metadata', 'late-context.s')]}
        with tempfile.TemporaryDirectory() as directory, \
             patch.object(retail_got, 'inventory_character_onspawn_research', return_value=manifest) as inventory, \
             patch.object(retail_got, '_render_sources', return_value=sources):
            result = retail_got.generate_character_onspawn_research('retail', ['object'], ['dso'], directory)
            inventory.assert_called_once_with('retail', ['object'], ['dso'])
            raw = (Path(directory) / 'context-manifest.json').read_bytes()
            self.assertNotIn(b'\r', raw)
            self.assertEqual(json.loads(raw), result)
            for key, (name, content) in sources.items():
                self.assertEqual((Path(directory) / name).read_bytes(), content.encode('ascii'))
                self.assertEqual(result['artifacts'][key]['sha256'], digest(content.encode('ascii')))
            self.assertEqual(result['credit']['code_bytes'], 0)


class CharacterOnSpawnResearchInspectionTests(unittest.TestCase):
    """Exercise new provenance joins while existing full-GOT core is delegated.

    These small fixtures cannot model all 3497 relocation roles. The unchanged
    shared validator's existing tests and the real research experiment cover
    that proof; here its exact fresh-profile/manifest delegation is asserted.
    """

    def setUp(self):
        self.stack = ExitStack()
        self.addCleanup(self.stack.close)
        self.directory = Path(self.stack.enter_context(tempfile.TemporaryDirectory()))
        self.linked, pins = linked_fixture()
        self.stack.enter_context(patch.dict(context._KNOWN, pins))
        self.stack.enter_context(patch.object(context, 'relocations', return_value=iter(())))
        self.original = original_fixture()[0]
        self.retail = ElfFile('retail', b'synthetic parsed retail')
        self.global_seed, self.import_seed = seed_fixture('seed_globals'), seed_fixture('seed_imports')
        for elf, filename in [(self.linked, 'character-onspawn.elf'),
                              (self.original, 'character-onspawn.o'), (self.retail, 'retail.so'),
                              (self.global_seed, 'global-seed.o'), (self.import_seed, 'import-seed.o')]:
            elf.path = str(self.directory / filename)
            Path(elf.path).write_bytes(elf.data)
        self.rendered = {key: (filename, 'ordinary ' + key + '\n') for key, filename in
                         [('global_source', 'global-seed.cpp'), ('import_source', 'import-seed.cpp'),
                          ('early_metadata', 'early-context.s'), ('late_metadata', 'late-context.s')]}
        for _, (filename, content) in self.rendered.items():
            (self.directory / filename).write_bytes(content.encode('ascii'))
        for filename in ('early-context.o', 'late-context.o'):
            (self.directory / filename).write_bytes(b'zero-allocation metadata test stand-in')
        (self.directory / 'context.map').write_bytes(MAP)
        self.inventory = {
            'profile': context.PROFILE, 'context_sha256': 'synthetic measured semantic digest',
            'external_globals': {storage.GLOBAL: storage._descriptor()}, 'context_symbols': [],
            'credit': {'code_bytes': 0, 'data_bytes': 0, 'complete_units': 0},
            'global_references': [{'name': storage.GLOBAL, 'slot': '0x6759fc', 'offset': 0x1e74,
                                   'relocation_type': 23, 'value': '0x6773f8'}],
        }
        self.manifest = copy.deepcopy(self.inventory)
        self.manifest['artifacts'] = {key: {'path': filename, 'size': len(content),
                                                  'sha256': digest(content.encode('ascii'))}
                                      for key, (filename, content) in self.rendered.items()}
        self.manifest['build_hints'] = retail_got._build_hints('arm-eabi-')
        self.fresh = self.stack.enter_context(patch.object(
            retail_got, 'inventory_character_onspawn_research', side_effect=lambda *a: copy.deepcopy(self.inventory)))
        self.stack.enter_context(patch.object(retail_got, '_render_sources', return_value=self.rendered))
        self.stack.enter_context(patch('tools.project.retail_blob', return_value=self.retail.data))
        self.common = self.stack.enter_context(patch.object(got_context, '_validate_linked_context'))
        self.metadata = self.stack.enter_context(patch('tools.got_build._metadata_object'))
        # Serialized ELF tables are exercised by the real read-only smoke.
        # Pure wrapper fixtures supply an independent frozen parser result;
        # the mutable objects being inspected cannot redefine that result.
        parsed = {elf.path: copy.deepcopy(elf) for elf in
                  (self.linked, self.original, self.retail, self.global_seed, self.import_seed)}
        self.stack.enter_context(patch.object(ElfFile, 'parse', side_effect=lambda path, raw: copy.deepcopy(parsed[path])))

    def inspect(self, selected=None):
        selected = ([s for s in self.linked.symbols if s.name == context.SELECTED and s.table == '.symtab']
                    if selected is None else selected)
        return got_context.inspect_character_onspawn_research(
            self.linked, self.manifest, selected, retail=self.retail,
            original_object=self.original, ordered_dsos=[], source_directory=self.directory,
            global_seed=self.global_seed, import_seed=self.import_seed,
            early_metadata=self.directory / 'early-context.o', late_metadata=self.directory / 'late-context.o',
            map_path=self.directory / 'context.map')

    def test_complete_new_dispatch_and_fresh_manifest_delegation_not_old_alias(self):
        report = self.inspect()
        self.assertEqual(report['credit'], {'code_bytes': 0, 'data_bytes': 0, 'complete_units': 0})
        self.assertEqual(len(report['allocated']), 10)
        self.assertEqual(report['map']['input_object'], 'character-onspawn.o')
        self.fresh.assert_called_once_with(self.retail, [self.original], [])
        self.assertEqual(self.common.call_args.kwargs['profile']['name'], context.PROFILE)
        self.assertEqual(set(self.common.call_args.kwargs['profile']['selected']), {context.SELECTED})
        self.assertEqual(self.metadata.call_count, 2)
        self.assertEqual(self.common.call_args.args[1], self.manifest)

    def test_stale_parsed_object_rejects_before_fresh_inventory(self):
        self.original.data += b'stale parsed bytes'
        with self.assertRaisesRegex(ValueError, 'parsed/file snapshots differ'):
            self.inspect()
        self.fresh.assert_not_called()

    def test_same_raw_bytes_with_changed_parser_fields_reject_before_inventory(self):
        for elf, field, value in [(self.linked.symbols[1], 'st_size', 4),
                                  (self.original.sections[4], 'sh_flags', 2),
                                  (self.retail, 'e_machine', 8),
                                  (self.import_seed.symbols[0], 'st_other', False)]:
            original = getattr(elf, field)
            setattr(elf, field, value)
            with self.subTest(field=field), self.assertRaisesRegex(ValueError, 'fields differ'):
                self.inspect()
            setattr(elf, field, original)
        self.fresh.assert_not_called()

    def test_detached_selected_bool_metadata_cannot_use_dataclass_equality(self):
        actual = next(s for s in self.linked.symbols if s.name == context.SELECTED and s.table == '.symtab')
        detached = replace(actual, st_other=False)
        self.assertEqual(detached, actual)  # Demonstrates why typed equality matters.
        with self.assertRaisesRegex(ValueError, 'exact actual definition'):
            self.inspect([detached])
        self.fresh.assert_not_called()

    def test_wrong_source_or_self_asserted_manifest_rejects_before_common_proof(self):
        source = self.directory / 'early-context.s'
        source.write_bytes(source.read_bytes() + b'changed')
        with self.assertRaisesRegex(ValueError, 'source differs'):
            self.inspect()
        self.common.assert_not_called()
        source.write_bytes(self.rendered['early_metadata'][1].encode('ascii'))
        self.manifest['external_globals'][storage.GLOBAL]['binding'] = True
        with self.assertRaisesRegex(ValueError, 'fresh full retail inventory'):
            self.inspect()
        self.common.assert_not_called()

    def test_common_full_context_failure_propagates(self):
        self.common.side_effect = ValueError('full GOT relocation mismatch')
        with self.assertRaisesRegex(ValueError, 'full GOT relocation mismatch'):
            self.inspect()

    def test_map_and_metadata_failures_propagate(self):
        self.metadata.side_effect = ValueError('metadata allocates payload')
        with self.assertRaisesRegex(ValueError, 'metadata allocates payload'):
            self.inspect()
        self.metadata.side_effect = None
        (self.directory / 'context.map').write_bytes(MAP.replace(b'character-onspawn.o', b'other.o'))
        with self.assertRaises(ValueError):
            self.inspect()

    def test_after_validation_input_map_output_parsed_and_manifest_mutations_reject(self):
        for target in ('output', 'map', 'source', 'original-disk', 'original-parsed', 'parsed-field',
                       'retail-path', 'retail-bytearray', 'selected-field', 'manifest'):
            with self.subTest(target=target):
                # Save/restore only fixture bytes, never real evidence.
                files = {path: path.read_bytes() for path in self.directory.iterdir()}
                original_bytes = self.original.data
                original_flags = self.original.sections[4].sh_flags
                retail_path, retail_bytes = self.retail.path, self.retail.data
                selected_info = self.linked.symbols[0].st_info
                old_manifest = copy.deepcopy(self.manifest)
                def mutate(*args, **kwargs):
                    paths = {'output': Path(self.linked.path), 'map': self.directory / 'context.map',
                             'source': self.directory / 'early-context.s',
                             'original-disk': Path(self.original.path)}
                    if target in paths:
                        path = paths[target]
                        path.write_bytes(path.read_bytes() + b'late change')
                    elif target == 'original-parsed':
                        self.original.data += b'late parsed change'
                    elif target == 'parsed-field':
                        self.original.sections[4].sh_flags = 2
                    elif target == 'retail-path':
                        self.retail.path = str(self.directory / 'other-retail.so')
                    elif target == 'retail-bytearray':
                        self.retail.data = bytearray(self.retail.data)
                    elif target == 'selected-field':
                        self.linked.symbols[0].st_info = 0x22
                    else:
                        self.manifest['credit']['code_bytes'] = True
                self.common.side_effect = mutate
                message = ('metadata differs|changed during inspection' if target == 'selected-field'
                           else 'changed during inspection')
                with self.assertRaisesRegex(ValueError, message):
                    self.inspect()
                for path, raw in files.items():
                    path.write_bytes(raw)
                self.original.data = original_bytes
                self.original.sections[4].sh_flags = original_flags
                self.retail.path, self.retail.data = retail_path, retail_bytes
                self.linked.symbols[0].st_info = selected_info
                self.manifest = old_manifest


if __name__ == '__main__':
    unittest.main()
