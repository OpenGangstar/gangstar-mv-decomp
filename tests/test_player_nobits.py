"""Pure Player-only storage/loader fixtures; no synthetic BSS payload claim."""
import copy
import struct
from types import SimpleNamespace
import unittest
from tools import nobits_globals as n


def load_fixture():
    data = bytearray(0x680050)
    data[:7] = b"\x7fELF\x01\x01\x01"
    struct.pack_into("<I", data, 28, 52)
    struct.pack_into("<HH", data, 42, 32, 5)
    struct.pack_into("<8I", data, 52 + 2 * 32,
                     1, 0x63bbdc, 0x63cbdc, 0x63cbdc, 0x44474, 0x4a5c24, 6, 0x1000)
    return SimpleNamespace(data=bytes(data))


class PlayerNobitsTests(unittest.TestCase):
    def test_fixed_player_descriptor_and_old_default_unchanged(self):
        old = n._descriptor(n._REGISTERED)
        self.assertNotIn("load_segment", old["storage"])
        self.assertEqual(old["address"], "0x6813bc")
        n.validate_descriptor("gApplication", old)
        new = n._descriptor(n._PLAYER_REGISTERED)
        n.validate_descriptor(n.PLAYER_GLOBAL, new, profile=n.PLAYER_PROFILE)
        self.assertEqual(new["storage"]["symbol_offset"], "0x425440")
        self.assertNotIn("sha256", new)
        self.assertEqual(n._descriptor(n._REGISTERED), old)
        with self.assertRaises(ValueError):n.validate_descriptor(n.PLAYER_GLOBAL, new)
        with self.assertRaises(ValueError):n.validate_descriptor("gApplication", old, profile=n.PLAYER_PROFILE)

    def test_player_descriptor_strict_types_fields_and_no_zero_payload_hash(self):
        for key, value in (("size", True), ("binding", False), ("type", 6),
                           ("visibility", 2), ("sha256", "0" * 64), ("relocations", [{}])):
            desc = n._descriptor(n._PLAYER_REGISTERED);desc[key] = value
            with self.subTest(key=key), self.assertRaises(ValueError):
                n.validate_descriptor(n.PLAYER_GLOBAL, desc, profile=n.PLAYER_PROFILE)
        desc = n._descriptor(n._PLAYER_REGISTERED);desc["storage"]["load_segment"]["index"] = True
        with self.assertRaises(ValueError):n.validate_descriptor(n.PLAYER_GLOBAL, desc, profile=n.PLAYER_PROFILE)

    def test_loader_positive_exact_header_pin_and_zero_fill_containment(self):
        fixture = load_fixture();before = fixture.data
        result = n._player_load_segment(fixture)
        self.assertEqual(result, n._PLAYER_LOAD)
        self.assertEqual(fixture.data, before)

    def test_loader_requires_unique_writable_zero_fill_and_exact_header_fields(self):
        for index in range(8):
            fixture=load_fixture();raw=bytearray(fixture.data)
            offset=52+2*32+index*4;value=struct.unpack_from("<I",raw,offset)[0]
            struct.pack_into("<I",raw,offset,value^1);fixture.data=bytes(raw)
            with self.subTest(field=index),self.assertRaises(ValueError):n._player_load_segment(fixture)
        fixture=load_fixture();raw=bytearray(fixture.data)
        raw[52:84]=raw[52+2*32:52+3*32];fixture.data=bytes(raw)
        with self.assertRaises(ValueError):n._player_load_segment(fixture)

    def test_loader_truncation_encoding_and_program_header_table_reject(self):
        for offset in (0,4,5,6,28,42,44):
            fixture=load_fixture();raw=bytearray(fixture.data);raw[offset]^=1;fixture.data=bytes(raw)
            with self.subTest(offset=offset),self.assertRaises(ValueError):n._player_load_segment(fixture)
        for size in (0,51,52,211,0x68004f):
            fixture=load_fixture();fixture.data=fixture.data[:size]
            with self.subTest(size=size),self.assertRaises(ValueError):n._player_load_segment(fixture)

if __name__ == "__main__": unittest.main()
