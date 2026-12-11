import copy
import json
from pathlib import Path
import struct
from types import SimpleNamespace
import unittest
from unittest.mock import patch

from tools import buffer_stream_operations as profile


def specification(mode, method, record):
    return {
        "source": method.source, "flags": list(profile.FLAGS),
        "symbols": {method.symbol: {"kind": "code", "address": hex(method.start | 1)}},
        "external_functions": record["external_functions"], "external_globals": {},
        "verification_mode": mode, "context": method.context, "context_sha256": method.context_sha256,
    }


class BufferStreamOperationsTests(unittest.TestCase):
    def records(self):
        for mode, method in profile.METHODS.items():
            record = json.loads((profile.ROOT / method.context).read_bytes())
            yield mode, method, record

    def test_modes_bind_canonical_source_and_regenerate_exact_link_inputs(self):
        for mode, method, record in self.records():
            with self.subTest(mode=mode):
                spec = specification(mode, method, record)
                self.assertEqual(profile.validate_spec(spec), record)
                rendered = profile.render(profile.expand(record, method), method)
                self.assertEqual({
                    key: {"name": name, **profile.pin(text.encode("ascii"))}
                    for key, (name, text) in rendered.items()
                }, record["artifacts"])
                self.assertIn(f'"{method.owner}"({method.input_section})', rendered["script"][1])
                self.assertIn(f'"{method.owner}"({profile.POOL_INPUT})', rendered["script"][1])

    def test_modes_reject_wrong_source_relocated_body_and_evidence_credit(self):
        entries = list(self.records())
        for (mode, method, record), (other_mode, other_method, _) in (entries, list(reversed(entries))):
            with self.subTest(mode=mode):
                spec = specification(mode, method, record)
                for changed in (
                    {**spec, "source": other_method.source},
                    {**spec, "verification_mode": other_mode},
                    {**spec, "flags": [flag for flag in spec["flags"] if flag != "-fPIC"]},
                    {**spec, "symbols": {method.symbol: {"kind": "code", "address": hex(method.start)}}},
                ):
                    with self.assertRaisesRegex(ValueError, "closed verification specification"):
                        profile.validate_spec(changed)
                runtime = {
                    "origin": "game", "section": ".text", "size": method.size, "sha256": method.sha256,
                    "verification": "got_linked_code", "external_functions": record["external_functions"],
                    "external_globals": {}, "context_profile": method.profile, "context_sha256": method.context_sha256,
                }
                self.assertEqual(profile.validate_unit_record(spec, runtime, record), record["external_functions"])
                for changed in ({**runtime, "size": method.size + profile.POOL_SIZE},
                                {**runtime, "size": True}, {**runtime, "complete_units": 1}):
                    with self.assertRaisesRegex(ValueError, "selected evidence record"):
                        profile.validate_unit_record(spec, changed, record)

    def test_context_does_not_accept_reordered_counterpart_declarations(self):
        for mode, method, record in self.records():
            changed = copy.deepcopy(record)
            changed["counterparts"][0][0] += 1
            with self.subTest(mode=mode), self.assertRaisesRegex(ValueError, "declaration order"):
                profile.expand(changed, method)

    def test_allocator_tag_requires_terminator_and_both_alignment_bytes(self):
        raw = b"..\\..\\..\\project_vs2008/..\\sources\\IO\\DataStream\\BufferStream.cpp" + bytes(3)
        profile.validate_pool(raw)
        for offset in (1, 65, 66, 67):
            changed = bytearray(raw)
            changed[offset] ^= 255
            with self.subTest(offset=offset), self.assertRaisesRegex(ValueError, "filename or two-byte padding"):
                profile.validate_pool(changed)

    def test_filename_reference_must_resolve_to_pool_start(self):
        elf = SimpleNamespace(section=lambda name: SimpleNamespace(sh_addr=profile.GOT))
        for mode, method, record in self.records():
            with self.subTest(mode=mode):
                offsets = record["consumers"]
                words = offsets["words"]
                body = bytearray(method.size)
                struct.pack_into(f"<{len(words)}I", body, method.literal, *words)
                calls = [int(record["external_functions"][name]["address"], 16) & ~1
                         for _, kind, name, _ in record["roles"] if kind == 10]
                with (patch.object(profile, "validate_plt"),
                      patch.object(profile, "retail_branch", side_effect=calls)):
                    profile.validate_consumers(elf, body, method, record, live=True)
                body[offsets["filename_offset"]] ^= 4
                with self.assertRaisesRegex(ValueError, "local filename resolution"):
                    profile.validate_consumers(elf, body, method, record, live=True)

    def test_map_normalizes_only_dso_paths_with_exact_input_order(self):
        for mode, method, record in self.records():
            with self.subTest(mode=mode):
                dsos = [row["name"] for row in record["dsos"]]
                objects = ["global-seed.o", "import-seed.o", method.owner, "late-context.o"]
                output = f"OUTPUT({Path(method.owner).stem}.elf elf32-littlearm)"
                lines = ["LOAD early-context.o", *["LOAD /ndk/" + n for n in dsos],
                         *["LOAD " + n for n in objects], output]
                raw = ("\r\n".join(lines) + "\r\n").encode()
                expected = [line.removeprefix("LOAD /ndk/") for line in lines[1:8]]
                canonical = [lines[0], *["LOAD " + name for name in expected], *lines[8:]]
                self.assertEqual(profile.normalized_map(raw, method, record),
                                 ("\n".join(canonical) + "\n").encode())
                for dirty in (raw.replace(method.owner.encode(), ("elsewhere/" + method.owner).encode()),
                              raw.replace(dsos[0].encode(), dsos[1].encode()),
                              raw.replace(output.encode(), b"OUTPUT(wrong.elf elf32-littlearm)")):
                    with self.assertRaisesRegex(ValueError, "map"):
                        profile.normalized_map(dirty, method, record)


if __name__ == "__main__":
    unittest.main()
