import unittest
from pathlib import Path
from tempfile import TemporaryDirectory
from types import SimpleNamespace
from unittest.mock import Mock, patch

from tools.branch_fingerprint import direct_branch, fingerprint, resolved_edges
from tools.compare_elf import Function, compare, normalize_namespace, read_functions
from tools.elf import EM_ARM, ET_DYN
from tools.project import digest


class CompareElfTests(unittest.TestCase):
    def test_stripped_inventory_requires_explicit_dynamic_table(self):
        data = b"\x01\x20\x70\x47"
        symbol = SimpleNamespace(name="exported", is_func=True, is_thumb=True,
                                 st_value=0x101, st_size=4, st_shndx=1)
        section = SimpleNamespace(is_exec=True, is_nobits=False, sh_addr=0x100,
                                  sh_offset=0, sh_size=4)
        elf = Mock(e_machine=EM_ARM, e_type=ET_DYN, e_flags=0x05000000,
                   data=data, sections=[None, section])
        elf.defined_symbols.side_effect = {".symtab": [], ".dynsym": [symbol]}.__getitem__
        with TemporaryDirectory() as directory, patch("tools.compare_elf.ElfFile.parse",
                                                      return_value=elf):
            path = Path(directory) / "sample.so"
            path.write_bytes(data)
            with self.assertRaisesRegex(ValueError, r"no sized executable functions in \.symtab"):
                read_functions(path, digest(data))
            metadata, functions, _ = read_functions(path, digest(data), ".dynsym")
        self.assertEqual(metadata["symbol_table"], ".dynsym")
        self.assertEqual(functions, [Function(1, 0x101, 4, "thumb", digest(data), ["exported"])])

    def test_namespace_normalization_preserves_qualified_types(self):
        self.assertEqual(
            normalize_namespace("irr::core::f(irr::scene::Node*, my_irr::Node*)",
                                {"irr": "glitch"}),
            "glitch::core::f(glitch::scene::Node*, my_irr::Node*)",
        )

    def test_exact_alias_disambiguates_repeated_code(self):
        source = [Function(1, 1, 4, "thumb", "a", ["first", "alias"]),
                  Function(1, 5, 4, "thumb", "a", ["second"])]
        target = [Function(1, 9, 4, "thumb", "a", ["alias"])]
        names = {name: (name, name) for name in ("first", "alias", "second")}
        self.assertEqual(list(compare(source, target, names)), [
            {"target": 0, "classification": "exact", "evidence": "bytes_and_symbol",
             "source_candidates": [0]},
        ])

    def test_cross_mode_bytes_and_conflicting_evidence(self):
        source = [Function(1, 1, 4, "thumb", "a", ["first"]),
                  Function(1, 8, 4, "arm", "b", ["second"])]
        target = [Function(1, 12, 4, "arm", "a", ["first"]),
                  Function(1, 16, 4, "arm", "b", ["first"]),
                  Function(1, 20, 4, "arm", "a", ["other"])]
        names = {name: (name, name) for name in ("first", "second", "other")}
        rows = list(compare(source, target, names))
        self.assertEqual([row["classification"] for row in rows],
                         ["symbol", "ambiguous", "unique"])
        self.assertEqual(rows[1]["evidence"], "conflicting_bytes_and_symbol")
        self.assertEqual(rows[1]["source_candidates"], [0, 1])

    def test_branch_candidate_is_separate_from_exact_bytes(self):
        source = [Function(1, 1, 4, "thumb", "a", ["first"], "edge")]
        target = [Function(1, 5, 4, "thumb", "b", ["first"], "edge")]
        rows = list(compare(source, target, {"first": ("first", "first")}))
        self.assertEqual(rows[0]["classification"], "branch_normalized")
        self.assertEqual(rows[0]["evidence"], "branches_and_symbol")

    def test_exact_bytes_can_resolve_to_different_names(self):
        source = [Function(1, 1, 4, "thumb", "a", ["first"], branch_edges=[
            {"offset": 0, "aliases": ["callee"]},
        ])]
        target = [Function(1, 5, 4, "thumb", "a", ["first"], branch_edges=[
            {"offset": 0, "aliases": ["other"]},
        ])]
        row, = compare(source, target, {"first": ("first", "first")})
        self.assertEqual(row["classification"], "exact")
        self.assertEqual(row["branch_destination_conflicts"], [0])

    def test_thumb_bl_with_signed_displacements(self):
        self.assertEqual(direct_branch(bytes.fromhex("00f002f8"), 0, 0x100, "thumb"),
                         (4, 0xf000d000, 0x108))
        self.assertEqual(direct_branch(bytes.fromhex("fff7fcff"), 0, 0x100, "thumb"),
                         (4, 0xf000d000, 0xfc))

    def test_fingerprint_preserves_arm_condition_and_destination(self):
        def hash_branch(opcode, target="callee", mode="arm"):
            data = opcode.to_bytes(4, "little")
            _, _, address = direct_branch(data, 0, 0x100, "arm")
            edges = list(resolved_edges(data, 0x100, "arm", [(0, mode), (4, None)],
                                       {(address, "arm"): [target]}))
            if mode == "arm":
                self.assertEqual((edges[0].offset, edges[0].destination), (0, address))
            return fingerprint(data, edges)

        self.assertEqual(hash_branch(0xeb000004), hash_branch(0xeb000008))
        self.assertNotEqual(hash_branch(0xeb000004), hash_branch(0x1b000004))
        self.assertNotEqual(hash_branch(0xeb000004), hash_branch(0xeb000004, "other"))
        self.assertIsNone(hash_branch(0xeb000004, mode="data"))
