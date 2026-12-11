"""Closed Stream write profile and loader-import checks."""

import struct
from types import SimpleNamespace
import unittest
from unittest.mock import patch

from tools import stream_write_stream as stream
from tools.project import digest


class StreamWriteStreamTests(unittest.TestCase):
    def setUp(self):
        self.spec = stream.unit_spec()
        self.record = stream.validate_spec(self.spec)

    def test_closed_config_and_record(self):
        for changes in ({"flags": [x for x in stream.FLAGS if x != "-fstack-protector"]},
                        {"external_globals": {stream.GUARD: {"address": "0x676a50"}}},
                        {"external_functions": {}}, {"context_sha256": "0" * 64}):
            with self.subTest(changes=changes), self.assertRaisesRegex(ValueError, "closed unit specification"):
                stream.validate_spec(self.spec | changes)
        runtime = {"origin": "game", "section": ".text", "size": 160, "sha256": stream.RETAIL_SHA,
                   "verification": "got_linked_code", "external_functions": stream.CALLS, "external_globals": {},
                   "context_profile": stream.PROFILE, "context_sha256": stream.CONTEXT_SHA}
        self.assertEqual(stream.check_record(self.spec, runtime, self.record), stream.CALLS)
        for changes in ({"size": 160.0}, {"data_bytes": 4}, {"sha256": stream.BODY_SHA}):
            with self.subTest(changes=changes), self.assertRaisesRegex(ValueError, "verification record"):
                stream.check_record(self.spec, runtime | changes, self.record)

    def test_anchor_and_generated_context_are_exact(self):
        context = stream.expand(self.record)
        rows = {row[0]: row for row in context["context_symbols"]}
        self.assertNotIn(stream.SELECTED, rows)
        self.assertEqual(rows[stream.GUARD], [stream.GUARD, "0x0", 0, 1, 1, 0, True])
        self.assertEqual(context["credit"], stream.ZERO)
        self.assertEqual((len(context["got"]["relocations"]), len(context["global_references"]),
                          len(context["plt_imports"]), len(context["imports"])), (3497, 3194, 303, 310))
        for role, (name, text) in stream.render(context).items():
            raw = text.encode("ascii")
            with self.subTest(role=role):
                self.assertEqual(self.record["artifacts"][role], {"name": name, "size": len(raw),
                                                                 "sha256": digest(raw)})
        with self.assertRaisesRegex(ValueError, "declaration identity"):
            stream.expand(self.record | {"declarations_sha256": "0" * 64})

    def test_guard_is_a_unique_got_loader_import(self):
        body = bytearray(stream.SIZE)
        instructions = {12: 0x4b1f, 16: 0x491f, 20: 0x44f9, 76: 0x68db,
                        80: 0x4798, 88: 0x691b, 94: 0x4798}
        for offset, bits in instructions.items():
            struct.pack_into("<H", body, offset, bits)
        displacement = int(stream.CALLS[stream.FAILURE]["address"], 16) - ((stream.START + 138) & ~3)
        struct.pack_into("<HH", body, 134, 0xf000 | ((displacement >> 12) & 0x7ff),
                         0xe800 | ((displacement >> 1) & 0x7ff))
        struct.pack_into("<II", body, 140, stream.GOT - stream.START - 24, stream.SLOT - stream.GOT)
        section = SimpleNamespace(sh_addr=stream.GOT, sh_size=14000)
        guard = SimpleNamespace(name=stream.GUARD, table=".dynsym", is_undefined=True,
                                st_value=0, st_size=0, st_info=0x11, st_other=0)
        elf = SimpleNamespace(symbols=[guard], section=lambda _: section, read_at=lambda _address, size: bytes(size))
        site = SimpleNamespace(location=stream.SLOT, type_id=21, section=".rel.dyn", overlap_width=4,
                               symbol_table=".dynsym", target_section=None, addend=None, symbol_index=0)
        with patch.object(stream, "validate_plt") as plt, patch.object(stream, "relocations", return_value=[site]) as rel:
            stream.validate_consumers(elf, body)
            plt.assert_called_once_with(elf, stream.FAILURE, stream.CALLS[stream.FAILURE])
            rel.return_value = [site, site]
            with self.assertRaisesRegex(ValueError, "one loader relocation"):
                stream.validate_consumers(elf, body)
            rel.return_value = [SimpleNamespace(**(vars(site) | {"type_id": 23}))]
            with self.assertRaisesRegex(ValueError, "original undefined runtime imports"):
                stream.validate_consumers(elf, body)
            rel.return_value = [site]
            guard.is_undefined = False
            with self.assertRaisesRegex(ValueError, "original undefined runtime imports"):
                stream.validate_consumers(elf, body)
            guard.is_undefined = True
            body[137] |= 0x10
            with self.assertRaisesRegex(ValueError, "immediate Thumb BLX"):
                stream.validate_consumers(elf, body)

    def test_placement_gate_rejects_alternate_address_before_native_work(self):
        with self.assertRaisesRegex(ValueError, "canonical linker placement"):
            stream.build_context("unused.o", "unused.elf", {stream.INPUT: stream.START + 2}, self.spec,
                                 tool=lambda *args, **kwargs: self.fail("Unexpected native call"))

