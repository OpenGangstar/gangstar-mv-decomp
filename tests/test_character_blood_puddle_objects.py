"""Check the closed Character evidence profile without retail or native tools."""
from copy import deepcopy
import json
import unittest

from tools import character_blood_puddle_objects as profile
from tools.project import digest


class CharacterBloodPuddleObjectsTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.record = json.loads((profile.ROOT / profile.CONTEXT).read_text(encoding="utf-8"))
        cls.spec = profile.unit_spec(cls.record)

    def test_only_complete_pair_and_exact_flags_are_accepted(self):
        self.assertEqual(profile.validate_spec(self.spec), self.record)
        for change in ("symbol", "flags", "dependency"):
            spec = deepcopy(self.spec)
            if change == "symbol":
                spec["symbols"].pop(profile.SELECTED[0])
            elif change == "flags":
                spec["flags"].reverse()
            else:
                spec["external_functions"].pop(next(iter(spec["external_functions"])))
            with self.subTest(change=change), self.assertRaises(ValueError):
                profile.validate_spec(spec)

    def test_replay_records_tie_size_to_body_hash_and_credit(self):
        for name, _, size, _, _ in profile.TARGETS:
            row = {"origin": "game", "section": ".text", "size": size, "sha256": self.record["targets"][name]["sha256"],
                   "verification": "got_linked_code", "external_functions": self.record["external_functions"],
                   "external_globals": self.record["external_globals"], "context_profile": profile.PROFILE,
                   "context_sha256": profile.CONTEXT_SHA}
            self.assertEqual(profile.validate_unit_record(self.spec, row, self.record),
                             self.record["external_functions"])
            for mutation in ({"size": 96 if size == 68 else 68}, {"origin": "libraries"}):
                with self.subTest(name=name, mutation=mutation), self.assertRaises(ValueError):
                    profile.validate_unit_record(self.spec, {**row, **mutation}, self.record)
        self.assertEqual(self.record["credit"], {"code_bytes": 0, "data_bytes": 0, "complete_units": 0})

    def test_regenerated_context_uses_only_the_original_staged_pair(self):
        expanded = profile.expand(self.record)
        sources = profile.render(expanded)
        self.assertEqual({role: {"name": name, "size": len(contents.encode("ascii")),
                                 "sha256": digest(contents.encode("ascii"))}
                          for role, (name, contents) in sources.items()}, self.record["artifacts"])
        _, script = sources["script"]
        self.assertEqual(script.count('"original.o"('), 2)
        self.assertNotIn("freeBloodObjectsEv)", script)
        self.assertEqual(len(expanded["context_symbols"]), 26628)


if __name__ == "__main__":
    unittest.main()
