"""Pure singleton mode/record/replay boundaries; no toolchain or retail input."""

import copy
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

from tools import build, nobits_globals, retail_got
from tools.project import ROOT, CONFIG, digest


NAME = '_ZN11Application11GetInstanceEv'
PROFILE = 'miami-application-instance-v1'
CONTEXT = 'config/android-arm-application-instance-context.json'


class ApplicationInstanceModeTests(unittest.TestCase):
    def setUp(self):
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.root = Path(directory.name)
        self.path = self.root / CONTEXT
        self.path.parent.mkdir()
        recorded = json.loads((ROOT / CONTEXT).read_text())
        self.manifest = {key: copy.deepcopy(recorded[key]) for key in
                         ('schema_version', 'profile', 'retail', 'credit', 'external_globals')}
        self.spec = {'verification_mode': build.APPLICATION_INSTANCE_MODE,
                     'context': CONTEXT,
                     'external_globals': copy.deepcopy(self.manifest['external_globals']),
                     'symbols': {NAME: {'address': '0x282409', 'kind': 'code'}}}
        self.save()
        scope = patch.object(build, 'ROOT', self.root)
        scope.start()
        self.addCleanup(scope.stop)

    def save(self):
        self.path.write_text(json.dumps(self.manifest))
        self.spec['context_sha256'] = digest(self.path.read_bytes())

    def record(self):
        return {'verification': 'got_linked_code', 'external_functions': {},
                'external_globals': copy.deepcopy(self.spec['external_globals']),
                'context_sha256': self.spec['context_sha256'], 'context_profile': PROFILE}

    def test_valid_closed_no_call_mode_and_record(self):
        self.assertEqual(build.verification_mode(self.spec), build.APPLICATION_INSTANCE_MODE)
        self.assertEqual(build.got_manifest(self.spec), self.manifest)
        self.assertEqual(build.validate_unit_record(self.spec, self.record()), {})
        self.assertNotIn('external_functions', self.spec)
        self.assertNotIn('local_strings', self.manifest)
        nobits_globals.validate_descriptor('gApplication', self.manifest['external_globals']['gApplication'])

    def test_default_unknown_and_cross_profile_context_escapes_reject(self):
        for key in ('context', 'context_sha256', 'external_globals', 'local_strings'):
            with self.subTest(key=key), self.assertRaises(ValueError):
                build.verification_mode({key: self.spec.get(key, {})})
        for mode in (None, {}, False, PROFILE, 'unknown'):
            with self.subTest(mode=mode), self.assertRaises(ValueError):
                build.verification_mode({'verification_mode': mode})
        for mode in (build.GOT_MODE, build.LOCAL_STRING_MODE, build.VEHICLE_LOCAL_STRING_MODE):
            spec = copy.deepcopy(self.spec)
            spec['verification_mode'] = mode
            with self.assertRaises(ValueError):
                build.got_manifest(spec)

    def test_exact_context_selected_method_and_no_function_or_literal_override(self):
        for key, value in [('context', '../' + CONTEXT),
                           ('context', 'config/android-arm-got-context.json'),
                           ('context_sha256', '0' * 64), ('symbols', {}),
                           ('external_functions', {}), ('external_functions', {'helper': {}}),
                           ('local_strings', {}), ('external_globals', {})]:
            spec = copy.deepcopy(self.spec)
            spec[key] = value
            with self.subTest(key=key, value=value), self.assertRaises(ValueError):
                build.got_manifest(spec)
        for key, value in [('kind', 'data'), ('address', '0x282408')]:
            spec = copy.deepcopy(self.spec)
            spec['symbols'][NAME][key] = value
            with self.assertRaises(ValueError):
                build.got_manifest(spec)

    def test_credit_requires_integer_zero_and_exact_profile(self):
        for field in ('code_bytes', 'data_bytes', 'complete_units'):
            for value in (False, 0.0, 1):
                original = copy.deepcopy(self.manifest)
                self.manifest['credit'][field] = value
                self.save()
                with self.subTest(field=field, value=value), self.assertRaises(ValueError):
                    build.got_manifest(self.spec)
                self.manifest = original
        for key, value in [('profile', retail_got.PROFILE),
                           ('retail', {'sha256': '0' * 64})]:
            original = copy.deepcopy(self.manifest)
            self.manifest[key] = value
            self.save()
            with self.assertRaises(ValueError):
                build.got_manifest(self.spec)
            self.manifest = original

    def test_fake_bss_payload_or_storage_cannot_pass_even_when_file_hash_updated(self):
        original = copy.deepcopy(self.manifest)
        for field, value in [('sha256', digest(b'\0' * 4)), ('payload', '00000000'),
                             ('size', 4.0), ('binding', True), ('storage', {}),
                             ('relocations', [{}])]:
            self.manifest = copy.deepcopy(original)
            self.manifest['external_globals']['gApplication'][field] = value
            self.spec['external_globals'] = copy.deepcopy(self.manifest['external_globals'])
            self.save()
            with self.subTest(field=field), self.assertRaises(ValueError):
                build.got_manifest(self.spec)
        for field, value in [('kind', 'file_backed'), ('section_type', 1),
                             ('section_flags', 3.0), ('symbol_offset', '0x370')]:
            self.manifest = copy.deepcopy(original)
            self.manifest['external_globals']['gApplication']['storage'][field] = value
            self.spec['external_globals'] = copy.deepcopy(self.manifest['external_globals'])
            self.save()
            with self.subTest(field=field), self.assertRaises(ValueError):
                build.got_manifest(self.spec)

    def test_record_tag_profile_helpers_and_descriptor_are_not_interchangeable(self):
        baseline = self.record()
        for field in baseline:
            trial = copy.deepcopy(baseline)
            trial.pop(field)
            with self.subTest(missing=field), self.assertRaises(ValueError):
                build.validate_unit_record(self.spec, trial)
        for field, value in [('verification', 'linked_code'),
                             ('verification', 'local_string_got_linked_code'),
                             ('context_profile', 'miami-got-v1'),
                             ('context_sha256', '0' * 64),
                             ('external_functions', {'helper': {}}),
                             ('external_globals', {})]:
            trial = copy.deepcopy(baseline)
            trial[field] = value
            with self.subTest(field=field), self.assertRaises(ValueError):
                build.validate_unit_record(self.spec, trial)

    def test_versioned_replay_metadata_and_sources_have_separate_fixed_pins(self):
        manifest = json.loads((ROOT / CONTEXT).read_text())
        self.assertEqual(manifest['profile'], PROFILE)
        self.assertEqual(retail_got.context_digest(manifest, profile=PROFILE),
                         retail_got.APPLICATION_INSTANCE_CONTEXT_SHA256)
        nobits_globals.validate_descriptor('gApplication', manifest['external_globals']['gApplication'])
        self.assertEqual(manifest['selected_objects'][0]['name'], 'application-instance.o')
        self.assertEqual(manifest['selected_objects'][0]['definitions'], [NAME])
        sources = retail_got._render_sources(manifest)
        for key, (_, source) in sources.items():
            self.assertEqual(digest(source.encode('ascii')),
                             retail_got.APPLICATION_INSTANCE_SOURCE_PINS[key])
        with self.assertRaises(ValueError):
            retail_got._profile_policy('application_instance_nobits_v1')

    def test_replay_rejects_untrusted_schema_descriptor_or_digest_before_inputs_or_writes(self):
        original = json.loads((ROOT / CONTEXT).read_text())
        mutations = [
            lambda m: m.__setitem__('local_strings', {}),
            lambda m: m['credit'].__setitem__('data_bytes', False),
            lambda m: m['external_globals']['gApplication'].__setitem__('sha256', digest(b'\0' * 4)),
            lambda m: m['external_globals']['gApplication']['storage'].__setitem__('section_type', 1),
            lambda m: m['context_symbols'][0].__setitem__(1, '0x1234'),
        ]
        with patch.object(retail_got, 'inventory', side_effect=AssertionError('no retail access')), \
             patch.object(retail_got, '_coerce_elf', side_effect=AssertionError('reject before inputs')), \
             patch.object(retail_got, '_write_sources', side_effect=AssertionError('reject before writes')):
            for index, mutate in enumerate(mutations):
                trial = copy.deepcopy(original)
                mutate(trial)
                # A self-asserted updated digest cannot replace the fixed profile pin.
                trial['context_sha256'] = retail_got.context_digest(trial, profile=PROFILE)
                destination = self.root / ('replay-' + str(index))
                with self.subTest(index=index), self.assertRaises(ValueError):
                    retail_got.generate_recorded_context(trial, [], [], destination, profile=PROFILE)
                self.assertFalse(destination.exists())
            with self.assertRaises(ValueError):
                retail_got.generate_recorded_context(original, [], [], self.root / 'wrong-default')

    def test_three_existing_profiles_keep_original_context_pins_and_filebacked_path(self):
        profiles = [(build.GOT_MODE, 'config/android-arm-got-context.json', retail_got.PROFILE,
                     'e7f2668a3c779c07b65a3d15d18abd47a671cb0f4bbc7bb18261732ae8e85e62'),
                    (build.LOCAL_STRING_MODE, 'config/android-arm-local-string-context.json',
                     retail_got.LOCAL_STRING_PROFILE,
                     '572bf75b58297f056e56a731da6a3b252d6459dcc5c3734c3385c1868286ddd1'),
                    (build.VEHICLE_LOCAL_STRING_MODE, 'config/android-arm-vehicle-local-string-context.json',
                     retail_got.VEHICLE_LOCAL_STRING_PROFILE,
                     '55e80275ea23787230898d59c371b5305d0aef63eaa3575634fdb8161695eb64')]
        for mode, path, profile, semantic in profiles:
            manifest = json.loads((ROOT / path).read_text())
            self.assertEqual(retail_got.context_digest(manifest, profile=profile), semantic)
            # The two local-string profiles retired into tu-game-object-manager; their
            # context manifests stay pinned while no unit uses them.
            for spec in [s for s in CONFIG['units'].values() if s.get('verification_mode') == mode]:
                with patch.object(build, 'ROOT', ROOT):
                    self.assertEqual(build.got_manifest(spec), manifest)
            for entry in manifest['external_globals'].values():
                self.assertIn('sha256', entry)
                self.assertNotIn('storage', entry)


if __name__ == '__main__':
    unittest.main()
