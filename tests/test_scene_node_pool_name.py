import copy
from dataclasses import replace
from pathlib import Path
import struct
from types import SimpleNamespace
import unittest
from unittest.mock import patch

from tools import scene_node_pool_name as pool
from tools.elf import ElfFile, Section, SHN_ABS, Symbol


class SceneNodePoolNameTests(unittest.TestCase):
    def setUp(self):
        self.spec = pool.unit_spec()
        self.record = pool.validate_spec(self.spec)

    def test_spec_and_reference_record_are_closed(self):
        self.assertEqual(pool.expand(self.record)["profile"], pool.PROFILE)
        for field, value in (("flags", [*pool.FLAGS, "-Os"]), ("external_globals", {"unrelated": {}}),
                             ("context_sha256", "0" * 64)):
            with self.subTest(field=field), self.assertRaisesRegex(ValueError, "closed verification"):
                pool.validate_spec({**self.spec, field: value})
        expected = {"origin": "game", "section": ".text", "size": 196, "sha256": pool.RETAIL_BODY_SHA,
                    "verification": "got_linked_code", "external_functions": self.spec["external_functions"],
                    "external_globals": {}, "context_profile": pool.PROFILE, "context_sha256": pool.CONTEXT_SHA}
        self.assertEqual(pool.validate_unit_record(self.spec, expected, self.record), self.spec["external_functions"])
        with self.assertRaisesRegex(ValueError, "recorded verification"):
            pool.validate_unit_record(self.spec, {**expected, "size": 200}, self.record)

    def test_original_mapping_is_local_and_owned(self):
        section = SimpleNamespace(name=pool.INPUT, index=4)
        markers = [Symbol("$t", 0, 0, 0, 0, 4), Symbol("$d", 184, 0, 0, 0, 4)]
        original = ElfFile("fixture", b"", e_type=1, symbols=markers)
        pool.validate_mapping(original, section, 0)
        for changed in (replace(markers[1], st_value=200), replace(markers[1], st_shndx=1),
                        replace(markers[1], st_other=2), replace(markers[1], name="$d.1")):
            with self.subTest(marker=changed), self.assertRaisesRegex(ValueError, "mapping or ownership"):
                pool.validate_mapping(replace(original, symbols=[markers[0], changed]), section, 0)

    def test_original_rel_and_complete_body_are_checked(self):
        selected = Symbol(pool.SELECTED, 1, pool.SIZE, 0x12, 0, 1)
        roles = self.record["selected"]["roles"]
        names = sorted({row["symbol"] for row in roles})
        symbols = [selected, Symbol(Path(pool.SOURCE).name, 0, 0, 4, 0, SHN_ABS),
                   Symbol("$t", 0, 0, 0, 0, 1), Symbol("$d", 184, 0, 0, 0, 1),
                   *(Symbol(name, 0, 0, 0x10, 0, 0) for name in names)]
        sections = [
            Section(0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0),
            Section(1, pool.INPUT, 1, 6, 0, 0, 196, 0, 0, 4, 0),
            Section(2, ".rel" + pool.INPUT, 9, 0, 0, 196, 80, 3, 1, 4, 8),
            Section(3, ".symtab", 2, 0, 0, 276, 0, 0, 0, 4, 16),
        ]
        body = bytearray(pool.SIZE)
        sites = []
        for row in roles:
            offset = int(row["offset"], 16)
            body[offset:offset + 4] = bytes.fromhex(row["object_le_hex"])
            sites.append(SimpleNamespace(location=offset, type_id=row["type"], symbol_table=".symtab",
                                         target_section=1, addend=None, overlap_width=4,
                                         symbol_index=names.index(row["symbol"]) + 4))
        obj = ElfFile("fixture", bytes(body), e_type=1, e_machine=40, e_flags=0x05000000,
                      sections=sections, symbols=symbols)
        with patch.object(pool, "relocations", return_value=sites), patch.object(pool, "OBJECT_BODY_SHA", pool.digest(body)):
            pool.validate_object(obj, self.record)
            with self.assertRaisesRegex(ValueError, "complete original"):
                pool.validate_object(replace(obj, data=b"\x01" + obj.data[1:]), self.record)
            sites[-1].type_id = 25
            with self.assertRaisesRegex(ValueError, "original REL role"):
                pool.validate_object(obj, self.record)

    def test_weak_helpers_keep_their_binding(self):
        metadata = self.record["defined_thumb_symbol_metadata"]
        names = [name for name, (info, _) in metadata.items() if info == 0x22]
        self.assertEqual(len(names), 2)
        calls = self.record["external_functions"]
        helpers = [Symbol(name, int(calls[name]["address"], 16), calls[name]["size"], info, other, SHN_ABS)
                   for name, (info, other) in metadata.items()]
        body = bytearray(pool.SIZE)
        for role in self.record["selected"]["roles"]:
            offset = int(role["offset"], 16)
            body[offset:offset + 4] = bytes.fromhex(role["retail_le_hex"])
        image = ElfFile("fixture", b"", symbols=helpers)
        pool.validate_calls(image, body, self.record, linked=True)
        for name in names:
            changed = [replace(symbol, st_info=0x12) if symbol.name == name else symbol for symbol in helpers]
            with self.subTest(helper=name), self.assertRaisesRegex(ValueError, "weak/global identity"):
                pool.validate_calls(replace(image, symbols=changed), body, self.record, linked=True)

    def test_guard_requires_its_undefined_runtime_import(self):
        body = bytearray(pool.SIZE)
        for offset, halfword in ((12, 0x4d2a), (14, 0x4a2b), (18, 0x447d), (36, 0x4b26)):
            struct.pack_into("<H", body, offset, halfword)
        for role in self.record["selected"]["roles"]:
            offset = int(role["offset"], 16)
            body[offset:offset + 4] = bytes.fromhex(role["retail_le_hex"])
        struct.pack_into("<I", body, 192, 0x179bc)
        image = SimpleNamespace(section=lambda _name: SimpleNamespace(sh_addr=0x673b88), symbols=[])
        guard = self.record["guard_context"]["guard_relocations"]
        failure = self.record["failure_context"]["failure_relocations"]
        with patch.object(pool, "validate_plt"), patch.object(pool.retail_got, "normalize_relocations",
                                                             side_effect=(guard, failure)):
            pool.validate_stack_consumers(image, body, self.record)
        with patch.object(pool.retail_got, "normalize_relocations", return_value=[{**guard[0], "type": 23}]):
            with self.assertRaisesRegex(ValueError, "must remain loader imports"):
                pool.validate_stack_consumers(image, body, self.record)

    def test_extra_relocation_table_and_load_mutations_reject(self):
        rela = SimpleNamespace(name=".rel.extra", sh_type=pool.SHT_RELA, is_alloc=False)
        tables = [SimpleNamespace(name=name, sh_type=pool.SHT_REL, is_alloc=True)
                  for name in (".rel.dyn", ".rel.plt")]
        image = SimpleNamespace(sections=tables)
        sites = [SimpleNamespace(section=".rel.dyn")] * 3194 + [SimpleNamespace(section=".rel.plt")] * 303
        with patch.object(pool, "relocations", return_value=sites):
            pool.validate_relocation_scope(image, self.record)
            with self.assertRaisesRegex(ValueError, "linked REL allocation"):
                pool.validate_relocation_scope(SimpleNamespace(sections=[*tables, rela]), self.record)

        raw = bytearray(92)
        struct.pack_into("<I", raw, 28, 52)
        struct.pack_into("<HH", raw, 42, 32, 1)
        head = [1, 84, 0x1000, 0x1000, 8, 8, 5, 1]
        struct.pack_into("<8I", raw, 52, *head)
        expected = {"program_headers": [head], "load_file_sha256": [pool.digest(raw[84:])]}
        pool.validate_load_fingerprints(SimpleNamespace(data=bytes(raw)), expected)
        corrupt = copy.copy(raw)
        corrupt[-1] = 1
        with self.assertRaisesRegex(ValueError, "complete linked LOAD bytes"):
            pool.validate_load_fingerprints(SimpleNamespace(data=bytes(corrupt)), expected)
        struct.pack_into("<I", raw, 52 + 5 * 4, 9)
        with self.assertRaisesRegex(ValueError, "program headers differ"):
            pool.validate_load_fingerprints(SimpleNamespace(data=bytes(raw)), expected)


if __name__ == "__main__":
    unittest.main()
