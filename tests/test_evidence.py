"""tools/evidence.py: unit-wide record fields are stored once and restored exactly."""

from copy import deepcopy
import json
from pathlib import Path
import tempfile
import unittest

from tools.elf import ElfFile, Symbol
from tools.evidence import load_evidence, pack, unpack, write_evidence
from tools.project import ROOT, named_symbols, select

EVIDENCE = {"inventory": {"game": {}}, "tu_layout": {"config/tu.tsv": "a"}, "symbols": {
    "tu-a": {"f": {"size": 4, "globals": {"x": [1]}, "bindings": {"g": 1}},
             "g": {"size": 4, "globals": {"x": [1]}, "bindings": {"g": 2}}},
    "tu-b": {"h": {"size": 8, "globals": {"x": [1]}}}}}


class EvidenceTests(unittest.TestCase):
    def test_equal_containers_of_a_unit_are_stored_once(self):
        before = deepcopy(EVIDENCE)
        packed = pack(EVIDENCE)
        self.assertEqual(EVIDENCE, before)
        self.assertEqual(packed["unit_fields"], {"tu-a": {"globals": {"x": [1]}}})
        # Scalars, differing containers and the records of one-symbol units stay with the symbol.
        self.assertEqual(packed["symbols"]["tu-a"]["g"], {"size": 4, "bindings": {"g": 2}})
        self.assertEqual(packed["symbols"]["tu-b"], EVIDENCE["symbols"]["tu-b"])
        self.assertEqual(unpack(packed), EVIDENCE)

    def test_a_field_missing_or_differing_in_one_record_is_not_shared(self):
        for change in (lambda r: r.pop("globals"), lambda r: r.update(globals={"x": [2]}),
                       lambda r: r.update(globals={"x": [True]}), lambda r: r.update(globals={"x": [1.0]})):
            evidence = deepcopy(EVIDENCE)
            change(evidence["symbols"]["tu-a"]["g"])
            packed = pack(evidence)
            self.assertEqual(packed["unit_fields"], {})
            self.assertEqual(json.dumps(unpack(packed)), json.dumps(evidence))

    def test_file_round_trip_and_the_earlier_format(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "evidence.json"
            write_evidence(path, EVIDENCE)
            self.assertIn("unit_fields", json.loads(path.read_text()))
            self.assertEqual(load_evidence(path), EVIDENCE)
            path.write_text(json.dumps(EVIDENCE))
            self.assertEqual(load_evidence(path), EVIDENCE)

    def test_inconsistent_files_are_refused(self):
        packed = pack(EVIDENCE)
        with self.assertRaisesRegex(ValueError, "already packed"):
            pack(packed)
        with self.assertRaisesRegex(ValueError, "unrecorded unit"):
            unpack({**packed, "unit_fields": {"tu-c": {"globals": {}}}})
        repeated = deepcopy(packed)
        repeated["symbols"]["tu-a"]["f"]["globals"] = {"x": [9]}
        with self.assertRaisesRegex(ValueError, "repeats a unit field"):
            unpack(repeated)

    def test_committed_evidence_round_trips(self):
        evidence = load_evidence(ROOT / "config/android-arm-evidence.json")
        self.assertNotIn("unit_fields", evidence)
        self.assertEqual(unpack(json.loads(json.dumps(pack(evidence)))), evidence)


class NamedSymbolTests(unittest.TestCase):
    def test_index_follows_changes_of_the_symbol_list(self):
        def symbol(name, value, table=".symtab"):
            return Symbol(name, value, 4, 0x12, 0, 1, table)
        elf = ElfFile("a.elf", b"", sections=[None, None], symbols=[symbol("f", 1), symbol("f", 1, ".dynsym")])
        self.assertIs(select(elf, "f"), elf.symbols[0])
        elf.symbols.append(symbol("f", 9))
        with self.assertRaisesRegex(ValueError, "found 2"):
            select(elf, "f")
        elf.symbols[0] = symbol("g", 1)
        self.assertEqual(select(elf, "f").st_value, 9)
        self.assertEqual(select(elf, "g").st_value, 1)
        copied = deepcopy(elf)
        copied.symbols.pop()
        self.assertEqual(len(named_symbols(copied, "f")), 1)
        self.assertEqual(len(named_symbols(elf, "f")), 2)
        with self.assertRaisesRegex(ValueError, "found 0"):
            select(elf, "")


if __name__ == "__main__":
    unittest.main()
