"""Offline coverage for the one-symbol Character collision context."""
from copy import deepcopy
import json
from types import SimpleNamespace
import unittest
from unittest.mock import patch

from tools import build, character_remove_collisions as profile


class RemoveCollisionTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.spec = json.loads((profile.ROOT / "config/android-arm.json").read_bytes())["units"][profile.UNIT]
        cls.record = build.got_manifest(cls.spec)

    def test_only_remove_can_use_the_mode(self):
        self.assertEqual(build.verification_mode(self.spec), profile.MODE)
        for change in ("extra", "default", "wrong"):
            spec = deepcopy(self.spec)
            if change == "extra":
                spec["symbols"][profile.RESET] = {"address": "0x310ac5", "kind": "code"}
            elif change == "default":
                spec = {"symbols": spec["symbols"]}
            else:
                spec["symbols"] = {}
            with self.subTest(change=change), self.assertRaises(ValueError):
                build.verification_mode(spec)

    def test_pinned_context_and_slot(self):
        for item in ("flags", "slot", "binding", "context"):
            spec = deepcopy(self.spec)
            if item == "slot":
                spec["external_globals"]["_ZN16PhysicAttributes7s_worldE"]["got_slot"] = "0x674e38"
            elif item == "binding":
                spec["external_functions"].clear()
            elif item == "flags":
                spec["flags"].pop()
            else:
                spec["context_sha256"] = "0" * 64
            with self.subTest(item=item), self.assertRaises(ValueError):
                profile.validate_spec(spec)

    def test_context_regeneration_and_seed_scope(self):
        ctx = profile.expand(self.record)
        self.assertFalse({profile.RESET, profile.REMOVE} & {row[0] for row in ctx["context_symbols"]})
        generated = profile.render(ctx)
        self.assertEqual({key: {"name": name, "size": len(text), "sha256": profile.digest(text.encode("ascii"))}
                          for key, (name, text) in generated.items()}, self.record["artifacts"])
        self.assertIn('/DISCARD/ : { "original.o"(.text.' + profile.RESET + ') }', generated["script"][1])
        self.assertEqual(self.record["discarded"]["credit"], profile.ZERO)
        self.assertEqual(self.record["credit"], profile.ZERO)

    def test_replay_excludes_the_discarded_input(self):
        record = {"origin": "game", "section": ".text", "size": 72,
                  "sha256": self.record["targets"][profile.REMOVE]["sha256"],
                  "verification": "got_linked_code", "external_functions": self.record["external_functions"],
                  "external_globals": self.record["external_globals"], "context_profile": profile.PROFILE,
                  "context_sha256": profile.CONTEXT_SHA}
        self.assertEqual(build.validate_unit_record(self.spec, record), record["external_functions"])
        for change in ({"size": 96}, {"size": 92}, {"sha256": "0" * 64}, {"extra": True}):
            with self.subTest(change=change), self.assertRaises(ValueError):
                build.validate_unit_record(self.spec, {**record, **change})

    def test_dynamic_residual_is_metadata_only(self):
        residual = SimpleNamespace(table=".dynsym", name=profile.RESET, st_shndx=profile.SHN_ABS, st_value=1,
                                   st_size=96, st_bind=1, st_type=2, st_other=0, is_undefined=False)
        elf = SimpleNamespace(symbols=[SimpleNamespace(table=".dynsym", name="")] * 815 + [residual], sections=[])
        raw = ("Discarded input sections\n.text." + profile.RESET + "\n0x00000000 0x0 original.o\n"
               "/DISCARD/\noriginal.o(.text." + profile.RESET + ")\n").encode()
        headers = [(1, 0, 0x310b8c, 0, 72, 72)]
        with patch.object(profile, "relocations", return_value=[]) as sites:
            profile.validate_discard(elf, raw, headers)
            for modified, loads in ((raw.replace(b"0x0 original", b"0x60 original"), headers),
                                    (raw, [(1, 0, 0, 0, 96, 96)]), (raw, [(1, 0, 0x310ac4, 0, 96, 96)])):
                with self.assertRaises(ValueError):
                    profile.validate_discard(elf, modified, loads)
            sites.return_value = [SimpleNamespace(symbol_table=".dynsym", symbol_index=815)]
            with self.assertRaises(ValueError):
                profile.validate_discard(elf, raw, headers)
            sites.return_value = []
            residual.st_shndx = 2
            with self.assertRaises(ValueError):
                profile.validate_discard(elf, raw, headers)
