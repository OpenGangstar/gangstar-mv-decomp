"""Closed profile schema, owned string and retail-free context renderer checks."""

from copy import deepcopy
from dataclasses import replace
import json
from pathlib import Path
import unittest

from tools import build
from tools.elf import ElfFile, Section, Symbol
from tools.project import digest
from tools.statistics_constructor_calls import MODE, SELECTED, STRINGS, UNIT, _validate_string
from tools.statistics_constructor_context import (
    BASE_PATH, BASE_SHA, CONTEXT_SHA, VIRTUALS, expand, placements, render, validate_spec,
    validate_unit_record,
)

ROOT = Path(__file__).resolve().parents[1]


class StatisticsContextModeTests(unittest.TestCase):
    def setUp(self):
        self.spec = json.loads((ROOT / "config/android-arm.json").read_bytes())["units"][UNIT]

    def test_dedicated_mode_and_retail_free_context_render(self):
        self.assertEqual(build.verification_mode(self.spec), MODE)
        context = validate_spec(self.spec, root=ROOT)
        expanded = expand(context, root=ROOT)
        artifacts = render(context, expanded)
        self.assertEqual(set(artifacts), {"global_source", "import_source", "early_metadata", "late_metadata", "linker_script"})
        for role, (name, content) in artifacts.items():
            raw = content.encode("ascii")
            self.assertEqual(context["artifacts"][role], {"path": name, "size": len(raw), "sha256": digest(raw)})
        self.assertEqual(digest((ROOT / BASE_PATH).read_bytes()), BASE_SHA)
        self.assertEqual(set(expanded["selected"]), set(SELECTED))
        self.assertEqual([p["address"] for p in placements(context)], [0x360020, 0x360084, 0x5c4164, 0x5c4178, 0x650d30])
        symbols = [line.strip().split()[-1] for line in artifacts["late_metadata"][1].splitlines() if line.startswith("  .word ")]
        self.assertEqual(symbols, ["0", "0", *VIRTUALS])
        for pattern in ("*global-seed.o(.text)", "*import-seed.o(.text)", "*late-context.o(.data.rel.ro.statistics_vtable)"):
            self.assertIn(pattern, artifacts["linker_script"][1])

    def test_cannot_reuse_a_different_verification_mode(self):
        for mode in ("default", build.GENERIC_GOT_MODE, build.OBJECTIVE_LOCALIZATION_MODE, build.ACHIEVEMENTS_LOCALIZATION_MODE):
            with self.subTest(mode=mode), self.assertRaisesRegex(ValueError, "complete dedicated verification profile"):
                build.verification_mode(self.spec | {"verification_mode": mode})
        with self.assertRaisesRegex(ValueError, "complete dedicated verification profile"):
            build.verification_mode(self.spec | {"symbols": {next(iter(SELECTED)): {"kind": "code", "address": "0x360021"}}})

    def test_exact_spec_and_typed_record_pin(self):
        context = validate_spec(self.spec, root=ROOT)
        self.assertEqual(self.spec["context_sha256"], CONTEXT_SHA)
        for key, value in (("source", "src/game/ui/Other.cpp"), ("context_sha256", "0" * 64), ("flags", []), ("external_globals", {})):
            with self.subTest(key=key), self.assertRaises(ValueError):
                validate_spec(self.spec | {key: value}, root=ROOT)
        bad = deepcopy(self.spec)
        bad["external_functions"]["memset"]["plt_got"] = "0x673d64"
        with self.assertRaises(ValueError):
            validate_spec(bad, root=ROOT)
        replay = {"verification": "got_linked_code", "external_functions": self.spec["external_functions"],
                  "external_globals": self.spec["external_globals"], "context_sha256": CONTEXT_SHA, "context_profile": context["profile"],
                  "origin": "game", "section": ".text", "size": 100, "sha256": next(iter(context["selected"].values()))["sha256"]}
        self.assertEqual(validate_unit_record(self.spec, replay, context), self.spec["external_functions"])
        for delta in ({"sha256": "0" * 64}, {"context_profile": "miami-got-v1"}, {"size": 100.0}, {"local_strings": {}}):
            with self.subTest(delta=delta), self.assertRaises(ValueError):
                validate_unit_record(self.spec, replay | delta, context)

    def test_owned_string_anchor_and_padding(self):
        for anchor_name, (name, _, length, size, _) in STRINGS.items():
            literal = (b"widgetStatistics\0" if length == 17 else b"widgetStatistics.anim\0").ljust(size, b"\0")
            null = Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0)
            ro = Section(1, ".rodata." + name, 1, 2, 0, 0, size, 0, 0, 4, 0)
            anchor = Symbol(anchor_name, 0, 0, 0, 0, 1, ".symtab")
            owner = Symbol(name, 0, length, 1, 0, 1, ".symtab")
            elf = ElfFile("synthetic", literal, sections=[null, ro], symbols=[anchor, owner])
            self.assertEqual(_validate_string(elf, elf.symbols, anchor)[1]["owner"], name)
            for malformed in (replace(anchor, st_value=1), replace(anchor, st_info=1)):
                with self.assertRaisesRegex(ValueError, "zero-offset local"):
                    _validate_string(elf, elf.symbols, malformed)
            with self.assertRaisesRegex(ValueError, "one local STT_OBJECT"):
                _validate_string(elf, [*elf.symbols, replace(owner, name="duplicate")], anchor)
            with self.assertRaisesRegex(ValueError, "array or padding"):
                _validate_string(replace(elf, data=literal[:-1] + b"\xff"), elf.symbols, anchor)


if __name__ == "__main__":
    unittest.main()
