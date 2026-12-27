"""Closed profile and failure cases for the single Character cleanup span."""

from copy import deepcopy
import json
from pathlib import Path
import struct
from types import SimpleNamespace
import unittest

from tools import build, character_free_blood as cleanup
from tools.project import digest


ROOT = Path(__file__).resolve().parents[1]


class CharacterFreeBloodTests(unittest.TestCase):
    def setUp(self):
        units = json.loads((ROOT / "config/android-arm.json").read_bytes())["units"]
        self.spec = units[cleanup.UNIT]

    def test_selected_symbol_requires_dedicated_mode(self):
        self.assertEqual(build.verification_mode(self.spec), cleanup.MODE)
        for mode in ("default", build.GOT_MODE, build.SOUNDFADE_CLEAN_MODE):
            with self.subTest(mode=mode), self.assertRaisesRegex(ValueError, "dedicated verification profile"):
                build.verification_mode({**self.spec, "verification_mode": mode})
        with self.assertRaisesRegex(ValueError, "dedicated verification profile"):
            build.verification_mode({**self.spec, "symbols": {}})

    def test_manifest_rejects_changed_storage_width_and_kind(self):
        record = cleanup.validate_spec(self.spec, ROOT)
        self.assertEqual(list(self.spec["symbols"]), [cleanup.SELECTED])
        self.assertEqual(self.spec["symbols"][cleanup.SELECTED]["kind"], "code")
        self.assertEqual(record["credit"], {"code_bytes": 0, "data_bytes": 0, "complete_units": 0})
        self.assertTrue(all(entry["storage"]["runtime_values"] == "unasserted"
                            for entry in record["external_globals"].values()))
        descriptors = record["external_globals"]
        self.assertEqual(descriptors[cleanup.SPLASH_NODE]["storage"]["kind"], "elf_nobits")
        self.assertIsNone(descriptors[cleanup.SPLASH_NODE]["storage"]["initial_file_sha256"])
        for name in (cleanup.BLOOD_FLAG, cleanup.PUDDLE_POOL, cleanup.SPLASH_POOL):
            self.assertEqual(descriptors[name]["storage"]["kind"], "initialized_mutable")
        width = deepcopy(self.spec)
        width["external_globals"][cleanup.BLOOD_FLAG]["size"] = True
        filled = deepcopy(self.spec)
        filled["external_globals"][cleanup.SPLASH_NODE]["storage"]["initial_file_sha256"] = digest(bytes(4))
        for altered in (width, filled, {**self.spec, "external_globals": {}},
                        {**self.spec, "context_sha256": "0" * 64}):
            with self.assertRaisesRegex(ValueError, "closed unit specification"):
                cleanup.validate_spec(altered, ROOT)

    def test_full_anchor_recreates_all_five_exact_inputs(self):
        record = cleanup.validate_spec(self.spec, ROOT)
        expanded = cleanup.expand(record, ROOT)
        self.assertEqual(len(expanded["global_references"]), 3194)
        self.assertEqual(len(expanded["plt_imports"]), 303)
        names = {row[0] for row in expanded["context_symbols"]}
        self.assertNotIn(cleanup.SELECTED, names)
        self.assertTrue({row[0] for _, row in cleanup.RESTORED_ANIMOBJECT} <= names)
        for role, (name, text) in cleanup.render(expanded, record).items():
            raw = text.encode("ascii")
            self.assertEqual(record["artifacts"][role], {"name": name, "size": len(raw), "sha256": digest(raw)})
        wrong = {**record, "declarations_sha256": "0" * 64}
        with self.assertRaisesRegex(ValueError, "absolute declaration order"):
            cleanup.expand(wrong, ROOT)

    def test_numeric_types_and_dependency_credit_are_closed(self):
        record = cleanup.validate_spec(self.spec, ROOT)
        evidence = {"origin": "game", "section": ".text", "size": 88, "verification": "got_linked_code",
                    "external_functions": record["external_functions"], "external_globals": record["external_globals"],
                    "context_sha256": cleanup.CONTEXT_SHA, "context_profile": cleanup.PROFILE,
                    "sha256": record["selected"]["retail_sha256"]}
        self.assertEqual(cleanup.check_record(self.spec, evidence, record), record["external_functions"])
        for altered in ({"size": 88.0}, {"sha256": record["selected"]["object_body_sha256"]},
                        {"external_globals": {}}, {"dependency_credit_bytes": 232}):
            with self.subTest(altered=altered), self.assertRaisesRegex(ValueError, "verification record differs"):
                cleanup.check_record(self.spec, evidence | altered, record)

    def test_complete_loads_reject_extra_bytes_after_selected_section(self):
        record = cleanup.validate_spec(self.spec, ROOT)
        selected, = [item for item in record["linked_loads"] if item["program_header"][2] == cleanup.START]
        self.assertEqual(selected["program_header"][4:7], [88, 88, 5])
        self.assertEqual(selected["file_sha256"], record["selected"]["retail_sha256"])

        # Five small synthetic LOADs leave inter-segment file gaps. The selected
        # range's payload stays intact even when its loader extent grows.
        image = bytearray(0x400)
        struct.pack_into("<I", image, 28, 52)
        struct.pack_into("<HH", image, 42, 32, 5)
        expected = []
        for index in range(5):
            offset = 0x100 + index * 0x30
            address = 0x100000 + index * 0x1000 + offset
            row = [1, offset, address, address, 8, 8, 5 if index == 1 else 4, 4096]
            struct.pack_into("<8I", image, 52 + 32 * index, *row)
            expected.append({"index": index, "program_header": row, "file_sha256": digest(bytes(8))})
        cleanup.validate_complete_loads(SimpleNamespace(data=bytes(image)), expected)
        offset = expected[1]["program_header"][1]
        extra_payload = bytearray(image)
        struct.pack_into("<II", extra_payload, 52 + 32 + 16, 12, 12)
        extra_payload[offset + 8:offset + 12] = b"\x01\x02\x03\x04"
        with self.assertRaisesRegex(ValueError, "complete PT_LOAD headers differ"):
            cleanup.validate_complete_loads(SimpleNamespace(data=bytes(extra_payload)), expected)

        altered_padding = bytearray(image)
        altered_padding[offset + 7] = 1
        with self.assertRaisesRegex(ValueError, "complete PT_LOAD file bytes differ"):
            cleanup.validate_complete_loads(SimpleNamespace(data=bytes(altered_padding)), expected)

    def test_map_rejects_extra_fill_veneer_and_wrong_object_owner(self):
        record = cleanup.validate_spec(self.spec, ROOT)
        row = cleanup.placement(record)
        lines = ["Linker script and memory map",
                 f'{row["output"]} {row["address"]:#x} {row["size"]:#x}',
                 f' {row["owner"]}({row["input"]})',
                 f' {row["input"]} {row["address"]:#x} {row["size"]:#x} {row["owner"]}',
                 f' {row["address"]:#x} {row["display"]}']
        for line in (" *fill* 0x310054 0x4", " .text.stub 0x310054 0x4 linker stubs"):
            raw = "\n".join(lines[:4] + [line] + lines[4:]).encode("ascii")
            with self.assertRaisesRegex(ValueError, "Unexpected symbol map lines"):
                cleanup.map_proof(raw, [row], {}, None)
        lines[3] = lines[3].replace(row["owner"], "copy.o")
        with self.assertRaisesRegex(ValueError, "map contribution differs"):
            cleanup.map_proof("\n".join(lines).encode("ascii"), [row], {}, None)
