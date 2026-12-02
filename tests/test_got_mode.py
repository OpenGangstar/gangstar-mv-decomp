import copy
import json
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from tools import build
from tools.got_context import PROFILE
from tools.project import digest


class GotModeTests(unittest.TestCase):
    def setUp(self):
        self.directory = tempfile.TemporaryDirectory()
        self.addCleanup(self.directory.cleanup)
        self.root = Path(self.directory.name)
        self.path = self.root / 'config/android-arm-got-context.json'
        self.path.parent.mkdir()
        manifest = {'schema_version': 1, 'profile': PROFILE['name'],
                    'retail': {'sha256': PROFILE['retail_sha256']},
                    'credit': {'code_bytes': 0, 'data_bytes': 0, 'complete_units': 0},
                    'external_globals': {'test_vtable': {'address': '0x1234'}}}
        self.path.write_text(json.dumps(manifest))
        self.spec = {'verification_mode': build.GOT_MODE,
                     'context': 'config/android-arm-got-context.json',
                     'context_sha256': digest(self.path.read_bytes()),
                     'external_globals': manifest['external_globals'],
                     'symbols': {n: {'kind': 'code', 'address': hex(e['address'])}
                                 for n, e in PROFILE['selected'].items()},
                     'external_functions': {'_ZN10AnimObject5ResetEv': {
                         'address': '0x363021', 'size': 32, 'sha256': '0' * 64}}}

    def test_mode_is_explicit_and_existing_default_preserved(self):
        self.assertEqual(build.verification_mode({}), 'default')
        self.assertEqual(build.verification_mode(self.spec), build.GOT_MODE)
        for field in ('context', 'context_sha256', 'external_globals'):
            with self.assertRaisesRegex(ValueError, 'explicit'):
                build.verification_mode({field: self.spec[field]})
        with self.assertRaisesRegex(ValueError, 'unknown'):
            build.verification_mode({'verification_mode': 'accept_any_relocation'})

    def test_context_record_is_pinned_and_selected_code_is_closed(self):
        with patch.object(build, 'ROOT', self.root):
            self.assertEqual(build.got_manifest(self.spec)['profile'], PROFILE['name'])
            for key, value in [('context', '../elsewhere.json'), ('context_sha256', '0' * 64),
                               ('external_globals', {}), ('symbols', {})]:
                changed = copy.deepcopy(self.spec)
                changed[key] = value
                with self.subTest(key=key), self.assertRaises(ValueError):
                    build.got_manifest(changed)
            self.path.write_text('[]')
            changed = copy.deepcopy(self.spec)
            changed['context_sha256'] = digest(self.path.read_bytes())
            with self.assertRaises(ValueError):
                build.got_manifest(changed)

    def test_got_evidence_cannot_use_ordinary_call_record(self):
        record = {'verification': 'got_linked_code', 'external_functions': self.spec['external_functions'],
                  'external_globals': self.spec['external_globals'],
                  'context_sha256': self.spec['context_sha256'], 'context_profile': PROFILE['name']}
        with patch.object(build, 'ROOT', self.root):
            self.assertEqual(build.validate_unit_record(self.spec, record), self.spec['external_functions'])
            for key in ('verification', 'external_functions', 'external_globals', 'context_sha256', 'context_profile'):
                changed = copy.deepcopy(record)
                changed.pop(key)
                with self.subTest(key=key), self.assertRaisesRegex(ValueError, 'disagrees'):
                    build.validate_unit_record(self.spec, changed)
