import struct
from types import SimpleNamespace
import unittest
from unittest.mock import patch

from tools import item_setup_scene_node as profile
from tools.project import Relocation


class ItemSetupSceneNodeTests(unittest.TestCase):
    def setUp(self):
        self.record = profile.context_record()
        self.spec = profile.unit_spec(self.record)

    def test_closed_unit_and_every_rendered_artifact(self):
        self.assertEqual(profile.validate_spec(self.spec), self.record)
        rendered = profile.render(profile.expand(self.record))
        self.assertEqual({
            role: {"name": name, **profile.identity(source.encode("ascii"))}
            for role, (name, source) in rendered.items()
        }, self.record["artifacts"])
        for key, value in (("flags", list(profile.FLAGS[:-1])), ("external_globals", {}),
                           ("context_sha256", "0" * 64)):
            with self.subTest(key=key), self.assertRaisesRegex(ValueError, "closed verification specification"):
                profile.validate_spec({**self.spec, key: value})

    def test_record_credit_is_limited_to_the_152_byte_function(self):
        row = {"origin": "game", "section": ".text", "size": 152, "sha256": profile.RETAIL_BODY_SHA,
               "verification": "got_linked_code", "external_functions": self.record["external_functions"],
               "external_globals": self.record["external_globals"], "context_profile": profile.PROFILE,
               "context_sha256": profile.CONTEXT_SHA}
        self.assertEqual(profile.validate_unit_record(self.spec, row, self.record), self.record["external_functions"])
        with self.assertRaisesRegex(ValueError, "recorded verification"):
            profile.validate_unit_record(self.spec, {**row, "size": 256}, self.record)

    def test_readonly_strings_include_nul_and_exact_padding(self):
        for row in self.record["readonly"]:
            raw = row["value"].encode("ascii") + b"\0" + bytes(row["padding_bytes"])
            profile.validate_readonly(raw, row)
            for offset in {0, row["string_bytes"] - 1, row["extent"] - 1}:
                changed = raw[:offset] + bytes([raw[offset] ^ 1]) + raw[offset + 1:]
                with self.subTest(row=row["input_section"], offset=offset), self.assertRaisesRegex(ValueError, "padding"):
                    profile.validate_readonly(changed, row)

    def test_native_table_slot_and_factory_word_are_distinct(self):
        body = bytearray(profile.SIZE)
        struct.pack_into("<H", body, 0x1a, 0x447c)
        struct.pack_into("<7I", body, profile.INSTRUCTIONS, *self.record["literal_words"])
        for role in self.record["original"]["roles"]:
            off = int(role["offset"], 16)
            body[off:off + 4] = bytes.fromhex(role["retail_word"])
        elf = SimpleNamespace(section=lambda _: SimpleNamespace(sh_addr=profile.GOT),
                              read_at=lambda address, size: struct.pack("<I", 0x9ed85c)
                              if (address, size) == (profile.SLOT, 4) else bytes(size))
        site = Relocation(**self.record["external_globals"][profile.TABLE]["got_relocation"])
        with patch.object(profile, "relocations", return_value=[site]):
            profile.validate_consumers(elf, body, self.record)
            for off in (0x84, 0x8c, 0x90):
                changed = bytearray(body)
                changed[off] ^= 4
                with self.subTest(offset=off), self.assertRaisesRegex(ValueError, "literal"):
                    profile.validate_consumers(elf, changed, self.record)
        with patch.object(profile, "relocations", return_value=[]):
            with self.assertRaisesRegex(ValueError, "minimum-size GOT relocation"):
                profile.validate_consumers(elf, body, self.record)

    def test_early_metadata_owns_no_factory_payload(self):
        context = profile.expand(self.record)
        early = profile.metadata_rows(context, late=False)
        late = profile.metadata_rows(context, late=True)
        self.assertEqual(early[-1], [profile.FACTORY, "0xaa639c", 4, 1, 1, 2, False])
        self.assertFalse(any(row[0] == profile.FACTORY for row in late))
        table, = [row for row in late if row[0] == profile.TABLE]
        self.assertEqual(table, [profile.TABLE, "0x9ed85c", 256, 1, 1, 0, False])

    def test_full_map_normalization_preserves_every_non_dso_row(self):
        names = ["libc.so", "libm.so"]
        original = b"LOAD C:/local/lib/libc.so\r\nLOAD /ci/libm.so\r\nOUTPUT(linked.elf elf32-littlearm)\r\n"
        self.assertEqual(profile.normalize_map(original, names),
                         b"LOAD libc.so\nLOAD libm.so\nOUTPUT(linked.elf elf32-littlearm)\n")
        with self.assertRaisesRegex(ValueError, "DSO input order"):
            profile.normalize_map(original, names[::-1])

    def test_header_controls_reject_nonzero_ident_padding_and_wrong_entry(self):
        header = struct.pack("<16sHHIIIIIHHHHHH", b"\x7fELF\x01\x01\x01" + bytes(9),
                             3, 40, 1, 0xb094c0, 52, 0x239830, 0x05000002, 52, 32, 8, 40, 20, 17)
        for offset in (15, 24, 28, 42):
            changed = bytearray(header)
            changed[offset] ^= 1
            with self.subTest(offset=offset), self.assertRaisesRegex(ValueError, "canonical ELF header"):
                profile.validate_loader(SimpleNamespace(data=changed), self.record)


if __name__ == "__main__":
    unittest.main()
