"""Closed SideMission timer profile and linked consumer validation."""

from copy import deepcopy
import json
import struct
from types import SimpleNamespace
import unittest
from unittest.mock import patch

from tools import side_mission_next_timer as timer
from tools.project import ROOT, digest


class SideMissionNextTimerTests(unittest.TestCase):
    def setUp(self):
        self.manifest = json.loads((ROOT / timer.CONTEXT).read_bytes())
        self.spec = timer.unit_spec(self.manifest)

    def test_closed_spec_and_source(self):
        self.assertEqual(timer.validate_spec(self.spec), self.manifest)
        alternatives = ({"flags": []}, {"context_sha256": "0" * 64},
                        {"symbols": {}}, {"external_globals": {}},
                        {"external_functions": {}})
        for changes in alternatives:
            with self.subTest(changes=changes), self.assertRaisesRegex(ValueError, "closed unit"):
                timer.validate_spec(self.spec | changes)
        altered = deepcopy(self.spec)
        altered["external_globals"][timer.TIMER]["size"] = 4.0
        with self.assertRaisesRegex(ValueError, "closed unit"):
            timer.validate_spec(altered)

    def test_shared_context_and_all_generated_input_hashes(self):
        context = timer.expand(self.manifest)
        rows = {row[0]: row for row in context["context_symbols"]}
        self.assertNotIn(timer.SELECTED, rows)
        self.assertEqual(rows[timer.TIMER], [timer.TIMER, "0xaa586c", 4, 1, 1, 0, False])
        self.assertEqual(len(context["got"]["relocations"]), 3497)
        self.assertEqual(len(context["global_references"]), 3194)
        self.assertEqual(len(context["plt_imports"]), 303)
        self.assertEqual(len(context["imports"]), 310)
        self.assertEqual(context["credit"], timer.ZERO)
        for role, (name, text) in timer.render(context).items():
            with self.subTest(role=role):
                raw = text.encode("ascii")
                self.assertEqual(self.manifest["artifacts"][role],
                                 {"name": name, "size": len(raw), "sha256": digest(raw)})
        with self.assertRaisesRegex(ValueError, "declaration identity"):
            timer.expand(self.manifest | {"declarations_sha256": "0" * 64})

    def test_runtime_record_validates_only_the_selected_game_code(self):
        record = {"origin": "game", "section": ".text", "size": 40, "sha256": timer.RETAIL_SHA,
                  "verification": "got_linked_code", "external_functions": timer.CALLS,
                  "external_globals": self.manifest["external_globals"], "context_profile": timer.PROFILE,
                  "context_sha256": timer.CONTEXT_SHA}
        self.assertEqual(timer.check_record(self.spec, record), timer.CALLS)
        for changes in ({"size": 40.0}, {"sha256": timer.BODY_SHA}, {"external_globals": {}},
                        {"stored_data_bytes": 4}, {"external_functions": {}}, {"objdiff_percent": 100}):
            with self.subTest(changes=changes), self.assertRaisesRegex(ValueError, "verification record"):
                timer.check_record(self.spec, record | changes, self.manifest)

    def test_blx_checks_accept_word_aligned_plt_targets_and_reject_wrong_mode(self):
        # A focused consumer fixture fills only the instruction roles the decoder checks.
        body = bytearray(timer.SIZE)
        for offset, word in ((2, 0x4c07), (8, 0x4b06), (12, 0x447c), (16, 0x58e4), (28, 0x6021)):
            struct.pack_into("<H", body, offset, word)
        for offset in (4, 18):
            call = timer.CALLS[timer.ROLES[offset][1]]
            target = int(call["address"], 16)
            pc = (timer.START + offset + 4) & ~3
            displacement = target - pc
            struct.pack_into("<HH", body, offset, 0xf000 | ((displacement >> 12) & 0x7ff),
                             0xe800 | ((displacement >> 1) & 0x7ff))
        struct.pack_into("<II", body, 32, timer.GOT - timer.START - 16, timer.SLOT - timer.GOT)
        elf = SimpleNamespace(symbols=[], read_at=lambda address, size: struct.pack("<I", timer.TIMER_ADDR))
        with patch.object(timer, "validate_plt") as validator:
            timer.validate_consumers(elf, body)
            self.assertEqual([call.args[1] for call in validator.call_args_list], ["lrand48", "__aeabi_idivmod"])
            body[21] |= 0x10
            with self.assertRaisesRegex(ValueError, "expected immediate Thumb BLX"):
                timer.validate_consumers(elf, body)

    def test_alternate_linker_placement_stops_before_native_call(self):
        def forbidden(*args, **kwargs):
            self.fail("Invalid selection attempted a native command")
        with self.assertRaisesRegex(ValueError, "canonical linker placement"):
            timer.build_context("unused.o", "unused.elf", {timer.INPUT: timer.START + 2}, self.spec, tool=forbidden)

    def test_complete_load_fingerprint_rejects_nonsection_rx_padding(self):
        data = bytearray(0x100)
        struct.pack_into("<I", data, 28, 0x34)
        struct.pack_into("<HH", data, 42, 32, 1)
        row = (1, 0, 0x27e000, 0x27e000, len(data), len(data), 5, 0x1000)
        struct.pack_into("<8I", data, 0x34, *row)
        plt = slice(0xc8, 0xe0)
        data[plt] = bytes(range(plt.stop - plt.start))
        expected = {"program_headers": [list(row)], "load_file_sha256": [digest(data)]}
        elf = SimpleNamespace(data=bytes(data))
        self.assertEqual(timer.validate_load_fingerprints(elf, expected), [row])

        data[plt.start - 1] ^= 1
        self.assertEqual(data[plt], elf.data[plt])
        with self.assertRaisesRegex(ValueError, "complete linked LOAD bytes differ"):
            timer.validate_load_fingerprints(SimpleNamespace(data=bytes(data)), expected)

        struct.pack_into("<I", data, 0x34 + 24, 7)
        with self.assertRaisesRegex(ValueError, "linked program headers differ"):
            timer.validate_load_fingerprints(SimpleNamespace(data=bytes(data)), expected)

    def test_map_rejects_padding_thunks_and_foreign_owner(self):
        placement = {"kind": "code", "input": timer.INPUT, "output": timer.OUTPUT, "owner": timer.OBJECT,
                     "address": timer.START, "size": timer.SIZE, "display": "SideMissionManager::setNextMissionTimer()"}
        lines = ["Linker script and memory map",
                 f"{timer.OUTPUT} {timer.START:#x} 0x28",
                 f" {timer.OBJECT}({timer.INPUT})",
                 f" {timer.INPUT} {timer.START:#x} 0x28 {timer.OBJECT}",
                 f" {timer.START:#x} {placement['display']}"]
        for unexpected in (" *fill* 0x2e42fc 0x4", " .text.stub 0x2e42fc 0x4 linker stubs"):
            with self.subTest(unexpected=unexpected), self.assertRaisesRegex(ValueError, "Unexpected symbol map"):
                timer.map_proof("\n".join(lines + [unexpected]).encode(), [placement], {}, None)
        lines[3] = lines[3].replace(timer.OBJECT, "another.o")
        with self.assertRaisesRegex(ValueError, "map contribution"):
            timer.map_proof("\n".join(lines).encode(), [placement], {}, None)

