"""Pure tests for the generic Miami GOT profile; no compiler, linker or retail."""

from copy import deepcopy
import json
from pathlib import Path
import struct
import unittest
from unittest.mock import patch

from tools import build
from tools import got_generic as g
from tools.elf import ElfFile, Section, Symbol
from tools.evidence import load_evidence
from tools.project import Relocation, digest

ROOT = Path(__file__).resolve().parents[1]
UNIT = "car-sounds-init"
# The former per-function unit, frozen as a fixture after CarSounds::Init moved into tu-car-sounds
# (its source now points at the TU file that holds Init).
UNIT_SPEC = json.loads((ROOT / "tests/fixtures/got-generic-car-sounds-init.json").read_bytes())
SELECTED = "_ZN9CarSounds4InitEP16CarSoundSettings"
CONFIG = json.loads((ROOT / "config/android-arm.json").read_bytes())


def spec():
    return deepcopy(UNIT_SPEC)


def bl(place, target, exchange=False):
    """Encode a Thumb BL/BLX at place reaching target (test helper)."""
    base = ((place + 4) & ~3) if exchange else place + 4
    offset = (target - base) & 0x7FFFFF
    first = 0xF000 | (offset >> 12)
    second = (0xE800 if exchange else 0xF800) | ((offset >> 1) & 0x7FF)
    return struct.pack("<HH", first, second)


class SyntheticObject:
    """Minimal ET_REL with one selected Thumb section and one string section."""

    def __init__(self, body=None, extra_symbols=(), rodata_size=60):
        self.body = bytearray(body or bytes(64))
        self.rodata = bytes(rodata_size)
        data = bytes(self.body) + self.rodata
        self.sections = [
            Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0),
            Section(1, ".text." + SELECTED, 1, 6, 0, 0, len(self.body), 0, 0, 4, 0),
            Section(2, ".rodata.str1.4", 1, 0x32, 0, len(self.body), rodata_size, 0, 0, 4, 1),
        ]
        self.symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol(".LC0", 0, 0, 0, 0, 2),
                        Symbol(SELECTED, 1, len(self.body), 0x12, 0, 1),
                        Symbol("_GLOBAL_OFFSET_TABLE_", 0, 0, 0x10, 0, 0),
                        Symbol("_Z11CustomAllocjPKcii", 0, 0, 0x10, 0, 0),
                        Symbol("__aeabi_fmul", 0, 0, 0x10, 0, 0),
                        Symbol("_ZN9CarSounds24s_onOffFadingInitializedE", 0, 0, 0x10, 0, 0),
                        *extra_symbols]
        self.elf = ElfFile("synthetic.o", data, 1, 40, 0, 0x05000000, self.sections, self.symbols)

    def index(self, name):
        return [s.name for s in self.symbols].index(name)


def rel(location, kind, symbol_index, target=1):
    return Relocation(".rel.text", ".symtab", target, location, kind, symbol_index, None)


class GenericGotSpecTests(unittest.TestCase):
    def test_existing_units_keep_their_modes(self):
        modes = {name: build.verification_mode(unit) for name, unit in CONFIG["units"].items()}
        self.assertEqual(build.verification_mode(spec()), g.MODE)
        self.assertIn(g.MODE, build.CONTEXT_MODES)

    def test_evidence_records_for_existing_units_still_validate(self):
        evidence = load_evidence(ROOT / "config/android-arm-evidence.json")
        records = evidence.get("symbols", evidence)
        for unit, entries in records.items():
            if unit in CONFIG["units"]:
                validate = build.unit_record_validator(CONFIG["units"][unit])
                for record in entries.values():
                    validate(record)

    def test_record_checker_agrees_with_check_record(self):
        fields = {**g.record_fields(spec()), **{key: "x" for key in g.RECORD_EVIDENCE_KEYS}}
        check = g.record_checker(spec())
        self.assertEqual(check(fields), g.check_record(spec(), fields))
        for bad in ({**fields, "context_profile": "other"}, {**fields, "extra": 1},
                    {k: v for k, v in fields.items() if k != "external_functions"}):
            for function in (check, lambda record: g.check_record(spec(), record)):
                with self.subTest(keys=sorted(bad)), self.assertRaises(ValueError):
                    function(bad)
        check(fields)  # an earlier rejection leaves no state behind

    def test_real_unit_spec_is_accepted_and_closed(self):
        bindings, globals_, rodata = g.validate_spec(spec())
        self.assertEqual(len(bindings), 9)
        self.assertEqual(set(globals_), {"_ZN9CarSounds24s_onOffFadingInitializedE",
                                         "_ZN9CarSounds24s_onOffCrossFadeDurationE"})
        self.assertEqual(rodata[".rodata.str1.4"]["address"], "0x5c5040")
        mutations = [
            lambda s: s.update(context="config/android-arm-got-context.json"),
            lambda s: s.update(flags=[f for f in s["flags"] if f != "-fPIC"]),
            lambda s: s["symbols"][SELECTED].update(kind="data"),
            lambda s: s["external_globals"]["_ZN9CarSounds24s_onOffFadingInitializedE"].update(got_slot="0x6767a0"),
            lambda s: s["external_globals"].update(bogus={"got_slot": "0x67649c"}),
            lambda s: s["external_globals"]["_ZN9CarSounds24s_onOffFadingInitializedE"].update(address="0x1"),
            lambda s: s["external_functions"]["__aeabi_fmul"].update(sha256="0" * 64),
            lambda s: s["external_functions"]["__aeabi_fmul"].update(plt_got="0x673d2c"),
            lambda s: s["local_rodata"][".rodata.str1.4"].update(size=60.0),
            lambda s: s["local_rodata"].update({".data.x": {"address": "0x5c5040", "size": 4, "sha256": "0" * 64}}),
            lambda s: s["local_rodata"].update({".rodata.x": {"address": "0x5c5044", "size": 4, "sha256": "0" * 64}}),
            lambda s: s["symbols"].update({"_Z11CustomAllocjPKcii": {"kind": "code", "address": "0x281521"}}),
        ]
        for index, mutate in enumerate(mutations):
            changed = spec()
            mutate(changed)
            with self.subTest(index=index), self.assertRaises(ValueError):
                g.validate_spec(changed)

    def test_record_round_trip_and_rejection(self):
        unit = spec()
        record = {"origin": "game", "section": ".text", "size": 1240, "sha256": "0" * 64, **g.record_fields(unit)}
        self.assertEqual(build.validate_unit_record(unit, record), unit["external_functions"])
        self.assertEqual(record["context_sha256"], g.BASE_SHA256)
        for key, value in (("verification", "linked_code"), ("external_globals", {}),
                           ("context_profile", "miami-got-v1"), ("local_rodata", None)):
            changed = dict(record)
            if value is None:
                del changed[key]
            else:
                changed[key] = value
            with self.subTest(key=key), self.assertRaises(ValueError):
                build.validate_unit_record(unit, changed)

    def test_declaration_rows_are_complete_and_selected_definitions_removed(self):
        base = g.load_base()
        rows = g.full_rows(base)
        self.assertEqual(len(rows), len(base["context_symbols"]) + 2)
        kept, removed = g.context_rows(base, [SELECTED], spec())
        self.assertEqual(len(kept), len(rows) - 1)
        self.assertEqual(removed[SELECTED][1:3], ["0x36b44d", 1240])
        wrong = spec()
        wrong["symbols"][SELECTED]["address"] = "0x36b44f"
        with self.assertRaisesRegex(ValueError, "differs from the retail declaration"):
            g.context_rows(base, [SELECTED], wrong)
        with self.assertRaisesRegex(ValueError, "not a retail global"):
            g.context_rows(base, ["_Z9NotInRetailv"], spec())
        with patch.object(g, "BASE_SELECTED_ROWS", g.BASE_SELECTED_ROWS[::-1]):
            with self.assertRaisesRegex(ValueError, "declaration order"):
                g.full_rows(base)

    def test_linker_script_places_every_input_in_address_order(self):
        script = g.render_script({".text." + SELECTED: 0x36b44c}, spec()["local_rodata"], "selected.o")
        lines = script.splitlines()
        self.assertEqual(lines[1], " /DISCARD/ : { *early-context.o(.unit_names) }")
        self.assertEqual(lines[2], " .plt 0x27e3c8 : { *(.plt) }")
        self.assertEqual(lines[3], f' .sel0 0x36b44c : {{ [s]elected.o(.text.{SELECTED}) }}')
        self.assertEqual(lines[4], ' .lro0 0x5c5040 : { [s]elected.o(.rodata.str1.4) }')
        self.assertEqual(lines[5:-1], list(g.FIXED_SECTIONS))
        self.assertNotIn(". =", script)

    def test_early_context_keeps_unit_names_in_retail_order_as_references(self):
        base = g.load_base()
        got_names = {row["name"] for row in base["global_references"]}
        rows = g.full_rows(base)
        in_got = next(row[0] for row in rows if row[0] in got_names and not row[6])
        kept, removed = g.context_rows(base, [SELECTED], spec())
        removed = {**removed, in_got: next(row for row in rows if row[0] == in_got)}
        context = {**base, "context_symbols": [row for row in kept if row[0] != in_got]}
        text, expected = g.early_context(base, context, removed, got_names)
        self.assertEqual([row[0] for row in expected], [row[0] for row in rows if row[0] not in got_names])
        self.assertEqual([row for row in expected if row[0] == SELECTED],
                         [[SELECTED, "0x0", 0, 1, 0, 0, True]])
        block = f'.pushsection .unit_names,"",%progbits\n.word {SELECTED}\n.popsection\n'
        self.assertEqual(text.count(block), 1)
        self.assertEqual(text.count(".pushsection"), 1)
        self.assertNotIn(in_got + "\n", text)
        # Everything else is the assembly the seed renderer already produced.
        self.assertEqual(text.replace(block, ""), g.retail_got._render_sources(context)["early_metadata"][1])

    def test_metadata_object_pins_the_name_references(self):
        from tools.got_build import _metadata_object

        def loaded(rows):
            return ElfFile("early", b"", e_type=1, e_machine=40, e_flags=0x05000000,
                           sections=[Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0)],
                           symbols=[Symbol(name, int(address, 16), size, binding << 4 | kind, visibility,
                                           0 if undefined else 0xfff1)
                                    for name, address, size, binding, kind, visibility, undefined in rows])
        first = ["first", "0x100", 4, 1, 1, 0, False]
        reference = [SELECTED, "0x0", 0, 1, 0, 0, True]
        last = ["last", "0x201", 8, 2, 2, 0, False]
        expected = [first, reference, last]
        path = Path("early-context.o")
        with patch("tools.got_build.ElfFile.load", return_value=loaded(expected)):
            _metadata_object(path, expected)
        cases = {"retail definition": [first, [SELECTED, "0x36b44d", 1240, 1, 2, 0, False], last],
                 "function import": [first, [SELECTED, "0x0", 0, 1, 2, 0, True], last],
                 "dropped": [first, last], "reordered": [reference, first, last]}
        for label, rows in cases.items():
            with self.subTest(label), patch("tools.got_build.ElfFile.load", return_value=loaded(rows)):
                with self.assertRaisesRegex(ValueError, "metadata public"):
                    _metadata_object(path, expected)

    def test_linker_script_never_names_the_unit_object_as_a_plain_file(self):
        # A quoted or bare file name in a SECTIONS input statement makes GNU ld
        # load that object while reading the script, ahead of the metadata and
        # seeds, which reorders hash-chained GOT slots (_ZTV7Molotov and
        # _ZTV10HitWarning at 0x675e1c/0x675e20). Every unit input must be a
        # wildcard pattern so the object loads at its command-line position.
        extras = [{"name": "x", "address": 0x100, "size": 4, "section": ".text.x"}]
        script = g.render_script({".text." + SELECTED: 0x36b44c}, spec()["local_rodata"],
                                 "selected.o", extras)
        unit_lines = [line for line in script.splitlines() if "elected.o" in line]
        self.assertEqual(len(unit_lines), 3)
        for line in unit_lines:
            self.assertIn("{ [s]elected.o(", line)
            self.assertNotIn('"selected.o"', line)
            self.assertNotIn("{ selected.o(", line)
        for bad in ("dir/selected.o", "selected o", "*.o", 'a"b.o', "$sel.o", "sel)ected.o"):
            with self.assertRaisesRegex(ValueError, "plain file name"):
                g.render_script({}, {}, bad)

    def test_unit_pattern_is_a_wildcard_matching_only_the_unit_object(self):
        import fnmatch
        pattern = g.unit_pattern("selected.o")
        self.assertEqual(pattern, "[s]elected.o")
        self.assertTrue(any(c in pattern for c in "*?["))
        self.assertTrue(fnmatch.fnmatchcase("selected.o", pattern))
        for other in ("xselected.o", "selected.oo", "Selected.o", "global-seed.o",
                      "early-context.o", "late-context.o", "elected.o"):
            self.assertFalse(fnmatch.fnmatchcase(other, pattern), other)

    def test_linked_unit_sections_must_exist_at_their_address_and_size(self):
        class Sec:
            def __init__(self, name, addr, size):
                self.name, self.sh_addr, self.sh_size = name, addr, size

        class Img:
            def __init__(self, *sections):
                self.sections = list(sections)

            def sections_named(self, name):
                return [s for s in self.sections if s.name == name]

        placements = {".text.a": 0x1000, ".text.b": 0x2000}
        rodata = {".rodata.s": {"address": "0x3000", "size": 8, "sha256": "0" * 64}}
        extras = [{"name": "x", "address": 0x4000, "size": 4, "section": ".text.x"}]
        compiled = Img(Sec(".text.a", 0, 20), Sec(".text.b", 0, 24), Sec(".rodata.s", 0, 8),
                       Sec(".text.x", 0, 4))
        good = [Sec(".sel0", 0x1000, 20), Sec(".sel1", 0x2000, 24), Sec(".lro0", 0x3000, 8),
                Sec(".ext0", 0x4000, 4)]
        g.validate_linked_unit_sections(Img(*good), compiled, placements, rodata, extras)
        cases = {
            "missing": good[1:],
            "duplicate": good + [Sec(".sel0", 0x1000, 20)],
            "address": [Sec(".sel0", 0x1004, 20), *good[1:]],
            "size": [good[0], good[1], Sec(".lro0", 0x3000, 4), good[3]],
            "extra size": [*good[:3], Sec(".ext0", 0x4000, 0)],
        }
        for label, sections in cases.items():
            with self.subTest(label), self.assertRaisesRegex(ValueError, "unit output section"):
                g.validate_linked_unit_sections(Img(*sections), compiled, placements, rodata, extras)
        with self.assertRaisesRegex(ValueError, "unit output section"):
            g.validate_linked_unit_sections(Img(*good), Img(*compiled.sections[1:]),
                                            placements, rodata, extras)


RODATA = bytes(range(60))


def small_unit():
    unit = spec()
    unit["external_functions"] = {k: v for k, v in unit["external_functions"].items()
                                  if k in ("_Z11CustomAllocjPKcii", "__aeabi_fmul")}
    unit["external_globals"] = {"_ZN9CarSounds24s_onOffFadingInitializedE":
                                unit["external_globals"]["_ZN9CarSounds24s_onOffFadingInitializedE"]}
    unit["local_rodata"][".rodata.str1.4"]["sha256"] = digest(RODATA)
    return unit


def relocs_for(obj):
    return [rel(0, 10, obj.index("_Z11CustomAllocjPKcii")), rel(4, 10, obj.index("__aeabi_fmul")),
            rel(8, 10, obj.index(SELECTED)), rel(12, 25, obj.index("_GLOBAL_OFFSET_TABLE_")),
            rel(16, 26, obj.index("_ZN9CarSounds24s_onOffFadingInitializedE")),
            rel(20, 24, obj.index(".LC0"))]


class GenericGotObjectTests(unittest.TestCase):
    def unit(self):
        return small_unit()

    def relocs(self, obj):
        return relocs_for(obj)

    def analyze(self, obj, relocs, unit=None):
        with patch.object(g, "relocations", lambda elf: iter(relocs)):
            return g.analyze_object(obj.elf, unit or self.unit())

    def test_accepts_each_proven_relocation_kind(self):
        obj = SyntheticObject()
        kinds = [row["kind"] for row in self.analyze(obj, self.relocs(obj))["sites"]]
        self.assertEqual(kinds, ["thumb", "plt", "selected", "gotpc", "got", "gotoff"])

    def test_rejects_unproven_object_shapes(self):
        obj = SyntheticObject()
        base = self.relocs(obj)
        cases = {
            "unsupported relocation type": base + [rel(24, 2, obj.index("__aeabi_fmul"))],
            "GOT reference to undeclared": base[:4] + [rel(16, 26, obj.index("__aeabi_fmul"))] + base[5:],
            "call to undeclared": base + [rel(24, 10, obj.index("_ZN9CarSounds24s_onOffFadingInitializedE"))],
            "GOTOFF target": base[:5] + [rel(20, 24, obj.index("__aeabi_fmul"))],
            "not all called": base[1:],
            "not all GOT-referenced": base[:4] + base[5:],
            "outside selected code": base + [rel(0, 10, obj.index("__aeabi_fmul"), target=2)],
            "crosses its extent": base + [rel(62, 10, obj.index("__aeabi_fmul"))],
        }
        for message, relocs in cases.items():
            with self.subTest(message=message), self.assertRaisesRegex(ValueError, message):
                self.analyze(obj, relocs)
        extra = SyntheticObject(extra_symbols=[Symbol("_ZN5Other3fooEv", 1, 4, 0x12, 0, 1)])
        with self.assertRaisesRegex(ValueError, "outside the selected set"):
            self.analyze(extra, self.relocs(extra))
        short = SyntheticObject(rodata_size=56)
        with self.assertRaisesRegex(ValueError, "differs from its declaration"):
            self.analyze(short, self.relocs(short))
        nonzero = SyntheticObject(body=bytes(16) + b"\x04\0\0\0" + bytes(44))
        with self.assertRaisesRegex(ValueError, "GOT reference"):
            self.analyze(nonzero, self.relocs(nonzero))


class FakeLinked:
    def __init__(self, words):
        self.words = words

    def read_at(self, place, size):
        if place in self.words:
            return self.words[place]
        raise AssertionError(hex(place))


class GenericGotLinkedTests(unittest.TestCase):
    START = 0x36b44c

    def setUp(self):
        self.unit = small_unit()
        obj = SyntheticObject()
        self.obj = obj
        body = bytearray(64)
        struct.pack_into("<I", body, 12, 0x39A)
        relocs = relocs_for(obj)
        obj.elf.data = bytes(body) + obj.rodata
        with patch.object(g, "relocations", lambda elf: iter(relocs)):
            self.analysis = g.analyze_object(obj.elf, self.unit)

    def words(self, **changes):
        s = self.START
        words = {
            s: bl(s, 0x281520), s + 4: bl(s + 4, 0x27f18c, exchange=True), s + 8: bl(s + 8, s),
            s + 12: struct.pack("<I", (g.GOT_ORIGIN + 0x39A - (s + 12)) & 0xFFFFFFFF),
            s + 16: struct.pack("<I", 0x67649c - g.GOT_ORIGIN),
            s + 20: struct.pack("<I", (0x5c5040 - g.GOT_ORIGIN) & 0xFFFFFFFF),
        }
        words.update(changes)
        return words

    def prove(self, words, rodata_bytes=None):
        linked = FakeLinked(words)
        linked.words[0x5c5040] = rodata_bytes or RODATA
        with patch("tools.thumb_calls.validate_plt") as plt:
            evidence = g.validate_linked_sites(linked, self.analysis, self.unit, {".text." + SELECTED: self.START})
        plt.assert_called_once()
        return evidence

    def test_each_relocation_is_tied_to_its_declared_target(self):
        evidence = self.prove(self.words())
        self.assertEqual(len(evidence), 6)

    def test_any_misresolved_relocation_is_rejected(self):
        s = self.START
        cases = {
            "CustomAlloc": {s: bl(s, 0x281524)},
            "__aeabi_fmul": {s + 4: bl(s + 4, 0x27f18c)},
            SELECTED: {s + 8: bl(s + 8, s + 2)},
            "GOT base": {s + 12: struct.pack("<I", 0)},
            "declared slot": {s + 16: struct.pack("<I", 0x67649c - g.GOT_ORIGIN + 4)},
            "GOTOFF": {s + 20: struct.pack("<I", 0)},
        }
        for message, change in cases.items():
            with self.subTest(message=message), self.assertRaisesRegex(ValueError, message):
                self.prove(self.words(**{}) | change)
        with self.assertRaisesRegex(ValueError, "local read-only bytes"):
            self.prove(self.words(), bytes(60))

    def test_branch_decoder_matches_retail_encodings(self):
        # Retail CarSounds::Init: 36b516 bl 281520 and 36b6ae blx 27ed90.
        self.assertEqual(g._branch(struct.unpack("<HH", bytes.fromhex("16f703f8")), 0x36b516), ("bl", 0x281520))
        self.assertEqual(g._branch(struct.unpack("<HH", bytes.fromhex("13f770eb")), 0x36b6ae), ("blx", 0x27ed90))


ARM_ENTRY = {"address": "0x27f18c", "size": 140, "sha256": "ab" * 32, "mode": "arm"}


def arm_unit():
    """small_unit with __aeabi_fmul re-declared as an ARM-mode callee (reached by BLX)."""
    unit = small_unit()
    unit["external_functions"]["__aeabi_fmul"] = dict(ARM_ENTRY)
    return unit


class GenericGotArmExternalTests(unittest.TestCase):
    """ARM-mode externals reached by a Thumb BLX (misc-1 nativeGetInfo -> get_info 0x5792d0)."""

    START = GenericGotLinkedTests.START

    def test_spec_accepts_closed_word_aligned_arm_binding_and_keeps_order(self):
        unit = arm_unit()
        bindings = g.external_bindings(unit)
        self.assertEqual(list(bindings), list(unit["external_functions"]))
        self.assertEqual(bindings["__aeabi_fmul"], ARM_ENTRY)
        self.assertNotIn("mode", bindings["_Z11CustomAllocjPKcii"])
        g.validate_spec(unit)

    def test_spec_rejects_malformed_arm_bindings(self):
        cases = {
            "odd address": {**ARM_ENTRY, "address": "0x27f18d"},
            "half-word address": {**ARM_ENTRY, "address": "0x27f18e"},
            "decimal address": {**ARM_ENTRY, "address": "2617740"},
            "other mode": {**ARM_ENTRY, "mode": "thumb"},
            "extra key": {**ARM_ENTRY, "plt_got": "0x673be4"},
            "missing hash": {k: v for k, v in ARM_ENTRY.items() if k != "sha256"},
            "bad size": {**ARM_ENTRY, "size": 0},
        }
        for label, entry in cases.items():
            unit = arm_unit()
            unit["external_functions"]["__aeabi_fmul"] = entry
            with self.subTest(label), self.assertRaises(ValueError):
                g.external_bindings(unit)
        unit = small_unit()
        unit["external_functions"]["__aeabi_fmul"] = {
            k: v for k, v in ARM_ENTRY.items() if k != "mode"} | {"address": "0x27f18c"}
        with self.assertRaisesRegex(ValueError, "Thumb symbol address"):
            g.external_bindings(unit)

    def analysis(self):
        obj = SyntheticObject()
        relocs = relocs_for(obj)
        body = bytearray(64)
        struct.pack_into("<I", body, 12, 0x39A)
        obj.elf.data = bytes(body) + obj.rodata
        with patch.object(g, "relocations", lambda elf: iter(relocs)):
            return g.analyze_object(obj.elf, arm_unit())

    def test_call_to_arm_binding_is_classified_arm(self):
        kinds = [row["kind"] for row in self.analysis()["sites"]]
        self.assertEqual(kinds, ["thumb", "arm", "selected", "gotpc", "got", "gotoff"])

    def prove(self, change=None):
        s = self.START
        words = {
            s: bl(s, 0x281520), s + 4: bl(s + 4, 0x27f18c, exchange=True), s + 8: bl(s + 8, s),
            s + 12: struct.pack("<I", (g.GOT_ORIGIN + 0x39A - (s + 12)) & 0xFFFFFFFF),
            s + 16: struct.pack("<I", 0x67649c - g.GOT_ORIGIN),
            s + 20: struct.pack("<I", (0x5c5040 - g.GOT_ORIGIN) & 0xFFFFFFFF),
            0x5c5040: RODATA,
        }
        words.update(change or {})
        with patch("tools.thumb_calls.validate_plt") as plt:
            evidence = g.validate_linked_sites(FakeLinked(words), self.analysis(), arm_unit(),
                                               {".text." + SELECTED: s})
        plt.assert_not_called()
        return evidence

    def test_linked_call_must_be_blx_to_the_arm_address(self):
        self.assertEqual(len(self.prove()), 6)
        s = self.START
        for label, change in {"BL instead of BLX": {s + 4: bl(s + 4, 0x27f18c)},
                              "other target": {s + 4: bl(s + 4, 0x27f190, exchange=True)}}.items():
            with self.subTest(label), self.assertRaisesRegex(ValueError, "__aeabi_fmul"):
                self.prove(change)

    def fake_retail(self, *, thumb=False, mapping="$a", size=8, section=".text"):
        code = bytes(range(8))
        address = 0x5792d0
        sections = [Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0),
                    Section(1, section, 1, 6, address, 0, len(code), 0, 0, 4, 0)]
        symbols = [Symbol("", 0, 0, 0, 0, 0),
                   Symbol(mapping, address, 0, 0, 0, 1),
                   Symbol("get_info", address | int(thumb), size, 0x12, 0, 1)]
        elf = ElfFile("retail.so", code, 3, 40, 0, 0x05000002, sections, symbols)
        entry = {"address": hex(address), "size": 8, "sha256": digest(code), "mode": "arm"}
        return elf, entry

    def test_retail_arm_binding_requires_arm_symbol_mapping_size_and_bytes(self):
        elf, entry = self.fake_retail()
        g.validate_arm_binding(elf, "get_info", entry)
        cases = {"Thumb mapping": self.fake_retail(mapping="$t"),
                 "size": self.fake_retail(size=4),
                 "section": self.fake_retail(section=".plt")}
        for label, (bad, bad_entry) in cases.items():
            with self.subTest(label), self.assertRaises(ValueError):
                g.validate_arm_binding(bad, "get_info", bad_entry)
        with self.assertRaises(ValueError):
            g.validate_arm_binding(elf, "get_info", {**entry, "sha256": "0" * 64})
        thumb, thumb_entry = self.fake_retail(thumb=True)
        with self.assertRaises(ValueError):
            g.validate_arm_binding(thumb, "get_info", thumb_entry)

    def test_retail_arm_binding_must_be_relocation_free(self):
        elf, entry = self.fake_retail()
        with patch.object(g, "assert_relocation_free") as free:
            g.validate_arm_binding(elf, "get_info", entry)
        free.assert_called_once()
        self.assertIs(free.call_args.args[0], elf)
        self.assertEqual(free.call_args.args[1].name, "get_info")
        error = ValueError("get_info: relocation touches symbol at 0x5792d4")
        with patch.object(g, "assert_relocation_free", side_effect=error), \
                self.assertRaisesRegex(ValueError, "relocation touches"):
            g.validate_arm_binding(elf, "get_info", entry)

    def test_linked_unit_must_not_contain_interworking_glue(self):
        def linked(*names):
            sections = [Section(i, n, 1, 6, 0, 0, 0, 0, 0, 4, 0) for i, n in enumerate(("",) + names)]
            return ElfFile("linked.elf", b"", 3, 40, 0, 0x05000002, sections, [])
        g.validate_no_interworking_glue(linked(".text", ".got", ".text.glue_like"))
        for glue in (".glue_7", ".glue_7t"):
            with self.subTest(glue), self.assertRaisesRegex(ValueError, "interworking glue section.*" + glue):
                g.validate_no_interworking_glue(linked(".text", glue))


if __name__ == "__main__":
    unittest.main()


D0 = "_ZN14TransformationD0Ev"
D1 = "_ZN14TransformationD1Ev"
D2 = "_ZN14TransformationD2Ev"


def destructor_unit():
    return {"source": "src/game/characters/Transformation.cpp", "verification_mode": g.MODE,
            "flags": ["-O2", "-mthumb", "-fPIC"], "symbols": {D0: {"kind": "code", "address": "0x32fc75"}},
            "external_functions": {"_ZdlPv": {"address": "0x281425", "size": 10, "sha256": "1" * 64}},
            "extra_definitions": [D1, D2]}


class DestructorObject:
    """D0 calls D1 (extra) and operator delete; D1/D2 are uncredited extras."""

    def __init__(self, d1_size=32, extra_symbols=(), d0_section=18):
        self.sections = [
            Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0),
            Section(1, ".text." + D0, 1, 6, 0, 0, d0_section, 0, 0, 4, 0),
            Section(2, ".text." + D1, 1, 6, 0, 18, d1_size, 0, 0, 4, 0),
            Section(3, ".text." + D2, 1, 6, 0, 18 + d1_size, 32, 0, 0, 4, 0),
        ]
        self.symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol(D0, 1, 18, 0x12, 0, 1),
                        Symbol(D1, 1, d1_size, 0x12, 0, 2), Symbol(D2, 1, 32, 0x12, 0, 3),
                        Symbol("_ZdlPv", 0, 0, 0x10, 0, 0), Symbol("_ZN11LevelObjectD2Ev", 0, 0, 0x10, 0, 0),
                        *extra_symbols]
        self.elf = ElfFile("d.o", bytes(18 + d1_size + 32), 1, 40, 0, 0x05000000, self.sections, self.symbols)
        names = [s.name for s in self.symbols]
        self.relocs = [rel(4, 10, names.index(D1)), rel(10, 10, names.index("_ZdlPv")),
                       rel(12, 10, names.index("_ZN11LevelObjectD2Ev"), target=2),
                       rel(12, 10, names.index("_ZN11LevelObjectD2Ev"), target=3)]

    def analyze(self, unit=None, relocs=None):
        with patch.object(g, "relocations", lambda elf: iter(self.relocs if relocs is None else relocs)):
            return g.analyze_object(self.elf, unit or destructor_unit())


class GenericGotExtraDefinitionTests(unittest.TestCase):
    def test_spec_requires_unselected_retail_globals(self):
        g.validate_spec(destructor_unit())
        for extras in ([D2, D1], [D1, D1], [], [D0], ["_Z9NotInRetailv"], [D1, "_ZdlPv"]):
            unit = destructor_unit()
            unit["extra_definitions"] = extras
            with self.subTest(extras=extras), self.assertRaises(ValueError):
                g.validate_spec(unit)
        fields = g.record_fields(destructor_unit())
        self.assertEqual(fields["extra_definitions"], [D1, D2])
        record = dict(fields)
        del record["extra_definitions"]
        with self.assertRaisesRegex(ValueError, "verification record"):
            g.check_record(destructor_unit(), record)

    def test_extras_are_placed_at_retail_addresses_and_calls_tied_to_them(self):
        obj = DestructorObject()
        analysis = obj.analyze()
        self.assertEqual([(e["name"], hex(e["address"])) for e in analysis["extras"]],
                         [(D1, "0x32fc54"), (D2, "0x32fc88")])
        self.assertEqual([row["kind"] for row in analysis["sites"]], ["extra", "thumb"])
        self.assertEqual(analysis["extra_relocations"], 2)
        script = g.render_script({".text." + D0: 0x32fc74}, {}, "selected.o", analysis["extras"])
        self.assertIn(f' .ext0 0x32fc54 : {{ [s]elected.o(.text.{D1}) }}', script)
        self.assertLess(script.index(".ext0"), script.index(".sel0"))
        self.assertLess(script.index(".sel0"), script.index(".ext1"))
        g.check_spans(obj.elf, destructor_unit(), analysis)
        words = {0x32fc74 + 4: bl(0x32fc78, 0x32fc54), 0x32fc74 + 10: bl(0x32fc7e, 0x281424)}
        g.validate_linked_sites(FakeLinked(words), analysis, destructor_unit(), {".text." + D0: 0x32fc74})
        words[0x32fc78] = bl(0x32fc78, 0x32fc58)
        with self.assertRaisesRegex(ValueError, D1):
            g.validate_linked_sites(FakeLinked(words), analysis, destructor_unit(), {".text." + D0: 0x32fc74})

    def test_undeclared_or_overlapping_extras_are_rejected(self):
        unit = destructor_unit()
        unit["extra_definitions"] = [D1]
        with self.assertRaisesRegex(ValueError, "outside the selected set"):
            DestructorObject().analyze(unit)
        oversized = DestructorObject(d1_size=34)
        # got-tools-v3.5: an extra larger than retail is accepted only behind a selected thunk.
        with self.assertRaisesRegex(ValueError, "only as the target of a selected thunk"):
            oversized.analyze()
        shared = DestructorObject(extra_symbols=[Symbol("_ZN5Other3fooEv", 9, 4, 0x12, 0, 2)])
        unit = destructor_unit()
        rows = {**g.retail_definition_rows(), "_ZN5Other3fooEv": ["_ZN5Other3fooEv", "0x9", 4, 1, 2, 0, False]}
        with patch.object(g, "retail_definition_rows", lambda root=None: rows):
            unit["extra_definitions"] = sorted([D1, D2, "_ZN5Other3fooEv"])
            with self.assertRaisesRegex(ValueError, "own allocated section"):
                shared.analyze(unit)

    def test_extra_must_link_exactly_at_retail_address(self):
        analysis = DestructorObject().analyze()
        text = Section(1, ".ext0", 1, 6, 0x32fc54, 0, 32, 0, 0, 4, 0)
        good = ElfFile("l", b"", 3, 40, 0, 0, [Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0), text,
                       Section(2, ".ext1", 1, 6, 0x32fc88, 0, 32, 0, 0, 4, 0)],
                       [Symbol(D1, 0x32fc55, 32, 0x12, 0, 1), Symbol(D2, 0x32fc89, 32, 0x12, 0, 2)])
        g.validate_linked_extras(good, analysis["extras"])
        good.symbols[0] = Symbol(D1, 0x32fc57, 32, 0x12, 0, 1)
        with self.assertRaisesRegex(ValueError, "retail address"):
            g.validate_linked_extras(good, analysis["extras"])


class GenericGotHardeningTests(unittest.TestCase):
    def test_flags_are_allowlisted(self):
        g.check_flags(spec()["flags"] + ["-DNDEBUG", "-DLEVEL=2", "-Wall", "-Isrc/game", "-Os", "-fstack-protector"])
        for flag in ("-x", "assembler", "-xassembler", "-B/tmp", "-specs=x", "-include", "-includefoo.h",
                     "-Wa,-defsym,x=1", "-Wl,--defsym", "-Wp,-include", "-Wa", "-fplugin=x.so",
                     "-fplugin-arg-x", "-I/tmp", "-Isrc/../x", "-I..", "-Iinclude", "-save-temps",
                     "-o", "-c", "-E", "--param", "-DX;", "src/x.c", "@file", "-iquote", "-imacros"):
            with self.subTest(flag=flag), self.assertRaises(ValueError):
                g.check_flags([flag])
        unit = spec()
        unit["flags"] = unit["flags"] + ["-Wa,-mthumb"]
        with self.assertRaisesRegex(ValueError, "not allowed"):
            g.validate_spec(unit)

    def test_inline_assembly_is_rejected_in_source_and_reached_headers(self):
        import tempfile
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            (root / "src/inc").mkdir(parents=True)
            unit = {"source": "src/unit.cpp", "flags": ["-Isrc/inc"]}
            (root / "src/unit.cpp").write_text('#include "clean.h"\nint f() { return 1; }\n')
            (root / "src/inc/clean.h").write_text("int g();\n")
            g.check_source(unit, root)
            for text in ("int f() { asm(\"nop\"); }", "void f() { __asm__ volatile(\"\"); }", "__asm { }"):
                (root / "src/unit.cpp").write_text(text)
                with self.subTest(text=text), self.assertRaisesRegex(ValueError, "inline assembly|asm label"):
                    g.check_source(unit, root)
            (root / "src/unit.cpp").write_text('#include "dirty.h"\n')
            (root / "src/inc/dirty.h").write_text('#define NOP __asm__("nop")\n')
            with self.assertRaisesRegex(ValueError, "inline assembly"):
                g.check_source(unit, root)
            (root / "src/unit.cpp").write_text("int f() { return 1; }\n")
            with self.assertRaises(ValueError):
                g.check_source({"source": "src/missing.cpp", "flags": []}, root)

    def test_record_key_set_is_exact(self):
        unit = spec()
        record = {"origin": "game", "section": ".text", "size": 1240, "sha256": "0" * 64, **g.record_fields(unit)}
        g.check_record(unit, record)
        for change in ({"extra": 1}, {"extra_definitions": ["x"]}):
            with self.subTest(change=change), self.assertRaisesRegex(ValueError, "verification record"):
                g.check_record(unit, {**record, **change})
        partial = dict(record)
        del partial["origin"]
        with self.assertRaisesRegex(ValueError, "verification record"):
            g.check_record(unit, partial)

    def test_context_cache_is_keyed_by_toolchain_and_replaced_atomically(self):
        import tempfile
        calls = []

        def fake_tool(kind, *args, cwd=None, **kwargs):
            calls.append((kind, args))
            if "-dumpversion" in args:
                return type("R", (), {"stdout": "4.4.0\n"})
            if "--version" in args:
                return type("R", (), {"stdout": "GNU assembler (GNU Binutils) 2.19\nmore\n"})
            Path(cwd, args[args.index("-o") + 1]).write_bytes(b"obj" + str(len(calls)).encode())

        identity = g.toolchain_identity(fake_tool)
        self.assertEqual(identity, ["4.4.0", "GNU assembler (GNU Binutils) 2.19"])
        with tempfile.TemporaryDirectory() as temporary:
            directory, cache = Path(temporary, "w"), Path(temporary, "cache")
            directory.mkdir()
            first = g._cached(fake_tool, directory, cache, "s.c", "gcc", "int x;", ["-O0"], identity).read_bytes()
            again = g._cached(fake_tool, directory, cache, "s.c", "gcc", "int x;", ["-O0"], identity).read_bytes()
            other = g._cached(fake_tool, directory, cache, "s.c", "gcc", "int x;", ["-O0"],
                              ["4.4.0", "GNU assembler 2.20"]).read_bytes()
            self.assertEqual(first, again)
            self.assertNotEqual(first, other)
            self.assertEqual(sorted(p.suffix for p in cache.iterdir()), [".o", ".o"])

        def wrong_gcc(kind, *args, **kwargs):
            return type("R", (), {"stdout": "4.6.3\n" if "-dumpversion" in args else "as\n"})
        with self.assertRaisesRegex(ValueError, "4.4.0"):
            g.toolchain_identity(wrong_gcc)

    def test_selected_section_may_carry_only_sub_word_alignment_padding(self):
        padded = DestructorObject(d0_section=20)
        analysis = padded.analyze()
        spans = g.check_spans(padded.elf, destructor_unit(), analysis)
        self.assertIn((0x32fc74, 0x32fc88, ".text." + D0), spans)
        with self.assertRaisesRegex(ValueError, "own function section"):
            DestructorObject(d0_section=22).analyze()
        with self.assertRaisesRegex(ValueError, "overlaps"):
            g.check_spans(DestructorObject(d0_section=21).elf, destructor_unit(), DestructorObject(d0_section=21).analyze())


class GenericGotPreprocessorTests(unittest.TestCase):
    """Bypasses of the textual check are caught on the unit's own preprocessor output."""

    def fake_tool(self, expanded, deps):
        root = g.ROOT.resolve()

        def tool(kind, *args, **kwargs):
            self.assertEqual(kind, "gcc")
            if "-E" in args:
                self.assertIn("-P", args)
                return type("R", (), {"stdout": expanded})
            if "-print-search-dirs" in args:
                return type("R", (), {"stdout": "install: C:/tc/lib/gcc/arm-eabi/4.4.0/\nprograms: =x\n"})
            if "-M" in args:
                listed = " \\\n  ".join(str(p) for p in deps)
                return type("R", (), {"stdout": f"unit.o: {root / 'src/game/u.cpp'} \\\n  {listed}\n"})
            self.fail(args)
        return tool

    def unit(self):
        return {"source": "src/game/u.cpp", "flags": ["-O2", "-fpic"]}

    def test_clean_unit_with_toolchain_and_src_headers_passes(self):
        root = g.ROOT.resolve()
        deps = [root / "src/game/inc/a.h", "/cygdrive/c/tc/lib/gcc/arm-eabi/4.4.0/include/stddef.h"]
        tool = self.fake_tool('const char* s = "asm"; char c = \'a\'; int f() { return 0; }', deps)
        found = g.check_compiled_inputs(self.unit(), tool)
        self.assertIn(Path("C:/tc/lib/gcc/arm-eabi/4.4.0/include/stddef.h").resolve(), found)

    def test_macro_definition_naming_asm_is_rejected(self):
        for flag in ("-DX=asm", "-DX=__asm__", "-Dasm=y", "-DNOP=__asm"):
            with self.subTest(flag=flag), self.assertRaisesRegex(ValueError, "inline assembly"):
                g.check_flags([flag])
        g.check_flags(["-DX=plasma", "-DASM_OFF=1"])

    def test_comment_markers_inside_literals_do_not_hide_asm(self):
        # A "/*" or "//" inside a string must not open a comment that blanks real code.
        for text in ('typedef char t1[sizeof("/*")];\nvoid f(){ __asm__("bx lr"); }\n'
                     'typedef char t2[sizeof("*/")];\n',
                     'typedef char t1[sizeof("//")]; void f(){ __asm__("bx lr"); }\n',
                     "char c = '\"'; void f(){ __asm__(\"bx lr\"); } char d = '\"';\n"):
            with self.subTest(text=text), self.assertRaisesRegex(ValueError, "inline assembly|asm label"):
                g.asm_labels(text)
        tool = self.fake_tool('typedef char t[sizeof("/*")]; void f() { asm("nop"); } char u[] = "*/";', [])
        with self.assertRaisesRegex(ValueError, "inline assembly"):
            g.check_compiled_inputs(self.unit(), tool)

    def test_precompiled_headers_are_rejected(self):
        root = g.ROOT.resolve()
        for dep in (root / "src/game/inc/foo.h.gch", root / "src/game/inc/foo.h.gch/a.gch"):
            tool = self.fake_tool("int f();", [dep])
            with self.subTest(dep=dep), self.assertRaisesRegex(ValueError, "precompiled"):
                g.check_compiled_inputs(self.unit(), tool)
        for flag in ("-fpch-preprocess", "-fpch-deps"):
            with self.subTest(flag=flag), self.assertRaises(ValueError):
                g.check_flags([flag])

    def test_preprocessor_evasion_flags_are_rejected(self):
        for flag in ("-fdirectives-only", "-fpreprocessed", "-finput-charset=UTF-16LE",
                     "-fextended-identifiers", "-fexec-charset=UTF-8"):
            with self.subTest(flag=flag), self.assertRaises(ValueError):
                g.check_flags([flag])

    def test_token_pasted_asm_is_rejected_after_preprocessing(self):
        # e.g. #define P(a,b) a##b  P(as,m)("nop");
        tool = self.fake_tool('void f() { asm("nop"); }', [])
        with self.assertRaisesRegex(ValueError, "preprocessed unit contains inline assembly"):
            g.check_compiled_inputs(self.unit(), tool)
        tool = self.fake_tool("void f() { __asm__ volatile(\"\"); }", [])
        with self.assertRaisesRegex(ValueError, "preprocessed unit contains inline assembly"):
            g.check_compiled_inputs(self.unit(), tool)

    def test_inputs_outside_src_are_rejected(self):
        # angle include, quoted include outside src/ and computed #include all surface in gcc -M.
        root = g.ROOT.resolve()
        for dep in (root / "include/evil.h", root / "src/../tools/x.h", "C:/Windows/evil.h",
                    "/cygdrive/d/other/evil.h"):
            tool = self.fake_tool("int f();", [dep])
            with self.subTest(dep=dep), self.assertRaisesRegex(ValueError, "outside src/"):
                g.check_compiled_inputs(self.unit(), tool)

    def test_dependency_rule_parsing(self):
        paths = g.dependency_paths("u.o: C:/a/u.cpp \\\r\n C:/a/b\\ c.h /cygdrive/c/x.h\n")
        self.assertEqual(paths, [Path("C:/a/u.cpp").resolve(), Path("C:/a/b c.h").resolve(),
                                 Path("C:/x.h").resolve()])


THUNK, DRAW = "_ZThn4_NK10HudElement4drawEv", "_ZNK10HudElement4drawEv"
THUNK_BYTES = bytes.fromhex("08c09fe50cc08fe0040040e21cff2fe1050000007047c046")


def thunk_unit():
    return {"source": "src/game/hud/AnalogStick.cpp", "verification_mode": g.MODE,
            "flags": ["-O2", "-mthumb", "-fpic"],
            "symbols": {THUNK: {"kind": "code", "address": "0x2b8358"},
                        DRAW: {"kind": "code", "address": "0x2b836d"}}}


class ThunkObject:
    """GCC COMDAT: ARM thunk (0..20) then the Thumb inline body (20..22) plus one nop."""

    def __init__(self, section_name=".text." + DRAW, draw_value=21, alias_value=21, size=24):
        self.sections = [Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0),
                         Section(1, section_name, 1, 0x206, 0, 0, size, 0, 0, 4, 0)]
        self.symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol(".LTHUNK0", alias_value, 2, 0x02, 0, 1),
                        Symbol(THUNK, 0, 20, 0x22, 0, 1), Symbol(DRAW, draw_value, 2, 0x22, 0, 1)]
        self.elf = ElfFile("t.o", THUNK_BYTES[:size].ljust(size, b"\0"), 1, 40, 0, 0x05000000,
                           self.sections, self.symbols)

    def analyze(self, relocs=None):
        sites = [rel(16, 3, 1)] if relocs is None else relocs
        with patch.object(g, "relocations", lambda elf: iter(sites)):
            return g.analyze_object(self.elf, thunk_unit())


class GenericGotThunkTests(unittest.TestCase):
    def test_comdat_thunk_and_body_share_one_placed_section(self):
        analysis = ThunkObject().analyze()
        self.assertEqual(analysis["sections"], {".text." + DRAW: 0x2b8358})
        self.assertEqual(analysis["starts"], {THUNK: 0x2b8358, DRAW: 0x2b836c})
        (site,) = analysis["sites"]
        self.assertEqual((site["function"], site["offset"], site["kind"], site["target_address"], site["thumb"]),
                         (THUNK, 16, "rel32", 0x2b836c, 1))
        placements = {".text." + DRAW: 0x2b8358}
        # GNU ld: ((S + A) | T) - P = ((0x2b836c + 5) | 1) - 0x2b8368 = 9, the retail literal.
        g.validate_linked_sites(FakeLinked({0x2b8368: struct.pack("<I", 9)}), analysis, thunk_unit(), placements)
        for wrong in (10, 5, 0):
            with self.subTest(word=wrong), self.assertRaisesRegex(ValueError, "PC-relative literal"):
                g.validate_linked_sites(FakeLinked({0x2b8368: struct.pack("<I", wrong)}), analysis,
                                        thunk_unit(), placements)
        with self.assertRaisesRegex(ValueError, "placements differ"):
            g.validate_linked_sites(FakeLinked({}), analysis, thunk_unit(), {".text." + DRAW: 0x2b8354})

    def test_shared_sections_must_tile_and_be_named_after_a_member(self):
        for kwargs, message in (({"draw_value": 25}, "placement disagrees"),
                                ({"section_name": ".text.other"}, "own function section"),
                                ({"size": 28}, "own function section")):
            with self.subTest(**kwargs), self.assertRaisesRegex(ValueError, message):
                ThunkObject(**kwargs).analyze()
        unit = thunk_unit()
        unit["symbols"][DRAW]["address"] = "0x2b8371"
        with patch.object(g, "relocations", lambda elf: iter([rel(16, 3, 1)])), \
                self.assertRaisesRegex(ValueError, "placement disagrees"):
            g.analyze_object(ThunkObject().elf, unit)

    def test_rel32_only_to_selected_or_extra_functions(self):
        obj = ThunkObject()
        obj.symbols.append(Symbol("_Z5otherv", 0, 0, 0x12, 0, 0))
        with self.assertRaisesRegex(ValueError, "REL32 must reference"):
            obj.analyze([rel(16, 3, 4)])
        obj = ThunkObject()
        obj.symbols[1] = Symbol(".LTHUNK0", 21, 2, 0x01, 0, 1)  # object, not function
        with self.assertRaisesRegex(ValueError, "REL32 must reference"):
            obj.analyze()
        with self.assertRaisesRegex(ValueError, "padding"):
            ThunkObject().analyze([rel(22, 3, 1)])

    def test_thumb_call_to_local_alias_of_selected_function(self):
        # Virtual thunks call the destructor through GCC's local .LTHUNKn alias.
        unit = thunk_unit()
        obj = ThunkObject()
        # BL at thunk offset 0 (pretend Thumb) to the local alias of DRAW.
        with patch.object(g, "relocations", lambda elf: iter([rel(0, 10, 1)])):
            analysis = g.analyze_object(obj.elf, unit)
        (site,) = analysis["sites"]
        self.assertEqual((site["kind"], site["target_address"], site["thumb"]), ("local", 0x2b836c, 1))
        placements = {".text." + DRAW: 0x2b8358}
        g.validate_linked_sites(FakeLinked({0x2b8358: bl(0x2b8358, 0x2b836c)}), analysis, unit, placements)
        with self.assertRaisesRegex(ValueError, "resolved to"):
            g.validate_linked_sites(FakeLinked({0x2b8358: bl(0x2b8358, 0x2b8370)}), analysis, unit, placements)
        obj.symbols[1] = Symbol(".LTHUNK0", 21, 2, 0x02, 0, 0)  # undefined section: not a local definition
        with patch.object(g, "relocations", lambda elf: iter([rel(0, 10, 1)])), \
                self.assertRaisesRegex(ValueError, "call to undeclared"):
            g.analyze_object(obj.elf, unit)
