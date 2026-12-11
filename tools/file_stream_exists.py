"""Closed original-address verification for Miami FileStream::Exist."""

from collections import Counter
import json
import os
from pathlib import Path
import re
import shutil
import struct
from subprocess import CalledProcessError
from tempfile import mkdtemp

from . import got_context, retail_got
from .achievement_update_rule import exact_file_load, program_headers, validate_dynamic
from .character_onspawn_context import validate_seed_objects
from .elf import ElfFile, EM_ARM, ET_DYN, ET_REL, SHN_ABS
from .file_stream_load import identity, require, sym_fields, verify_section_layout, ZERO
from .got_build import _binary, _dsos, _hashes, _metadata_object, _unchanged
from .nobits_globals import _same_typed
from .project import ROOT, assert_relocation_free, digest, relocations, retail_blob, select, symbol_bytes
from .side_mission_next_timer import validate_load_fingerprints
from .statistics_constructor_context import canonical_sha
from .statistics_constructor_link import map_proof, retail_branch, typed
from .statistics_constructor_seeds import verify_linked_seeds
from .thumb_calls import validate_plt

MODE = "miami_file_stream_exists_v1"
PROFILE = "miami-file-stream-exists-v1"
UNIT = "file-stream-exists"
SELECTED = "_ZN10FileStream5ExistEPKc"
SOURCE = "src/game/persistence/FileStreamExists.cpp"
SOURCE_SHA = "351dd051d42a539c3fa8476dd71a5c877e346263fe071c6268de7f40f0a75fd8"
CONTEXT = "config/android-arm-file-stream-exists-context.json"
CONTEXT_SHA = "ddd33d721881d876c47f579ddb5ce524055db65bcfa4b9437595a483b6c11bd9"
BASE = "config/android-arm-got-context.json"
BASE_SHA = "baab7b462d46aa05c8fc2a81a9ea1c1a290045db199c8d177d6d806ac5672a80"
RETAIL_SHA = "93329288d377eb124c21d73493a9be2a4ca987ea26b8b36672e792bffd202f7f"
ADDRESS, SIZE = 0x369dc5, 108
START = ADDRESS & ~1
INPUT = ".text." + SELECTED
OUTPUT = ".file_stream_exists"
OBJECT = "original.o"
FAILURE, GUARD = "__stack_chk_fail", "__stack_chk_guard"
GOT, GUARD_SLOT = 0x673b88, 0x676a50
MAPPINGS = [(0, "$t", 0, 0, 0), (88, "$d", 0, 0, 0)]
CALL_SITES = {
    28: "_ZN10FileStreamC1Ev",
    38: "_ZN10FileStream4OpenEPKci",
    50: "_ZN10FileStream5CloseEv",
    58: "_ZN10FileStreamD1Ev",
    84: FAILURE,
}
ROLES = {**{off: (10, name, bytes.fromhex("fff7feff")) for off, name in CALL_SITES.items()},
         92: (26, GUARD, bytes(4)), 100: (25, "_GLOBAL_OFFSET_TABLE_", bytes.fromhex("50000000"))}
FLAGS = ("-O2", "-march=armv5te", "-mthumb", "-fpic", "-ffunction-sections", "-fdata-sections",
         "-fno-rtti", "-fno-exceptions", "-fno-unwind-tables", "-fno-asynchronous-unwind-tables",
         "-mtune=xscale", "-fno-strict-aliasing", "-fstack-protector", "-fno-short-enums", "-x", "c++")
OBJECT_ATTRIBUTES = bytes.fromhex(
    "4128000000616561626900011e0000000535544500060409011204140115011703180119011a021e02")
SEED_ATTRIBUTES = bytes.fromhex(
    "4128000000616561626900011e0000000535544500060409011204140115011703180119011a011e06")
RETAIL_ATTRIBUTES = bytes.fromhex(
    "4130000000616561626900012600000005372d4100060a0741080109010a031204140115011703180119011a021b031e02")
LINK_WARNINGS = tuple(
    f"warning: {name} uses variable-size enums yet the output is to use 32-bit enums; "
    "use of enum values across objects may fail" for name in ("global-seed.o", "import-seed.o")
)
COMMON = ("got", "plt", "global_references", "plt_imports", "imports")
GOT_PROFILE = {**got_context.PROFILE, "name": PROFILE,
               "selected": {SELECTED: {"address": ADDRESS, "size": SIZE, "sha256": RETAIL_SHA}}}
LOAD_GROUPS = (((".plt",), 5), ((OUTPUT,), 5), ((".dynamic", ".got"), 6), ((".seeds",), 5),
               ((".hash", ".dynsym", ".dynstr", ".rel.dyn", ".rel.plt"), 4))


def context_record(root=ROOT):
    raw = (root / CONTEXT).read_bytes()
    require(digest(raw) == CONTEXT_SHA, "FileStream context hash differs")
    return json.loads(raw)


def unit_spec(record=None):
    if record is None:
        record = context_record()
    return {"source": SOURCE, "flags": list(FLAGS), "symbols": {SELECTED: {"kind": "code", "address": hex(ADDRESS)}},
            "external_functions": record["external_functions"], "external_globals": {},
            "verification_mode": MODE, "context": CONTEXT, "context_sha256": CONTEXT_SHA}


def validate_spec(spec, root=None):
    root = ROOT if root is None else root
    record = context_record(root)
    require(_same_typed(spec, unit_spec(record)) and record["profile"] == PROFILE
            and _same_typed(record["schema_version"], 1) and _same_typed(record["credit"], ZERO)
            and set(record["external_functions"]) == set(CALL_SITES.values()), "FileStream closed unit specification differs")
    require(digest((root / SOURCE).read_bytes()) == SOURCE_SHA == record["source_sha256"],
            "FileStream source hash differs")
    return record


def validate_unit_record(spec, runtime, record):
    require(_same_typed(spec, unit_spec(record)), "FileStream unit specification differs")
    expected = {"origin": "game", "section": ".text", "size": SIZE, "sha256": RETAIL_SHA,
                "verification": "got_linked_code", "external_functions": record["external_functions"],
                "external_globals": {}, "context_profile": PROFILE, "context_sha256": CONTEXT_SHA}
    require(_same_typed(runtime, expected), "FileStream verification record differs")
    return record["external_functions"]


def expand(record, root=ROOT):
    raw = (root / BASE).read_bytes()
    require(digest(raw) == BASE_SHA == record["anchor_sha256"], "FileStream shared GOT anchor differs")
    base = json.loads(raw)
    require(base["retail"] == record["retail"] and base["dsos"] == record["dsos"]
            and base["context_symbol_fields"] == retail_got.SYMBOL_FIELDS, "FileStream base context identity differs")
    declarations = [row for row in base["context_symbols"] if row[0] != SELECTED]
    require(len(declarations) == len(base["context_symbols"]) - 1, "FileStream must exclude exactly one selected declaration")
    for index, row in record["restored_counterparts"]:
        declarations.insert(index, row)
    require(canonical_sha(declarations) == record["declarations_sha256"], "FileStream declaration order differs")
    return {**{key: base[key] for key in COMMON}, "schema_version": 1, "profile": PROFILE, "retail": record["retail"],
            "credit": ZERO, "context_symbol_fields": retail_got.SYMBOL_FIELDS, "context_symbols": declarations}


def validate_attributes(elf, expected):
    section = elf.section(".ARM.attributes")
    require(section is not None and (section.sh_type, section.sh_flags, section.sh_addr, section.sh_size)
            == (0x70000003, 0, 0, len(expected))
            and len(elf.data) >= section.sh_offset + section.sh_size
            and elf.data[section.sh_offset:section.sh_offset + section.sh_size] == expected,
            "FileStream Exist AEABI attributes differ")


def linker_diagnostics(stdout, stderr, executable):
    require(type(stdout) is bytes and type(stderr) is bytes and not stdout,
            "FileStream Exist unexpected linker stdout or non-binary capture")
    if not stderr:
        return []
    delimiter = b"\r\n" if b"\r" in stderr else b"\n"
    framed = stderr.split(delimiter)
    require(len(framed) == len(LINK_WARNINGS) + 1 and framed[-1] == b""
            and all(line and all(32 <= byte <= 126 for byte in line) for line in framed[:-1]),
            "FileStream Exist unexpected linker stderr framing")
    lines = [line.decode("ascii") for line in framed[:-1]]

    def executable_name(path):
        normalized = str(path).replace("\\", "/")
        match = re.fullmatch(r"/cygdrive/([a-zA-Z])/(.*)", normalized)
        if match:
            normalized = f"{match[1]}:/{match[2]}"
        if re.match(r"^[a-zA-Z]:/", normalized):
            normalized = normalized.casefold()
        return normalized.removesuffix(".exe")

    parsed = [line.partition(": warning: ") for line in lines]
    executable_names = {"arm-eabi-ld", executable_name(executable)}
    require(len(parsed) == len(LINK_WARNINGS)
            and all(separator and executable_name(prefix) in executable_names
                    for prefix, separator, _ in parsed)
            and tuple("warning: " + detail for _, _, detail in parsed) == LINK_WARNINGS,
            "FileStream Exist unexpected linker stderr")
    return lines


def capture_link(tool, arguments, directory):
    def preserve(result):
        streams = {}
        for name in ("stdout", "stderr"):
            raw = getattr(result, name)
            require(raw is None or type(raw) is bytes, "FileStream Exist expected binary linker capture")
            path = directory / f"ld.{name}"
            with path.open("xb") as stream:
                stream.write(raw if raw is not None else b"")
            saved = path.read_bytes()
            streams[name] = {"name": path.name, "size": len(saved), "sha256": digest(saved),
                             "captured": raw is not None}
        record = {"returncode": result.returncode, "streams": streams}
        with (directory / "ld-diagnostics.json").open("x", encoding="utf-8", newline="\n") as receipt:
            json.dump(record, receipt, indent=2)
            receipt.write("\n")
        return record

    try:
        result = tool("ld", *arguments, cwd=directory, capture_output=True, text=False)
    except CalledProcessError as error:
        preserve(error)
        raise
    return result, preserve(result)


def mapping(elf, section, start):
    return sorted((s.st_value - start, s.name, s.st_size, s.st_info, s.st_other)
                  for s in elf.defined_symbols(".symtab")
                  if s.st_shndx == section.index and s.name.startswith(("$a", "$t", "$d"))
                  and start <= s.st_value < start + SIZE)


def validate_object(elf, record):
    require((elf.e_type, elf.e_machine, elf.e_flags, elf.e_entry) == (ET_REL, EM_ARM, 0x05000000, 0),
            "FileStream original requires ARM EABI5 ET_REL")
    validate_attributes(elf, OBJECT_ATTRIBUTES)
    selected = select(elf, SELECTED, 1, kind="code")
    section = elf.sections[selected.st_shndx]
    require(sym_fields(selected) == (1, SIZE, 0x12, 0)
            and (section.name, section.sh_type, section.sh_flags, section.sh_addr, section.sh_size,
                 section.sh_addralign, section.sh_entsize) == (INPUT, 1, 6, 0, SIZE, 4, 0)
            and [s for s in elf.sections if s.is_alloc and s.sh_size] == [section]
            and mapping(elf, section, 0) == MAPPINGS, "FileStream original section or mapping differs")
    symbols = [s for s in elf.symbols if s.table == ".symtab"]
    require(len(symbols) == len(elf.symbols)
            and [s for s in symbols if s.st_bind and not s.is_undefined] == [selected]
            and [(s.name, s.st_shndx, sym_fields(s)) for s in symbols if s.st_type == 4]
            == [(Path(SOURCE).name, SHN_ABS, (0, 0, 4, 0))]
            and sorted(s.name for s in symbols if s.name and s.is_undefined) == sorted(r[1] for r in ROLES.values()),
            "FileStream original basename or symbol ownership differs")
    rel_name = ".rel" + INPUT
    tables = [s for s in elf.sections if s.sh_type in (4, 9) or s.name.startswith((".rel.", ".rela."))]
    require(len(tables) == 1, "FileStream original REL table inventory differs")
    rel = tables[0]
    require((rel.name, rel.sh_type, rel.sh_flags, rel.sh_addr, rel.sh_size, rel.sh_link,
             rel.sh_info, rel.sh_addralign, rel.sh_entsize)
            == (rel_name, 9, 0, 0, 8 * len(ROLES), elf.section(".symtab").index, section.index, 4, 8),
            "FileStream original REL metadata differs")
    body = symbol_bytes(elf, selected)
    sites = list(relocations(elf))
    require([r.location for r in sites] == list(ROLES), "FileStream original canonical relocation offsets differ")
    for site in sites:
        kind, name, raw = ROLES[site.location]
        target = symbols[site.symbol_index]
        require((site.type_id, site.target_section, site.section, site.symbol_table, site.addend, site.overlap_width)
                == (kind, section.index, rel_name, ".symtab", None, 4)
                and (target.name, target.st_shndx, sym_fields(target)) == (name, 0, (0, 0, 0x10, 0))
                and body[site.location:site.location + 4] == raw, "FileStream original relocation role or addend differs")
    require(digest(body) == record["original_body_sha256"] and _same_typed(identity(elf), record["original_object"]),
            "FileStream complete original compiler object differs")
    return selected


def validate_consumers(elf, body, record):
    loads = {2: 88, 4: 92, 6: 96, 10: 100, 62: 96, 78: 104}
    for site, literal in loads.items():
        instruction, = struct.unpack_from("<H", body, site)
        require(instruction & 0xf800 == 0x4800
                and ((START + site + 4) & ~3) + 4*(instruction & 255) == START + literal,
                "FileStream original PC literal load differs")
    for site, name in CALL_SITES.items():
        entry = record["external_functions"][name]
        mode = "blx" if name == FAILURE else "bl"
        require(retail_branch(body, site, START + site, mode) == int(entry["address"], 16) & ~1,
                f"FileStream direct destination differs: {name}")
        if name == FAILURE:
            validate_plt(elf, name, entry)
    frame, index, guard_pos, got_pc, restore = struct.unpack_from("<iIIII", body, 88)
    got = elf.section(".got")
    require((frame, guard_pos, restore) == (-0x57c, 0x574, 0x57c)
            and START + 20 + got_pc == got.sh_addr == GOT and GOT + index == GUARD_SLOT
            and elf.read_at(GUARD_SLOT, 4) == bytes(4), "FileStream frame or real guard GOT differs")
    guards = [r for r in relocations(elf) if r.type_id and GUARD_SLOT < r.location + r.overlap_width
              and r.location < GUARD_SLOT + 4]
    require(len(guards) == 1, "FileStream guard requires one loader relocation")
    site = guards[0]
    dynamic = [s for s in elf.symbols if s.table == ".dynsym"]
    require((site.location, site.type_id, site.section, site.symbol_table, site.target_section, site.addend,
             site.overlap_width) == (GUARD_SLOT, 21, ".rel.dyn", ".dynsym", None, None, 4)
            and typed(dynamic[site.symbol_index]) == (GUARD, "0x0", 0, 1, 1, 0, True),
            "FileStream guard must remain the real undefined GLOB_DAT import")


def validate_retail(elf, spec, record):
    require(_same_typed(spec, unit_spec(record)) and digest(elf.data) == retail_got.RETAIL_SHA256
            and retail_blob(Path(elf.path)) == elf.data, "FileStream pinned live retail input differs")
    validate_attributes(elf, RETAIL_ATTRIBUTES)
    context = expand(record)
    require(retail_got._inventory_tables(elf) == tuple(context[key] for key in COMMON),
            "FileStream live GOT/PLT inventory differs")
    selected = select(elf, SELECTED, ADDRESS, kind="code")
    section = elf.sections[selected.st_shndx]
    body = symbol_bytes(elf, selected)
    require(sym_fields(selected) == (ADDRESS, SIZE, 0x12, 0) and section.name == ".text"
            and section.sh_flags == 6 and mapping(elf, section, START) == MAPPINGS
            and digest(body) == RETAIL_SHA, "FileStream retail function extent differs")
    exact_file_load(elf, section, 5)
    assert_relocation_free(elf, selected)
    for name, entry in record["external_functions"].items():
        if name == FAILURE:
            continue
        dependency = select(elf, name, int(entry["address"], 16), kind="code")
        require((dependency.st_size, dependency.st_info, dependency.st_other) == (entry["size"], 0x12, 0)
                and elf.sections[dependency.st_shndx].name == ".text"
                and digest(symbol_bytes(elf, dependency)) == entry["sha256"], f"FileStream retail helper differs: {name}")
        assert_relocation_free(elf, dependency)
    validate_consumers(elf, body, record)
    require(retail_blob(Path(elf.path)) == elf.data, "FileStream live input changed during validation")
    return record


def verify_loader(elf, record):
    headers = program_headers(elf)
    require((elf.e_type, elf.e_machine, elf.e_flags, elf.e_entry) == (ET_DYN, EM_ARM, 0x05000002, 0xb094c0),
            "FileStream linked ARM image identity differs")
    validate_attributes(elf, OBJECT_ATTRIBUTES)
    layout = verify_section_layout(elf, headers, record)
    validate_load_fingerprints(elf, record["linked_loader"])
    validate_dynamic(elf)
    expected = {name for names, _ in LOAD_GROUPS for name in names}
    require(Counter(s.name for s in elf.sections if s.is_alloc and s.sh_size) == Counter(expected),
            "FileStream linked allocated payload differs")
    loads = {}
    for index, (names, flags) in enumerate(LOAD_GROUPS):
        _, start, _, _, size, _, _, _ = headers[index]
        cursor = 52 + 7*32 if index == 0 else start
        for section in sorted((elf.section(name) for name in names), key=lambda s: s.sh_offset):
            proof = loads[section.name] = exact_file_load(elf, section, flags)
            require(proof["index"] == index and cursor <= section.sh_offset
                    and elf.data[cursor:section.sh_offset] == bytes(section.sh_offset-cursor),
                    f"FileStream linked LOAD ownership or padding differs: {section.name}")
            cursor = section.sh_offset + section.sh_size
        require(cursor <= start + size and elf.data[cursor:start+size] == bytes(start+size-cursor),
                "FileStream linked LOAD tail differs")
    return loads, layout


def validate_linked(elf, record, context, seeds, map_raw):
    selected = select(elf, SELECTED, ADDRESS, kind="code")
    section = elf.sections[selected.st_shndx]
    body = symbol_bytes(elf, selected)
    public = [s for s in elf.symbols if s.name == SELECTED and s.table == ".dynsym"]
    require((section.name, section.sh_addr, section.sh_size, section.sh_type, section.sh_flags,
             section.sh_addralign, section.sh_entsize) == (OUTPUT, START, SIZE, 1, 6, 4, 0)
            and mapping(elf, section, START) == MAPPINGS and digest(body) == RETAIL_SHA
            and len(public) == 1 and public[0].st_shndx == section.index
            and sym_fields(public[0]) == sym_fields(selected) == (ADDRESS, SIZE, 0x12, 0),
            "FileStream linked selected code, mapping or export differs")
    assert_relocation_free(elf, selected)
    got_context._validate_linked_context(elf, context, [selected], profile=GOT_PROFILE)
    require(elf.needed_libraries() == [r["name"] for r in record["dsos"]]
            and len(list(relocations(elf))) == GOT_PROFILE["relocations"], "FileStream linked imports or relocation scope differs")
    validate_consumers(elf, body, record)
    for name, entry in record["external_functions"].items():
        if name == FAILURE:
            continue
        matches = [s for s in elf.symbols if s.name == name]
        require(len(matches) == 2 and {s.table for s in matches} == {".symtab", ".dynsym"}
                and all(s.st_shndx == SHN_ABS and sym_fields(s) == (int(entry["address"], 16), entry["size"], 0x12, 0)
                        for s in matches), f"FileStream linked helper identity differs: {name}")
    loads, layout = verify_loader(elf, record)
    require(_same_typed(identity(elf), record["linked_elf"]), "FileStream whole canonical ELF differs")
    owned = {"kind": "code", "input": INPUT, "output": OUTPUT, "owner": OBJECT, "address": START,
             "size": SIZE, "display": "FileStream::Exist(char const*)"}
    return {"elf_sha256": digest(elf.data), "selected_sha256": digest(body), "loads": loads,
            "section_file_layout": layout, "map": map_proof(map_raw, [owned], seeds, elf),
            "seeds": verify_linked_seeds(elf, seeds, context), "credit": ZERO}


def render(context):
    sources = retail_got._render_sources(context)
    lines = ["SECTIONS {", " .plt 0x27e3c8 : { *(.plt) }",
             f' {OUTPUT} {START:#x} : {{ "{OBJECT}"({INPUT}) }}',
             " .dynamic 0x673aa0 : { *(.dynamic) }", " .got 0x673b88 : { *(.got.plt) *(.got) }",
             " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }",
             " .hash 0xc00000 : { *(.hash) }", " .dynsym : { *(.dynsym) }", " .dynstr : { *(.dynstr) }",
             " .rel.dyn : { *(.rel.dyn) *(.rel.got) }", " .rel.plt : { *(.rel.plt) }", "}", ""]
    return {**sources, "script": ("context.ld", "\n".join(lines))}


def build_context(obj, output, spec, *, tool, retail=None):
    record = validate_spec(spec)
    obj, output = Path(obj).absolute(), Path(output).absolute()
    require(obj.name == UNIT + ".o" and output.name == UNIT + ".elf" and obj.parent == output.parent
            and obj.resolve() == obj and output.resolve() == output, "FileStream compiler or output path differs")
    original = ElfFile.load(str(obj))
    validate_object(original, record)
    if retail is not None:
        validate_retail(retail, spec, record)
    context = expand(record)
    binaries = {name: _binary(name) for name in ("gcc", "as", "ld")}
    dsos = _dsos(binaries["gcc"])
    require([{"name": p.name, "size": p.stat().st_size, "sha256": digest(p.read_bytes())} for p in dsos] == record["dsos"],
            "FileStream Android-8 DSO pins or ordering differ")
    for path in dsos:
        dso = ElfFile.load(str(path))
        require(dso.soname() == path.name and dso.e_type == ET_DYN and dso.e_machine == EM_ARM
                and dso.e_flags >> 24 in (4, 5), "FileStream DSO SONAME or ABI differs")
    directory = Path(mkdtemp(prefix=UNIT + ".context-", dir=output.parent))
    require(directory.resolve() == directory, "FileStream scratch directory differs")
    inputs = [obj, ROOT / SOURCE, ROOT / CONTEXT, ROOT / BASE, *binaries.values(), *dsos]
    if retail is not None:
        retail_path = Path(retail.path).resolve()
        require(retail_blob(retail_path) == retail.data, "FileStream live retail input changed")
        inputs.append(retail_path)
    require(not output.exists() or all(not output.samefile(path) for path in inputs),
            "FileStream output aliases a pinned input")
    hashes = _hashes(inputs)
    require(hashes[str(obj)] == digest(original.data) and hashes[str((ROOT / SOURCE).resolve())] == SOURCE_SHA
            and hashes[str((ROOT / CONTEXT).resolve())] == CONTEXT_SHA and hashes[str((ROOT / BASE).resolve())] == BASE_SHA,
            "FileStream validated compiler or profile input changed")
    staged = directory / OBJECT
    with staged.open("xb") as handle:
        handle.write(original.data)
    hashes[str(staged)] = digest(original.data)
    sources = {}
    for role, (name, text) in render(context).items():
        raw = text.encode("ascii")
        require(record["artifacts"][role] == {"name": name, "size": len(raw), "sha256": digest(raw)},
                f"FileStream rendered context differs: {role}")
        sources[role] = path = directory / name
        with path.open("xb") as handle:
            handle.write(raw)
    hashes.update(_hashes(sources.values()))
    commands = []
    link_capture = None

    def invoke(name, *args, retain_link_streams=False, **kwargs):
        nonlocal link_capture
        _unchanged(hashes)
        if retain_link_streams:
            require(name == "ld" and args[:1] == ("-shared",) and not kwargs,
                    "FileStream Exist binary capture is only for the final link")
            result, link_capture = capture_link(tool, args, directory)
            hashes.update(_hashes(directory / filename for filename in
                                  ("ld.stdout", "ld.stderr", "ld-diagnostics.json")))
        else:
            result = tool(name, *args, cwd=directory, **kwargs)
        require(result.returncode == 0 and list(map(str, result.args[1:])) == list(map(str, args))
                and Path(shutil.which(result.args[0]) or result.args[0]).resolve() == binaries[name],
                "FileStream effective native command differs")
        commands.append(list(map(str, result.args)))
        _unchanged(hashes)
        return result

    for name in ("as", "ld"):
        version = invoke(name, "--version", capture_output=True, text=True).stdout.splitlines()
        require(version and re.search(r"\b2\.19(?:\D|$)", version[0]), "FileStream requires GNU binutils 2.19")
    seeds = {}
    for role in ("global_source", "import_source"):
        path = sources[role].with_suffix(".o")
        invoke("gcc", *retail_got.HARNESS_FLAGS, "-c", sources[role], "-o", path.name)
        hashes.update(_hashes([path]))
        seeds[path.name] = ElfFile.load(str(path))
    validate_seed_objects(*seeds.values())
    for seed in seeds.values():
        validate_attributes(seed, SEED_ATTRIBUTES)
    require(all(digest(seed.data) == record["seed_objects"][name] for name, seed in seeds.items()),
            "FileStream rebuilt GOT and PLT seed bytes differ")
    names = {row["name"] for row in context["global_references"]}
    for role, late in (("early_metadata", False), ("late_metadata", True)):
        path = sources[role].with_suffix(".o")
        invoke("as", "-march=armv5te", "-meabi=5", "-o", path.name, sources[role].name)
        hashes.update(_hashes([path]))
        _metadata_object(path, [row for row in context["context_symbols"] if (row[0] in names) == late])
        metadata = ElfFile.load(str(path))
        require(not list(relocations(metadata)) and digest(metadata.data) == record["seed_objects"][path.name],
                "FileStream rebuilt typed metadata or relocation inventory differs")
    fresh, map_path = directory / "linked.elf", directory / "context.map"
    link_result = invoke("ld", "-shared", "-Bsymbolic", "-L", dsos[0].parent, "-rpath-link", dsos[0].parent,
                         "-T", sources["script"].name, "-Map", map_path.name, "-o", fresh.name, "early-context.o", *dsos,
                         "global-seed.o", "import-seed.o", OBJECT, "late-context.o", retain_link_streams=True)
    warnings = linker_diagnostics(link_result.stdout, link_result.stderr, binaries["ld"])
    require(all(link_capture["streams"][name]["sha256"] == digest(getattr(link_result, name))
                for name in ("stdout", "stderr")), "FileStream Exist retained linker streams differ")
    linked = ElfFile.load(str(fresh))
    proof = validate_linked(linked, record, context, seeds, map_path.read_bytes())
    _unchanged(hashes)
    require(digest(fresh.read_bytes()) == proof["elf_sha256"] and digest(map_path.read_bytes()) == proof["map"]["sha256"],
            "FileStream linked proof files changed")
    (directory / "provenance.json").write_text(json.dumps({"commands": commands, "proof": proof,
        "link_diagnostics": {**link_capture, "accepted_warnings": warnings},
        "input_sha256": hashes, "retail_mode": "live" if retail is not None else "recorded_replay",
        "credit": ZERO}, indent=2) + "\n", encoding="utf-8")
    os.replace(fresh, output)
    published = ElfFile.load(str(output))
    require(published.data == linked.data, "FileStream published linked bytes differ")
    return published
