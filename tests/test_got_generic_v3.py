"""Pure tests for got-tools-v3 additions: CSWTCH local objects, discarded D2/C2 definitions
and asm labels on extern function declarations. No compiler, linker or retail."""

from copy import deepcopy
import json
from pathlib import Path
import struct
import tempfile
import unittest
from unittest.mock import patch

from tools import build
from tools import got_generic as g
from tools.elf import ElfFile, Section, Symbol, SHT_GROUP
from tools.project import Relocation

ROOT = Path(__file__).resolve().parents[1]
CONFIG = json.loads((ROOT / "config/android-arm.json").read_bytes())
UNIT = "car-sounds-init"
# The former per-function unit, frozen as a fixture after CarSounds::Init moved into tu-car-sounds
# (its source now points at the TU file that holds Init).
UNIT_SPEC = json.loads((ROOT / "tests/fixtures/got-generic-car-sounds-init.json").read_bytes())
SELECTED = "_ZN9CarSounds4InitEP16CarSoundSettings"
D1 = "_ZN14TransformationD1Ev"
TRANSFORMATION = "transformation-deleting-destructor"


# transformation-deleting-destructor was merged into tu-transformation. The
# discarded-definition tests keep its last legacy spec as a fixture.
TRANSFORMATION_SPEC = {
    "source": "src/game/characters/Transformation.cpp",
    "verification_mode": "miami_got_generic_v1",
    "flags": [
        "-O2",
        "-march=armv5te",
        "-mthumb",
        "-fPIC",
        "-ffunction-sections",
        "-fdata-sections",
        "-fno-exceptions",
        "-fno-unwind-tables",
        "-fno-asynchronous-unwind-tables",
        "-mtune=xscale",
        "-fno-strict-aliasing"
    ],
    "symbols": {
        "_ZN14TransformationC1Ev": {
            "kind": "code",
            "address": "0x32fca9"
        },
        "_ZN14TransformationC2Ev": {
            "kind": "code",
            "address": "0x32fcdd"
        },
        "_ZN14TransformationD1Ev": {
            "kind": "code",
            "address": "0x32fc55"
        },
        "_ZN14TransformationD0Ev": {
            "kind": "code",
            "address": "0x32fc75"
        },
        "_ZN14TransformationD2Ev": {
            "kind": "code",
            "address": "0x32fc89"
        }
    },
    "external_functions": {
        "_ZN11LevelObjectC2Ev": {
            "address": "0x29f615",
            "size": 80,
            "sha256": "865d4355478425284f8b7ae452b91afd9d27fb9f1c7ac5a682b84b5519e9c45b"
        },
        "_ZN11LevelObjectD2Ev": {
            "address": "0x2a2325",
            "size": 136,
            "sha256": "15ca1daa9dc6b0214a221a8608c970cf22e52be324d2455638658796af5d0bc6"
        },
        "_ZdlPv": {
            "address": "0x281425",
            "size": 10,
            "sha256": "9cb762aa6836ee3a56610f5865a6f531532a18312ecabcacbb3fc03d365faba5"
        }
    },
    "external_globals": {
        "_ZTV14Transformation": {
            "got_slot": "0x674238"
        }
    }
}


def spec(unit=UNIT):
    if unit == TRANSFORMATION:
        return deepcopy(TRANSFORMATION_SPEC)
    return deepcopy(UNIT_SPEC if unit == UNIT else CONFIG["units"][unit])


def section(index, name, sh_type=1, flags=6, size=16, offset=0, link=0, info=0):
    return Section(index, name, sh_type, flags, 0, offset, size, link, info, 4, 0)


# --------------------------------------------------------------------------- CSWTCH

SPAN = {"address": "0x5b90b4", "size": 40, "sha256": "0" * 64, "local_objects": [[0, 5], [8, 25], [36, 3]]}


def fake_retail(symbols):
    sections = [section(0, "", 0, 0, 0), section(1, ".rodata", 1, 2, 0x1000)]
    return ElfFile("retail.so", b"", 3, 40, 0, 0x05000002, sections,
                   [Symbol("", 0, 0, 0, 0, 0), *symbols])


def cswtch(name, value, size, info=0x01, table=".symtab", shndx=1):
    return Symbol(name, value, size, info, 0, shndx, table)


RETAIL_TABLES = [cswtch("CSWTCH.3892", 0x5b90b4, 5), cswtch("CSWTCH.3895", 0x5b90bc, 25),
                 cswtch("CSWTCH.3898", 0x5b90d8, 3), Symbol("$d", 0x5b90b4, 0, 0, 0, 1),
                 cswtch("_ZN8gameloft2aiL17civ_vehicle_transE", 0x5b90dc, 36)]


class LocalObjectSpanTests(unittest.TestCase):
    def test_local_objects_schema(self):
        self.assertEqual(g.local_objects(".rodata", SPAN), [(0, 5), (8, 25), (36, 3)])
        self.assertEqual(g.local_objects(".rodata", {k: v for k, v in SPAN.items() if k != "local_objects"}), [])
        bad = {"empty": [], "unsorted": [[8, 25], [0, 5]], "overlap": [[0, 9], [8, 25]],
               "outside": [[36, 5]], "float": [[0, 5.0]], "triple": [[0, 5, 1]], "zero size": [[0, 0]],
               "negative": [[-1, 2]], "not a list": "0,5"}
        for label, rows in bad.items():
            with self.subTest(label), self.assertRaises(ValueError):
                g.local_objects(".rodata", {**SPAN, "local_objects": rows})

    def test_spec_accepts_local_objects_and_separate_entries(self):
        unit = spec()
        unit["local_rodata"][".rodata"] = dict(SPAN)
        unit["local_rodata"][".rodata.CSWTCH.1"] = {"address": "0x5b9100", "size": 8, "sha256": "0" * 64,
                                                    "local_objects": [[0, 8]]}
        g.validate_spec(unit)
        unit["local_rodata"][".rodata"]["bogus"] = 1
        with self.assertRaises(ValueError):
            g.validate_spec(unit)

    def test_retail_span_accepts_only_wholly_inside_local_cswtch_objects(self):
        g.validate_retail_span_symbols(fake_retail(RETAIL_TABLES), ".rodata", SPAN)
        cases = {
            "straddles end": ([*RETAIL_TABLES[:2], cswtch("CSWTCH.3898", 0x5b90d8, 6)], SPAN),
            "straddles start": ([cswtch("CSWTCH.1", 0x5b90b0, 8)], {**SPAN, "local_objects": [[0, 4]]}),
            "global": ([cswtch("CSWTCH.3892", 0x5b90b4, 5, info=0x11), *RETAIL_TABLES[1:3]], SPAN),
            "function": ([cswtch("CSWTCH.3892", 0x5b90b4, 5, info=0x02), *RETAIL_TABLES[1:3]], SPAN),
            "other name": ([cswtch("table.3892", 0x5b90b4, 5), *RETAIL_TABLES[1:3]], SPAN),
            "pair differs": (RETAIL_TABLES, {**SPAN, "local_objects": [[0, 5], [8, 24], [36, 3]]}),
            "missing pair": (RETAIL_TABLES, {**SPAN, "local_objects": [[0, 5], [8, 25]]}),
            "undeclared": (RETAIL_TABLES, {k: v for k, v in SPAN.items() if k != "local_objects"}),
        }
        for label, (symbols, entry) in cases.items():
            with self.subTest(label), self.assertRaises(ValueError):
                g.validate_retail_span_symbols(fake_retail(symbols), ".rodata", entry)

    def test_compiled_span_must_match_local_objects_one_to_one(self):
        table = [Symbol("", 0, 0, 0, 0, 0), Symbol(".rodata", 0, 0, 3, 0, 5),
                 Symbol("CSWTCH.12", 0, 5, 1, 0, 5), Symbol("CSWTCH.15", 8, 25, 1, 0, 5),
                 Symbol("CSWTCH.18", 36, 3, 1, 0, 5), Symbol("$d", 0, 0, 0, 0, 5)]
        g.check_compiled_span_symbols(table, 5, ".rodata", SPAN)
        named = [Symbol("", 0, 0, 0, 0, 0), Symbol("_ZN7WidgetsL16widgetArrowsTextE", 0, 18, 1, 0, 5)]
        g.check_compiled_span_symbols(named, 5, ".rodata", {"address": "0x1000", "size": 18, "sha256": "0" * 64})
        cases = {
            "global object": [*table[:2], Symbol("CSWTCH.12", 0, 5, 0x11, 0, 5), *table[3:]],
            "function": [*table, Symbol("f", 1, 2, 0x02, 0, 5)],
            "global notype": [*table, Symbol("g", 0, 0, 0x10, 0, 5)],
            "extra table": [*table, Symbol("CSWTCH.20", 40, 1, 1, 0, 5)],
            "size differs": [*table[:2], Symbol("CSWTCH.12", 0, 4, 1, 0, 5), *table[3:]],
        }
        for label, symbols in cases.items():
            with self.subTest(label), self.assertRaises(ValueError):
                g.check_compiled_span_symbols(symbols, 5, ".rodata", SPAN)
        with self.assertRaises(ValueError):
            g.check_compiled_span_symbols(table, 5, ".rodata", {k: v for k, v in SPAN.items() if k != "local_objects"})

    def test_record_carries_local_objects_for_replay(self):
        unit = spec()
        unit["local_rodata"][".rodata"] = dict(SPAN)
        record = {"origin": "game", "section": ".text", "size": 1240, "sha256": "0" * 64, **g.record_fields(unit)}
        self.assertEqual(record["local_rodata"][".rodata"]["local_objects"], SPAN["local_objects"])
        build.validate_unit_record(unit, record)
        changed = deepcopy(record)
        changed["local_rodata"][".rodata"]["local_objects"] = [[0, 5]]
        with self.assertRaises(ValueError):
            build.validate_unit_record(unit, changed)


# --------------------------------------------------------------------- discarded

D2 = "_ZN14TransformationD2Ev"
FAKE_D2 = "_ZN9FakeShapeD2Ev"
FAKE_D1 = "_ZN9FakeShapeD1Ev"


def discard_unit(names=(FAKE_D2,)):
    unit = spec(TRANSFORMATION)
    unit["symbols"] = {FAKE_D1: {"kind": "code", "address": "0x32fc55"}}
    unit["discarded_definitions"] = list(names)
    return unit


class DiscardedSpecTests(unittest.TestCase):
    def test_sibling_rules(self):
        self.assertEqual(g.discarded_sibling(FAKE_D2, {FAKE_D1}), FAKE_D1)
        self.assertEqual(g.discarded_sibling("_ZN3FooC2EPN6glitch5scene10ISceneNodeEi",
                                             {"_ZN3FooC1EPN6glitch5scene10ISceneNodeEi"}),
                         "_ZN3FooC1EPN6glitch5scene10ISceneNodeEi")
        for name, kept in (("_ZN3FooD0Ev", {"_ZN3FooD1Ev"}), (FAKE_D2, set()), ("_ZN3Foo3barEv", {"_ZN3Foo3barEv"}),
                           ("_ZN3FooC2Ev", {"_ZN3FooC2Ev"}), ("D2Ev", {"D1Ev"})):
            with self.subTest(name), self.assertRaises(ValueError):
                g.discarded_sibling(name, kept)

    def test_spec_accepts_and_rejects(self):
        with patch.object(g, "check_source"):
            g.validate_spec(discard_unit())
            cases = {
                "unsorted": discard_unit(["_ZN9FakeShapeD2Ev", "_ZN9AakeShapeD2Ev"]),
                "empty": discard_unit([]),
                "no sibling": discard_unit(["_ZN9OtherShapeD2Ev"]),
                "retail name": {**discard_unit([D2]), "symbols": {D1: {"kind": "code", "address": "0x32fc55"}}},
            }
            selected = discard_unit()
            selected["symbols"][FAKE_D2] = {"kind": "code", "address": "0x32fc89"}
            cases["selected"] = selected
            extra = discard_unit()
            extra["extra_definitions"] = [FAKE_D2]
            cases["extra"] = extra
            external = discard_unit()
            external.setdefault("external_functions", {})[FAKE_D2] = {"address": "0x281425", "size": 4,
                                                                      "sha256": "0" * 64}
            cases["external"] = external
            for label, unit in cases.items():
                with self.subTest(label), self.assertRaises(ValueError):
                    g.validate_spec(unit)

    def test_live_retail_absence_covers_local_and_dynamic_symbols(self):
        g.validate_discarded_absent(fake_retail([cswtch("_ZN3FooD1Ev", 1, 4, 0x12)]), ["_ZN3FooD2Ev"])
        for symbol in (Symbol("_ZN3FooD2Ev", 1, 4, 0x02, 0, 1), Symbol("_ZN3FooD2Ev", 1, 4, 0x22, 0, 1, ".dynsym"),
                       Symbol("_ZN3FooD2Ev", 0, 0, 0x10, 0, 0, ".dynsym")):
            with self.subTest(symbol), self.assertRaises(ValueError):
                g.validate_discarded_absent(fake_retail([symbol]), ["_ZN3FooD2Ev"])

    def test_record_carries_discarded_definitions(self):
        with patch.object(g, "check_source"):
            unit = discard_unit()
            fields = g.record_fields(unit)
            self.assertEqual(fields["discarded_definitions"], [FAKE_D2])
            record = {"origin": "game", "section": ".text", "size": 4, "sha256": "0" * 64, **fields}
            g.check_record(unit, record)
            del record["discarded_definitions"]
            with self.assertRaises(ValueError):
                g.check_record(unit, record)


def discard_object(extra_symbols=(), group=None, sections_extra=()):
    """ET_REL: .text.D1 (kept, index 1), .text.D2 (discarded, index 2), .rel.text.D2 (3)."""
    sections = [section(0, "", 0, 0, 0), section(1, ".text." + FAKE_D1), section(2, ".text." + FAKE_D2),
                section(3, ".rel.text." + FAKE_D2, 9, 0, 8, link=0, info=2), *sections_extra]
    data = b""
    if group is not None:
        raw = struct.pack(f"<{len(group) + 1}I", 1, *group)
        sections.append(Section(len(sections), ".group", SHT_GROUP, 0, 0, 0, len(raw), 0, 0, 4, 4))
        data = raw
    symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol(".text." + FAKE_D2, 0, 0, 3, 0, 2),
               Symbol("$t", 0, 0, 0, 0, 2), Symbol(".LTHUNK0", 1, 4, 0x02, 0, 2),
               Symbol(FAKE_D1, 1, 16, 0x22, 0, 1), Symbol(FAKE_D2, 1, 16, 0x22, 0, 2),
               Symbol("_ZdlPv", 0, 0, 0x10, 0, 0), Symbol("_ZN3BarD2Ev", 0, 0, 0x10, 0, 0), *extra_symbols]
    return ElfFile("discard.o", data, 1, 40, 0, 0x05000000, sections, symbols)


def site(target_section, symbol_index, location=0):
    return Relocation(".rel", ".symtab", target_section, location, 10, symbol_index, None)


class DiscardedObjectTests(unittest.TestCase):
    def test_layout_accepts_mapping_symbols_section_symbol_and_local_aliases(self):
        self.assertEqual(g.discarded_layout(discard_object(), [FAKE_D2]), {2: FAKE_D2})

    def test_layout_rejects_other_symbols_in_the_section(self):
        for label, symbol in {"global": Symbol("other", 1, 2, 0x12, 0, 2),
                              "local object": Symbol("obj", 0, 2, 0x01, 0, 2),
                              "weak notype": Symbol("w", 0, 0, 0x20, 0, 2)}.items():
            with self.subTest(label), self.assertRaises(ValueError):
                g.discarded_layout(discard_object([symbol]), [FAKE_D2])

    def test_layout_rejects_a_group_shared_with_kept_sections(self):
        self.assertEqual(g.discarded_layout(discard_object(group=[2, 3]), [FAKE_D2]), {2: FAKE_D2})
        with self.assertRaisesRegex(ValueError, "section group"):
            g.discarded_layout(discard_object(group=[2, 3, 1]), [FAKE_D2])

    def test_layout_rejects_non_function_or_shared_section(self):
        obj = discard_object()
        with self.assertRaises(ValueError):
            g.discarded_layout(obj, [FAKE_D1, FAKE_D2] if False else ["_ZN9MissingD2Ev"])
        shared = discard_object([Symbol("_ZN9OtherShapeD2Ev", 5, 4, 0x22, 0, 2)])
        with self.assertRaises(ValueError):
            g.discarded_layout(shared, [FAKE_D2, "_ZN9OtherShapeD2Ev"])

    def test_relocations_from_and_to_discarded_sections(self):
        obj = discard_object()
        names = [s.name for s in obj.symbols]
        ok = [site(2, names.index("_ZdlPv")), site(2, names.index(FAKE_D1)), site(1, names.index("_ZdlPv"))]
        with patch.object(g, "relocations", lambda elf: iter(ok)):
            self.assertEqual(g.discarded_relocations(obj, {2: FAKE_D2}, {"_ZdlPv"}), {"_ZdlPv"})
        for label, rows in {
            "kept to discarded symbol": [site(1, names.index(FAKE_D2))],
            "kept to discarded local alias": [site(1, names.index(".LTHUNK0"))],
            "kept to discarded section symbol": [site(1, names.index(".text." + FAKE_D2))],
            "discarded import not kept": [site(2, names.index("_ZN3BarD2Ev"))],
        }.items():
            with self.subTest(label), patch.object(g, "relocations", lambda elf, rows=rows: iter(rows)), \
                    self.assertRaises(ValueError):
                g.discarded_relocations(obj, {2: FAKE_D2}, {"_ZdlPv"})


class DiscardedLinkTests(unittest.TestCase):
    ROW = {"name": FAKE_D2, "section": ".text." + FAKE_D2}

    def test_script_discards_through_the_wildcard_pattern_first(self):
        script = g.render_script({".text." + FAKE_D1: 0x32fc54}, {}, "selected.o", (), [self.ROW])
        lines = script.splitlines()
        self.assertEqual(lines[1], " /DISCARD/ : { *early-context.o(.unit_names) }")
        self.assertEqual(lines[2], f" /DISCARD/ : {{ [s]elected.o(.text.{FAKE_D2}) }}")
        self.assertNotIn(f"selected.o(.text.{FAKE_D2})", script.replace("[s]elected.o", ""))

    def test_version_script_localizes_exactly_the_discarded_names(self):
        self.assertEqual(g.discard_version_script([self.ROW, {"name": "_ZN3FooC2Ev", "section": ".text.x"}]),
                         f"{{ local: {FAKE_D2}; _ZN3FooC2Ev; }};\n")
        for rows in ([], [{"name": "*", "section": ".text.x"}], [{"name": "a b", "section": ".text.x"}]):
            with self.subTest(rows), self.assertRaises(ValueError):
                g.discard_version_script(rows)

    def linked(self, sections=(), symbols=()):
        class Sec:
            def __init__(self, name, addr, size):
                self.name, self.sh_addr, self.sh_size = name, addr, size

        class Img:
            def __init__(self):
                self.sections = [Sec(".sel0", 0x32fc54, 16), *sections]
                self.symbols = list(symbols)

            def sections_named(self, name):
                return [s for s in self.sections if s.name == name]
        return Img(), Sec

    def check(self, image, relocs=()):
        class Compiled:
            def sections_named(self, name):
                return [type("S", (), {"sh_size": 16})()] if name == ".text." + FAKE_D1 else []
        with patch.object(g, "relocations", lambda elf: iter(relocs)):
            g.validate_linked_unit_sections(image, Compiled(), {".text." + FAKE_D1: 0x32fc54}, {}, (), [self.ROW])

    def test_linked_output_must_not_contain_the_discarded_definition(self):
        image, _ = self.linked(symbols=[Symbol(FAKE_D1, 0x32fc55, 16, 0x22, 0, 1, ".dynsym")])
        self.check(image)
        image, Sec = self.linked()
        image.sections.append(Sec(".text." + FAKE_D2, 0x1000, 16))
        with self.assertRaisesRegex(ValueError, "reached the linked output"):
            self.check(image)
        for table in (".symtab", ".dynsym"):
            image, _ = self.linked(symbols=[Symbol(FAKE_D2, 1, 16, 0x22, 0, 0xfff1, table)])
            with self.subTest(table), self.assertRaisesRegex(ValueError, "present in the linked"):
                self.check(image)

    def test_dynamic_relocations_must_not_name_the_discarded_definition(self):
        # Even if the symbol itself were filtered out, a dynamic relocation naming it is rejected.
        image, _ = self.linked()
        image.symbols = [Symbol("", 0, 0, 0, 0, 0, ".dynsym")]

        class Named(list):
            pass
        dynsym = [Symbol("", 0, 0, 0, 0, 0, ".dynsym"), Symbol(FAKE_D2, 1, 16, 0x22, 0, 0xfff1, ".dynsym")]
        with patch.object(g, "relocations", lambda elf: iter([Relocation(".rel.dyn", ".dynsym", None, 0x673c00,
                                                                          21, 1, None)])):
            image.symbols = dynsym
            with self.assertRaises(ValueError):
                g.validate_linked_unit_sections(image, type("C", (), {"sections_named": lambda self, n: [
                    type("S", (), {"sh_size": 16})()]})(), {".text." + FAKE_D1: 0x32fc54}, {}, (), [self.ROW])


# -------------------------------------------------------------------- asm labels

GOOD_LABELS = '''namespace a { extern "C" { void f(int) __asm__("_Z3fooi.clone.2"); } }
void g(int x) __asm__("_Z3bari.clone.10");
// __asm__("comment") is ignored
const char* s = "__asm__ in a string";
'''

BAD_LABELS = [
    'void f(){ __asm__("nop"); }', 'int v __asm__("x");', 'void (*p)(int) __asm__("_Z1fi.clone.1");',
    'void f(int) { } __asm__("x");', 'asm("nop");', '__asm("x");',
    'struct S { void f() __asm__("_Z1fv.clone.1"); };', 'void f() __asm__ volatile("x");',
    'static void f() __asm__("_Z1fv.clone.1");', 'typedef void T() __asm__("x");',
    'void f() { void g() __asm__("_Z1gv.clone.1"); }', 'void f() __asm__("x") __attribute__((x));',
    'inline void f() __asm__("_Z1fv.clone.1");', 'int a[2] __asm__("x");', '#define A __asm__\nA("x");',
]


class AsmLabelTests(unittest.TestCase):
    def test_only_extern_function_declarations_at_namespace_scope(self):
        self.assertEqual([name for name, _ in g.asm_labels(GOOD_LABELS)], ["_Z3fooi.clone.2", "_Z3bari.clone.10"])
        for text in BAD_LABELS:
            with self.subTest(text), self.assertRaises(ValueError):
                g.asm_labels(text)

    def test_label_must_name_a_bound_external_function(self):
        unit = {"symbols": {"_Z4mainv": {}}, "external_functions": {"_Z3fooi.clone.2": {}, "_Z3bazv": {}}}
        g.check_asm_label_bindings(unit, {"_Z3fooi.clone.2", "_Z3bazv"})
        for label, labels in {"unbound": {"_Z3fooi.clone.3"}, "selected": {"_Z4mainv"},
                              "leading dot": {".LTHUNK0"},
                              "malformed clone": {"_Z3foo.clone.x"}}.items():
            changed = deepcopy(unit)
            changed["external_functions"].update({name: {} for name in labels if label != "unbound"})
            with self.subTest(label), self.assertRaises(ValueError):
                g.check_asm_label_bindings(changed, labels)

    def test_check_source_scans_includes_and_requires_bindings(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            (root / "src").mkdir()
            (root / "src/decl.h").write_text('void callee(int) __asm__("_Z6calleei.clone.0");\n')
            (root / "src/unit.cpp").write_text('#include "decl.h"\nvoid f() { callee(1); }\n')
            unit = {"source": "src/unit.cpp", "flags": ["-O2"], "symbols": {"_Z1fv": {}},
                    "external_functions": {"_Z6calleei.clone.0": {}}}
            g.check_source(unit, root)
            with self.assertRaisesRegex(ValueError, "external_functions"):
                g.check_source({**unit, "external_functions": {}}, root)
            (root / "src/decl.h").write_text('void callee(int) { __asm__("nop"); }\n')
            with self.assertRaises(ValueError):
                g.check_source(unit, root)


# ------------------------------------------------------------- section padding

class SelectedPaddingTests(unittest.TestCase):
    def obj(self, size, align, fill):
        body = bytes(196) + fill
        sec = Section(1, ".text.f", 1, 6, 0, 0, size, 0, 0, align, 0)
        return ElfFile("pad.o", body, 1, 40, 0, 0x05000000, [section(0, "", 0, 0, 0), sec], []), sec

    def test_eight_aligned_function_with_four_nop_or_zero_bytes(self):
        for fill in (b"\xc0\x46\xc0\x46", bytes(4)):
            elf, sec = self.obj(200, 8, fill)
            self.assertTrue(g.selected_padding_ok(elf, sec, 196), fill)
        elf, sec = self.obj(198, 4, b"\x12\x34")
        self.assertTrue(g.selected_padding_ok(elf, sec, 196))  # v2 rule: <4 bytes

    def test_padding_rejections(self):
        cases = {
            "4-aligned 4 bytes": (200, 4, b"\xc0\x46\xc0\x46"),
            "nonzero data": (200, 8, b"\x00\x00\x80\x3f"),
            "mixed fill": (200, 8, b"\xc0\x46\x00\x00"),
            "size not aligned": (204, 16, b"\xc0\x46" * 4),
            "at alignment": (204, 8, b"\xc0\x46" * 4),
            "bad alignment": (204, 12, b"\xc0\x46" * 4),
        }
        for label, (size, align, fill) in cases.items():
            elf, sec = self.obj(size, align, fill)
            with self.subTest(label):
                self.assertFalse(g.selected_padding_ok(elf, sec, 196))


    def test_inter_symbol_alignment_padding(self):
        body = bytes(18) + b"\xc0\x46" + bytes(20)
        elf = ElfFile("pad.o", body, 1, 40, 0, 0x05000000, [section(0, "", 0, 0, 0),
                      Section(1, ".text.f", 1, 6, 0, 0, 40, 0, 0, 4, 0)], [])
        sec = elf.sections[1]
        self.assertTrue(g.inter_padding_ok(elf, sec, 18, 20))
        zero = ElfFile("pad.o", bytes(40), 1, 40, 0, 0x05000000, elf.sections, [])
        self.assertTrue(g.inter_padding_ok(zero, sec, 18, 20))
        data = ElfFile("pad.o", bytes(18) + b"\x01\x00" + bytes(20), 1, 40, 0, 0x05000000, elf.sections, [])
        for label, (e, a, b) in {"data fill": (data, 18, 20), "unaligned next": (elf, 16, 18),
                                 "too wide": (zero, 16, 20), "odd": (zero, 19, 20), "none": (zero, 20, 20)}.items():
            with self.subTest(label):
                self.assertFalse(g.inter_padding_ok(e, sec, a, b))


class LinkedDynsymTests(unittest.TestCase):
    def image(self, names, sections=(".text", ".dynsym")):
        symbols = [Symbol(n, 1, 4, 0x12, 0, 1, ".dynsym") for n in names]
        symbols.append(Symbol("_Zimport", 0, 0, 0x10, 0, 0, ".dynsym"))
        return ElfFile("l.so", b"", 3, 40, 0, 0, [section(i, n) for i, n in enumerate(sections)], symbols)

    def test_defined_dynsym_names_equal_the_declaration_set(self):
        rows = [["seed_globals", "0x1", 4, 1, 2, 0, False], ["a", "0x1", 4, 1, 2, 0, False], ["b", "0x1", 4, 1, 2, 0, False], ["_Zimport", "0x0", 0, 1, 0, 0, True]]
        with patch.object(g, "full_rows", lambda base: rows):
            g.validate_linked_dynsym_names(self.image(["a", "b", "seed_globals", "seed_imports"]), {}, {"discarded": []})
            for label, image, analysis in (
                    ("missing", self.image(["a"]), {}),
                    ("extra", self.image(["a", "b", "c"]), {}),
                    ("duplicate", self.image(["a", "b", "b"]), {}),
                    ("versioned", self.image(["a", "b"], (".text", ".gnu.version_d")), {}),
                    ("discarded", self.image(["a", "b"]), {"discarded": [{"name": "b", "section": ".text.b"}]})):
                with self.subTest(label), self.assertRaises(ValueError):
                    g.validate_linked_dynsym_names(image, {}, analysis)


# ---------------------------------------------------------------- local_data

GUARD = "_ZGVZN12EventManager5setupEvE1e"
STATIC = "_ZZN12EventManager5setupEvE1e"
BSS = {"address": "0xaaafe0", "size": 52, "kind": "bss", "objects": [[0, 4, GUARD], [4, 48, STATIC]]}


def bss_retail(symbols, relocs=()):
    sections = [section(0, "", 0, 0, 0), Section(1, ".bss", 8, 3, 0xaa0000, 0, 0x10000, 0, 0, 8, 0),
                Section(2, ".data", 1, 3, 0xa90000, 0, 0x100, 0, 0, 8, 0)]
    return ElfFile("retail.so", bytes(0x100), 3, 40, 0, 0x05000002, sections,
                   [Symbol("", 0, 0, 0, 0, 0), Symbol("$d", 0xaaafe0, 0, 0, 0, 1), *symbols])


GOOD_BSS = [Symbol(GUARD, 0xaaafe0, 4, 1, 0, 1), Symbol(STATIC, 0xaaafe4, 48, 1, 0, 1),
            Symbol("_ZN6glitch2psL5vHalfE", 0xaab014, 12, 1, 0, 1),
            Symbol("_ZN12EventManager14s_eventManagerE", 0xaab020, 4, 0x11, 0, 1)]


class LocalDataTests(unittest.TestCase):
    def unit(self, **entry):
        unit = spec()
        unit["local_data"] = {".bss": {**deepcopy(BSS), **entry}}
        return unit

    def test_schema(self):
        g.local_data_of(self.unit())
        data = self.unit(kind="data", sha256="0" * 64)
        data["local_data"] = {".data": data["local_data"].pop(".bss")}
        g.local_data_of(data)
        bad = {"kind": dict(kind="rodata"), "data without hash": dict(kind="data"),
               "bss with hash": dict(sha256="0" * 64), "unsorted": dict(objects=[[4, 48, STATIC], [0, 4, GUARD]]),
               "overlap": dict(objects=[[0, 8, GUARD], [4, 48, STATIC]]), "outside": dict(objects=[[4, 49, STATIC]]),
               "pair": dict(objects=[[0, 4]]), "empty": dict(objects=[])}
        for label, entry in bad.items():
            with self.subTest(label), self.assertRaises(ValueError):
                g.local_data_of(self.unit(**entry))
        relro = self.unit(kind="data", sha256="0" * 64)
        relro["local_data"] = {".data.rel.ro": relro["local_data"].pop(".bss")}
        with self.assertRaises(ValueError):
            g.local_data_of(relro)

    def test_object_matching_rules(self):
        self.assertTrue(g.local_objects_match([[0, 12, "vHalf.1234"]], [[0, 12, "_ZN6glitch2psL5vHalfE"]]))
        self.assertFalse(g.local_objects_match([[0, 4, "_ZGVZ3foovE1x"]], [[0, 4, "_ZGVZ3barvE1x"]]))
        self.assertFalse(g.local_objects_match([[0, 4, "x"]], [[0, 4, "_ZZ3foovE1x"]]))
        self.assertFalse(g.local_objects_match([[0, 4, "x"]], [[0, 8, "x"]]))
        self.assertFalse(g.local_objects_match([[0, 4, "x"]], [[0, 4, "x"], [4, 4, "y"]]))

    def test_retail_span(self):
        with patch.object(g, "relocations", lambda elf: iter(())):
            g.validate_retail_local_data(bss_retail(GOOD_BSS), ".bss", BSS)
            cases = {
                "global inside": (BSS | {"size": 68, "objects": BSS["objects"] + [[52, 12, "_ZN6glitch2psL5vHalfE"]]}, GOOD_BSS),
                "straddle": (BSS | {"size": 50, "objects": [[0, 4, GUARD]]}, GOOD_BSS),
                "name differs": (BSS, [Symbol("_ZGVZ3foovE1e", 0xaaafe0, 4, 1, 0, 1), *GOOD_BSS[1:]]),
                "size differs": (BSS, [GOOD_BSS[0], Symbol(STATIC, 0xaaafe4, 44, 1, 0, 1), *GOOD_BSS[2:]]),
                "function": (BSS, [Symbol(GUARD, 0xaaafe0, 4, 2, 0, 1), *GOOD_BSS[1:]]),
                "wrong section kind": (BSS | {"kind": "data", "sha256": "0" * 64}, GOOD_BSS),
            }
            for label, (entry, symbols) in cases.items():
                with self.subTest(label), self.assertRaises(ValueError):
                    g.validate_retail_local_data(bss_retail(symbols), ".bss", entry)
        reloc = Relocation(".rel.dyn", ".dynsym", None, 0xaaafe8, 23, 0, None)
        with patch.object(g, "relocations", lambda elf: iter([reloc])), self.assertRaisesRegex(ValueError, "dynamic"):
            g.validate_retail_local_data(bss_retail(GOOD_BSS), ".bss", BSS)

    def test_record_and_script_and_spans(self):
        with patch.object(g, "check_source"):
            unit = self.unit()
            self.assertEqual(g.record_fields(unit)["local_data"], unit["local_data"])
            placed = g.placed_data(unit)
            rows = g.unit_sections({}, placed)
            self.assertIn((".lda0", 0xaaafe0, ".bss"), rows)
            self.assertIn((".lro0", 0x5c5040, ".rodata.str1.4"), rows)
            script = g.render_script({}, placed, "selected.o")
            self.assertIn(" .lda0 0xaaafe0 : { [s]elected.o(.bss) }", script)
            both = self.unit()
            both["local_data"] = {".rodata.str1.4": both["local_data"].pop(".bss")}
            with self.assertRaises(ValueError):
                g.validate_spec(both)


class LocalConstantTests(unittest.TestCase):
    # got-tools-v3.4: a compound literal `_ZZ<f>E<len>C.<n>` keys on "_ZZ<f>E" (the length digit
    # counts "C.<n>" and differs between builds).
    FN = "_ZZN10SpawnPoint23CreateAllSpawnInstancesEvE"
    NAME = FN + "6C"
    ENTRY = {"address": "0x5be1d0", "size": 128, "sha256": "0" * 64,
             "local_objects": [[112, 12, FN, "C.N"]]}

    def test_retail_and_compiled_match_by_offset_size_and_prefix(self):
        retail = fake_retail([cswtch(self.NAME + ".1980", 0x5be1d0 + 112, 12)])
        g.validate_retail_span_symbols(retail, ".rodata", self.ENTRY)
        table = [Symbol("", 0, 0, 0, 0, 0), Symbol(self.NAME + ".2001", 112, 12, 1, 0, 5)]
        g.check_compiled_span_symbols(table, 5, ".rodata", self.ENTRY)
        g.check_compiled_span_symbols([table[0], Symbol(self.FN + "3C.3", 112, 12, 1, 0, 5)], 5, ".rodata", self.ENTRY)
        for label, symbol in {"other function": cswtch("_ZZN3Foo3barEvE6C.1980", 0x5be1d0 + 112, 12),
                              "size": cswtch(self.NAME + ".1980", 0x5be1d0 + 112, 8),
                              "no suffix": cswtch(self.NAME, 0x5be1d0 + 112, 12)}.items():
            with self.subTest(label), self.assertRaises(ValueError):
                g.validate_retail_span_symbols(fake_retail([symbol]), ".rodata", self.ENTRY)
        with self.assertRaises(ValueError):
            g.check_compiled_span_symbols([table[0], Symbol("_ZZN3Foo3barEvE6C.7", 112, 12, 1, 0, 5)], 5,
                                          ".rodata", self.ENTRY)
        with self.assertRaises(ValueError):
            g.local_objects(".rodata", {**self.ENTRY, "local_objects": [[112, 12, "notmangled"]]})


# ------------------------------------------------------- local asm-label bindings

CLONE = "_ZNSt6vectorIP18ISceneNodeAnimatorE18_M_insert_overflowEPS1_.clone.5"


class LocalBindingTests(unittest.TestCase):
    def unit(self, **entry):
        unit = spec()
        unit["external_functions"][CLONE] = {"address": "0x333a61", "size": 120, "sha256": "0" * 64, **entry}
        return unit

    def rows(self, unit):
        with patch.object(g, "check_source"), patch.object(g, "full_rows", lambda base: [[n] for n in spec()["external_functions"]]):
            return g.local_bindings(unit, {})

    def test_only_non_declared_bindings_are_local(self):
        self.assertEqual(list(self.rows(self.unit())), [CLONE])
        with self.assertRaises(ValueError):
            self.rows(self.unit(plt_got="0x673d2c"))
        with self.assertRaises(ValueError):
            self.rows(self.unit(address="0x333a60"))

    def test_validate_spec_rejects_plt_got_on_a_local_binding(self):
        unit = self.unit(plt_got="0x673d2c")
        with patch.object(g, "check_source"), \
                patch.object(g, "full_rows", lambda base: [[n] for n in spec()["external_functions"]]):
            with self.assertRaisesRegex(ValueError, "local binding .* cannot carry plt_got"):
                g.validate_spec(unit)

    def test_assembly_defines_hidden_thumb_functions(self):
        text = g.local_binding_assembly({CLONE: {"address": "0x333a61", "size": 120}})
        self.assertIn(f".global {CLONE}\n.hidden {CLONE}\n.type {CLONE}, %function\n"
                      f".thumb_set {CLONE}, 0x333a60\n.size {CLONE}, 120", text)
        arm = g.local_binding_assembly({"_Z1fv.clone.1": {"address": "0x5792d0", "size": 8, "mode": "arm"}})
        self.assertIn(".set _Z1fv.clone.1, 0x5792d0", arm)
        with self.assertRaises(ValueError):
            g.local_binding_assembly({".LTHUNK0": {"address": "0x1", "size": 2}})

    def object(self, *symbols):
        return ElfFile("b.o", b"", 1, 40, 0, 0x05000000, [section(0, "", 0, 0, 0)],
                       [Symbol("", 0, 0, 0, 0, 0), *symbols])

    def test_assembled_object_must_hold_exactly_the_hidden_absolute_functions(self):
        rows = {CLONE: {"address": "0x333a61", "size": 120}}
        good = Symbol(CLONE, 0x333a61, 120, 0x12, 2, 0xfff1)
        g.validate_local_binding_object(self.object(good), rows)
        for label, symbol in {"default visibility": Symbol(CLONE, 0x333a61, 120, 0x12, 0, 0xfff1),
                              "not absolute": Symbol(CLONE, 0x333a61, 120, 0x12, 2, 1),
                              "arm bit": Symbol(CLONE, 0x333a60, 120, 0x12, 2, 0xfff1),
                              "object": Symbol(CLONE, 0x333a61, 120, 0x11, 2, 0xfff1)}.items():
            with self.subTest(label), self.assertRaises(ValueError):
                g.validate_local_binding_object(self.object(symbol), rows)
        with self.assertRaises(ValueError):
            g.validate_local_binding_object(self.object(good, Symbol("x", 1, 2, 0x12, 2, 0xfff1)), rows)

    def test_linked_binding_is_local_symtab_only(self):
        rows = {CLONE: {"address": "0x333a61", "size": 120}}
        g.validate_linked_local_bindings(self.object(Symbol(CLONE, 0x333a61, 120, 0x02, 0, 0xfff1)), rows)
        for label, symbols in {"dynamic": [Symbol(CLONE, 0x333a61, 120, 0x02, 0, 0xfff1),
                                            Symbol(CLONE, 0x333a61, 120, 0x12, 0, 0xfff1, ".dynsym")],
                               "global": [Symbol(CLONE, 0x333a61, 120, 0x12, 0, 0xfff1)],
                               "undefined import": [Symbol(CLONE, 0, 0, 0x12, 0, 0)],
                               "missing": []}.items():
            with self.subTest(label), self.assertRaises(ValueError):
                g.validate_linked_local_bindings(self.object(*symbols), rows)

    def test_local_binding_must_come_from_an_asm_label(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            (root / "src").mkdir()
            (root / "src/u.cpp").write_text("void f() {}\n")
            unit = {"source": "src/u.cpp", "flags": ["-O2"], "symbols": {}, "external_functions": {}}

            def tool(*args, **kwargs):
                class R:
                    stdout = ""
                if "-E" in args:
                    R.stdout = "void f() {}\n"
                elif "-print-search-dirs" in args:
                    R.stdout = f"install: {tmp}/tc/lib/gcc/arm-eabi/4.4.0/\n"
                elif "-M" in args:
                    R.stdout = f"u.o: {root / 'src/u.cpp'}\n"
                return R
            with patch.object(g, "dependency_paths", lambda text: {(root / "src/u.cpp").resolve()}):
                g.check_compiled_inputs(unit, tool, root)
                with self.assertRaisesRegex(ValueError, "asm label"):
                    g.check_compiled_inputs(unit, tool, root, {CLONE})


if __name__ == "__main__":
    unittest.main()
