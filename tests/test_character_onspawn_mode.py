"""Closed production configuration and record boundaries; no native tools."""

import copy
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

from tools import build
from tools.character_onspawn_calls import CONTEXT_PATH, SELECTED
from tools.initialized_mutable_globals import GLOBAL
from tools.project import digest


class CharacterOnSpawnModeTests(unittest.TestCase):
    def setUp(self):
        self.spec = copy.deepcopy(build.CONFIG["units"]["character-onspawn"])

    def test_only_explicit_selected_caller_uses_this_context(self):
        self.assertEqual(build.verification_mode({}), "default")
        manifest = build.got_manifest(self.spec)
        self.assertEqual(manifest["profile"], "miami-character-onspawn-v1")
        self.assertEqual(manifest["credit"], {"code_bytes": 0, "data_bytes": 0, "complete_units": 0})
        for field, value in (("verification_mode", "default"),
                             ("verification_mode", "miami_got_v1"),
                             ("context", "config/android-arm-got-context.json"),
                             ("symbols", {SELECTED: {"kind": "code", "address": True}}),
                             ("symbols", {})):
            changed = copy.deepcopy(self.spec)
            changed[field] = value
            with self.subTest(field=field, value=value), self.assertRaises(ValueError):
                build.got_manifest(changed)

    def test_source_flags_dependencies_and_storage_are_closed(self):
        mutations = [lambda s: s.update(source="src/game/characters/Other.cpp"),
                     lambda s: s["flags"].append("-fno-rtti"),
                     lambda s: s["flags"].reverse(),
                     lambda s: s.update(external_functions={}),
                     lambda s: s.update(external_globals={}),
                     lambda s: s.update(local_strings={}),
                     lambda s: s.update(extra=True),
                     lambda s: s["external_globals"][GLOBAL].update(size=True)]
        for index, mutate in enumerate(mutations):
            changed = copy.deepcopy(self.spec)
            mutate(changed)
            with self.subTest(index=index), self.assertRaises(ValueError):
                build.got_manifest(changed)

    def test_record_requires_exact_typed_context_and_helper_metadata(self):
        record = {"verification": "got_linked_code",
                  "external_functions": build.binding_specs(self.spec),
                  "external_globals": copy.deepcopy(self.spec["external_globals"]),
                  "context_sha256": self.spec["context_sha256"],
                  "context_profile": "miami-character-onspawn-v1"}
        self.assertEqual(build.validate_unit_record(self.spec, record), record["external_functions"])
        for key in record:
            changed = copy.deepcopy(record)
            changed.pop(key)
            with self.subTest(key=key), self.assertRaises(ValueError):
                build.validate_unit_record(self.spec, changed)
        changed = copy.deepcopy(record)
        changed["external_globals"][GLOBAL]["binding"] = True
        with self.assertRaisesRegex(ValueError, "typed metadata"):
            build.validate_unit_record(self.spec, changed)

    def test_rehashed_self_asserted_record_does_not_register_new_identity(self):
        raw = (build.ROOT / CONTEXT_PATH).read_bytes()
        manifest = json.loads(raw)
        manifest["credit"]["code_bytes"] = False
        changed_raw = (json.dumps(manifest) + "\n").encode()
        changed = copy.deepcopy(self.spec)
        changed["context_sha256"] = digest(changed_raw)
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            path = root / CONTEXT_PATH
            path.parent.mkdir(parents=True)
            path.write_bytes(changed_raw)
            with patch.object(build, "ROOT", root), self.assertRaises(ValueError):
                build.got_manifest(changed)


if __name__ == "__main__":
    unittest.main()
