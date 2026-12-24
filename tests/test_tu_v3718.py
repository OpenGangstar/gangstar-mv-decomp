"""got-tools-v3.7.18: bindings that only a foreign COMDAT function uses, and a WEAK vtable that only its own
class's foreign destructors refer to (ASprite.cpp's Rct<int>)."""

import unittest
from unittest.mock import patch

from tools import got_generic as g
from tools import tu_rules as r
from tools.elf import ElfFile, Section, Symbol
from tools.project import Relocation
from tests.test_tu_v3714 import ATOF, CALL, DIGESTS, FADD, GOT_BREL, SCHECK, SIZE, STAND_IN, WLM, site, spec, unit_object
from tests.test_tu_v376 import CAR, KEY

VEHICLE = {"name": "Vehicle.cpp", "file_symbol_index": 14083}


class ForeignBindingTests(unittest.TestCase):
    """f selected; the foreign COMDAT fast_atof_move calls __aeabi_fadd, which f does not."""

    def analyze(self, sites=(site(2, 8, CALL, 3),), compiled=None, **change):
        change = {"tu": VEHICLE, "library_comdats": None, "foreign_comdats": {ATOF: dict(DIGESTS)},
                  "external_functions": {"__aeabi_fadd": FADD}, **change}
        with patch.object(g, "relocations", lambda elf: iter(sites)), patch.object(g, "check_source"):
            return g.analyze_object(compiled or unit_object(), spec(**change))

    def refuse(self, message, *args, **kwargs):
        with self.assertRaisesRegex(ValueError, message):
            self.analyze(*args, **kwargs)

    BAN = "extra-only bindings are allowed only on legacy units.*"

    def test_call_is_extra_only(self):
        analysis = self.analyze()
        self.assertEqual(analysis["extra_only_bindings"], ["__aeabi_fadd"])
        self.assertEqual(analysis["sites"], [])

    def test_got_literal_is_extra_only(self):
        analysis = self.analyze((site(2, 8, GOT_BREL, 3),), unit_object(imports=(SCHECK,)),
                                external_functions=None, external_globals={SCHECK: WLM})
        self.assertEqual(analysis["extra_only_bindings"], [SCHECK])

    def test_a_selected_use_wins(self):
        self.assertEqual(self.analyze((site(2, 8, CALL, 3), site(1, 4, CALL, 3)))["extra_only_bindings"], [])

    def test_only_a_declared_foreign_comdat(self):
        self.refuse(self.BAN + "__aeabi_fadd", foreign_comdats=None)
        self.refuse(self.BAN + "__aeabi_fadd", (site(3, 0, CALL, 3),), unit_object(extra=True),
                    extra_definitions=sorted([ATOF, STAND_IN]))

    def test_only_inside_the_compared_body(self):
        self.analyze((site(2, SIZE - 4, CALL, 3),), unit_object(tail=bytes(4)))
        for offset in (SIZE - 2, SIZE):
            with self.subTest(offset=offset):
                self.refuse(self.BAN + "__aeabi_fadd", (site(2, offset, CALL, 3),), unit_object(tail=bytes(4)))

    def test_only_calls_and_got_literals(self):
        for kind in (2, 24):
            with self.subTest(kind=kind):
                self.refuse(self.BAN + "__aeabi_fadd", (site(2, 8, kind, 3),))


VTABLE, D0, D1 = "_ZTV3RctIiE", "_ZN3RctIiED0Ev", "_ZN3RctIiED1Ev"


def sec(index, name, kind=1, size=0, offset=0, flags=6):
    return Section(index, name, kind, flags, 0, offset, size, 0, 0, 4, 0)


def vtable_object():
    """Selected KEY (1), Rct<int>'s D1 (2), D0 (3) and vtable (4) in one group, and a second function (5)."""
    group = b"".join(i.to_bytes(4, "little") for i in (1, 2, 3, 4))
    sections = [sec(0, ""), sec(1, ".text." + KEY, size=8), sec(2, ".text." + D1, size=24, offset=8),
                sec(3, ".text." + D0, size=32, offset=32), sec(4, ".data.rel.ro." + VTABLE, size=16, offset=64, flags=3),
                sec(5, ".text._Z5otherv", size=8, offset=80), sec(6, ".group", 17, len(group), 88)]
    symbols = [Symbol("", 0, 0, 0, 0, 0), Symbol(KEY, 1, 8, 0x12, 0, 1), Symbol(D1, 1, 24, 0x22, 0, 2),
               Symbol(D0, 1, 32, 0x22, 0, 3), Symbol(VTABLE, 0, 16, 0x21, 0, 4), Symbol("_Z5otherv", 1, 8, 0x12, 0, 5)]
    return ElfFile("unit.o", bytes(88) + group, 1, 40, 0, 0x05000000, sections, symbols)


def ref(section, symbol, kind=GOT_BREL):
    return Relocation(".rel", ".symtab", section, 0, kind, symbol, None)


class VtableGroupTests(unittest.TestCase):
    # D1 and D0 store the vtable pointer; the vtable points at both.
    CLOSED = [ref(2, 4), ref(3, 4), ref(4, 2, 2), ref(4, 3, 2)]

    def check(self, sites, foreign=(D0, D1, VTABLE)):
        rows = {name: g.retail_definition_rows()[name] for name in (D0, D1, VTABLE)}
        compiled = vtable_object()
        names = {D1: 2, D0: 3, VTABLE: 4}
        extras = [{"name": name, "section": compiled.sections[names[name]].name,
                   "address": int(rows[name][1], 16) & ~1, "size": rows[name][2], "retail_size": rows[name][2],
                   "compiled_size": rows[name][2], "nobits": False} for name in (D0, D1, VTABLE)]
        unit = {"verification_mode": r.TU_MODE, "tu": dict(CAR), "symbols": {KEY: {"kind": "code", "address": "0x1"}},
                "extra_definitions": sorted(names), "foreign_comdats": {name: DIGESTS for name in sorted(foreign)}}
        with patch.object(g, "selected_layout", return_value=({1: (".text." + KEY, 0, 8, [])}, {})), \
                patch.object(g, "relocations", return_value=sites):
            return g.check_foreign_comdats(compiled, unit, extras)

    def test_names(self):
        self.assertEqual(g.vtable_destructors(VTABLE), {D0, D1, "_ZN3RctIiED2Ev"})
        self.assertEqual(g.vtable_destructors("_ZTVN1a1bE"), {"_ZN1a1bD0Ev", "_ZN1a1bD1Ev", "_ZN1a1bD2Ev"})
        for name in (D1, KEY, "_ZTS1A", "_ZTI1A"):
            self.assertEqual(g.vtable_destructors(name), set())

    def test_closed_group(self):
        reached = self.check(self.CLOSED)
        self.assertEqual(set(reached), {D0, D1, VTABLE})
        self.assertEqual(reached[VTABLE], [])

    def test_a_destructor_the_vtable_does_not_reach(self):
        with self.assertRaisesRegex(ValueError, f"{D0}: a foreign COMDAT is not referenced"):
            self.check(self.CLOSED[:3])

    def test_a_reference_from_any_other_code_ends_the_exception(self):
        with self.assertRaisesRegex(ValueError, "a foreign COMDAT is not referenced"):
            self.check([*self.CLOSED, ref(5, 4)])

    def test_every_referring_destructor_is_declared_foreign(self):
        with self.assertRaisesRegex(ValueError, "a foreign COMDAT is not referenced"):
            self.check(self.CLOSED, foreign=(D1, VTABLE))

    def test_a_selected_reference_reaches_the_group_as_before(self):
        reached = self.check([*self.CLOSED, ref(1, 4)])
        self.assertIn(".text." + KEY, reached[VTABLE])


if __name__ == "__main__":
    unittest.main()
