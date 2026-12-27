"""Pure tests for got-tools-v3.2 static_initializer (a TU's `_GLOBAL__I_` function placed at its
retail address, uncredited, with its .init_array discarded or, since v3.8.0, placed at the declared
retail word). No compiler, linker or retail."""

from copy import deepcopy
import hashlib
import os
from pathlib import Path
import struct
import unittest
from unittest.mock import patch

from tools import got_generic as g
from tools.elf import ElfFile, Section, Symbol, SHT_GROUP
from tools.project import Relocation

FUNC = "_GLOBAL__I_.._src_game_world_World.cpp"
TEXT = ".text." + FUNC
# World::GetInstance's TU initializer: vHalf = (0.5, 0.5, 0.5) through the .bss anchor.
BODY = bytes.fromhex("044b054a7b449b18fc2292051a605a609a6070470c00000000000000")
RETAIL_BODY = BODY[:20] + bytes.fromhex("74f63b00c4124300")
SHA = hashlib.sha256(RETAIL_BODY).hexdigest()
ENTRY = {"address": "0x2b450d", "size": 28, "sha256": SHA}
BSS = {"address": "0xaa4e4c", "size": 20, "kind": "bss", "objects": [[0, 12, "_ZN6glitch2psL5vHalfE"]]}


def sec(index, name, sh_type=1, flags=6, size=0, offset=0, info=0, addr=0):
    return Section(index, name, sh_type, flags, addr, offset, size, 0, info, 4, 0)


def initializer_object(*, extra_sections=(), extra_symbols=(), body=BODY, array=b"\0\0\0\0", func_info=0x02,
                       func_value=1, func_size=28, func_name=FUNC, text_name=TEXT, array_size=4, group=None):
    """1 text, 2 .init_array, 3 .rel.init_array, 4 .bss, 5 .rel.text, 6 .data (unallocated by default)."""
    sections = [sec(0, "", 0, 0), sec(1, text_name, size=len(body)), sec(2, ".init_array", 14, 3, array_size, 28),
                sec(3, ".rel.init_array", 9, 0, 8, info=2), sec(4, ".bss", 8, 3, 20),
                sec(5, ".rel" + text_name, 9, 0, 32, info=1), sec(6, ".data", 1, 3, 0), *extra_sections]
    data = body + array
    if group is not None:
        raw = struct.pack(f"<{len(group) + 1}I", 1, *group)
        sections.append(Section(len(sections), ".group", SHT_GROUP, 0, 0, len(data), len(raw), 0, 0, 4, 4))
        data += raw
    symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol(text_name, 0, 0, 3, 0, 1), Symbol("$t", 0, 0, 0, 0, 1),
               Symbol("$d", 20, 0, 0, 0, 1), Symbol(func_name, func_value, func_size, func_info, 0, 1),
               Symbol(".LANCHOR0", 0, 0, 0, 0, 4), Symbol("_ZN6glitch2psL5vHalfE", 0, 12, 1, 0, 4),
               Symbol("_GLOBAL_OFFSET_TABLE_", 0, 0, 0x10, 0, 0), Symbol("local_data", 0, 4, 1, 0, 6),
               *extra_symbols]
    return ElfFile("unit.o", data, 1, 40, 0, 0x05000000, sections, symbols)


FUNC_INDEX = 4
CALL_INDEX, GLOBAL_INDEX = 9, 10
IMPORTS = [Symbol("_Z4callv", 0, 0, 0x10, 0, 0), Symbol("gGlobal", 0, 0, 0x10, 0, 0)]
INIT_RELOC = Relocation(".rel.init_array", ".symtab", 2, 0, 38, FUNC_INDEX, None)
BODY_RELOCS = [Relocation(".rel.text", ".symtab", 1, 0x14, 25, 7, None),
               Relocation(".rel.text", ".symtab", 1, 0x18, 24, 5, None)]


def unit(**entry):
    return {"static_initializer": {**ENTRY, **entry}}


class SchemaTests(unittest.TestCase):
    def test_entry_schema(self):
        self.assertIsNone(g.static_initializer_of({}))
        self.assertEqual(g.static_initializer_of(unit()), ENTRY)
        for label, bad in {"missing sha": {"address": "0x2b450d", "size": 28},
                           "extra key": {**ENTRY, "symbol": FUNC}, "odd size": {**ENTRY, "size": 27},
                           "zero size": {**ENTRY, "size": 0}, "bool size": {**ENTRY, "size": True},
                           "bad sha": {**ENTRY, "sha256": "x"}, "upper hex": {**ENTRY, "address": "0x2B450D"},
                           "arm size": {**ENTRY, "address": "0x2b450c", "size": 30}, "list": [ENTRY]}.items():
            with self.subTest(label), self.assertRaises(ValueError):
                g.static_initializer_of({"static_initializer": bad})

    def test_key_is_in_the_closed_schema_and_the_record(self):
        self.assertIn("static_initializer", g.KEYS)
        with patch.object(g, "validate_spec", lambda spec: ({}, {}, {})), \
                patch.object(g, "local_data_of", lambda spec: {}):
            self.assertEqual(g.record_fields(unit())["static_initializer"], ENTRY)
            self.assertNotIn("static_initializer", g.record_fields({}))


class ObjectLayoutTests(unittest.TestCase):
    """Condition 3 and 6: the object side."""

    def layout(self, obj, relocs=(INIT_RELOC, *BODY_RELOCS), spec=None):
        with patch.object(g, "relocations", lambda elf: iter(relocs)):
            return g.static_initializer_layout(obj, unit() if spec is None else spec)

    def test_accepts_the_gcc_shape(self):
        found = self.layout(initializer_object())
        self.assertEqual((found["index"], found["array"], found["section"], found["address"], found["size"]),
                         (1, 2, TEXT, 0x2b450c, 28))
        abs32 = Relocation(".rel.init_array", ".symtab", 2, 0, 2, FUNC_INDEX, None)
        self.assertEqual(self.layout(initializer_object(), (abs32, *BODY_RELOCS))["index"], 1)
        self.assertIsNone(self.layout(initializer_object(), spec={}))

    def test_rejections(self):
        other = Relocation(".rel.text", ".symtab", 1, 0, 2, FUNC_INDEX, None)
        cases = {
            "global function": (initializer_object(func_info=0x12), None),
            "not a function": (initializer_object(func_info=0x01), None),
            "size differs": (initializer_object(func_size=24), None),
            "mode differs": (initializer_object(func_value=0), None),
            "section not named after it": (initializer_object(text_name=".text.other"), None),
            "unplain name": (initializer_object(func_name="_GLOBAL__I_a*b", text_name=".text._GLOBAL__I_a*b"), None),
            "second initializer": (initializer_object(extra_symbols=[Symbol("_GLOBAL__I_b", 1, 4, 2, 0, 1)]), None),
            "other symbol in section": (initializer_object(extra_symbols=[Symbol("obj", 0, 4, 1, 0, 1)]), None),
            "nonzero addend": (initializer_object(array=b"\1\0\0\0"), None),
            "array size": (initializer_object(array_size=8, array=bytes(8)), None),
            "fini array": (initializer_object(extra_sections=[sec(7, ".fini_array", 15, 3, 4)]), None),
            "ctors": (initializer_object(extra_sections=[sec(7, ".ctors", 1, 3, 4)]), None),
            "second init array": (initializer_object(extra_sections=[sec(7, ".init_array", 14, 3, 4)]), None),
            "grouped": (initializer_object(group=[1]), None),
            "relocation type": (initializer_object(), [Relocation(".rel.init_array", ".symtab", 2, 0, 3,
                                                                  FUNC_INDEX, None), *BODY_RELOCS]),
            "section symbol target": (initializer_object(), [Relocation(".rel.init_array", ".symtab", 2, 0, 38,
                                                                        1, None), *BODY_RELOCS]),
            "two entries": (initializer_object(), [INIT_RELOC, INIT_RELOC, *BODY_RELOCS]),
            "no entry": (initializer_object(), BODY_RELOCS),
            "other reference": (initializer_object(), [INIT_RELOC, other]),
            "missing function": (initializer_object(func_name="helper", text_name=".text.helper"), None),
        }
        for label, (obj, relocs) in cases.items():
            with self.subTest(label), self.assertRaises(ValueError):
                self.layout(obj, (INIT_RELOC, *BODY_RELOCS) if relocs is None else relocs)


class RelocationAllowlistTests(unittest.TestCase):
    """Condition 2: the initializer's relocations use the selected-code allowlist and accounting."""

    BINDING = {"_Z4callv": {"address": "0x2b4001", "size": 8, "sha256": "0" * 64}}
    GLOBALS = {"gGlobal": {"got_slot": "0x6759f8"}}

    def analyze(self, relocs, bindings=None, globals_=None, body=BODY, local_data=None, imports=True):
        obj = initializer_object(body=body, extra_symbols=IMPORTS if imports else ())
        bindings = {} if bindings is None else bindings
        globals_ = {} if globals_ is None else globals_
        with patch.object(g, "relocations", lambda elf: iter([INIT_RELOC, *relocs])), \
                patch.object(g, "validate_spec", lambda spec, root=None: (bindings, globals_, {})), \
                patch.object(g, "local_data_of", lambda spec: {".bss": BSS} if local_data is None else local_data), \
                patch.object(g, "selected_layout", lambda compiled, spec: ({}, {})), \
                patch.object(g, "retail_definition_rows", lambda root=None: {}):
            return g.analyze_object(obj, {**unit(), "symbols": {}})

    def test_gotpc_and_gotoff_into_declared_local_data(self):
        analysis = self.analyze(BODY_RELOCS, imports=False)
        rows = [(r["function"], r["kind"], r["offset"]) for r in analysis["sites"]]
        self.assertEqual(rows, [(g.STATIC_INIT_KEY, "gotpc", 0x14), (g.STATIC_INIT_KEY, "gotoff", 0x18)])
        self.assertEqual(analysis["starts"][g.STATIC_INIT_KEY], 0x2b450c)
        self.assertEqual(analysis["static_initializer"],
                         {"section": TEXT, "address": 0x2b450c, "size": 28, "sha256": SHA})
        self.assertNotIn(FUNC, str(analysis["definitions"]) + str(analysis["extras"]) + str(analysis["discarded"]))

    def test_calls_and_got_count_as_declared_externals(self):
        body = bytearray(BODY)
        body[0:4] = bytes.fromhex("fff7feff")
        body[16:20] = bytes(4)
        call = Relocation(".rel.text", ".symtab", 1, 0, 10, CALL_INDEX, None)
        got = Relocation(".rel.text", ".symtab", 1, 0x10, 26, GLOBAL_INDEX, None)
        analysis = self.analyze([*BODY_RELOCS, call, got], self.BINDING, self.GLOBALS, bytes(body))
        self.assertEqual({r["kind"] for r in analysis["sites"]}, {"gotpc", "gotoff", "thumb", "got"})
        with self.assertRaisesRegex(ValueError, "not all called"):
            self.analyze(BODY_RELOCS, self.BINDING, imports=False)
        with self.assertRaisesRegex(ValueError, "not all GOT-referenced"):
            self.analyze(BODY_RELOCS, {}, self.GLOBALS, imports=False)

    def test_rejections(self):
        body = bytearray(BODY)
        body[16:20] = bytes(4)
        cases = {
            "undeclared call": ([*BODY_RELOCS, Relocation(".rel.text", ".symtab", 1, 0, 10, CALL_INDEX, None)],
                                {}, {}),
            "call to a local function": ([*BODY_RELOCS, Relocation(".rel.text", ".symtab", 1, 0, 10, 5, None)],
                                         self.BINDING, {}),
            "undeclared GOT": ([*BODY_RELOCS, Relocation(".rel.text", ".symtab", 1, 0x10, 26, GLOBAL_INDEX,
                                                         None)], {}, {}),
            "GOTOFF outside local data": ([BODY_RELOCS[0], Relocation(".rel.text", ".symtab", 1, 0x18, 24, 8,
                                                                      None)], {}, {}),
            "REL32": ([*BODY_RELOCS, Relocation(".rel.text", ".symtab", 1, 0x10, 3, 5, None)], {}, {}),
            "absolute": ([*BODY_RELOCS, Relocation(".rel.text", ".symtab", 1, 0x10, 2, GLOBAL_INDEX, None)],
                         {}, {}),
            "RELA": ([*BODY_RELOCS, Relocation(".rela.text", ".symtab", 1, 0x10, 26, GLOBAL_INDEX, 0)],
                     {}, self.GLOBALS),
        }
        for label, (relocs, bindings, globals_) in cases.items():
            with self.subTest(label), self.assertRaises(ValueError):
                self.analyze(relocs, bindings, globals_, bytes(body))

    def test_undeclared_initializer_is_an_undeclared_section(self):
        obj = initializer_object()
        with patch.object(g, "relocations", lambda elf: iter([INIT_RELOC, *BODY_RELOCS])), \
                patch.object(g, "validate_spec", lambda spec, root=None: ({}, {}, {})), \
                patch.object(g, "local_data_of", lambda spec: {".bss": BSS}), \
                patch.object(g, "selected_layout", lambda compiled, spec: ({}, {})), \
                patch.object(g, "retail_definition_rows", lambda root=None: {}), \
                self.assertRaisesRegex(ValueError, "undeclared section"):
            g.analyze_object(obj, {"symbols": {}})


def retail_image(symbols, words=(0x2b450d, 0x2b341d), body=RETAIL_BODY):
    """.text at 0x2b4000 (0x1000 bytes), .init_array at 0x63cbdc."""
    text = bytearray(0x1000)
    text[0x50c:0x50c + len(body)] = body
    array = b"".join(struct.pack("<I", w) for w in words)
    sections = [sec(0, "", 0, 0), sec(1, ".text", 1, 6, 0x1000, 0, addr=0x2b4000),
                sec(2, ".init_array", 14, 3, len(array), 0x1000, addr=0x63cbdc)]
    return ElfFile("retail.so", bytes(text) + array, 3, 40, 0, 0x05000002, sections,
                   [Symbol("", 0, 0, 0, 0, 0), *symbols])


GOOD_RETAIL = [Symbol("_GLOBAL__I_.._sources_Game_World_World.cpp", 0x2b450d, 28, 0x02, 0, 1)]


def relative(words):
    return [Relocation(".rel.dyn", ".dynsym", None, 0x63cbdc + 4 * i, 23, 0, None) for i in range(len(words))]


class RetailTests(unittest.TestCase):
    """Condition 4: the retail side, by address."""

    def check(self, symbols=GOOD_RETAIL, words=(0x2b450d, 0x2b341d), relocs=None, entry=ENTRY, body=RETAIL_BODY):
        relocs = relative(words) if relocs is None else relocs
        with patch.object(g, "relocations", lambda elf: iter(relocs)):
            g.validate_retail_static_initializer(retail_image(symbols, words, body), entry)

    def test_accepts_the_retail_initializer(self):
        self.check()
        self.check(entry={**ENTRY, "init_array": "0x63cbdc"})

    def test_rejections(self):
        name = GOOD_RETAIL[0].name
        cases = {
            "global": dict(symbols=[Symbol(name, 0x2b450d, 28, 0x12, 0, 1)]),
            "object": dict(symbols=[Symbol(name, 0x2b450d, 28, 0x01, 0, 1)]),
            "size": dict(symbols=[Symbol(name, 0x2b450d, 24, 0x02, 0, 1)]),
            "absent": dict(symbols=[]),
            "exported": dict(symbols=[*GOOD_RETAIL, Symbol(name, 0x2b450d, 28, 0x12, 0, 1, ".dynsym")]),
            "bytes": dict(body=BODY),
            "not named by init_array": dict(words=(0x2b341d,)),
            "named twice": dict(words=(0x2b450d, 0x2b450d)),
            "other entry inside": dict(words=(0x2b450d, 0x2b4511)),
            "not RELATIVE": dict(relocs=[Relocation(".rel.dyn", ".dynsym", None, 0x63cbdc, 2, 1, None),
                                         *relative((0, 0))[1:]]),
            "mode": dict(entry={**ENTRY, "address": "0x2b450c"}),
            "another init_array word": dict(entry={**ENTRY, "init_array": "0x63cbe0"}),
        }
        for label, kwargs in cases.items():
            with self.subTest(label), self.assertRaises(ValueError):
                self.check(**kwargs)


class LinkTests(unittest.TestCase):
    """Conditions 1, 2 (spans and sections) and 3 (discard and .dynamic)."""

    SINIT = {"section": TEXT, "address": 0x2b450c, "size": 28, "sha256": SHA}

    def test_script_places_sinit_and_discards_only_the_init_array(self):
        script = g.render_script({".text._ZN5World11GetInstanceEv": 0x2b458c}, {}, "selected.o", (), (), self.SINIT)
        self.assertIn(f" .sinit 0x2b450c : {{ [s]elected.o({TEXT}) }}", script)
        self.assertEqual(script.splitlines()[2], " /DISCARD/ : { [s]elected.o(.init_array) }")
        self.assertEqual(g.render_script({}, {}, "selected.o").count("/DISCARD/"), 1)
        self.assertIn((".sinit", 0x2b450c, TEXT), g.unit_sections({}, {}, (), self.SINIT))
        with self.assertRaises(ValueError):
            g.unit_sections({}, {}, (), {**self.SINIT, "section": ".text._GLOBAL__I_*"})

    WORD = {**SINIT, "thumb": 1, "init_array": 0x63cbdc}

    def test_script_places_the_declared_init_array_word(self):
        """got-tools-v3.8.0"""
        script = g.render_script({}, {}, "selected.o", (), (), self.WORD)
        self.assertIn(" .sia 0x63cbdc : { [s]elected.o(.init_array) }", script)
        self.assertNotIn("(.init_array) }", script.split(" .sia ")[0])
        self.assertEqual(script.count("/DISCARD/"), 1)
        analysis = {"sections": {}, "section_sizes": {}, "extras": [], "static_initializer": self.WORD}
        with patch.object(g, "placed_data", lambda spec: {}):
            self.assertIn((0x63cbdc, 0x63cbe0, ".sia"), g.fixed_spans(None, {}, analysis))

    def test_linked_init_array_word_names_the_initializer(self):
        def image(word, name=".sia"):
            linked = self.linked([(name, 0x63cbdc, 4, 14)])
            code = linked.read_at
            linked.read_at = lambda address, size: struct.pack("<I", word) if address == 0x63cbdc else code(address, size)
            return linked
        g.validate_linked_static_initializer(image(0x2b450d), self.WORD)
        with self.assertRaisesRegex(ValueError, "does not hold"):
            g.validate_linked_static_initializer(image(0x2b450c), self.WORD)
        with self.assertRaisesRegex(ValueError, "init/fini"):
            g.validate_linked_static_initializer(image(0x2b450d, ".init_array"), self.WORD)
        with self.assertRaisesRegex(ValueError, "init/fini"):
            g.validate_linked_static_initializer(image(0x2b450d), self.SINIT)

    def test_init_array_address_is_a_word_and_retails_own(self):
        with self.assertRaisesRegex(ValueError, "address of a word"):
            g.static_initializer_of(unit(init_array="0x63cbde"))
        self.assertEqual(g.static_initializer_of(unit(init_array="0x63cbdc"))["init_array"], "0x63cbdc")

    def test_spans_include_sinit(self):
        analysis = {"sections": {".text.a": 0x2b4520}, "section_sizes": {".text.a": 16}, "extras": [],
                    "static_initializer": self.SINIT}
        with patch.object(g, "placed_data", lambda spec: {}):
            self.assertIn((0x2b450c, 0x2b4528, ".sinit"), g.fixed_spans(None, {}, analysis))
            with self.assertRaisesRegex(ValueError, "overlaps"):
                g.check_spans(None, {}, analysis)
            analysis["sections"] = {".text.a": 0x2b4528}
            g.check_spans(None, {}, analysis)

    def linked(self, sections, body=RETAIL_BODY):
        class Sec:
            def __init__(self, name, addr, size, sh_type=1):
                self.name, self.sh_addr, self.sh_size, self.sh_type = name, addr, size, sh_type

        class Img:
            def __init__(self):
                self.sections = [Sec(*row) for row in sections]
                self.symbols = []

            def sections_named(self, name):
                return [s for s in self.sections if s.name == name]

            def read_at(self, addr, size):
                return body[addr - 0x2b450c:addr - 0x2b450c + size]
        return Img()

    def test_linked_section_and_exact_bytes(self):
        compiled = type("C", (), {"sections_named": lambda self, name: [type("S", (), {"sh_size": 28})()]})()
        good = self.linked([(".sinit", 0x2b450c, 28)])
        g.validate_linked_unit_sections(good, compiled, {}, {}, (), (), self.SINIT)
        g.validate_linked_static_initializer(good, self.SINIT)
        g.validate_linked_static_initializer(self.linked([]), None)
        with self.assertRaises(ValueError):
            g.validate_linked_unit_sections(self.linked([]), compiled, {}, {}, (), (), self.SINIT)
        with self.assertRaises(ValueError):
            g.validate_linked_unit_sections(self.linked([(".sinit", 0x2b4510, 28)]), compiled, {}, {}, (), (),
                                            self.SINIT)
        # Exact comparison: one byte of a relocated literal differing is a mismatch (no masking).
        with self.assertRaisesRegex(ValueError, "linked bytes differ"):
            g.validate_linked_static_initializer(self.linked([], RETAIL_BODY[:-1] + b"\1"), self.SINIT)
        for name, sh_type in ((".init_array", 14), (".fini_array", 15), (".ctors", 1), (".foo", 14)):
            with self.subTest(name), self.assertRaisesRegex(ValueError, "init/fini"):
                g.validate_linked_static_initializer(self.linked([(name, 0x700000, 4, sh_type)]), self.SINIT)

    def test_dynamic_relocation_into_sinit_is_rejected(self):
        image = type("L", (), {"section": lambda self, name: type("S", (), {"sh_addr": 0x673b88,
                                                                              "sh_size": 0x100})()})()
        ok = Relocation(".rel.dyn", ".dynsym", None, 0x673b90, 23, 0, None)
        bad = Relocation(".rel.dyn", ".dynsym", None, 0x2b4520, 23, 0, None)
        with patch.object(g, "relocations", lambda elf: iter([ok])):
            g.validate_dynamic_relocation_sites(image, [])
        with patch.object(g, "relocations", lambda elf: iter([ok, bad])), self.assertRaises(ValueError):
            g.validate_dynamic_relocation_sites(image, [])


DYNAMIC = [(1, 0x16c722), (1, 0x16c72a), (1, 0x16c737), (1, 0x16c747), (1, 0x16c754), (1, 0x16c75c),
           (1, 0x16c765), (16, 0), (4, 0xc00000), (5, 0xc9213c), (6, 0xc2a09c), (10, 0x18f87d), (11, 0x10),
           (3, 0x673b88), (2, 0x978), (20, 0x11), (23, 0xe27d8c), (17, 0xe219bc), (18, 0x63d0), (19, 8),
           (0x6ffffffa, 0xc73), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0)]
DSOS = ["libc.so", "libGLESv2.so", "libGLESv1_CM.so", "libstdc++.so", "libm.so", "libdl.so", "liblog.so"]


class DynamicTests(unittest.TestCase):
    def image(self, rows=DYNAMIC, needed=DSOS):
        raw = b"".join(struct.pack("<II", *row) for row in rows)

        class Sec:
            def __init__(self, name, addr, size, offset=0):
                self.name, self.sh_addr, self.sh_size, self.sh_offset = name, addr, size, offset

        class Img:
            data = raw
            sections = [Sec(".dynamic", 0x673aa0, len(raw)), Sec(".dynstr", 0xc9213c, 0x18f87d),
                        Sec(".dynsym", 0xc2a09c, 0x10), Sec(".rel.plt", 0xe27d8c, 0x978),
                        Sec(".rel.dyn", 0xe219bc, 0x63d0)]

            def sections_named(self, name):
                return [s for s in self.sections if s.name == name]

            def needed_libraries(self):
                return list(needed)
        return Img()

    def test_pinned_dynamic(self):
        base = {"dsos": [{"name": name} for name in DSOS]}
        g.validate_linked_dynamic(self.image(), base)
        init_array = list(DYNAMIC)
        init_array[21:23] = [(25, 0x700000), (27, 4)]
        changed = list(DYNAMIC)
        changed[8] = (4, 0xc00010)
        strtab = list(DYNAMIC)
        strtab[9] = (5, 0xc92140)
        for label, image in {"DT_INIT_ARRAY": self.image(init_array), "fixed value": self.image(changed),
                             "STRTAB": self.image(strtab), "short": self.image(DYNAMIC[:-1]),
                             "needed order": self.image(needed=DSOS[::-1])}.items():
            with self.subTest(label), self.assertRaises(ValueError):
                g.validate_linked_dynamic(image, base)


RETAIL_PATH = Path(os.environ.get("MIAMI_RETAIL_SO", "baselib/libGangster2.so"))


@unittest.skipUnless(RETAIL_PATH.is_file(), "needs the pinned retail libGangster2.so (MIAMI_RETAIL_SO)")
class RetailDynamicTests(unittest.TestCase):
    def test_retail_dynamic_values_match_the_pinned_retail_image(self):
        from tools.project import load_retail
        retail = load_retail(RETAIL_PATH)
        dynamic = retail.section(".dynamic")
        rows = list(struct.iter_unpack("<II", retail.data[dynamic.sh_offset:dynamic.sh_offset + dynamic.sh_size]))
        values = {tag: value for tag, value in rows if tag}
        self.assertEqual({tag: values[tag] for tag in g.DYNAMIC_RETAIL}, g.DYNAMIC_RETAIL)
        self.assertEqual(dynamic.sh_addr, 0x673AA0)
        self.assertEqual(retail.needed_libraries(), DSOS)
        # Context-only values really differ from retail, and retail's init tags are absent from the context.
        self.assertTrue(all(values[tag] != value for tag, value in g.DYNAMIC_CONTEXT.items()))
        self.assertTrue({14, 25, 27} <= set(values) and not {14, 25, 27} & set(g.DYNAMIC_TAGS))


class SuggestTests(unittest.TestCase):
    def test_picks_the_initializer_whose_gotoff_lands_on_the_derived_anchor(self):
        # Two retail initializers with identical code; only one's GOTOFF literal reaches 0xaa4e4c.
        other = RETAIL_BODY[:24] + struct.pack("<I", 0x431000)
        text_symbols = [*GOOD_RETAIL, Symbol("_GLOBAL__I_b", 0x2b4531, 28, 0x02, 0, 1)]
        image = retail_image(text_symbols, (0x2b450d, 0x2b4531), RETAIL_BODY + bytes(8) + other)
        obj = initializer_object()
        with patch.object(g, "relocations", lambda elf: iter([INIT_RELOC, *BODY_RELOCS])):
            entry, index = g.suggest_static_initializer(obj, image, {".bss": 0xaa4e4c})
            self.assertEqual((entry, index), ({**ENTRY, "init_array": "0x63cbdc"}, 1))
            self.assertIsNone(g.suggest_static_initializer(obj, image, {}))


if __name__ == "__main__":
    unittest.main()
