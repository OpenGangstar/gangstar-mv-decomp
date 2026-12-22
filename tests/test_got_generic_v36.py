"""got-tools-v3.6: gotoff_code (GOTOFF literals holding a static function's address),
local_extras with a compiled LOCAL function, section_companions (uncredited retail functions
sharing a selected COMDAT section) and unit_global rows (a retail global OBJECT the unit defines
inside its anchored .bss block)."""

import unittest
from unittest.mock import patch

from tools import got_generic as g
from tools.elf import ElfFile, Section, Symbol
from tools.project import Relocation

INIT = "_ZN8RenderFX10InitializeERNS_24InitializationParametersE"
OPENER = "_ZL11file_openerPKc"


def sec(index, name, sh_type=1, flags=6, size=0, offset=0, addr=0, link=0, info=0):
    return Section(index, name, sh_type, flags, addr, offset, size, link, info, 4, 0)


def rel(section, type_id, symbol, location):
    return Relocation(".rel", ".symtab", section, location, type_id, symbol, None)


def init_object(extra_symbols=()):
    sections = [sec(0, "", 0, 0), sec(1, ".text." + INIT, size=152), sec(2, ".text." + OPENER, size=40, offset=152)]
    symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol("", 0, 0, 0x03, 0, 2), Symbol(INIT, 1, 152, 0x12, 0, 1),
               Symbol(OPENER, 1, 40, 0x02, 0, 2), Symbol(".LTHUNK9", 1, 40, 0x02, 0, 2), *extra_symbols]
    return ElfFile("unit.o", bytes(192), 1, 40, 0, 0x05000000, sections, symbols)


SPEC = {"symbols": {INIT: {"kind": "code", "address": "0x3b1c61"}},
        "local_extras": {OPENER: {"retail_name": OPENER, "address": "0x3b1d39", "size": 40}}}
EXTRAS = {2: {"name": OPENER, "address": 0x3b1d38, "local": OPENER}}


class GotoffCodeTests(unittest.TestCase):
    def row(self, symbol_index, word=0, extras=EXTRAS, selected=None):
        compiled = init_object()
        selected = selected if selected is not None else {1: (".text." + INIT, 0x3b1c60, 152, [compiled.symbols[2]])}
        return g.gotoff_code_row(compiled, INIT, rel(1, g.R_ARM_GOTOFF32, symbol_index, 0x84),
                                 compiled.symbols[symbol_index], word, selected, extras, SPEC)

    def test_local_extra_target(self):
        row = self.row(3)
        self.assertEqual((row["kind"], row["target"], row["retail_name"], row["target_address"], row["thumb"]),
                         ("gotoff_code", OPENER, OPENER, 0x3b1d38, 1))
        self.assertEqual(self.row(4)["target"], OPENER)  # LOCAL alias with the same value

    def test_rejections(self):
        with self.assertRaisesRegex(ValueError, "addend 0"):
            self.row(3, word=4)
        with self.assertRaisesRegex(ValueError, "selected or local-extra"):
            self.row(3, extras={2: {"name": OPENER, "address": 0x3b1d38}})  # a global extra
        with self.assertRaisesRegex(ValueError, "selected or local-extra"):
            self.row(3, extras={})

    def test_linked_word(self):
        row = {**self.row(3), "function": INIT, "offset": 0x84}
        self.assertEqual(((row["target_address"] | row["thumb"]) - g.GOT_ORIGIN) & 0xFFFFFFFF, 0xffd3e1b1)

    def test_retail_literal(self):
        row = {**self.row(3), "function": INIT, "offset": 0x84}

        class Retail:
            symbols = [Symbol(OPENER, 0x3b1d39, 40, 0x02, 0, 9)]

            def read_at(self, address, size):
                return (0xffd3e1b1).to_bytes(4, "little")

        with patch.object(g, "retail_definition_rows", lambda root=None: {}):
            g.check_retail_gotoff_code(Retail(), [row], {INIT: 0x3b1c60}, SPEC)
            Retail.symbols = [Symbol(OPENER, 0x3b1d39, 40, 0x12, 0, 9)]  # GLOBAL: binding differs
            with self.assertRaisesRegex(ValueError, "does not resolve"):
                g.check_retail_gotoff_code(Retail(), [row], {INIT: 0x3b1c60}, SPEC)

    def test_atexit_cleanup_accepts_gotoff(self):
        tcf = Symbol("__tcf_0", 1, 12, 0x02, 0, 2)
        sinit = Symbol("_GLOBAL__I_x", 1, 20, 0x02, 0, 1)
        compiled = ElfFile("u.o", bytes(64), 1, 40, 0, 0x05000000,
                           [sec(0, "", 0, 0), sec(1, ".text.startup", size=20), sec(2, ".text.__tcf_0", size=12)],
                           [Symbol("", 0, 0, 0, 0, 0), sinit, tcf, Symbol("__aeabi_atexit", 0, 0, 0x10, 0, 0)])
        relocs = [rel(1, g.R_ARM_GOTOFF32, 2, 16), rel(1, g.R_ARM_THM_CALL, 3, 8)]
        with patch.object(g, "relocations", lambda elf: iter(relocs)):
            g.check_atexit_cleanup(compiled, "__tcf_0", tcf)


THUNK = "_ZThn8_N10HudElement12processTouchEl"
BODY = "_ZN10HudElement12processTouchEl"
ROWS = {BODY: [BODY, "0x2b922d", 14, 2, 2, 0, False]}


def comdat(body_size=14, body_value=0x15, groups=()):
    sections = [sec(0, "", 0, 0), sec(1, ".text." + BODY, size=0x14 + body_size + 2), *groups]
    symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol(THUNK, 0, 20, 0x22, 0, 1), Symbol(BODY, body_value, body_size, 0x22, 0, 1)]
    return ElfFile("u.o", bytes(64), 1, 40, 0, 0x05000000, sections, symbols)


class CompanionTests(unittest.TestCase):
    SPEC = {"symbols": {THUNK: {"kind": "code", "address": "0x2b9218"}}, "section_companions": [BODY]}

    def layout(self, compiled, spec=None):
        with patch.object(g, "retail_definition_rows", lambda root=None: ROWS), \
                patch.object(g, "relocations", lambda elf: iter(())):
            return g.selected_layout(compiled, spec or self.SPEC)

    def test_tiles_with_the_selection_at_retail_delta(self):
        sections, starts = self.layout(comdat())
        self.assertEqual(starts, {THUNK: 0x2b9218, BODY: 0x2b922c})
        self.assertEqual([s.name for s in sections[1][3]], [THUNK, BODY])

    def test_rejections(self):
        with self.assertRaisesRegex(ValueError, "size/binding"):
            self.layout(comdat(body_size=16))
        with self.assertRaisesRegex(ValueError, "placement disagrees"):
            self.layout(comdat(body_value=0x19))
        with self.assertRaisesRegex(ValueError, "own function section|unselected globals"):
            self.layout(comdat(), {"symbols": self.SPEC["symbols"]})

    def test_group_holds_only_the_section(self):
        g.check_companion_group(comdat(), 1)
        group = sec(2, ".group", sh_type=g.SHT_GROUP, flags=0, size=12, offset=40)
        compiled = comdat(groups=[group, sec(3, ".text.other", size=4)])
        compiled.data = bytes(40) + (1).to_bytes(4, "little") + (1).to_bytes(4, "little") + (3).to_bytes(4, "little")
        with self.assertRaisesRegex(ValueError, "holds other sections"):
            g.check_companion_group(compiled, 1)

    def test_schema(self):
        with patch.object(g, "retail_definition_rows", lambda root=None: ROWS):
            g.validate_companions(self.SPEC)
            for spec in ({**self.SPEC, "section_companions": []}, {**self.SPEC, "extra_definitions": [BODY]},
                         {**self.SPEC, "section_companions": ["_ZN5Other1fEv"]}):
                with self.subTest(spec), self.assertRaises(ValueError):
                    g.validate_companions(spec)


GLOBAL = "_ZN11MenuManager22s_cheatActivationZonesE"
G_ROWS = {GLOBAL: [GLOBAL, "0xaa8000", 16, 1, 1, 0, False]}


def bss_spec(row=None):
    return {"symbols": {}, "local_data": {".bss": {"address": "0xaa7f3c", "size": 2700, "kind": "bss",
                                                   "objects": [row or [0xc4, 16, GLOBAL, "global"]]}}}


class UnitGlobalTests(unittest.TestCase):
    def test_schema(self):
        g.local_data_of(bss_spec())
        with patch.object(g, "retail_definition_rows", lambda root=None: G_ROWS):
            g.validate_unit_globals(bss_spec())
            with self.assertRaisesRegex(ValueError, "exactly the row"):
                g.validate_unit_globals(bss_spec([0xc8, 16, GLOBAL, "global"]))
        data = bss_spec()
        data["local_data"][".data"] = data["local_data"].pop(".bss")
        data["local_data"][".data"].update(kind="data", sha256="0" * 64)
        with self.assertRaises(ValueError):
            g.local_data_of(data)

    def test_uncredited_kind(self):
        with patch.object(g, "validate_spec", lambda spec, root=None: ({}, {}, {})):
            row, = g.uncredited_objects(bss_spec())
        self.assertEqual((row["kind"], row["binding"], row["credit"]), ("global", "global", 0))

    def test_retail_span(self):
        class Retail:
            sections = [Section(1, ".bss", g.SHT_NOBITS, 3, 0xaa0000, 0, 0x10000, 0, 0, 4, 0)]
            symbols = [Symbol(GLOBAL, 0xaa8000, 16, 0x11, 0, 1), Symbol(GLOBAL, 0xaa8000, 16, 0x11, 0, 1, ".dynsym")]

            def section_for_address(self, address):
                return self.sections[0]

        entry = bss_spec()["local_data"][".bss"]
        with patch.object(g, "relocations", lambda elf: iter(())):
            g.validate_retail_local_data(Retail(), ".bss", entry)
            Retail.symbols = [Symbol(GLOBAL, 0xaa8000, 16, 0x11, 0, 1)]
            with self.assertRaisesRegex(ValueError, "global OBJECT"):
                g.validate_retail_local_data(Retail(), ".bss", entry)

    def test_linked_dynsym(self):
        class Linked:
            def __init__(self, symbols):
                self.symbols = symbols

            def section(self, name):
                return Section(1, ".got", 1, 3, 0x673b88, 0, 0x100, 0, 0, 4, 0)

        with patch.object(g, "retail_definition_rows", lambda root=None: G_ROWS), \
                patch.object(g, "relocations", lambda elf: iter(())):
            g.validate_linked_unit_globals(Linked([Symbol(GLOBAL, 0xaa8000, 16, 0x11, 0, 9, ".dynsym")]), bss_spec())
            for bad in (Symbol(GLOBAL, 0xaa8000, 20, 0x11, 0, 9, ".dynsym"), Symbol(GLOBAL, 0xaa8000, 16, 0x21, 0, 9, ".dynsym"),
                        Symbol(GLOBAL, 0xaa8000, 16, 0x11, 2, 9, ".dynsym")):
                with self.subTest(bad), self.assertRaises(ValueError):
                    g.validate_linked_unit_globals(Linked([bad]), bss_spec())


if __name__ == "__main__":
    unittest.main()
