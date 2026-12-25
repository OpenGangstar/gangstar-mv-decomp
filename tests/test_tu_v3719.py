"""got-tools-v3.7.19: exported constants between the unit's own objects in a shared `.rodata`."""

from copy import deepcopy
import unittest
from unittest.mock import patch

from tools import got_generic as g
from tools import tu_rules as r
from tools.elf import Symbol
from tools.project import Relocation
from tests import test_tu_v3715 as v3715
from tests.test_tu_v3713 import NoRelocations, symbol
from tests.test_tu_v376 import CAR, Rodata, sha
from tests.test_tu_v378 import JUMP_SITES, JUMP_SPEC

# MenuManager.cpp: setText's jump table, s_GlypOptimizerDataCount and its neighbours, the vehicle tables.
CONSTANT = "_ZN11MenuManager24s_GlypOptimizerDataCountE"
PARTS = [{"offset": 0, "size": 8, "function": "_Z1fi"},
         {"offset": 8, "size": 12, "object": CONSTANT, "kind": "global"},
         {"offset": 20, "size": 8, "object": v3715.COMPOUND, "kind": "C.N"}]
SHARED = {"address": "0x5bd9b0", "size": 28, "sha256": "0" * 64, "parts": PARTS}
SPEC = {**JUMP_SPEC, "tu": CAR, "jump_tables": {".rodata": SHARED}}


def shared(*parts):
    return {**SHARED, "parts": deepcopy(list(parts))}


class SchemaTests(unittest.TestCase):
    def test_accepted(self):
        self.assertEqual(g.jump_tables_of(SPEC), {".rodata": SHARED})
        self.assertEqual(g.unit_globals_of(SPEC), {CONSTANT: (".rodata", 8, 12)})

    def refuse(self, message, entry):
        with self.assertRaisesRegex(ValueError, message):
            g.jump_tables_of({**SPEC, "jump_tables": {".rodata": entry}})

    def test_an_own_part_on_each_side(self):
        message = "on each side"
        self.refuse(message, {**shared(*PARTS[:2]), "size": 20})
        first = {**PARTS[1], "offset": 0}
        self.refuse(message, {**shared(first, {**PARTS[2], "offset": 12}), "size": 20})
        self.refuse(message, {**shared(first), "size": 12})
        # A CSWTCH part is not tied to a file, so it proves nothing about its neighbour.
        self.refuse(message, shared(PARTS[0], PARTS[1], {"offset": 20, "size": 8, "object": "CSWTCH.3"}))
        # Several constants in a row share their neighbours.
        g.jump_tables_of({**SPEC, "jump_tables": {".rodata": shared(
            PARTS[0], {**PARTS[1], "size": 4}, {**PARTS[1], "offset": 12, "size": 8, "object": "_ZN1A1kE"}, PARTS[2])}})

    def test_shape(self):
        for label, change in {"a generated name": {"object": "CSWTCH.3"}, "a clone": {"object": "_Z1fv.clone.2"},
                              "not a name": {"object": "a b"}, "extra key": {"credit": 1}}.items():
            with self.subTest(label):
                self.refuse("part", shared(PARTS[0], {**PARTS[1], **change}, PARTS[2]))
        self.refuse("part", shared({**PARTS[0], "kind": "global"}, *PARTS[1:]))

    def test_declared_twice(self):
        twice = shared(PARTS[0], {**PARTS[1], "size": 4}, {**PARTS[1], "offset": 12, "size": 8}, PARTS[2])
        with self.assertRaisesRegex(ValueError, "declared twice"):
            g.unit_globals_of({**SPEC, "jump_tables": {".rodata": twice}})


class PinnedRowTests(unittest.TestCase):
    ROW = [CONSTANT, "0x5bd9b8", 12, 1, 1, 0, False]

    def check(self, row=ROW, **change):
        with patch.object(g, "retail_definition_rows", return_value={} if row is None else {CONSTANT: row}):
            g.validate_unit_globals({**SPEC, **change})

    def test_the_retail_row(self):
        self.check()
        rows = {"unknown": None, "address": (1, "0x5bd9bc"), "size": (2, 8), "weak": (3, 2), "function": (4, 2),
                "hidden": (5, 2), "import": (6, True)}
        for label, edit in rows.items():
            row = None if edit is None else [edit[1] if i == edit[0] else v for i, v in enumerate(self.ROW)]
            with self.subTest(label), self.assertRaisesRegex(ValueError, "unit_global must be"):
                self.check(row)

    def test_not_also_an_extra(self):
        with self.assertRaisesRegex(ValueError, "unit_global must be"):
            self.check(extra_definitions=[CONSTANT])

    def test_a_named_part_with_a_globals_name_is_still_refused(self):
        name = "_ZN7Vehicle13grabSceneNodeEiPPPv"
        parts = shared(PARTS[0], {**PARTS[1], "object": name, "kind": "named"}, PARTS[2])
        spec = {"source": "src/x.cpp", "flags": ["-fPIC", "-fno-data-sections"], "verification_mode": r.TU_MODE,
                "tu": CAR, "symbols": {"_Z1fi": {"kind": "code", "address": "0x2c0001"}},
                "jump_tables": {".rodata": parts}}
        with patch.object(g, "check_source"), self.assertRaisesRegex(ValueError, "name of a retail global"):
            g.validate_spec(spec)

    def test_no_credit(self):
        with patch.object(g, "validate_spec", return_value=({}, {}, {})):
            rows = g.uncredited_objects(SPEC)
        self.assertEqual([(row["name"], row["binding"], row["kind"], row["credit"]) for row in rows],
                         [(CONSTANT, "global", "global", 0), (v3715.COMPOUND, "local", "C.N", 0)])


class CompiledTests(unittest.TestCase):
    helper = v3715.SharedObjectPartTests()

    def layout(self, literal=20, sites=JUMP_SITES, initializer=False, entry=SHARED, other=0, **change):
        unit = self.helper.unit(literal, **{"named": CONSTANT, "bind": 1, **change})
        if other:
            unit.symbols[4] = Symbol(CONSTANT, 8, 12, 0x11, other, 3)
        return self.helper.layout(unit, entry, sites, initializer)

    def refuse(self, message, **change):
        with self.assertRaisesRegex(ValueError, message):
            self.layout(**change)

    def test_accepted(self):
        self.layout()
        self.layout(initializer=True)

    def test_the_object_is_the_declared_global(self):
        for label, change in {"local": {"bind": 0}, "weak": {"bind": 2}, "hidden": {"other": 2},
                              "another name": {"named": "_ZN1A1kE"}, "another size": {"size": 8}}.items():
            with self.subTest(label):
                self.refuse("undeclared symbol", **change)
        named = shared(PARTS[0], {**PARTS[1], "kind": "named"}, PARTS[2])
        self.refuse("undeclared symbol", entry=named)

    def test_no_literal_addresses_it(self):
        for literal in (8, 12, 19):
            for initializer in (False, True):
                with self.subTest(literal=literal, initializer=initializer):
                    self.refuse("addresses a global part", literal=literal, initializer=initializer)

    def test_a_got_literal_of_a_selected_function(self):
        # MenuManager::update reads s_cheatActivationSequence through its GOT slot.
        unit = self.helper.unit(20, named=CONSTANT, bind=1)
        names = [s.name for s in unit.symbols]
        constant, compound = names.index(CONSTANT), names.index(v3715.COMPOUND + "3C.7")
        got = lambda index, section=2, kind=26: Relocation(".rel.text", ".symtab", section, 8, kind, index, None)
        self.layout(sites=[*JUMP_SITES, got(constant)])
        self.layout(sites=[*JUMP_SITES, got(constant)], initializer=True)
        message = "referenced other than by a GOTOFF literal"
        self.refuse(message, sites=[*JUMP_SITES, got(compound)])              # a LOCAL part has no GOT slot
        self.refuse(message, sites=[*JUMP_SITES, got(constant, kind=2)])       # R_ARM_ABS32
        self.refuse(message, sites=[*JUMP_SITES, got(constant, section=9)])    # not a selected function

    def test_no_relocation_inside(self):
        self.refuse("relocation lies outside the shared jump tables",
                    sites=[*JUMP_SITES, Relocation(".rel.rodata", ".symtab", 3, 12, 2, 1, None)])


class RetailTests(NoRelocations):
    START, DATA = 0x5bd9b0, bytes(range(28))

    def check(self, files=("Car.cpp",), start_group=None, drop=(), extra=(), data=DATA, **change):
        def exported(table):
            row = {"name": CONSTANT, "at": 8, "size": 12, "bind": 1, "other": 0, **change.get(table, {})}
            out = symbol(row["name"], self.START + row["at"], row["size"], 1, row["bind"])
            out.table, out.st_other = "." + table, row["other"]
            return out
        image = Rodata(self.START, data)
        rows = {"start": symbol("$d", self.START), "compound": symbol(v3715.COMPOUND + "6C.2098", self.START + 20, 8, 1),
                "symtab": exported("symtab"), "dynsym": exported("dynsym")}
        before = [symbol(start_group, 0, 0, 4), rows.pop("start")] if start_group else []
        image.symbols = [*before, *(symbol(f, 0, 0, 4) for f in files),
                         *(row for key, row in rows.items() if key not in drop), *extra]
        image.sections = [None, image.rodata]
        with patch.object(g, "select", return_value=symbol("_Z1fi", 0x1001, 40, 2, 1)), \
                patch.object(g.retail_got, "normalize_relocations", return_value=[]):
            g.validate_retail_jump_table(image, {**SPEC, "tu": {"name": "Car.cpp", "file_symbol_index": 0}}, ".rodata",
                                         {**SHARED, "sha256": sha(self.DATA)})

    def refuse(self, message, **change):
        with self.assertRaisesRegex(ValueError, message):
            self.check(**change)

    def test_proven(self):
        self.check()

    def test_the_bytes(self):
        self.refuse("bytes differ", data=bytes(28))

    def test_both_tables_hold_exactly_it(self):
        for table in ("symtab", "dynsym"):
            for label, edit in {"name": {"name": "_ZN1A1kE"}, "address": {"at": 12, "size": 8}, "size": {"size": 8},
                                "local": {"bind": 0}, "weak": {"bind": 2}, "hidden": {"other": 2}}.items():
                with self.subTest(table=table, change=label):
                    self.refuse("holds named symbols", **{table: edit})
        self.refuse("no object at a declared part, or two", drop=("symtab",))
        self.refuse("not exported exactly once", drop=("dynsym",))
        twice = symbol(CONSTANT, self.START + 8, 12, 1, 1)
        twice.table = ".dynsym"
        self.refuse("not exported exactly once", extra=[twice])

    def test_the_neighbours_belong_to_the_unit(self):
        self.refuse("not a retail object of the unit's TU", files=("Car.cpp", "Bus.cpp"))
        self.refuse(r"does not start at a \$d of the unit's TU", drop=("start",))


if __name__ == "__main__":
    unittest.main()
