"""got-tools-v3.5: oversize uncredited extras behind a selected thunk, extra-only bindings, local
extras (a compiled global linked at a retail LOCAL such as `.clone.N`), suffix-less `_ZZ` objects in a
span retail leaves unnamed, and the v3.4 review nits (placeholder source scan, positional C1/D1
twin, .rel.dyn baseline count, extra section names, relro rows by name)."""

import struct
import unittest
from unittest.mock import patch

from tools import got_generic as g
from tools.elf import ElfFile, Section, Symbol
from tools.project import Relocation

THUNK = "_ZThn8_N12SlideControl19processTouchReleaseEv"
BODY = "_ZN12SlideControl19processTouchReleaseEv"


def sec(index, name, sh_type=1, flags=6, size=0, offset=0, addr=0):
    return Section(index, name, sh_type, flags, addr, offset, size, 0, 0, 4, 0)


def rel(section, type_id, symbol, location):
    return Relocation(".rel", ".symtab", section, location, type_id, symbol, None)


class UnnamedRetailSpanTests(unittest.TestCase):
    FN = "_ZZNK18AchievementManager4Stat12formatStringEPcE"

    def test_suffixless_zz_unkeyed_when_retail_names_nothing(self):
        table = [Symbol(self.FN + "10timeFormat", 0, 16, 0x01, 0, 3)]
        g.check_compiled_span_symbols(table, 3, ".rodata.x", {"address": "0x5bae10", "size": 16, "sha256": "0" * 64})

    def test_named_retail_keeps_exact_equality(self):
        table = [Symbol(self.FN + "10timeFormat", 0, 16, 0x01, 0, 3)]
        entry = {"address": "0x5bae10", "size": 16, "sha256": "0" * 64,
                 "local_objects": [[0, 16, self.FN + "10timeFormat", "exact"]]}
        g.check_compiled_span_symbols(table, 3, ".rodata.x", entry)
        renamed = [Symbol(self.FN + "13percentFormat", 0, 16, 0x01, 0, 3)]
        with self.assertRaisesRegex(ValueError, "compiled local objects differ"):
            g.check_compiled_span_symbols(renamed, 3, ".rodata.x", entry)

    def test_generated_names_still_need_rows(self):
        table = [Symbol(self.FN + "1x.3", 0, 16, 0x01, 0, 3)]
        with self.assertRaisesRegex(ValueError, "compiled local objects differ"):
            g.check_compiled_span_symbols(table, 3, ".rodata.x", {"address": "0x5bae10", "size": 16,
                                                                    "sha256": "0" * 64})


class PlaceholderSourceTests(unittest.TestCase):
    def test_identifier_of_variable_names(self):
        self.assertEqual(g.source_identifier("_ZL11placeholder"), "placeholder")
        self.assertEqual(g.source_identifier("_ZN7WidgetsL5dummyE"), "dummy")
        self.assertEqual(g.source_identifier("pad"), "pad")
        self.assertIsNone(g.source_identifier("_Z1fv"))

    def test_only_the_definition(self):
        g.check_placeholder_sources('static int placeholder[3];\nint f() { return 0; } /* placeholder */\n'
                                    'const char* s = "placeholder";', ["_ZL11placeholder"], "x.cpp")
        with self.assertRaisesRegex(ValueError, "appears 2 times"):
            g.check_placeholder_sources("static int placeholder[3];\nint f() { return placeholder[1]; }",
                                        ["_ZL11placeholder"], "x.cpp")


class PositionalTwinTests(unittest.TestCase):
    def test_marker_position(self):
        self.assertEqual(g.discarded_twin("_ZN3C1EC1Ev", {"_ZN3C1EC2Ev"}), "_ZN3C1EC2Ev")
        self.assertIsNone(g.discarded_twin("_ZN3C1EC1Ev", {"_ZN3C2EC1Ev"}))
        self.assertEqual(g.discarded_twin("_ZN2D12D1D1Ev", {"_ZN2D12D1D2Ev"}), "_ZN2D12D1D2Ev")
        self.assertEqual(g.discarded_twin("_ZN6MenuFX5StateC1EPKc", {"_ZN6MenuFX5StateC2EPKc"}),
                         "_ZN6MenuFX5StateC2EPKc")
        self.assertIsNone(g.structor_position("_Z3C1Ev"))
        self.assertIsNone(g.discarded_twin("_ZN1AD0Ev", {"_ZN1AD2Ev"}))


class Linked:
    def __init__(self, relocs, relcount, sections):
        self.relocs, self.sections = relocs, sections
        self.data = struct.pack("<II", g.DT_RELCOUNT, relcount) + struct.pack("<II", g.DT_RELSZ, 8 * len(relocs))

    def section(self, name):
        return next(s for s in self.sections if s.name == name)

    def sections_named(self, name):
        return [s for s in self.sections if s.name == name]


class RelDynBaselineTests(unittest.TestCase):
    SECTIONS = [Section(1, ".got", 1, 3, 0x673b88, 0, 0x100, 0, 0, 4, 0),
                Section(2, ".dynamic", 6, 3, 0x673aa0, 0, 16, 0, 0, 4, 0),
                Section(3, ".rel.dyn", 9, 2, 0xd00000, 0, 24, 0, 0, 4, 0),
                Section(4, ".rel.plt", 9, 2, 0xd00018, 0, 8, 0, 0, 4, 0)]

    def check(self, baseline, relro):
        relocs = [Relocation(".rel.dyn", ".dynsym", None, a, 23, 0, None) for a in (0x63d328, 0x673c00)]
        relocs.append(Relocation(".rel.dyn", ".dynsym", None, 0x673c04, 21, 3, None))
        with patch.object(g, "relocations", lambda elf: iter(relocs)):
            g.validate_linked_rel_dyn(Linked(relocs, 2, self.SECTIONS), baseline, relro)

    def test_count_is_baseline_plus_relro(self):
        self.check(2, 1)
        self.check(None, 0)
        with self.assertRaisesRegex(ValueError, "context baseline"):
            self.check(2, 0)
        with self.assertRaisesRegex(ValueError, "context baseline"):
            self.check(3, 1)


class ExtraSectionNameTests(unittest.TestCase):
    def name(self, section_name, flags=2):
        custom = []
        g.check_extra_section_name(sec(1, section_name, flags=flags), "_ZN1A1xE", custom)
        return custom

    def test_rules(self):
        self.assertEqual(self.name(".data._ZN1A1xE", flags=3), [])
        self.assertEqual(self.name(".rodata._ZN1A1xE"), [])
        self.assertEqual(self.name(".data.mine", flags=3), [".data.mine"])
        for name in (".text.x", ".init_array", ".data.rel.ro.x", ".got.x", ".ARM.x", ".gnu.x", ".tbss"):
            with self.subTest(name), self.assertRaises(ValueError):
                self.name(name)
        g.check_extra_section_name(sec(1, ".text._Z1fv"), "_Z1fv", [])
        with self.assertRaisesRegex(ValueError, "extra function"):
            g.check_extra_section_name(sec(1, ".text.hot"), "_Z1fv", [])


class RelroByNameTests(unittest.TestCase):
    def test_relro_rows_need_names(self):
        self.assertTrue(g.local_objects_match([[0, 4, "a"]], [[0, 4, "b"]]))
        self.assertFalse(g.local_objects_match([[0, 4, "a"]], [[0, 4, "b"]], by_name=True))
        self.assertTrue(g.local_objects_match([[0, 8, "_ZZ1fvE3C.5"]], [[0, 8, "_ZZ1fvE6C.1814"]], by_name=True))
        self.assertTrue(g.local_objects_match([[0, 8, "_ZL1t"]], [[0, 8, "_ZL1t"]], by_name=True))


def slide_object(body_size=156, section_size=156, extra_symbols=(), thunk_target=5):
    """Thunk section [1] (ARM, 20 B, REL32 at +16 to .LTHUNK0) and body section [2]."""
    sections = [sec(0, "", 0, 0), sec(1, ".text." + THUNK, size=20, offset=0),
                sec(2, ".text." + BODY, size=section_size, offset=20)]
    symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol("", 0, 0, 0x03, 0, 2), Symbol("$t", 0, 0, 0x00, 0, 2),
               Symbol("$d", 0x8c, 0, 0x00, 0, 2), Symbol(THUNK, 0, 20, 0x12, 0, 1),
               Symbol(".LTHUNK0", 1, body_size, 0x02, 0, 2), Symbol(BODY, 1, body_size, 0x12, 0, 2),
               *extra_symbols]
    compiled = ElfFile("unit.o", bytes(20 + section_size), 1, 40, 0, 0x05000000, sections, symbols)
    relocs = [rel(1, g.R_ARM_REL32, thunk_target, 16)]
    return compiled, relocs


class OversizeExtraTests(unittest.TestCase):
    ROW = [BODY, "0x2be199", 148, 1, 2, 0, False]

    def check(self, compiled, relocs, selected=None):
        table = [s for s in compiled.symbols]
        selected = selected if selected is not None else {1: (".text." + THUNK, 0x2be184, 20, [table[4]])}
        with patch.object(g, "relocations", lambda elf: iter(relocs)):
            return g.check_oversize_extra(compiled, BODY, table[6], compiled.sections[2], self.ROW, selected)

    def test_behind_selected_thunk(self):
        info = self.check(*slide_object())
        self.assertEqual((info["retail_size"], info["compiled_size"]), (148, 156))
        self.check(*slide_object(thunk_target=6))  # the body symbol itself

    def test_rejections(self):
        compiled, relocs = slide_object()
        with self.assertRaisesRegex(ValueError, "selected thunk"):
            self.check(compiled, relocs, selected={})
        with self.assertRaisesRegex(ValueError, "selected thunk"):
            self.check(compiled, [])
        with self.assertRaisesRegex(ValueError, "end its section"):
            self.check(*slide_object(section_size=164))
        stray = Symbol("_ZL5other", 0x90, 4, 0x01, 0, 2)
        with self.assertRaisesRegex(ValueError, "symbols other than"):
            self.check(*slide_object(extra_symbols=[stray]))

    def test_site_rules(self):
        compiled, _ = slide_object()
        extra = {"name": BODY}
        callee = Symbol("_ZN12EventManager5raiseERK6IEvent", 0, 0, 0x10, 0, 0)
        row = g.check_oversize_site(compiled, extra, rel(2, g.R_ARM_THM_CALL, 0, 0x38), callee,
                                    {callee.name: {}}, {}, {}, {}, {})
        self.assertEqual((row["kind"], row["credit"]), ("binding", 0))
        with self.assertRaisesRegex(ValueError, "undeclared"):
            g.check_oversize_site(compiled, extra, rel(2, g.R_ARM_THM_CALL, 0, 0x38), callee, {}, {}, {}, {}, {})
        glob = Symbol("_ZN12EventManager14s_eventManagerE", 0, 0, 0x10, 0, 0)
        with self.assertRaisesRegex(ValueError, "undeclared"):
            g.check_oversize_site(compiled, extra, rel(2, g.R_ARM_GOT_BREL, 0, 0x90), glob, {}, {}, {}, {}, {})
        with self.assertRaisesRegex(ValueError, "not allowed"):
            g.check_oversize_site(compiled, extra, rel(2, g.R_ARM_ABS32, 0, 0x90), glob, {}, {}, {}, {}, {})


class RetailText:
    def __init__(self, starts):
        self.sections = [sec(0, "", 0, 0), Section(1, ".text", 1, 6, 0x280000, 0, 0x400000, 0, 0, 4, 0)]
        self.symbols = [Symbol(f"f{i}", a | 1, 4, 0x12, 0, 1) for i, a in enumerate(starts)]

    def section(self, name):
        return next(s for s in self.sections if s.name == name)


class OversizeOverrunTests(unittest.TestCase):
    EXTRA = {"name": BODY, "address": 0x2be198, "size": 156, "retail_size": 148, "oversize": {}}
    BOUND = {"next_start": "0x2be22c", "limit": "0x2be240"}

    def check(self, bound=None, retail=None, extra=None):
        spec = {"extra_definitions": [BODY], "oversize_bounds": {BODY: bound or self.BOUND}}
        g.check_oversize_overrun(spec, [extra or self.EXTRA], retail)

    def test_replay_uses_the_recorded_bound(self):
        self.check()
        with self.assertRaisesRegex(ValueError, "passes its bound"):
            self.check({"next_start": "0x2be22c", "limit": "0x2be230"})
        with self.assertRaisesRegex(ValueError, "passes its bound"):
            self.check({"next_start": "0x2be200", "limit": "0x2be240"})
        with self.assertRaisesRegex(ValueError, "exactly the oversize extras"):
            g.check_oversize_overrun({"extra_definitions": [BODY]}, [self.EXTRA])

    def test_live_bound_equals_retail(self):
        self.check(retail=RetailText([0x2be198, 0x2be22c, 0x2be240]))
        self.assertEqual(g.retail_oversize_bounds(RetailText([0x2be198, 0x2be22c]), 0x2be198),
                         {"next_start": "0x2be22c", "limit": "0x680000"})
        with self.assertRaisesRegex(ValueError, "differ from retail"):
            self.check(retail=RetailText([0x2be198, 0x2be22c, 0x2be230]))
        with self.assertRaisesRegex(ValueError, "outside retail .text"):
            g.retail_oversize_bounds(RetailText([]), 0x6801f0)

    def test_schema(self):
        g.validate_oversize_bounds({"extra_definitions": [BODY], "oversize_bounds": {BODY: self.BOUND}})
        for label, spec in (("not an extra", {"extra_definitions": [], "oversize_bounds": {BODY: self.BOUND}}),
                            ("empty", {"extra_definitions": [BODY], "oversize_bounds": {}}),
                            ("order", {"extra_definitions": [BODY],
                                       "oversize_bounds": {BODY: {"next_start": "0x2be240", "limit": "0x2be22c"}}}),
                            ("keys", {"extra_definitions": [BODY], "oversize_bounds": {BODY: {"limit": "0x1"}}})):
            with self.subTest(label), self.assertRaises(ValueError):
                g.validate_oversize_bounds(spec)


class RetailLocalExtraTests(unittest.TestCase):
    SPEC = {"local_extras": {"_ZL7cleanupv": {"retail_name": "__tcf_0", "address": "0x2c0001", "size": 12}}}

    def check(self, symbols):
        retail = RetailText([])
        retail.symbols = symbols
        g.validate_retail_local_extras(retail, self.SPEC)

    def test_repeated_name_picked_by_address_and_size(self):
        self.check([Symbol("__tcf_0", 0x2b0001, 12, 0x02, 0, 1), Symbol("__tcf_0", 0x2c0001, 12, 0x02, 0, 1)])
        for label, symbols in (("size", [Symbol("__tcf_0", 0x2c0001, 16, 0x02, 0, 1)]),
                               ("missing", [Symbol("__tcf_0", 0x2b0001, 12, 0x02, 0, 1)]),
                               ("global", [Symbol("__tcf_0", 0x2c0001, 12, 0x12, 0, 1)]),
                               ("exported", [Symbol("__tcf_0", 0x2c0001, 12, 0x02, 0, 1),
                                             Symbol("__tcf_0", 0x2c0001, 12, 0x12, 0, 1, ".dynsym")])):
            with self.subTest(label), self.assertRaises(ValueError):
                self.check(symbols)


class DynsymLinked:
    def __init__(self, symbols):
        self.symbols = symbols


class ExtraDynsymTests(unittest.TestCase):
    ROWS = {BODY: [BODY, "0x2be199", 148, 1, 2, 0, False]}

    def check(self, symbol, extra):
        with patch.object(g, "retail_definition_rows", lambda root=None: self.ROWS):
            g.validate_linked_extra_dynsym(DynsymLinked([symbol]), [extra])

    def test_only_st_size_follows_the_compiled_function(self):
        oversize = {"name": BODY, "compiled_size": 156, "oversize": {"compiled_size": 156}}
        self.check(Symbol(BODY, 0x2be199, 156, 0x12, 0, 9, ".dynsym"), oversize)
        self.check(Symbol(BODY, 0x2be199, 148, 0x12, 0, 9, ".dynsym"), {"name": BODY, "compiled_size": 148})
        for label, symbol, extra in (
                ("size not compiled", Symbol(BODY, 0x2be199, 148, 0x12, 0, 9, ".dynsym"), oversize),
                ("larger without oversize", Symbol(BODY, 0x2be199, 156, 0x12, 0, 9, ".dynsym"),
                 {"name": BODY, "compiled_size": 156}),
                ("weak", Symbol(BODY, 0x2be199, 156, 0x22, 0, 9, ".dynsym"), oversize),
                ("hidden", Symbol(BODY, 0x2be199, 156, 0x12, 2, 9, ".dynsym"), oversize),
                ("moved", Symbol(BODY, 0x2be19d, 156, 0x12, 0, 9, ".dynsym"), oversize)):
            with self.subTest(label), self.assertRaises(ValueError):
                self.check(symbol, extra)

    def test_local_extra_is_never_exported(self):
        name = "_ZN6glitch5scene19CBillboardSceneNodeD2Ev"
        extra = {"name": name, "local": name + ".clone.4", "compiled_size": 70}
        self.check(Symbol(name, 0x2de749, 70, 0x02, 0, 9, ".symtab"), extra)
        with self.assertRaisesRegex(ValueError, "exported"):
            self.check(Symbol(name, 0x2de749, 70, 0x22, 0, 9, ".dynsym"), extra)


class LocalExtraSchemaTests(unittest.TestCase):
    NAME = "_ZN6glitch5scene19CBillboardSceneNodeD2Ev"
    ENTRY = {"retail_name": NAME + ".clone.4", "address": "0x2de749", "size": 144}

    def check(self, entries):
        spec = {"symbols": {"_ZThn4_N11MyBillboardD1Ev": {}}, "local_extras": entries}
        with patch.object(g, "retail_definition_rows", lambda root=None: {"_ZN1A1fEv": []}):
            g.validate_local_extras(spec)

    def test_schema(self):
        self.check({self.NAME: self.ENTRY})
        for label, entries in (("empty", {}), ("retail global", {"_ZN1A1fEv": self.ENTRY}),
                               ("selected", {"_ZThn4_N11MyBillboardD1Ev": self.ENTRY}),
                               ("global retail name", {self.NAME: {**self.ENTRY, "retail_name": "_ZN1A1fEv"}}),
                               ("ARM", {self.NAME: {**self.ENTRY, "address": "0x2de748"}}),
                               ("keys", {self.NAME: {**self.ENTRY, "credit": 1}})):
            with self.subTest(label), self.assertRaises(ValueError):
                self.check(entries)


class ExtraOnlyBindingTests(unittest.TestCase):
    """The extras D1/D2 of the destructor fixture call LevelObject's D2; the selected D0 does not."""

    def test_declared_extra_only_binding_is_accepted_uncredited(self):
        from tests.test_got_generic import DestructorObject, destructor_unit
        unit = destructor_unit()
        unit["external_functions"]["_ZN11LevelObjectD2Ev"] = {"address": "0x2f0001", "size": 8, "sha256": "2" * 64}
        analysis = DestructorObject().analyze(unit)
        self.assertEqual(analysis["extra_only_bindings"], ["_ZN11LevelObjectD2Ev"])
        self.assertEqual(sorted({row["symbol"] for row in analysis["sites"]}), [D1_NAME, "_ZdlPv"])

    def test_unused_declaration_still_rejected(self):
        from tests.test_got_generic import DestructorObject, destructor_unit
        unit = destructor_unit()
        unit["external_functions"]["_ZN5Other3fooEv"] = {"address": "0x2f0001", "size": 8, "sha256": "2" * 64}
        with self.assertRaisesRegex(ValueError, "not all called: _ZN5Other3fooEv"):
            DestructorObject().analyze(unit)


D1_NAME = "_ZN14TransformationD1Ev"


if __name__ == "__main__":
    unittest.main()
