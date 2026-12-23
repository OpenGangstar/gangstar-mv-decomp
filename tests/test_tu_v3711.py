"""got-tools-v3.7.11: a miami_tu_v1 unit may select (and credit) its TU's `_GLOBAL__I_` static
initializer, on the proofs of the declared `static_initializer`."""

from copy import deepcopy
import csv
import hashlib
import os
from pathlib import Path
import struct
import unittest
from unittest.mock import patch

from tools import got_generic as g
from tools import tu_rules as r
from tools.build import check_bytes
from tools.elf import Symbol
from tools.project import CONFIG, ROOT, Relocation
from tests.test_got_generic_v32 import (BODY, BODY_RELOCS, BSS, ENTRY, INIT_RELOC, RETAIL_BODY, SHA,
                                        initializer_object, sec)

NAME = "_GLOBAL__I_.._sources_Game_World_World.cpp"
WORLD = {"name": "World.cpp", "file_symbol_index": 2748}
OTHER = "_ZN5World4InitERK15WorldDescriptor"
SELECTION = {"kind": "code", "address": "0x2b450d", "binding": "local"}


def unit(symbols=None, **extra):
    spec = {"source": "src/game/world/World.cpp", "flags": ["-fPIC"], "verification_mode": g.TU_MODE,
            "tu": dict(WORLD), "static_initializer": dict(ENTRY),
            "symbols": {OTHER: {"kind": "code", "address": "0x2b4579"}, NAME: dict(SELECTION)}}
    if symbols is not None:
        spec["symbols"] = symbols
    spec.update(extra)
    return spec


class SelectionSchemaTests(unittest.TestCase):
    def test_accepts_the_declared_initializer_and_proves_it_once(self):
        spec = unit()
        self.assertEqual(g.credited_initializer(spec), NAME)
        self.assertEqual(list(g.proof_spec(spec)["symbols"]), [OTHER])
        self.assertEqual(g.proof_spec(spec)["static_initializer"], ENTRY)
        self.assertIn(NAME, spec["symbols"])  # the credited configuration is not changed
        plain = g.proof_spec(spec)
        self.assertIsNone(g.credited_initializer(plain))
        self.assertIs(g.proof_spec(plain), plain)

    def test_rejections(self):
        two = {**unit()["symbols"], "_GLOBAL__I_.._sources_b_World.cpp": dict(SELECTION)}
        undeclared = unit()
        del undeclared["static_initializer"]
        no_tu = unit()
        del no_tu["tu"]
        cases = {
            "two initializers": (unit(two), "two are selected"),
            "not declared": (undeclared, "must be the declared static_initializer"),
            "another address": (unit({NAME: {**SELECTION, "address": "0x2b341d"}}), "must be the declared"),
            "other mode": (unit(verification_mode=g.MODE), "cannot be selected"),
            "no tu": (no_tu, "cannot be selected"),
            "wrong TU name": (unit(tu={"name": "Car.cpp", "file_symbol_index": 1}), "not named after the TU"),
            "TU name is only a suffix": (unit(tu={"name": "orld.cpp", "file_symbol_index": 1}), "not named after"),
            "data": (unit({NAME: {**SELECTION, "kind": "data"}}), "requires exactly"),
            "no binding": (unit({NAME: {"kind": "code", "address": "0x2b450d"}}), "requires exactly"),
        }
        for label, (spec, message) in cases.items():
            with self.subTest(label), self.assertRaisesRegex(ValueError, message):
                g.credited_initializer(spec)

    def test_committed_selections_validate(self):
        chosen = {name: spec for name, spec in CONFIG["units"].items()
                  if any(symbol.startswith(g.STATIC_INIT_PREFIX) for symbol in spec["symbols"])}
        for name, spec in chosen.items():
            with self.subTest(name):
                self.assertIsNotNone(g.credited_initializer(spec))


class ObjectTests(unittest.TestCase):
    def test_only_the_input_path_differs(self):
        obj = initializer_object(func_name="_GLOBAL__I_C__work_dir_src_game_world_World.cpp")
        self.assertEqual(g.object_symbol_name(obj, unit(), NAME),
                         "_GLOBAL__I_C__work_dir_src_game_world_World.cpp")
        bare = initializer_object(func_name="_GLOBAL__I_src_game_world_World.cpp")
        self.assertEqual(g.object_symbol_name(bare, unit(), NAME), "_GLOBAL__I_src_game_world_World.cpp")
        # GCC drops everything up to the last slash, so a Linux host leaves only the file name.
        short = initializer_object(func_name="_GLOBAL__I_World.cpp")
        self.assertEqual(g.object_symbol_name(short, unit(), NAME), "_GLOBAL__I_World.cpp")
        # Every other selection keeps its own name.
        self.assertEqual(g.object_symbol_name(obj, unit(), OTHER), OTHER)

    def test_rejects_another_source_none_and_two(self):
        for label, obj in {
                "another source": initializer_object(func_name="_GLOBAL__I_src_game_world_WorldDescriptor.cpp"),
                "name tail": initializer_object(func_name="_GLOBAL__I_xsrc_game_world_World.cpp"),
                "another file name": initializer_object(func_name="_GLOBAL__I_WorldDescriptor.cpp"),
                "file name tail": initializer_object(func_name="_GLOBAL__I_MyWorld.cpp"),
                "file name in another directory": initializer_object(func_name="_GLOBAL__I_src_game_other_World.cpp"),
                "none": initializer_object(func_name="helper"),
                "two": initializer_object(extra_symbols=[Symbol("_GLOBAL__I_b", 1, 4, 2, 0, 1)])}.items():
            with self.subTest(label), self.assertRaisesRegex(ValueError, "exactly one static initializer"):
                g.object_symbol_name(obj, unit(), NAME)

    def analyze(self, spec, obj=None, extra=()):
        obj = initializer_object() if obj is None else obj
        with patch.object(g, "relocations", lambda elf: iter([INIT_RELOC, *BODY_RELOCS, *extra])), \
                patch.object(g, "validate_spec", lambda spec, root=None: ({}, {}, {})), \
                patch.object(g, "local_data_of", lambda spec: {".bss": BSS}):
            return g.analyze_object(obj, spec)

    def test_the_initializer_goes_through_the_static_initializer_proof(self):
        analysis = self.analyze(unit({NAME: dict(SELECTION)}))
        self.assertEqual(analysis["sections"], {})  # never a .text.<name> selection as well
        self.assertEqual(analysis["static_initializer"]["address"], 0x2b450c)
        self.assertEqual([(s["function"], s["kind"]) for s in analysis["sites"]],
                         [(g.STATIC_INIT_KEY, "gotpc"), (g.STATIC_INIT_KEY, "gotoff")])

    def test_a_call_to_a_selected_function_is_proven_like_any_other(self):
        # `T* T::instance = setup();`: the initializer calls a function of its own TU.
        body = bytes.fromhex("fff7feff") + BODY[4:]
        code = b"\x70\x47\xc0\x46"
        section = sec(7, ".text." + OTHER, size=4, offset=len(body) + 4)
        obj = initializer_object(body=body, extra_sections=[section],
                                 extra_symbols=[Symbol(OTHER, 1, 4, 0x12, 0, 7)])
        obj.data += code
        call = Relocation(".rel.text", ".symtab", 1, 0, 10, 9, None)
        spec = unit({OTHER: {"kind": "code", "address": "0x2b4579"}, NAME: dict(SELECTION)})
        analysis = self.analyze(spec, obj, [call])
        (row,) = [site for site in analysis["sites"] if site["symbol"] == OTHER]
        self.assertEqual((row["function"], row["kind"]), (g.STATIC_INIT_KEY, "selected"))
        # The same definition outside the selected set stays refused.
        with self.assertRaises(ValueError):
            self.analyze(unit({NAME: dict(SELECTION)}), obj, [call])

    def test_wrong_compiled_size(self):
        with self.assertRaisesRegex(ValueError, "declared size and mode"):
            self.analyze(unit({NAME: dict(SELECTION)}), initializer_object(func_size=24))

    def test_a_relocation_resolving_elsewhere(self):
        spec = unit({NAME: dict(SELECTION)})
        analysis = self.analyze(spec)

        class Linked:
            def __init__(self, body):
                self.body = body

            def read_at(self, address, size):
                return self.body[address - 0x2b450c:][:size]
        with patch.object(g, "validate_spec", lambda spec, root=None: ({}, {}, {})), \
                patch.object(g, "local_data_of", lambda spec: {}):
            g.validate_linked_sites(Linked(RETAIL_BODY), analysis, g.proof_spec(spec), {})
            moved = RETAIL_BODY[:24] + struct.pack("<I", struct.unpack("<I", RETAIL_BODY[24:])[0] + 12)
            with self.assertRaisesRegex(ValueError, "GOTOFF literal differs"):
                g.validate_linked_sites(Linked(moved), analysis, g.proof_spec(spec), {})

    def test_credit_compares_every_byte(self):
        record = {"size": 28, "sha256": SHA}
        check_bytes(NAME, "linked", RETAIL_BODY, record)
        for label, body in {"unrelocated": BODY, "one byte": RETAIL_BODY[:-1] + b"\1",
                            "short": RETAIL_BODY[:-2]}.items():
            with self.subTest(label), self.assertRaisesRegex(ValueError, "bytes differ"):
                check_bytes(NAME, "linked", body, record)


class TuRuleTests(unittest.TestCase):
    ADDRESS = 0x2b450c

    def rows(self, **changes):
        row = {"symbol": NAME, "tu": "World.cpp", "file_symbol_index": "2748", "status": "anchor_only",
               "evidence": f"anchor:start@0x2b450c[$t,{NAME}]=World.cpp#2748; scope:-", **changes}
        other = {"symbol": OTHER, "tu": "World.cpp", "file_symbol_index": "2748", "status": "agree", "evidence": "-"}
        return {self.ADDRESS: row, 0x2b4578: other}

    def check(self, rows, spec=None):
        spec = unit(static_initializer=ENTRY) if spec is None else spec
        return r.check_units({"tu-world": spec}, rows, [], {}, set(), set(), lambda path: "int f();\n")

    def test_accepts_the_tus_own_row(self):
        self.assertEqual(self.check(self.rows()), [])

    def test_rejections(self):
        second = self.rows()
        second[0x2b4600] = {**second[self.ADDRESS], "symbol": "_GLOBAL__I_b_World.cpp"}
        missing = self.rows()
        del missing[self.ADDRESS]
        cases = {
            "wrong TU": (self.rows(tu="Car.cpp", file_symbol_index="12"), "belongs to Car.cpp#12"),
            "same basename, other TU": (self.rows(file_symbol_index="77"), "belongs to World.cpp#77"),
            "missing row": (missing, "not a game function in config/tu.tsv"),
            "unresolved row": (self.rows(tu="", file_symbol_index=""), "unresolved"),
            "another symbol": (self.rows(symbol="_GLOBAL__I_x_World.cpp"), "config/tu.tsv names"),
            "neighbour evidence": (self.rows(evidence="between:World.cpp#2748"), "not anchored"),
            "two initializer rows": (second, "several static initializers"),
        }
        for label, (rows, message) in cases.items():
            with self.subTest(label):
                errors = self.check(rows)
                self.assertTrue(any(message in error for error in errors), errors)

    def test_a_longer_file_name_with_the_same_ending_is_another_tu(self):
        # The only such retail pair: the initializer name also ends in "_Map.cpp", so only the
        # tu.tsv owner keeps Map.cpp from claiming MenuManager_Map.cpp's initializer.
        name = "_GLOBAL__I_.._sources_Game_Menus_MenuManager_Map.cpp"
        entry = {"kind": "code", "address": "0x357b4d", "binding": "local"}
        spec = unit(tu={"name": "Map.cpp", "file_symbol_index": 3416}, symbols={name: entry},
                    static_initializer={"address": "0x357b4d", "size": 68, "sha256": SHA})
        rows = {0x357b4c: {"symbol": name, "tu": "MenuManager_Map.cpp", "file_symbol_index": "14916",
                           "status": "anchor_only",
                           "evidence": f"anchor:start@0x357b4c[$t,{name}]=MenuManager_Map.cpp#14916; scope:-"}}
        errors = self.check(rows, spec)
        self.assertTrue(any("belongs to MenuManager_Map.cpp#14916" in error for error in errors), errors)


RETAIL_PATH = Path(os.environ.get("MIAMI_RETAIL_SO", "baselib/libGangster2.so"))


@unittest.skipUnless(RETAIL_PATH.is_file(), "needs the pinned retail libGangster2.so (MIAMI_RETAIL_SO)")
class RetailTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        from tools.project import load_retail
        cls.retail = load_retail(RETAIL_PATH)
        with (ROOT / "config/tu.tsv").open(encoding="utf-8", newline="") as stream:
            cls.rows = [row for row in csv.DictReader(stream, delimiter="\t")
                        if row["symbol"].startswith(g.STATIC_INIT_PREFIX)]

    def spec(self, row):
        address, size = int(row["address"], 16), int(row["size"])
        entry = {"address": hex(address | 1), "size": size,
                 "sha256": hashlib.sha256(self.retail.read_at(address, size)).hexdigest()}
        return {"verification_mode": g.TU_MODE, "static_initializer": entry,
                "tu": {"name": row["tu"], "file_symbol_index": int(row["file_symbol_index"])},
                "symbols": {row["symbol"]: {**SELECTION, "address": entry["address"]}}}

    def test_every_catalogued_initializer_is_its_tus_own_local(self):
        self.assertEqual(len(self.rows), 200)
        for row in self.rows:
            with self.subTest(row["symbol"]):
                g.validate_retail_credited_initializer(self.retail, self.spec(row))

    def test_wrong_file_group_and_name(self):
        good = self.spec(self.rows[0])
        wrong = deepcopy(good)
        wrong["tu"]["file_symbol_index"] += 1
        with self.assertRaisesRegex(ValueError, "file group"):
            g.validate_retail_credited_initializer(self.retail, wrong)
        renamed = deepcopy(good)
        (entry,) = renamed["symbols"].values()
        renamed["symbols"] = {"_GLOBAL__I_.._src_" + good["tu"]["name"]: entry}
        with self.assertRaisesRegex(ValueError, "not this unexported local function"):
            g.validate_retail_credited_initializer(self.retail, renamed)


if __name__ == "__main__":
    unittest.main()
