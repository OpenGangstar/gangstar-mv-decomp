"""Pure tests for got-tools-v3.3: selected retail LOCAL functions (credited by address) and
zero-initialised OBJECT extras in NOBITS sections. No compiler, linker or retail."""

from copy import deepcopy
import json
from pathlib import Path
import struct
import tempfile
import unittest
from unittest.mock import patch

from tools import got_generic as g
from tools.elf import ElfFile, Section, Symbol, SHT_GROUP
from tools.project import Relocation

ROOT = Path(__file__).resolve().parents[1]
CONFIG = json.loads((ROOT / "config/android-arm.json").read_bytes())
LOCAL = "_ZL11message_logPKc"


def sec(index, name, sh_type=1, flags=6, size=0, offset=0, addr=0, align=4):
    return Section(index, name, sh_type, flags, addr, offset, size, 0, 0, align, 0)


def unit(binding="local", name=LOCAL):
    return {"source": "src/game/ui/MenuFXMessageLog.cpp", "flags": ["-fPIC"], "verification_mode": g.MODE,
            "symbols": {name: {"kind": "code", "address": "0x3b0ee1", "binding": binding}}}


class LocalSelectionSchemaTests(unittest.TestCase):
    def validate(self, spec, declared=()):
        with patch.object(g, "check_source"), patch.object(g, "check_flags"), \
                patch.object(g, "full_rows", lambda base: [[n] for n in declared]), \
                patch.object(g, "load_base", lambda root=None: {}), \
                patch.object(g, "plt_by_name", lambda base: {}), \
                patch.object(g, "references_by_slot", lambda base: {}), \
                patch.object(g, "retail_definition_rows", lambda root=None: {}):
            return g.validate_spec(spec)

    def test_binding_key(self):
        self.validate(unit())
        self.assertEqual(g.local_selections(unit()), [LOCAL])
        plain = unit()
        del plain["symbols"][LOCAL]["binding"]
        self.validate(plain)
        self.assertEqual(g.local_selections(plain), [])
        for label, binding in {"global": "global", "weak": "weak", "bool": True}.items():
            with self.subTest(label), self.assertRaises(ValueError):
                self.validate(unit(binding))
        data = unit()
        data["symbols"][LOCAL]["kind"] = "data"
        with self.assertRaises(ValueError):
            self.validate(data)

    def test_local_name_cannot_be_a_retail_global(self):
        with self.assertRaisesRegex(ValueError, "retail global's name"):
            self.validate(unit(), declared=[LOCAL])

    def test_generated_initializers_and_tables_are_never_selected(self):
        for name in ("_GLOBAL__I_.._sources_x.cpp", "_GLOBAL__sub_I_x", "CSWTCH.12", "_Z1fv.clone.x",
                     "f.clone.1"):
            with self.subTest(name), self.assertRaisesRegex(ValueError, "cannot be selected"):
                self.validate(unit(name=name))
        for name in ("__tcf_0", "_Z1fi.clone.2"):
            with self.subTest(name):
                self.validate(unit(name=name))


class LocalSelectionObjectTests(unittest.TestCase):
    def analyze(self, info, name=LOCAL, relocs=()):
        sections = [sec(0, "", 0, 0), sec(1, ".text." + name, size=48)]
        symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol(name, 1, 48, info, 0, 1)]
        obj = ElfFile("unit.o", bytes(48), 1, 40, 0, 0x05000000, sections, symbols)
        spec = unit(name=name)
        with patch.object(g, "relocations", lambda elf: iter(relocs)), \
                patch.object(g, "validate_spec", lambda spec, root=None: ({}, {}, {})), \
                patch.object(g, "retail_definition_rows", lambda root=None: {}):
            return g.analyze_object(obj, spec)

    def test_local_definition_is_selected_and_globals_must_not_appear(self):
        analysis = self.analyze(0x02)
        self.assertEqual(analysis["definitions"], [])
        self.assertEqual(analysis["starts"], {LOCAL: 0x3b0ee0})
        for label, info in {"global": 0x12, "weak": 0x22}.items():
            with self.subTest(label), self.assertRaises(ValueError):
                self.analyze(info)
        # A GCC atexit cleanup needs its registration in the same object.
        with self.assertRaisesRegex(ValueError, "atexit cleanup"):
            self.analyze(0x02, name="__tcf_0")


class CloneSelectionTests(unittest.TestCase):
    CLONE = "_Z1fi.clone.2"

    def check(self, relocs, selected=(1, 2)):
        sections = [sec(0, "", 0, 0), sec(1, ".text." + self.CLONE, size=16), sec(2, ".text._Z6callerv", size=16),
                    sec(3, ".text._Z5otherv", size=16)]
        symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol(self.CLONE, 1, 16, 0x02, 0, 1)]
        obj = ElfFile("unit.o", bytes(48), 1, 40, 0, 0x05000000, sections, symbols)
        with patch.object(g, "relocations", lambda elf: iter(relocs)):
            g.check_clone_selection(obj, self.CLONE, symbols[1], {}, {index: None for index in selected})

    def test_called_by_another_selected_function(self):
        self.check([rel(2, 10, 1)])
        for label, (relocs, selected) in {"no caller": ([], (1, 2)), "unselected caller": ([rel(3, 10, 1)], (1, 2)),
                                          "self call only": ([rel(1, 10, 1)], (1, 2)),
                                          "address taken, not called": ([rel(2, 24, 1)], (1, 2))}.items():
            with self.subTest(label), self.assertRaisesRegex(ValueError, "selected clone"):
                self.check(relocs, selected)


class GeneratedIdentifierTests(unittest.TestCase):
    def test_scan(self):
        for text in ('static void __tcf_0(void*);', 'void _GLOBAL__I_x();', 'extern char CSWTCH[];',
                     'int CSWTCH_1;', 'void f() { g.clone.2(); }', 'extern "C" { void __tcf_12(); }'):
            with self.subTest(text), self.assertRaisesRegex(ValueError, "compiler-generated"):
                g.check_generated_identifiers(text, "x.cpp")
        for text in ('void f(int) __asm__("_Z1fi.clone.3");', '// __tcf_0 is GCC\'s', '/* _GLOBAL__I_ */',
                     'int my__tcf_0, __tcf_0x;',
                     'const char* s = "CSWTCH.1";', 'static void message_log(const char*);'):
            with self.subTest(text):
                g.check_generated_identifiers(text, "x.cpp")

    def test_check_source_scans_includes(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "src").mkdir()
            (root / "src/a.cpp").write_text('#include "b.h"\nvoid f() {}\n', encoding="utf-8")
            (root / "src/b.h").write_text("static void __tcf_0(void*) {}\n", encoding="utf-8")
            with self.assertRaisesRegex(ValueError, "compiler-generated"):
                g.check_source({"source": "src/a.cpp", "flags": [], "symbols": {}}, root)
            (root / "src/b.h").write_text("static void cleanup(void*) {}\n", encoding="utf-8")
            g.check_source({"source": "src/a.cpp", "flags": [], "symbols": {}}, root)


def retail_with(symbols):
    sections = [sec(0, "", 0, 0), sec(1, ".text", 1, 6, 0x1000, 0, 0x3b0000), sec(2, ".data", 1, 3, 0x100, 0, 0x6c0000)]
    return ElfFile("retail.so", bytes(0x1100), 3, 40, 0, 0x05000002, sections, [Symbol("", 0, 0, 0, 0, 0), *symbols])


class RetailLocalSelectionTests(unittest.TestCase):
    ENTRY = {"kind": "code", "address": "0x3b0ee1", "binding": "local"}
    GOOD = Symbol(LOCAL, 0x3b0ee1, 48, 0x02, 0, 1)

    def test_by_address(self):
        g.validate_retail_local_selection(retail_with([self.GOOD]), LOCAL, self.ENTRY)
        # Six retail __tcf_0 exist; the address picks exactly one.
        tcf = [Symbol("__tcf_0", 0x3b0001 + 0x40 * i, 32, 0x02, 0, 1) for i in range(6)]
        g.validate_retail_local_selection(retail_with(tcf), "__tcf_0", {**self.ENTRY, "address": "0x3b0081"})
        cases = {
            "global": [Symbol(LOCAL, 0x3b0ee1, 48, 0x12, 0, 1)],
            "weak": [Symbol(LOCAL, 0x3b0ee1, 48, 0x22, 0, 1)],
            "other name at the address": [Symbol("_ZL5otherv", 0x3b0ee1, 48, 0x02, 0, 1)],
            "alias at the address": [self.GOOD, Symbol("_ZL5aliasv", 0x3b0ee1, 48, 0x02, 0, 1)],
            "exported at the address": [self.GOOD, Symbol("exported", 0x3b0ee1, 48, 0x12, 0, 1, ".dynsym")],
            "not in .text": [Symbol(LOCAL, 0x3b0ee1, 48, 0x02, 0, 2)],
            "absent": [],
        }
        for label, symbols in cases.items():
            with self.subTest(label), self.assertRaises(ValueError):
                g.validate_retail_local_selection(retail_with(symbols), LOCAL, self.ENTRY)


def tcf_object(relocs):
    """1 .text.__tcf_0, 2 .text._GLOBAL__I_x (registers it)."""
    sections = [sec(0, "", 0, 0), sec(1, ".text.__tcf_0", size=16), sec(2, ".text._GLOBAL__I_x", size=16),
                sec(3, ".text._Z5otherv", size=16)]
    symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol("__tcf_0", 1, 16, 0x02, 0, 1),
               Symbol("_GLOBAL__I_x", 1, 16, 0x02, 0, 2), Symbol("__aeabi_atexit", 0, 0, 0x10, 0, 0),
               Symbol("__cxa_atexit", 0, 0, 0x10, 0, 0), Symbol("free", 0, 0, 0x10, 0, 0)]
    obj = ElfFile("unit.o", bytes(32), 1, 40, 0, 0x05000000, sections, symbols)
    return obj, symbols[1]


def rel(section, type_id, symbol, location=0):
    return Relocation(".rel", ".symtab", section, location, type_id, symbol, None)


class AtexitCleanupTests(unittest.TestCase):
    def check(self, relocs):
        obj, symbol = tcf_object(relocs)
        with patch.object(g, "relocations", lambda elf: iter(relocs)):
            g.check_atexit_cleanup(obj, "__tcf_0", symbol)

    def test_registered_by_gcc(self):
        self.check([rel(2, 24, 1, 8), rel(2, 10, 3, 0)])
        self.check([rel(2, 24, 1, 8), rel(2, 10, 4, 0)])
        for label, relocs in {
            "registrar called from another section": [rel(2, 24, 1, 8), rel(3, 10, 3, 0)],
            "no registrar call": [rel(2, 24, 1, 8)],
            "no reference": [rel(2, 10, 3, 0)],
            "other callee": [rel(2, 24, 1, 8), rel(2, 10, 5, 0)],
            "self reference only": [rel(1, 24, 1, 8), rel(2, 10, 3, 0)],
        }.items():
            with self.subTest(label), self.assertRaisesRegex(ValueError, "atexit cleanup"):
                self.check(relocs)


ROW = ["_ZZN12CGameFactory11getInstanceEvE2gf", "0x6814cc", 4, 2, 1, 0, False]


def nobits_object(*, flags=3, size=4, value=0, sym_size=4, info=0x21, extra=(), group=None, align=4, sh_type=8):
    sections = [sec(0, "", 0, 0), sec(1, ".bss." + ROW[0], sh_type, flags, size, align=align),
                sec(2, ".bss.other", 8, 3, 4)]
    data = b""
    if group is not None:
        data = struct.pack(f"<{len(group) + 1}I", 1, *group)
        sections.append(Section(3, ".group", SHT_GROUP, 0, 0, 0, len(data), 0, 0, 4, 4))
    symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol(".bss." + ROW[0], 0, 0, 3, 0, 1),
               Symbol(ROW[0], value, sym_size, info, 0, 1), *extra]
    obj = ElfFile("unit.o", data, 1, 40, 0, 0x05000000, sections, symbols)
    return obj, symbols[2], sections[1]


class NobitsExtraObjectTests(unittest.TestCase):
    def check(self, row=ROW, **kwargs):
        obj, symbol, section = nobits_object(**kwargs)
        g.check_nobits_extra(obj, row[0], symbol, section, row)

    def test_accepts_weak_static_and_own_group(self):
        self.check()
        self.check(group=[1])
        self.check(row=["g", "0xae0185", 1, 2, 1, 0, False], size=1, sym_size=1, align=1)

    def test_rejections(self):
        cases = {
            "code extra": dict(row=[ROW[0], "0x6814cd", 4, 2, 2, 0, False], info=0x22),
            "function symbol": dict(info=0x22),
            "global instead of weak": dict(info=0x11),
            "size differs from retail": dict(size=8, sym_size=8),
            "tail bytes": dict(size=8),
            "not at offset 0": dict(value=4, size=8),
            "second symbol": dict(extra=[Symbol("other", 0, 4, 0x01, 0, 1)]),
            "not writable": dict(flags=2),
            "executable": dict(flags=7),
            "misaligned": dict(row=[ROW[0], "0x6814ce", 4, 2, 1, 0, False]),
            "group with another section": dict(group=[1, 2]),
        }
        for label, kwargs in cases.items():
            with self.subTest(label), self.assertRaisesRegex(ValueError, "NOBITS extra"):
                self.check(**kwargs)


def bss_retail(symbols=(), bss=(0x681400, 0x200)):
    sections = [sec(0, "", 0, 0), sec(1, ".bss", 8, 3, bss[1], 0, bss[0]), sec(2, ".data", 1, 3, 0x100, 0, 0x680000)]
    return ElfFile("retail.so", bytes(0x100), 3, 40, 0, 0x05000002, sections,
                   [Symbol("", 0, 0, 0, 0, 0), Symbol(ROW[0], 0x6814cc, 4, 0x21, 0, 1), *symbols])


EXTRA = {"name": ROW[0], "section": ".bss." + ROW[0], "size": 4, "address": 0x6814cc, "retail_size": 4,
         "nobits": True}


class NobitsExtraRetailAndLinkTests(unittest.TestCase):
    def retail(self, retail, extra=EXTRA, relocs=()):
        with patch.object(g, "relocations", lambda elf: iter(relocs)):
            g.validate_retail_nobits_extra(retail, extra)

    def test_retail_span(self):
        self.retail(bss_retail([Symbol(ROW[0], 0x6814cc, 4, 0x21, 0, 1, ".dynsym"),
                                Symbol("next", 0x6814d0, 8, 0x21, 0, 1), Symbol("$d", 0x6814cc, 0, 0, 0, 1)]))
        cases = {
            "in .data": (bss_retail(), {**EXTRA, "address": 0x680010}, ()),
            "past .bss": (bss_retail(bss=(0x681400, 0xce)), EXTRA, ()),
            "overlapping symbol": (bss_retail([Symbol("big", 0x6814c8, 8, 0x11, 0, 1)]), EXTRA, ()),
            "dynamic relocation": (bss_retail(), EXTRA, (Relocation(".rel.dyn", ".dynsym", None, 0x6814cc, 23, 0,
                                                                    None),)),
        }
        for label, (retail, extra, relocs) in cases.items():
            with self.subTest(label), self.assertRaises(ValueError):
                self.retail(retail, extra, relocs)

    def linked(self, sh_type=8, fill=b"\0\0\0\0"):
        section = Section(1, ".ext0", sh_type, 3, 0x6814cc, 0, 4, 0, 0, 4, 0)
        symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol(ROW[0], 0x6814cc, 4, 0x21, 0, 1)]
        return ElfFile("linked.elf", fill, 3, 40, 0, 0x05000002, [sec(0, "", 0, 0), section], symbols)

    def test_linked_storage(self):
        with patch.object(g, "retail_definition_rows", lambda root=None: {ROW[0]: ROW}):
            g.validate_linked_extras(self.linked(), [EXTRA])
            g.validate_linked_extras(self.linked(1), [EXTRA])
            with self.assertRaisesRegex(ValueError, "zero-initialised"):
                g.validate_linked_extras(self.linked(1, b"\1\0\0\0"), [EXTRA])

    def test_no_dynamic_relocation_inside_and_spans(self):
        image = type("L", (), {"section": lambda self, name: type("S", (), {"sh_addr": 0x673b88,
                                                                              "sh_size": 0x100})()})()
        inside = Relocation(".rel.dyn", ".dynsym", None, 0x6814cc, 2, 1, None)
        with patch.object(g, "relocations", lambda elf: iter([inside])):
            g.validate_dynamic_relocation_sites(image, [{**EXTRA, "nobits": False}])
            with self.assertRaises(ValueError):
                g.validate_dynamic_relocation_sites(image, [EXTRA])
        analysis = {"sections": {}, "section_sizes": {}, "extras": [EXTRA], "static_initializer": None}
        with patch.object(g, "placed_data", lambda spec: {".bss": {"address": "0x6814c8", "size": 8}}):
            with self.assertRaisesRegex(ValueError, "overlaps"):
                g.check_spans(None, {}, analysis)


class NativePathTests(unittest.TestCase):
    def test_cygdrive_letter_is_uppercased(self):
        self.assertTrue(str(g.native_path("/cygdrive/c/tmp/x")).replace("\\", "/").endswith("C:/tmp/x"))


TWO_TCF = {"units": {
    "a": {"source": "src/a.cpp", "symbols": {"__tcf_0": {"kind": "code", "address": "0x2a4c09", "binding": "local"}}},
    "b": {"source": "src/b.cpp", "symbols": {"__tcf_0": {"kind": "code", "address": "0x313bed", "binding": "local"}}}}}


class RepositorySelectionTests(unittest.TestCase):
    def test_check_repository_rejects_a_retail_span_selected_twice(self):
        from tools.check_repository import duplicate_selections
        self.assertEqual(duplicate_selections(CONFIG), [])
        self.assertEqual(duplicate_selections(TWO_TCF), [])
        twice = deepcopy(TWO_TCF)
        twice["units"]["b"]["symbols"]["_ZL5aliasv"] = {"kind": "code", "address": "0x2a4c09"}
        self.assertEqual(duplicate_selections(twice), [(0x2a4c08, "code", ["a:__tcf_0", "b:_ZL5aliasv"])])

    def test_same_named_locals_in_two_units_keep_separate_progress_keys(self):
        from tools import workflow
        evidence = {"symbols": {"a": {"__tcf_0": {"origin": "game", "size": 68}},
                                "b": {"__tcf_0": {"origin": "game", "size": 52}}}}
        with patch.object(workflow, "CONFIG", TWO_TCF):
            self.assertEqual(workflow.matched_spans(evidence),
                             {(0x2a4c08, 68, "thumb"): "src/a.cpp", (0x313bec, 52, "thumb"): "src/b.cpp"})

    def test_objdiff_views_of_same_named_locals_in_two_units(self):
        from dataclasses import replace
        from tools.objdiff_view import linked_symbol_view
        with tempfile.TemporaryDirectory() as directory, \
                patch("tools.objdiff_view.zero_section_addresses"):
            root = Path(directory)
            for unit_name, value in (("a", 0x2a4c09), ("b", 0x313bed)):
                source, output = root / f"{unit_name}.elf", root / f"{unit_name}.objdiff.elf"
                source.write_bytes(bytes(range(16)) + b"meta-" + unit_name.encode())
                text = Section(1, ".sel0", 1, 6, value & ~1, 0, 16, 0, 0, 4, 0)
                image = ElfFile(str(source), source.read_bytes(), 3, 40, 0, 0x5000002,
                                [Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0), text],
                                [Symbol("__tcf_0", value, 16, 0x02, 0, 1)])
                view = ElfFile(str(output), bytes(range(16)) + b"view", 3, 40, 0, 0x5000002,
                               [image.sections[0], replace(text, name=".text.__tcf_0", sh_addr=0)],
                               [Symbol("__tcf_0", 1, 16, 0x02, 0, 1)])

                def tool(name, *args, view=view, output=output):
                    self.assertIn("--keep-symbol=__tcf_0", args)
                    output.write_bytes(view.data)
                with patch("tools.objdiff_view.ElfFile.load", return_value=view):
                    linked_symbol_view(image, output, ["__tcf_0"], tool=tool)
                provenance = json.loads(output.with_suffix(".json").read_text(encoding="utf-8"))
                self.assertEqual(provenance["symbols"][0]["address"], hex(value))

    def test_objdiff_units_are_keyed_by_unit(self):
        units = json.loads((ROOT / "objdiff.json").read_bytes())["units"]
        for key in ("name", "base_path", "target_path"):
            values = [entry[key] for entry in units if key in entry]
            self.assertEqual(len(values), len(set(values)), key)


if __name__ == "__main__":
    unittest.main()


class UnsuffixedLocalConstantTests(unittest.TestCase):
    NAME = "_ZZL18GetModulationValueiiiPA16_KiS1_PiS2_E8RepVals0"

    def test_key_is_the_whole_name_and_never_pairs_with_a_suffixed_object(self):
        exact = Symbol(self.NAME, 0x100, 16, 0x01, 0, 1)
        suffixed = Symbol(self.NAME + ".12", 0x100, 16, 0x01, 0, 1)
        self.assertEqual(g.local_object_key(exact, 0x100), (0, 16, self.NAME, "exact"))
        self.assertEqual(g.local_object_key(suffixed, 0x100), (0, 16, self.NAME))
        self.assertNotEqual(g.local_object_key(exact), g.local_object_key(suffixed))
        self.assertIsNone(g.local_object_key(Symbol("_ZL3tab", 0, 16, 0x01, 0, 1)))

    def test_schema_rows(self):
        entry = {"address": "0x5d829c", "size": 32, "sha256": "0" * 64,
                 "local_objects": [[0, 16, self.NAME, "exact"], [16, 16, self.NAME[:-1] + "1", "exact"]]}
        self.assertEqual(len(g.local_objects(".rodata", entry)), 2)
        for row in ([0, 16, self.NAME, "prefix"], [0, 16, self.NAME + ".1", "exact"], [0, 16, "_ZL3tab", "exact"]):
            with self.subTest(row), self.assertRaises(ValueError):
                g.local_objects(".rodata", {**entry, "local_objects": [row]})

    def test_retail_and_compiled_sides_require_local_objects(self):
        class Retail:
            symbols = [Symbol(self.NAME, 0x5d829c, 16, 0x11, 0, 7)]   # GLOBAL OBJECT
        entry = {"address": "0x5d829c", "size": 16, "sha256": "0" * 64,
                 "local_objects": [[0, 16, self.NAME, "exact"]]}
        with self.assertRaisesRegex(ValueError, "overlaps a named symbol"):
            g.validate_retail_span_symbols(Retail, ".rodata", entry)
        Retail.symbols = [Symbol(self.NAME, 0x5d829c, 16, 0x01, 0, 7)]
        g.validate_retail_span_symbols(Retail, ".rodata", entry)
        with self.assertRaisesRegex(ValueError, "global or function"):
            g.check_compiled_span_symbols([Symbol(self.NAME, 0, 16, 0x11, 0, 3)], 3, ".rodata", entry)
        g.check_compiled_span_symbols([Symbol(self.NAME, 0, 16, 0x01, 0, 3)], 3, ".rodata", entry)
