"""got-tools-v3.7.14: library_comdats, a WEAK library function whose retail copy lies in the unit TU's
own code range (Application.cpp's glitch::core::fast_atof_move, 0x2843c4), proven and uncredited."""

from contextlib import ExitStack
import os
from pathlib import Path
import struct
import tempfile
from types import SimpleNamespace
import unittest
from unittest.mock import MagicMock, patch

from tools import got_generic as g
from tools import tu_rules as r
from tools.elf import ElfFile, Section, Symbol
from tools.project import Relocation

APP = {"name": "Application.cpp", "file_symbol_index": 256}
KEY = ("Application.cpp", "256")
ATOF, PLACE, SIZE = "_ZN6glitch4core14fast_atof_moveEPKcRf", 0x2843C4, 352
F, STAND_IN = "_Z1fv", "_ZN7Vehicle13grabSceneNodeEiPPPv"
FADD = {"address": "0x27efdc", "size": 12, "plt_got": "0x673f94",
        "sha256": "427d9b6a027fd22e0e350612da3b7b4aef28db2a5146f843d9ccf98d4b7421aa"}
WLM = {"got_slot": "0x676b70"}
SCHECK = "_ZZN3glf11InputDevice19InputPrimitiveArrayINS_6CursorEEixEjE6sCheck"
DIGESTS = {"sha256": "0" * 64, "relocations_sha256": "0" * 64}
CALL, GOT_BREL, GOTOFF = 10, 26, 24


def spec(**extra):
    result = {"source": "src/x.cpp", "flags": ["-fPIC"], "verification_mode": r.TU_MODE, "tu": dict(APP),
              "symbols": {F: {"kind": "code", "address": "0x2c0001"}}, "extra_definitions": [ATOF],
              "library_comdats": {ATOF: dict(DIGESTS)}}
    result.update(extra)
    return {key: value for key, value in result.items() if value is not None}


def unit_object(bind=2, grouped=True, size=SIZE, tail=b"", imports=("__aeabi_fadd",), extra=False, symbols=()):
    """f (16 bytes, section 1) and fast_atof_move (section 2) in its section group; section 3 may
    hold a plain extra function."""
    body = bytes(size) + tail
    group = struct.pack("<II", 1, 2) if grouped else struct.pack("<I", 1)
    data = bytes(16) + body + bytes(8) + group
    sections = [Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0),
                Section(1, ".text." + F, 1, 6, 0, 0, 16, 0, 0, 4, 0),
                Section(2, ".text." + ATOF, 1, 6, 0, 16, len(body), 0, 0, 4, 0),
                Section(3, ".text." + STAND_IN if extra else ".comment", 1, 6 if extra else 0, 0, 16 + len(body), 8,
                        0, 0, 4, 0),
                Section(4, ".group", 17, 0, 0, 24 + len(body), len(group), 0, 0, 4, 4)]
    table = [Symbol("", 0, 0, 0, 0, 0), Symbol(F, 1, 16, 0x12, 0, 1), Symbol(ATOF, 1, size, bind << 4 | 2, 0, 2)]
    table += [Symbol(name, 0, 0, 0x10, 0, 0) for name in imports]
    if extra:
        table.append(Symbol(STAND_IN, 1, 8, 0x12, 0, 3))
    return ElfFile("unit.o", data, 1, 40, 0, 0x05000000, sections, [*table, *symbols])


def site(section, offset, kind, symbol):
    return Relocation(".rel.text", ".symtab", section, offset, kind, symbol, None)


class SchemaTests(unittest.TestCase):
    def check(self, unit):
        with patch.object(g, "check_source"):
            return g.validate_spec(unit)

    def refuse(self, message, **change):
        with self.assertRaisesRegex(ValueError, message):
            self.check(spec(**change))

    def test_declared_library_function(self):
        self.check(spec())
        with patch.object(g, "check_source"):
            fields = g.record_fields(spec())
            self.assertEqual(fields["library_comdats"], {ATOF: DIGESTS})
            self.assertNotIn("library_comdats", g.record_fields(spec(library_comdats=None)))

    def test_refusals(self):
        message = "a library COMDAT must be a retail-WEAK Thumb function in extra_definitions"
        self.refuse("sorted nonempty mapping", library_comdats={})
        self.refuse("sorted nonempty mapping", library_comdats=[ATOF])
        self.refuse("sorted nonempty mapping", library_comdats={"b": DIGESTS, "a": DIGESTS})
        self.refuse(message, extra_definitions=None)
        self.refuse(message, foreign_comdats={ATOF: DIGESTS})
        for entry in ({}, {"sha256": "0" * 64}, {**DIGESTS, "sha256": "0"}, {**DIGESTS, "credit": 1}, "x"):
            with self.subTest(entry=entry):
                self.refuse(message, library_comdats={ATOF: entry})

    def test_retail_row_must_be_a_weak_thumb_function(self):
        rows = g.retail_definition_rows()
        for column, value in ((3, 1), (4, 1), (1, hex(PLACE))):
            changed = list(rows[ATOF])
            changed[column] = value
            with self.subTest(column=column), \
                    patch.object(g, "retail_definition_rows", return_value={**rows, ATOF: changed}):
                self.refuse("must be a retail-WEAK Thumb function")

    def test_never_a_selection(self):
        self.refuse("extra definition must be an unselected",
                    symbols={ATOF: {"kind": "code", "address": hex(PLACE | 1)}})

    def test_only_in_tu_mode(self):
        with self.assertRaisesRegex(ValueError, "library_comdats is allowed only in"):
            g.validate_tu_key({"verification_mode": g.MODE, "library_comdats": {}})
        self.refuse("library_comdats is allowed only in", verification_mode=g.MODE, tu=None)


class LocationTests(unittest.TestCase):
    """A function [0x100, 0x120) of object 5 between its neighbours at 0xf0 and 0x120."""
    FUNCTIONS = {0x100: [{"size": "32", "area": "libraries", "origin": "glitch", "symbol_indices": "7"}]}
    ANCHORS = {0xE0: ({"4"}, {"$t"}), 0xF0: ({"5"}, {"$t"}), 0x100: ({"5"}, {"$t"}), 0x118: ({"5"}, {"$d"}),
               0x120: ({"5"}, {"$t"}), 0x140: ({"6"}, {"$t"})}

    def error(self, rows=(), functions=FUNCTIONS, anchors=(), drop=(), value=0x101, size=32):
        table = {k: v for k, v in {**self.ANCHORS, **dict(anchors)}.items() if k not in drop}
        return r.library_location_error(dict(rows), functions, table, value, size, ("A.cpp", "5"))

    def test_library_copy_inside_the_tu(self):
        self.assertIsNone(self.error())

    def test_game_function(self):
        self.assertIn("is a game function", self.error(rows={0x100: {"tu": "A.cpp"}}))

    def test_library_row(self):
        row = self.FUNCTIONS[0x100][0]
        for functions in ({}, {0x100: [row, row]}, {0x100: [{**row, "area": "unassigned"}]},
                          {0x100: [{**row, "origin": "game"}]}, {0x100: [{**row, "size": "28"}]},
                          {0x100: [{**row, "symbol_indices": "7,8"}]}):
            with self.subTest(functions=functions):
                self.assertIn("not one library function", self.error(functions=functions))

    def test_start_anchor(self):
        self.assertIn("no Thumb mapping symbol marks its start", self.error(drop=[0x100]))
        for labels in ({"$d"}, {"$a"}, {"_ZL6helper"}):
            with self.subTest(labels=labels):
                self.assertIn("no Thumb mapping symbol", self.error(anchors={0x100: ({"5"}, labels)}))
        for owners in ({"6"}, {"5", "6"}, {"5", None}):
            with self.subTest(owners=owners):
                self.assertIn("not the unit TU's alone", self.error(anchors={0x100: (owners, {"$t"})}))

    def test_range(self):
        for change in ({"anchors": {0xF0: ({"4"}, {"$t"})}}, {"anchors": {0xF0: ({"4", "5"}, {"$t"})}},
                       {"anchors": {0x120: ({"6"}, {"$t"})}}, {"drop": [0xE0, 0xF0]}, {"drop": [0x120, 0x140]}):
            with self.subTest(change=change):
                self.assertIn("does not lie inside the unit TU's code range", self.error(**change))

    def test_foreign_symbol_inside(self):
        self.assertIn("holds a local symbol of another object", self.error(anchors={0x118: ({"6"}, {"$d"})}))

    def test_committed_tables(self):
        config = g.ROOT / "config"
        tables = (r.read_tu_rows(config / "tu.tsv"), r.read_function_rows(config / "functions.tsv"),
                  r.read_text_anchors(config / "symbols.tsv"))
        self.assertIsNone(r.library_location_error(*tables, PLACE | 1, SIZE, KEY))
        self.assertIn("not the unit TU's alone",
                      r.library_location_error(*tables, PLACE | 1, SIZE, ("Vehicle.cpp", "14083")))
        self.assertIn("is a game function", r.library_location_error(*tables, 0x288655, 932, KEY))


class AnchorReaderTests(unittest.TestCase):
    """Only LOCAL symbols of .text count, each with its file group."""
    EXPECTED = {0x100: ({"5"}, {"$t"}), 0x104: ({"5"}, {"_ZL1fv"}), 0x110: ({None}, {"$t"})}

    def test_committed_table(self):
        rows = [("$t", ".text", "0x100", 0, 0, 5), ("_ZL1fv", ".text", "0x105", 2, 0, 5),
                ("$t", ".text", "0x110", 0, 0, ""), ("_Z1gv", ".text", "0x101", 2, 1, ""),
                ("$d", ".rodata", "0x100", 0, 0, 6), (".text", ".text", "0x100", 3, 0, 6)]
        text = "name\tsection\tvalue\ttype\tbinding\tpreceding_local_file\n"
        text += "".join("\t".join(map(str, row)) + "\n" for row in rows)
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "symbols.tsv"
            path.write_text(text, encoding="utf-8")
            self.assertEqual(r.read_text_anchors(path), self.EXPECTED)

    def test_live_table(self):
        symbols = [Symbol("$t", 0x110, 0, 0, 0, 7), *[Symbol("", 0, 0, 0, 0, 0)] * 4, Symbol("A.cpp", 0, 0, 4, 0, 0xFFF1),
                   Symbol("$t", 0x100, 0, 0, 0, 7), Symbol("_ZL1fv", 0x105, 0, 2, 0, 7),
                   Symbol("B.cpp", 0, 0, 4, 0, 0xFFF1), Symbol("_Z1gv", 0x101, 0, 0x12, 0, 7),
                   Symbol("$d", 0x100, 0, 0, 0, 8), Symbol(".text", 0x100, 0, 3, 0, 7)]
        for symbol in symbols:
            symbol.table = ".symtab"
        image = SimpleNamespace(symbols=symbols, section=lambda name: SimpleNamespace(index=7))
        self.assertEqual(g.retail_text_anchors(image), self.EXPECTED)


class ForeignLocationTests(unittest.TestCase):
    """v3.7.15: a library copy that the unit's own object supplied is not foreign."""

    def error(self, owners, rows=(), key=("A.cpp", "5")):
        anchors = {0x100: (owners, {"$t"})} if owners else {0xF0: ({"5"}, {"$t"})}
        return r.foreign_location_error(dict(rows), [], ".text", 0x101, 32, 2, key, anchors)

    def test_own_library_copy(self):
        self.assertIn("declare it in library_comdats", self.error({"5"}))

    def test_other_library_copies_stay_foreign(self):
        for owners in ({"6"}, {"5", "6"}, {"5", None}, {None}, set()):
            with self.subTest(owners=owners):
                self.assertIsNone(self.error(owners))

    def test_a_game_row_decides_alone(self):
        other = {0x100: {"tu": "B.cpp", "file_symbol_index": "6"}}
        self.assertIsNone(self.error({"5"}, other))
        self.assertEqual(self.error({"6"}, {0x100: {"tu": "A.cpp", "file_symbol_index": "5"}}), "it lies in the unit TU")


class RepositoryRuleTests(unittest.TestCase):
    def errors(self, unit, exceptions=(), **tables):
        config = g.ROOT / "config"
        tables = {"functions": r.read_function_rows(config / "functions.tsv"),
                  "anchors": r.read_text_anchors(config / "symbols.tsv"), **tables}
        found = r.check_units({"u": unit}, r.read_tu_rows(config / "tu.tsv"), [],
                              r.read_symbols(config / "symbols.tsv"), set(), set(exceptions), lambda path: "", **tables)
        return [error for error in found if ATOF in error or "library COMDAT" in error]

    def test_accepted_only_when_declared(self):
        self.assertEqual(self.errors(spec()), [])
        self.assertIn("is not a game function in config/tu.tsv", self.errors(spec(library_comdats=None))[0])

    def test_refusals_ignore_the_exception_list(self):
        other = spec(tu={"name": "Vehicle.cpp", "file_symbol_index": 14083})
        for exceptions in ((), {("u", ATOF)}):
            error, = self.errors(other, exceptions)
            self.assertIn("must be a library function kept from the unit TU (the local symbols", error)
        self.assertIn("must be a library function kept", self.errors(spec(), functions=None)[0])
        self.assertIn("must be a library function kept", self.errors(spec(), anchors=None)[0])
        data = spec(extra_definitions=[SCHECK], library_comdats={SCHECK: DIGESTS})
        self.assertIn("(it is not a function)", self.errors(data)[0])
        for row in ((".data", PLACE | 1, SIZE, 2), (".text", PLACE | 1, SIZE, 1)):
            with self.subTest(row=row), patch.object(r, "read_symbols", return_value={ATOF: [row]}):
                self.assertIn("(it is not a function)", self.errors(spec())[0])

    def test_a_foreign_declaration_of_an_own_library_copy(self):
        entry = {"library_comdats": None, "foreign_comdats": {ATOF: DIGESTS}}
        for exceptions in ((), {("u", ATOF)}):
            error, = self.errors(spec(**entry), exceptions)
            self.assertIn("must lie outside the unit TU (the unit TU's object supplied", error)
        self.assertEqual(self.errors(spec(tu={"name": "Vehicle.cpp", "file_symbol_index": 14083}, **entry)), [])

    def test_check_repository_passes_the_tables(self):
        def errors(tu, **change):
            found, _ = r.check_repository(g.ROOT, {"units": {"u": spec(tu=tu, **change)}}, "HEAD")
            return [error for error in found if "COMDAT " + ATOF in error]
        vehicle = {"name": "Vehicle.cpp", "file_symbol_index": 14083}
        self.assertEqual(errors(APP), [])
        self.assertEqual(len(errors(vehicle)), 1)
        entry = {"library_comdats": None, "foreign_comdats": {ATOF: DIGESTS}}
        self.assertEqual(len(errors(APP, **entry)), 1)
        self.assertEqual(errors(vehicle, **entry), [])


class AnalyzeObjectTests(unittest.TestCase):
    """f selected; fast_atof_move calls __aeabi_fadd, which f does not."""

    def analyze(self, sites=(site(2, 8, CALL, 3),), compiled=None, **change):
        change = {"external_functions": {"__aeabi_fadd": FADD}, **change}
        with patch.object(g, "relocations", lambda elf: iter(sites)), patch.object(g, "check_source"):
            return g.analyze_object(compiled or unit_object(), spec(**change))

    def refuse(self, message, *args, **kwargs):
        with self.assertRaisesRegex(ValueError, message):
            self.analyze(*args, **kwargs)

    def test_own_binding_is_checked_and_extra_only(self):
        analysis = self.analyze()
        self.assertEqual(analysis["extra_only_bindings"], ["__aeabi_fadd"])
        self.assertEqual(analysis["sites"], [{"function": ATOF, "offset": 8, "type": CALL, "symbol": "__aeabi_fadd",
                                              "implicit": 0, "kind": "plt", "library": True}])
        self.assertEqual(analysis["starts"][ATOF], PLACE)

    def test_shared_binding_is_the_selections(self):
        for order in (1, -1):
            sites = (site(2, 8, CALL, 3), site(1, 4, CALL, 3))[::order]
            self.assertEqual(self.analyze(sites)["extra_only_bindings"], [])

    def test_undeclared_call(self):
        self.refuse("call to undeclared __aeabi_fadd", external_functions=None)

    def test_got_global(self):
        compiled = unit_object(imports=(SCHECK,))
        sites = (site(2, 8, GOT_BREL, 3),)
        analysis = self.analyze(sites, compiled, external_functions=None, external_globals={SCHECK: WLM})
        self.assertEqual(analysis["extra_only_bindings"], [SCHECK])
        self.refuse("GOT reference to undeclared", sites, compiled, external_functions=None)

    def test_the_ban_on_other_extra_only_bindings_holds(self):
        compiled = unit_object(extra=True)
        extras = {"extra_definitions": sorted([ATOF, STAND_IN])}
        self.refuse("extra-only bindings are allowed only on legacy units.*__aeabi_fadd",
                    (site(3, 0, CALL, 3),), compiled, **extras)
        self.refuse("extra-only bindings are allowed only on legacy units.*__aeabi_fadd", library_comdats=None)

    def test_relocation_in_the_padding(self):
        self.refuse("relocation crosses its extent", (site(2, SIZE, CALL, 3),), unit_object(tail=bytes(4)))
        self.refuse("relocation crosses its extent", (site(2, SIZE - 2, CALL, 3),), unit_object(tail=bytes(4)))

    def test_unsupported_relocation(self):
        self.refuse("unsupported relocation type 2", (site(2, 8, 2, 3),))

    def test_strong_definition(self):
        self.refuse("needs its own allocated section matching the retail type/mode", compiled=unit_object(bind=1))

    def test_tail_merged_pool_stays_closed(self):
        with patch.object(g, "check_extra_tail_reference", side_effect=ValueError("pool")) as check:
            self.refuse("pool")
        self.assertEqual(check.call_args.args[2], ATOF)

    def test_shared_section_is_refused(self):
        unit = spec(extra_definitions=sorted([ATOF, STAND_IN]))
        rows = {name: g.retail_definition_rows()[name] for name in (ATOF, STAND_IN)}
        members = [Symbol(ATOF, 1, rows[ATOF][2], 0x22, 0, 2)]
        with self.assertRaisesRegex(ValueError, "must be a plain extra function"):
            g.check_shared_code_group(unit_object(), unit, unit_object().sections[2], members, rows)


def extra_row(**change):
    return {"name": ATOF, "section": ".text." + ATOF, "address": PLACE, "size": SIZE, "retail_size": SIZE,
            "compiled_size": SIZE, "nobits": False, **change}


class Retail:
    """A live image: the committed .text local symbols, optionally with one owner changed."""

    def __init__(self, move=None):
        self.symbols, owner = [Symbol("", 0, 0, 0, 0, 0)] * 256, 256
        self.symbols.append(Symbol("Application.cpp", 0, 0, 4, 0, 0xFFF1))
        for address in (0x284318, 0x2843C4, 0x284518, 0x284524):
            if address == move:
                self.symbols.append(Symbol("Other.cpp", 0, 0, 4, 0, 0xFFF1))
            self.symbols.append(Symbol("$d" if address == 0x284518 else "$t", address, 0, 0, 0, 7))
        for symbol in self.symbols:
            symbol.table = ".symtab"

    def section(self, name):
        return SimpleNamespace(index=7)


class ObjectProofTests(unittest.TestCase):
    def check(self, compiled=None, extra=None, retail=None, unit=None, committed=None):
        """*committed* stands in for config/symbols.tsv; the stub retail image holds few anchors."""
        anchors = g.retail_text_anchors(committed) if committed else r.read_text_anchors(g.ROOT / "config/symbols.tsv")
        with patch.object(g, "relocations", return_value=[]), patch.object(r, "read_text_anchors", return_value=anchors):
            g.check_library_comdats(compiled or unit_object(), unit or spec(), [extra or extra_row()], g.ROOT, retail)

    def refuse(self, message, **kwargs):
        with self.assertRaisesRegex(ValueError, message):
            self.check(**kwargs)

    def test_proven(self):
        self.check()
        self.check(unit_object(tail=bytes(4)), extra_row(size=SIZE + 4))
        self.check(retail=Retail(), committed=Retail())

    def test_units_without_the_key_are_untouched(self):
        self.assertIsNone(g.check_library_comdats(None, {}, [], None))

    def test_compiler_emitted_comdat(self):
        for compiled in (unit_object(bind=1), unit_object(grouped=False)):
            self.refuse("a library COMDAT must be compiled WEAK in a section group", compiled=compiled)

    def test_size(self):
        for change in ({"compiled_size": SIZE - 4}, {"size": SIZE + 8}, {"nobits": True}, {"local": "x"},
                       {"oversize": {}}):
            with self.subTest(change=change):
                self.refuse("a library COMDAT's compiled size must equal its retail size", extra=extra_row(**change))

    def test_padding(self):
        self.refuse("padding is not zero", compiled=unit_object(tail=b"\1\0\0\0"), extra=extra_row(size=SIZE + 4))

    def test_retail_symbol(self):
        rows = r.read_symbols(g.ROOT / "config/symbols.tsv")
        row, = rows[ATOF]
        for found in ([], [row, row], [(row[0], row[1] + 4, *row[2:])], [(*row[:2], SIZE - 4, 2)], [(*row[:3], 1)]):
            with self.subTest(found=found), patch.object(r, "read_symbols", return_value={ATOF: found}):
                self.refuse("needs exactly one retail function at its address")

    def test_committed_location(self):
        self.refuse("must come from the unit TU",
                    unit=spec(tu={"name": "Vehicle.cpp", "file_symbol_index": 14083}))

    def test_live_location(self):
        cut = SimpleNamespace(symbols=Retail().symbols[:258], section=Retail().section)
        self.refuse("must come from the unit TU .no Thumb mapping", retail=cut, committed=cut)
        for move, message in ((0x2843C4, "not the unit TU's alone"), (0x284518, "does not lie inside|holds a local"),
                              (0x284524, "does not lie inside")):
            with self.subTest(move=hex(move)):
                self.refuse(message, retail=Retail(move), committed=Retail(move))

    def test_committed_anchors_must_equal_the_live_image(self):
        message = "anchors of config/symbols.tsv differ from the retail image's"
        self.refuse(message, retail=Retail())
        self.refuse(message, retail=Retail(), committed=Retail(0x2843C4))
        self.refuse(message, retail=Retail(0x2843C4), committed=Retail())

    def test_wrong_committed_anchor_without_a_live_image(self):
        self.refuse("not the unit TU's alone", committed=Retail(0x2843C4))

    def test_foreign_declaration(self):
        def foreign(tu, **change):
            unit = spec(tu=tu, library_comdats=None, foreign_comdats={ATOF: DIGESTS})
            with patch.object(g, "relocations", return_value=[]):
                g.check_foreign_comdats(unit_object(), unit, [extra_row()], g.ROOT, **change)
        with self.assertRaisesRegex(ValueError, "supplied this library function: declare it in library_comdats"):
            foreign(APP)
        vehicle = {"name": "Vehicle.cpp", "file_symbol_index": 14083}
        with self.assertRaisesRegex(ValueError, "a foreign COMDAT is not referenced"):
            foreign(vehicle)
        with self.assertRaisesRegex(ValueError, "anchors of config/symbols.tsv differ"):
            foreign(vehicle, retail=Retail())

    @unittest.skipUnless(Path(os.environ.get("MIAMI_RETAIL_SO", "")).is_file(), "MIAMI_RETAIL_SO not set")
    def test_the_committed_anchors_are_the_retail_images(self):
        retail = ElfFile.load(os.environ["MIAMI_RETAIL_SO"])
        self.assertIn(PLACE, g.committed_text_anchors(g.ROOT, retail))

    def test_not_analysed(self):
        with self.assertRaisesRegex(ValueError, "declared library COMDAT is not an analysed extra"):
            g.check_library_comdats(unit_object(), spec(), [], g.ROOT)


class Image:
    def __init__(self, data):
        self.data, self.symbols = data, []

    def read_at(self, address, size):
        return self.data[address - PLACE:address - PLACE + size]

    def section_for_address(self, address):
        return SimpleNamespace(is_exec=True)


class LinkedProofTests(unittest.TestCase):
    BODY = bytes(range(176)) * 2

    def prove(self, linked, retail, size=SIZE, recorded=None):
        entry = {"sha256": g.digest(recorded or self.BODY + bytes(size - SIZE)), "relocations_sha256": g.digest(b"[]")}
        with patch.object(g, "relocations", return_value=[]):
            return g.check_library_comdats_linked(Image(linked), spec(library_comdats={ATOF: entry}),
                                                  [extra_row(size=size)], Image(retail) if retail else None)

    def test_equal_to_retail(self):
        self.assertEqual(self.prove(self.BODY, self.BODY)[ATOF]["sha256"], g.digest(self.BODY))
        self.prove(self.BODY, None)
        self.prove(self.BODY + bytes(4), self.BODY + bytes(4), SIZE + 4)

    def test_refusals(self):
        changed = self.BODY[:-1] + b"\0"
        with self.assertRaisesRegex(ValueError, "linked bytes differ from retail"):
            self.prove(changed, self.BODY)
        with self.assertRaisesRegex(ValueError, "linked bytes differ from retail"):
            self.prove(changed, self.BODY, recorded=changed)
        with self.assertRaisesRegex(ValueError, "linked digests differ from the recorded"):
            self.prove(changed, None)
        with self.assertRaisesRegex(ValueError, "retail padding after the library COMDAT"):
            self.prove(self.BODY + bytes(4), self.BODY + b"\1\0\0\0", SIZE + 4)

    def test_call_must_reach_its_declared_target(self):
        def branch(target):
            offset = target - (PLACE + 8 + 4)
            return struct.pack("<HH", 0xF000 | offset >> 12 & 0x7FF, 0xF800 | offset >> 1 & 0x7FF)
        row = {"function": ATOF, "offset": 8, "type": CALL, "symbol": "_Z1gv", "implicit": 0, "kind": "thumb",
               "library": True}
        analysis = {"sections": {}, "starts": {ATOF: PLACE}, "sites": [row]}
        bindings = {"_Z1gv": {"address": "0x284f11"}}
        with patch.object(g, "validate_spec", return_value=(bindings, {}, {})):
            linked = Image(bytes(8) + branch(0x284F10) + bytes(8))
            self.assertEqual(len(g.validate_linked_sites(linked, analysis, {}, {})), 1)
            with self.assertRaisesRegex(ValueError, "call to _Z1gv resolved to bl 0x284f20"):
                g.validate_linked_sites(Image(bytes(8) + branch(0x284F20) + bytes(8)), analysis, {}, {})


class Reached(Exception):
    pass


class BuildContextTests(unittest.TestCase):
    """build_context really runs both proofs: every step around them is replaced by a stub."""

    def build(self, retail, directory, **replaced):
        analysis = {"extras": [extra_row()], "sections": {}, "sites": [], "starts": {}, "definitions": [],
                    "discarded": [], "static_initializer": None, "tail_merged_pools": {}}
        base = MagicMock()
        base.__getitem__.side_effect = lambda key: {
            "global_references": [], "artifacts": {role: {"sha256": g.digest(b"")} for role in
                                                   ("global_source", "import_source")}}.get(key, {"relocations": []})
        sources = {role: (role, "") for role in ("global_source", "import_source", "early_metadata", "late_metadata")}
        compiled = MagicMock(data=b"object")
        linked = MagicMock(data=b"linked")
        stubs = {name: MagicMock() for name in (
            "check_oversize_overrun", "check_compiled_inputs", "validate_retail", "check_tail_merged_retail",
            "check_retail_gotoff_code", "check_comdat_emission", "check_spans", "toolchain_identity", "_cached",
            "validate_linked_unit_sections", "validate_linked_static_initializer", "validate_linked_dynamic",
            "validate_no_interworking_glue", "validate_linked_dynsym_names", "validate_linked_local_bindings",
            "got_context", "validate_dynamic_relocation_sites", "validate_linked_rel_dyn", "validate_linked_extras",
            "validate_linked_extra_dynsym", "check_library_comdats", "check_library_comdats_linked")}
        returned = {"load_base": base, "local_bindings": {}, "analyze_object": analysis, "selected_padding": [],
                    "context_rows": ([], {}), "early_context": ("", []), "render_script": "", "placed_data": {},
                    "relocations": [], "local_selections": {}}
        stubs.update({name: MagicMock(return_value=value) for name, value in returned.items()})
        stubs.update(replaced)
        unit = spec()
        unit["symbols"] = {}
        (directory / "unit.o").write_bytes(b"object")
        with ExitStack() as stack:
            for name, stub in stubs.items():
                stack.enter_context(patch.object(g, name, stub))
            stack.enter_context(patch.object(g.ElfFile, "load", side_effect=[compiled, linked, linked]))
            stack.enter_context(patch.object(g.retail_got, "_render_sources", return_value=sources))
            stack.enter_context(patch("tools.got_build._binary"))
            stack.enter_context(patch("tools.got_build._dsos", return_value=[MagicMock()]))
            stack.enter_context(patch("tools.got_build._metadata_object"))
            stack.enter_context(patch("tools.race_reset_context.validate_seed_objects"))
            g.build_context(directory / "unit.o", directory / "unit.elf", {}, unit, {}, tool=MagicMock(),
                            retail=retail)

    def test_both_proofs_run(self):
        for retail in (None, MagicMock()):
            for name in ("check_library_comdats", "check_foreign_comdats", "check_library_comdats_linked"):
                stub = MagicMock(side_effect=Reached)
                with self.subTest(name=name, live=retail is not None), tempfile.TemporaryDirectory() as directory, \
                        self.assertRaises(Reached):
                    self.build(retail, Path(directory), **{name: stub})
                self.assertIs(stub.call_args.args[-1], retail)
                self.assertEqual(stub.call_args.args[-2 if name.endswith("_linked") else -3], [extra_row()])


if __name__ == "__main__":
    unittest.main()
