"""FileStream Exist-only context, SSP consumer and link warning gates."""

from contextlib import ExitStack
from dataclasses import replace
import json
from pathlib import Path
import struct
from subprocess import CalledProcessError, CompletedProcess
from tempfile import TemporaryDirectory
from types import SimpleNamespace
import unittest
from unittest.mock import patch

from tools import file_stream_exists as profile
from tools.elf import Symbol
from tools.project import Relocation, digest


class FileStreamExistTests(unittest.TestCase):
    def setUp(self):
        self.record = profile.context_record()
        self.spec = profile.unit_spec(self.record)

    def test_link_scope_keeps_retail_open_external(self):
        self.assertEqual(set(self.record["external_functions"]), set(profile.CALL_SITES.values()))
        self.assertEqual(self.record["external_functions"]["_ZN10FileStream4OpenEPKci"]["address"], "0x369b3d")
        self.assertEqual(self.spec["external_globals"], {})
        self.assertEqual(self.spec["symbols"], {profile.SELECTED: {"kind": "code", "address": "0x369dc5"}})
        context = profile.expand(self.record)
        names = {row[0] for row in context["context_symbols"]}
        self.assertNotIn(profile.SELECTED, names)
        self.assertIn("_ZN10FileStream4OpenEPKci", names)
        self.assertEqual(len(names), 26629)
        for role, (name, text) in profile.render(context).items():
            raw = text.encode("ascii")
            self.assertEqual(self.record["artifacts"][role],
                             {"name": name, "size": len(raw), "sha256": digest(raw)})

    def test_linker_warning_policy_accepts_only_exact_lf_or_crlf(self):
        exe = "C:/SDK/bin/arm-eabi-ld.exe"
        lines = [f"/cygdrive/c/SDK/bin/arm-eabi-ld: {warning}" for warning in profile.LINK_WARNINGS]
        actual = ("\n".join(lines) + "\n").encode("ascii")
        self.assertEqual(profile.linker_diagnostics(b"", actual, exe), lines)
        self.assertEqual(profile.linker_diagnostics(b"", actual.replace(b"\n", b"\r\n"), exe), lines)
        self.assertEqual(profile.linker_diagnostics(b"", b"", exe), [])
        malformed = (actual + b"extra\n", actual + b"\n", actual[:-1], actual.replace(b"\n", b"\v", 1),
                     actual.replace(b"\n", b"\r\n", 1), actual.replace(b"warning", b"warning\x00", 1),
                     actual.replace(b"warning", b"warning\xff", 1), (lines[0] + "\n").encode("ascii") * 2,
                     actual.replace(b"global-seed.o", b"original.o"), actual.replace(b"/SDK/", b"/alternate/"))
        for stderr in malformed:
            with self.subTest(stderr=stderr), self.assertRaisesRegex(ValueError, "unexpected linker stderr"):
                profile.linker_diagnostics(b"", stderr, exe)
        with self.assertRaisesRegex(ValueError, "unexpected linker stdout"):
            profile.linker_diagnostics(b"extra\n", actual, exe)

    def test_link_capture_preserves_crlf_before_classification(self):
        with TemporaryDirectory() as folder:
            directory = Path(folder)
            stderr = b"unrecognized warning\r\nextra bytes\x00\r\n"
            def tool(name, *args, **kwargs):
                self.assertEqual((name, args), ("ld", ("fixture",)))
                self.assertEqual(kwargs, {"cwd": directory, "capture_output": True, "text": False})
                self.assertFalse((directory / "ld.stderr").exists())
                return CompletedProcess(["arm-eabi-ld", *args], 0, b"", stderr)
            result, receipt = profile.capture_link(tool, ("fixture",), directory)
            self.assertEqual(result.stderr, stderr)
            self.assertEqual((directory / "ld.stdout").read_bytes(), b"")
            self.assertEqual((directory / "ld.stderr").read_bytes(), stderr)
            self.assertEqual(receipt["streams"]["stderr"],
                             {"name": "ld.stderr", "size": len(stderr), "sha256": digest(stderr), "captured": True})
            self.assertEqual(json.loads((directory / "ld-diagnostics.json").read_bytes()), receipt)
            with self.assertRaisesRegex(ValueError, "unexpected linker stderr"):
                profile.linker_diagnostics(result.stdout, result.stderr, "arm-eabi-ld")
            self.assertEqual((directory / "ld.stderr").read_bytes(), stderr)

    def test_failed_link_retains_both_raw_streams_and_propagates_error(self):
        with TemporaryDirectory() as folder:
            directory = Path(folder)
            error = CalledProcessError(2, ["arm-eabi-ld", "fixture"],
                                       output=b"partial stdout\r\n", stderr=b"link error\r\n")
            def tool(name, *args, **kwargs):
                self.assertEqual((name, args), ("ld", ("fixture",)))
                self.assertEqual(kwargs, {"cwd": directory, "capture_output": True, "text": False})
                raise error
            with self.assertRaises(CalledProcessError) as failure:
                profile.capture_link(tool, ("fixture",), directory)
            self.assertIs(failure.exception, error)
            self.assertEqual((directory / "ld.stdout").read_bytes(), error.stdout)
            self.assertEqual((directory / "ld.stderr").read_bytes(), error.stderr)
            receipt = json.loads((directory / "ld-diagnostics.json").read_bytes())
            self.assertEqual(receipt["returncode"], 2)
            self.assertEqual(receipt["streams"]["stdout"]["sha256"], digest(error.stdout))
            self.assertEqual(receipt["streams"]["stderr"]["sha256"], digest(error.stderr))

    def test_build_context_captures_only_the_final_link_as_bytes(self):
        with TemporaryDirectory() as folder:
            root = Path(folder).resolve()

            def put(relative, data):
                path = root / relative
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_bytes(data)
                return path

            original = put(f"{profile.UNIT}.o", b"compiler object")
            output = root / f"{profile.UNIT}.elf"
            source = put(profile.SOURCE, b"source")
            context_file = put(profile.CONTEXT, b"context")
            base_file = put(profile.BASE, b"shared base")
            binaries = {name: put(f"bin/arm-eabi-{name}", b"tool") for name in ("as", "gcc", "ld")}
            dso = put("library/libc.so", b"DSO")
            render = {role: (name, "fixture\n") for role, name in (
                ("global_source", "global-seed.cpp"), ("import_source", "import-seed.cpp"),
                ("early_metadata", "early-context.s"), ("late_metadata", "late-context.s"),
                ("script", "context.ld"),
            )}
            metadata_names = ("global-seed.o", "import-seed.o", "early-context.o", "late-context.o")
            retained = {name: name.encode("ascii") for name in metadata_names}
            retained.update({"linked.elf": b"retained linked image", "context.map": b"retained map"})
            record = {
                "dsos": [{"name": dso.name, "size": dso.stat().st_size, "sha256": digest(dso.read_bytes())}],
                "artifacts": {role: {"name": name, "size": len(text), "sha256": digest(text.encode("ascii"))}
                              for role, (name, text) in render.items()},
                "seed_objects": {name: digest(retained[name]) for name in metadata_names},
            }
            context = {"global_references": [], "context_symbols": []}
            expected_calls = [("as", "--version"), ("ld", "--version"),
                              ("gcc", "global-seed.o"), ("gcc", "import-seed.o"),
                              ("as", "early-context.o"), ("as", "late-context.o"), ("ld", "linked.elf")]
            calls = []
            final_stderr = ("\r\n".join(f"arm-eabi-ld: {line}" for line in profile.LINK_WARNINGS)
                            + "\r\n").encode("ascii")

            def tool(name, *args, cwd, **kwargs):
                argv = [str(binaries[name]), *map(str, args)]
                self.assertFalse(any((cwd / leaf).exists() for leaf in
                                     ("ld.stdout", "ld.stderr", "ld-diagnostics.json")))
                if args == ("--version",):
                    calls.append((name, "--version"))
                    self.assertEqual(kwargs, {"capture_output": True, "text": True})
                    return CompletedProcess(argv, 0, stdout="GNU Binutils 2.19\n", stderr="")
                leaf = args[args.index("-o") + 1]
                calls.append((name, leaf))
                (cwd / leaf).write_bytes(retained[leaf])
                if name == "ld":
                    self.assertEqual(kwargs, {"capture_output": True, "text": False})
                    (cwd / "context.map").write_bytes(retained["context.map"])
                    return CompletedProcess(argv, 0, stdout=b"", stderr=final_stderr)
                self.assertEqual(kwargs, {})
                return CompletedProcess(argv, 0)

            def parse(filename):
                path = Path(filename)
                return SimpleNamespace(path=filename, data=path.read_bytes(), soname=lambda: path.name,
                                       e_type=profile.ET_DYN, e_machine=profile.EM_ARM, e_flags=5 << 24)

            def verify_linked(elf, actual_record, actual_context, seeds, raw_map):
                self.assertIs(actual_record, record)
                self.assertIs(actual_context, context)
                self.assertEqual(set(seeds), set(metadata_names[:2]))
                self.assertEqual(raw_map, retained["context.map"])
                cwd = Path(elf.path).parent
                self.assertEqual((cwd / "ld.stderr").read_bytes(), final_stderr)
                self.assertEqual((cwd / "ld.stdout").read_bytes(), b"")
                return {"elf_sha256": digest(elf.data), "map": {"sha256": digest(raw_map)}}

            fixture = {"ROOT": root, "SOURCE_SHA": digest(source.read_bytes()),
                       "CONTEXT_SHA": digest(context_file.read_bytes()), "BASE_SHA": digest(base_file.read_bytes()),
                       "_binary": binaries.__getitem__, "_dsos": lambda _: [dso],
                       "validate_spec": lambda _: record, "validate_object": lambda *_: None,
                       "expand": lambda _: context, "render": lambda _: render,
                       "_metadata_object": lambda *_: None, "validate_seed_objects": lambda *_: None,
                       "validate_attributes": lambda *_: None, "relocations": lambda _: [],
                       "validate_linked": verify_linked}
            with ExitStack() as stack:
                for name, value in fixture.items():
                    stack.enter_context(patch.object(profile, name, value))
                stack.enter_context(patch.object(profile.ElfFile, "load", side_effect=parse))
                published = profile.build_context(original, output, self.spec, tool=tool)
            self.assertEqual(calls, expected_calls)
            self.assertEqual(published.data, retained["linked.elf"])
            scratch, = root.glob(f"{profile.UNIT}.context-*")
            provenance = json.loads((scratch / "provenance.json").read_bytes())
            capture = provenance["link_diagnostics"]
            self.assertEqual(capture["streams"]["stderr"]["sha256"], digest(final_stderr))
            self.assertEqual(capture["streams"]["stderr"]["size"], len(final_stderr))
            self.assertEqual(capture["accepted_warnings"],
                             [f"arm-eabi-ld: {line}" for line in profile.LINK_WARNINGS])

    def test_mixed_enum_attributes_are_bound_to_their_actual_roles(self):
        def image(data):
            section = SimpleNamespace(sh_type=0x70000003, sh_flags=0, sh_addr=0,
                                      sh_size=len(data), sh_offset=0)
            return SimpleNamespace(section=lambda _: section, data=data)
        self.assertEqual(profile.OBJECT_ATTRIBUTES[-4:-2], bytes((26, 2)))
        self.assertEqual(profile.SEED_ATTRIBUTES[-4:-2], bytes((26, 1)))
        self.assertEqual(profile.RETAIL_ATTRIBUTES[-6:-4], bytes((26, 2)))
        profile.validate_attributes(image(profile.RETAIL_ATTRIBUTES), profile.RETAIL_ATTRIBUTES)
        profile.validate_attributes(image(profile.OBJECT_ATTRIBUTES), profile.OBJECT_ATTRIBUTES)
        profile.validate_attributes(image(profile.SEED_ATTRIBUTES), profile.SEED_ATTRIBUTES)
        with self.assertRaisesRegex(ValueError, "AEABI attributes differ"):
            profile.validate_attributes(image(profile.OBJECT_ATTRIBUTES), profile.SEED_ATTRIBUTES)

    def test_real_ssp_guard_and_frame_consumers(self):
        body = bytearray(profile.SIZE)
        for offset, literal in ((2, 88), (4, 92), (6, 96), (10, 100), (62, 96), (78, 104)):
            base = ((profile.START + offset + 4) & ~3) - profile.START
            struct.pack_into("<H", body, offset, 0x4800 | (literal - base)//4)
        struct.pack_into("<iIIII", body, 88, -0x57c, 0x2ec8, 0x574, profile.GOT - profile.START - 20, 0x57c)
        symbol = Symbol(profile.GUARD, 0, 0, 0x11, 0, 0, ".dynsym")
        elf = SimpleNamespace(section=lambda _: SimpleNamespace(sh_addr=profile.GOT),
                              symbols=[symbol], read_at=lambda *_: bytes(4))
        site = Relocation(".rel.dyn", ".dynsym", None, profile.GUARD_SLOT, 21, 0, None)
        def branch(_body, offset, _address, mode):
            name = profile.CALL_SITES[offset]
            self.assertEqual(mode, "blx" if name == profile.FAILURE else "bl")
            return int(self.record["external_functions"][name]["address"], 16) & ~1

        with patch.object(profile, "retail_branch", side_effect=branch), \
             patch.object(profile, "validate_plt"), patch.object(profile, "relocations", return_value=[site]) as rels:
            profile.validate_consumers(elf, body, self.record)
            rels.return_value = [replace(site, type_id=23)]
            with self.assertRaisesRegex(ValueError, "undefined GLOB_DAT"):
                profile.validate_consumers(elf, body, self.record)
            rels.return_value = [site]
            struct.pack_into("<I", body, 96, 0x570)
            with self.assertRaisesRegex(ValueError, "frame or real guard GOT"):
                profile.validate_consumers(elf, body, self.record)

    def test_wrong_output_filename_stops_before_tools(self):
        with self.assertRaisesRegex(ValueError, "compiler or output path"):
            profile.build_context("original.o", "linked.elf", self.spec,
                                  tool=lambda *_: self.fail("unexpected native call"))


if __name__ == "__main__":
    unittest.main()
