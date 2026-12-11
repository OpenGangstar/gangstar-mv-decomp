"""Closed original-address proof for Miami CHudManager::blink and its switch."""
from collections import Counter
import json
import os
from pathlib import Path
import re
import shutil
import struct
from tempfile import mkdtemp

from . import got_context, retail_got
from .achievement_update_rule import exact_file_load, validate_dynamic
from .branch_fingerprint import direct_branch
from .character_onspawn_context import validate_seed_objects
from .elf import ElfFile, EM_ARM, ET_DYN, ET_REL, SHN_ABS, STT_SECTION
from .got_build import _binary, _dsos, _hashes, _metadata_object, _unchanged
from .load_spawn_points import BASE, BASE_SHA, COMMON, ZERO
from .nobits_globals import _same_typed
from .project import ROOT, assert_relocation_free, digest, relocations, retail_blob, select, symbol_bytes
from .side_mission_next_timer import validate_load_fingerprints
from .statistics_constructor_context import canonical_sha
from .statistics_constructor_link import map_proof, typed
from .statistics_constructor_seeds import verify_linked_seeds
from .thumb_calls import retail_bindings

MODE = "miami_hud_blink_v1"
PROFILE = "miami-hud-blink-v1"
UNIT = "hud-manager-blink"
SELECTED = "_ZN11CHudManager5blinkEi"
HELPER = "_ZN10HudElement5blinkEbb"
SOURCE = "src/game/hud/CHudManagerBlink.cpp"
CONTEXT = "config/android-arm-hud-blink-context.json"
SOURCE_SHA = "5880b835ff8fe8ed416ff9600429fa764a09c298fccf18ebc44de5c3b1aeecb9"
CONTEXT_SHA = "5f1861eb6188120c66824ec48b631c240ee962b50e60715040c664a23475e2f4"
START, SIZE, LITERALS = 0x2B5C04, 204, 196
TABLE, TABLE_SIZE, GOT = 0x5B97AC, 40, 0x673B88
HELPER_ADDRESS, HELPER_SIZE = 0x2BA939, 46
INPUT, OUTPUT = ".text." + SELECTED, ".hud_blink"
TABLE_INPUT, TABLE_OUTPUT = ".rodata." + SELECTED, ".hud_blink_table"
OBJECT = "original.o"
FLAGS = ("-O2", "-march=armv5te", "-mthumb", "-fPIC", "-ffunction-sections", "-fdata-sections",
         "-fno-exceptions", "-fno-unwind-tables", "-fno-asynchronous-unwind-tables", "-mtune=xscale",
         "-fno-strict-aliasing")
CODE_MAPPING = [("$t", 0), ("$d", LITERALS)]
TABLE_MAPPING = [("$d", 0)]
LOAD_GROUPS = (((".plt",), 5), ((OUTPUT,), 5), ((TABLE_OUTPUT,), 4), ((".dynamic", ".got"), 6),
               ((".seeds",), 5), ((".hash", ".dynsym", ".dynstr", ".rel.dyn", ".rel.plt"), 4))


def require(ok, message):
    if not ok:
        raise ValueError(message)


def unit_spec(record):
    return {"source": SOURCE, "flags": list(FLAGS), "symbols": {SELECTED: {"kind": "code", "address": hex(START | 1)}},
            "external_functions": record["external_functions"], "external_globals": {}, "verification_mode": MODE,
            "context": CONTEXT, "context_sha256": CONTEXT_SHA}


def validate_spec(spec, root=ROOT):
    raw = (root / CONTEXT).read_bytes()
    require(digest(raw) == CONTEXT_SHA and b"\r" not in raw, "HUD blink context manifest differs")
    record = json.loads(raw)
    require(_same_typed(spec, unit_spec(record)) and _same_typed(record["schema_version"], 1)
            and record["profile"] == PROFILE and set(record["external_functions"]) == {HELPER}
            and _same_typed(record["credit"], ZERO) and record["external_globals"] == {}
            and record["linked"]["data_credit"] == 0, "HUD blink closed verification specification differs")
    require(digest((root / SOURCE).read_bytes()) == SOURCE_SHA, "HUD blink canonical source differs")
    return record


def validate_unit_record(spec, runtime, record):
    expected = {"origin": "game", "section": ".text", "size": SIZE, "sha256": record["selected"]["sha256"],
                "verification": "got_linked_code", "external_functions": record["external_functions"],
                "external_globals": {}, "context_profile": PROFILE, "context_sha256": CONTEXT_SHA}
    require(_same_typed(spec, unit_spec(record)) and _same_typed(runtime, expected), "HUD blink recorded proof differs")
    return record["external_functions"]


def expand(record, root=ROOT):
    raw = (root / BASE).read_bytes()
    require(digest(raw) == BASE_SHA, "HUD blink shared GOT anchor differs")
    base = json.loads(raw)
    require(base["retail"] == record["retail"] and base["dsos"] == record["dsos"]
            and base["context_symbol_fields"] == retail_got.SYMBOL_FIELDS, "HUD blink shared GOT identity differs")
    declarations = [row for row in base["context_symbols"] if row[0] != SELECTED]
    require(len(declarations) + 1 == len(base["context_symbols"]), "HUD blink declaration exclusion differs")
    for index, row in record["counterparts"]:
        declarations.insert(index, row)
    require({"count": len(declarations), "sha256": canonical_sha(declarations)} == record["declarations"],
            "HUD blink context declaration identity or order differs")
    return {**{key: base[key] for key in COMMON}, "context_symbols": declarations, "schema_version": 1,
            "context_symbol_fields": retail_got.SYMBOL_FIELDS, "profile": PROFILE,
            "credit": ZERO, "retail": record["retail"]}


def validate_mapping(elf, section, start, size, expected):
    rows = [s for s in elf.symbols if s.table == ".symtab" and s.name.split(".", 1)[0] in ("$a", "$t", "$d")
            and (s.st_shndx == section.index if elf.e_type == ET_REL
                 else start <= s.st_value < start + size)]
    require([(s.name, s.st_value - start) for s in rows] == expected
            and all((s.st_shndx, s.st_size, s.st_info, s.st_other) == (section.index, 0, 0, 0) for s in rows),
            "HUD blink Thumb/data mapping or ownership differs")


def allocated_shape(section):
    return (section.sh_type, section.sh_flags, section.sh_addr, section.sh_size,
            section.sh_addralign, section.sh_entsize)


def read_table(elf, section):
    start = section.sh_offset
    require(not section.is_nobits and 0 <= start <= start + TABLE_SIZE <= len(elf.data), "HUD blink incomplete table")
    return elf.data[start:start + TABLE_SIZE]


def validate_fixed_text(body, record):
    offsets = (*record["selected"]["call_relocations"], LITERALS, LITERALS + 4)
    relocated = {byte for start in offsets for byte in range(start, start + 4)}
    fixed = bytes(value for offset, value in enumerate(body) if offset not in relocated)
    require(len(fixed) == 136 and digest(fixed) == record["selected"]["fixed_text_sha256"],
            "HUD blink fixed text outside relocation fields differs")


def validate_object(elf, record):
    require((elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000),
            "HUD blink requires an original ARM EABI5 ET_REL object")
    symbol = select(elf, SELECTED, 1, kind="code")
    code = elf.sections[symbol.st_shndx]
    table = elf.section(TABLE_INPUT)
    require((symbol.st_size, symbol.st_info, symbol.st_other) == (SIZE, 18, 0) and code.name == INPUT
            and allocated_shape(code) == (1, 6, 0, SIZE, 4, 0) and table is not None
            and allocated_shape(table) == (1, 2, 0, TABLE_SIZE, 4, 0)
            and (code.sh_link, code.sh_info, table.sh_link, table.sh_info) == (0, 0, 0, 0)
            and [s for s in elf.sections if s.is_alloc and s.sh_size] == [code, table],
            "HUD blink original owned allocation differs")
    validate_mapping(elf, code, 0, SIZE, CODE_MAPPING)
    validate_mapping(elf, table, 0, TABLE_SIZE, TABLE_MAPPING)
    symbols = [s for s in elf.symbols if s.table == ".symtab"]
    imports = [s for s in symbols if s.st_bind and s.is_undefined]
    require([s for s in symbols if s.st_bind and not s.is_undefined] == [symbol]
            and [s.name for s in symbols if s.st_type == 4] == [Path(SOURCE).name]
            and Counter(s.name for s in imports) == {HELPER: 1, "_GLOBAL_OFFSET_TABLE_": 1}
            and all((s.st_info, s.st_other, s.st_value, s.st_size, s.st_shndx) == (16, 0, 0, 0, 0) for s in imports),
            "HUD blink original symbol or import inventory differs")
    symtab = elf.section(".symtab")
    tables = [s for s in elf.sections if s.sh_type in (4, 9)]
    require(len(tables) == 2 and symtab is not None and symtab.sh_type == 2
            and all((section.name, section.sh_type, section.sh_flags, section.sh_addr, section.sh_size,
                     section.sh_link, section.sh_info, section.sh_addralign, section.sh_entsize) ==
                    (".rel" + owner.name, 9, 0, 0, count * 8, symtab.index, owner.index, 4, 8)
                    for section, owner, count in zip(tables, (code, table), (17, 10), strict=True)),
            "HUD blink original REL table metadata differs")
    body, words = symbol_bytes(elf, symbol), read_table(elf, table)
    sites = list(relocations(elf))
    expected_text = [(i, 10, HELPER, "fff7feff") for i in record["selected"]["call_relocations"]]
    expected_text.extend(((196, 25, "_GLOBAL_OFFSET_TABLE_", "ba000000"), (200, 24, ".L13", "00000000")))
    require(len(sites) == 27 and all(0 < r.symbol_index < len(symbols) and
            (r.symbol_table, r.addend, r.overlap_width) == (".symtab", None, 4) for r in sites),
            "HUD blink original REL inventory differs")
    for site, (off, kind, name, word) in zip(sites[:17], expected_text, strict=True):
        target = symbols[site.symbol_index]
        require((site.location, site.type_id, site.target_section, target.name, body[off:off + 4].hex()) ==
                (off, kind, code.index, name, word)
                and (target in imports if kind != 24
                     else (target.st_value, target.st_size, target.st_info, target.st_other, target.st_shndx)
                     == (0, 0, 0, 0, table.index)), "HUD blink original text REL role or local table anchor differs")
    require([w[0] for w in struct.iter_unpack("<I", words)] == record["switch_table"]["rel32_implicit_addends"],
            "HUD blink original REL32 addends differ")
    for index, site in enumerate(sites[17:]):
        target = symbols[site.symbol_index]
        require((site.location, site.type_id, site.target_section, target.name, target.st_value, target.st_size,
                 target.st_info, target.st_other, target.st_shndx) ==
                (index * 4, 3, table.index, "", 0, 0, 3, 0, code.index), "HUD blink original switch REL32 role differs")
    validate_fixed_text(body, record)
    require(digest(body) == record["selected"]["original_body_sha256"]
            and digest(words) == record["switch_table"]["original_object_sha256"]
            and {"size": len(elf.data), "sha256": digest(elf.data)} == record["compiler_original"],
            "HUD blink complete original compiler bytes differ")


def validate_consumers(body, words, record):
    require(len(body) == SIZE and len(words) == TABLE_SIZE, "HUD blink incomplete selected extents")
    validate_fixed_text(body, record)
    for offset in record["selected"]["call_relocations"]:
        require(direct_branch(body, offset, START + offset, "thumb") == (4, 0xf000d000, HELPER_ADDRESS & ~1),
                "HUD blink direct helper branch differs")
    got_delta, table_delta = struct.unpack_from("<II", body, LITERALS)
    require(START + 10 + got_delta == GOT and (GOT + table_delta) & 0xffffffff == TABLE,
            "HUD blink GOTPC/GOTOFF addresses differ")
    targets = [hex(TABLE + value) for (value,) in struct.iter_unpack("<i", words)]
    require(targets == record["switch_table"]["targets"], "HUD blink switch decision targets differ")


def validate_retail(elf, spec, record):
    context = expand(record)
    require(digest(elf.data) == record["retail"]["sha256"]
            and elf.needed_libraries() == [row["name"] for row in record["dsos"]]
            and retail_bindings(elf, spec) == record["external_functions"]
            and retail_got._inventory_tables(elf) == tuple(context[key] for key in COMMON),
            "HUD blink pinned retail and loader context differ")
    symbol = select(elf, SELECTED, START | 1, kind="code")
    code = elf.sections[symbol.st_shndx]
    helper = select(elf, HELPER, HELPER_ADDRESS, kind="code")
    body = symbol_bytes(elf, symbol)
    require((code.name, code.sh_type, code.sh_flags, symbol.st_size, symbol.st_info, symbol.st_other)
            == (".text", 1, 6, SIZE, 18, 0) and digest(body) == record["selected"]["sha256"]
            and (helper.st_size, helper.st_info, helper.st_other) == (HELPER_SIZE, 18, 0),
            "HUD blink retail code or original helper extent differs")
    assert_relocation_free(elf, symbol)
    validate_mapping(elf, code, START, SIZE, CODE_MAPPING)
    table = elf.section_for_address(TABLE)
    require(table is not None and table.contains(TABLE + TABLE_SIZE - 1)
            and (table.name, table.sh_type, table.sh_flags) == (".rodata", 1, 2)
            and not retail_got.normalize_relocations(elf, TABLE, TABLE_SIZE), "HUD blink retail table ownership differs")
    validate_mapping(elf, table, TABLE, TABLE_SIZE, TABLE_MAPPING)
    words = elf.read_at(TABLE, TABLE_SIZE)
    require(digest(words) == record["switch_table"]["sha256"] and
            not any(s.st_shndx == table.index and s.st_type == 1 and s.st_value < TABLE + TABLE_SIZE
                    and TABLE < s.st_value + max(1, s.st_size) for s in elf.symbols),
            "HUD blink retail jump table bytes or named ownership differ")
    exact_file_load(elf, code, 5)
    exact_file_load(elf, table, 5)
    validate_consumers(body, words, record)
    return record


def validate_header(elf, expected):
    raw = elf.data
    require(len(raw) >= 52, "HUD blink incomplete ELF32 file header")
    ident, kind, machine, version, entry, phoff, shoff, flags, ehsize, phsize, phnum, shsize, shnum, shstrndx = (
        struct.unpack_from("<16sHHIIIIIHHHHHH", raw))
    observed = {"ident_hex": ident.hex(), "file_type": kind, "machine": machine, "version": version,
                "entry": entry, "flags": flags, "file_header_size": ehsize, "program_header_offset": phoff,
                "program_header_entry_size": phsize, "program_header_count": phnum, "section_header_offset": shoff,
                "section_header_entry_size": shsize, "section_header_count": shnum, "section_names_index": shstrndx}
    require(_same_typed(observed, expected), "HUD blink complete canonical ELF header differs")


def validate_linked(elf, record, context, seeds, map_raw, *, retail=None):
    linked = record["linked"]
    validate_header(elf, linked["elf_header"])
    headers = validate_load_fingerprints(elf, linked)
    symbol = select(elf, SELECTED, START | 1, kind="code")
    profile = {**got_context.PROFILE, "name": PROFILE,
               "selected": {SELECTED: {"address": START | 1, "size": SIZE, "sha256": record["selected"]["sha256"]}}}
    got_context._validate_linked_context(elf, context, [symbol], profile=profile)
    require(elf.e_type == ET_DYN and elf.needed_libraries() == [row["name"] for row in record["dsos"]],
            "HUD blink linked ABI or DSO order differs")
    validate_dynamic(elf)
    sites = list(relocations(elf))
    tables = [s for s in elf.sections if s.sh_type in (4, 9)]
    require(Counter(s.name for s in tables) == {".rel.dyn": 1, ".rel.plt": 1}
            and all(s.sh_type == 9 and s.is_alloc for s in tables)
            and Counter(r.section for r in sites) == {".rel.dyn": 3194, ".rel.plt": 303}
            and all(GOT <= r.location < GOT + 14000 for r in sites), "HUD blink linked relocation scope differs")
    allocated = [s for s in elf.sections if s.is_alloc and s.sh_size]
    expected_sections = {name for names, _ in LOAD_GROUPS for name in names}
    require(Counter(s.name for s in allocated) == Counter({n: 1 for n in expected_sections}),
            "HUD blink linked allocated section inventory differs")
    by_name = {s.name: s for s in allocated}
    proof_loads = {name: exact_file_load(elf, by_name[name], flags) for names, flags in LOAD_GROUPS for name in names}
    require(all(proof_loads[name]["index"] == index for index, (names, _) in enumerate(LOAD_GROUPS) for name in names),
            "HUD blink linked section LOAD assignment differs")
    code, table = by_name[OUTPUT], by_name[TABLE_OUTPUT]
    require(symbol.st_shndx == code.index and allocated_shape(code) == (1, 6, START, SIZE, 4, 0)
            and allocated_shape(table) == (1, 2, TABLE, TABLE_SIZE, 4, 0),
            "HUD blink linked code or table allocation differs")
    validate_mapping(elf, code, START, SIZE, CODE_MAPPING)
    validate_mapping(elf, table, TABLE, TABLE_SIZE, TABLE_MAPPING)
    assert_relocation_free(elf, symbol)
    require(not any(s.st_shndx == table.index and s.st_type == 1 and s.st_size for s in elf.symbols),
            "HUD blink table gained a separately owned data object")
    helper = [s for s in elf.symbols if s.name == HELPER]
    require(len(helper) == 2 and {s.table for s in helper} == {".symtab", ".dynsym"}
            and all((s.st_shndx, s.st_value, s.st_size, s.st_info, s.st_other) ==
                    (SHN_ABS, HELPER_ADDRESS, HELPER_SIZE, 18, 0) for s in helper),
            "HUD blink original typed Thumb helper binding differs")
    exports = [s for s in elf.symbols if s.table == ".dynsym" and s.name == SELECTED]
    require(len(exports) == 1 and exports[0].st_shndx == code.index and typed(exports[0]) == typed(symbol),
            "HUD blink linked selected export differs")
    expected = Counter(tuple(row) for row in context["context_symbols"])
    expected.update((typed(symbol), typed(select(elf, "seed_globals", kind="code")),
                     typed(select(elf, "seed_imports", kind="code"))))
    require(Counter(typed(s) for s in elf.symbols if s.table == ".dynsym" and s.name) == expected,
            "HUD blink linked named dynamic declarations differ")
    anonymous = [s for s in elf.symbols if s.table == ".dynsym" and not s.name]
    require([(s.st_shndx, s.st_value, s.st_info, s.st_size, s.st_other) for s in anonymous]
            == [(0, 0, 0, 0, 0), (code.index, START, STT_SECTION, 0, 0)],
            "HUD blink anonymous dynamic declarations differ")
    body, words = symbol_bytes(elf, symbol), elf.read_at(TABLE, TABLE_SIZE)
    require(digest(body) == record["selected"]["sha256"] and digest(words) == record["switch_table"]["sha256"],
            "HUD blink linked selected code or complete table bytes differ")
    validate_consumers(body, words, record)
    if retail is not None:
        require(body == retail.read_at(START, SIZE) and words == retail.read_at(TABLE, TABLE_SIZE)
                and all(elf.read_at(by_name[n].sh_addr, by_name[n].sh_size) ==
                        retail.read_at(by_name[n].sh_addr, by_name[n].sh_size) for n in (".got", ".plt")),
                "HUD blink live selected text, table, GOT or PLT bytes differ")
    placements = [
        {"output": OUTPUT, "input": INPUT, "owner": OBJECT, "address": START, "size": SIZE,
         "display": "CHudManager::blink(int)", "kind": "code"},
        {"output": TABLE_OUTPUT, "input": TABLE_INPUT, "owner": OBJECT, "address": TABLE, "size": TABLE_SIZE,
         "display": None, "kind": "data"},
    ]
    require(len(elf.data) == linked["size"] and digest(elf.data) == linked["sha256"],
            "HUD blink complete canonical linked ELF differs")
    return {"elf_sha256": linked["sha256"], "program_headers": [list(row) for row in headers],
            "loads": proof_loads, "full_load_sha256": linked["load_file_sha256"],
            "seed_proof": verify_linked_seeds(elf, seeds, context),
            "map": map_proof(map_raw, placements, seeds, elf), "credit": ZERO}


def render(context):
    sources = retail_got._render_sources(context)
    lines = ["SECTIONS {", " .plt 0x27e3c8 : { *(.plt) }",
             f' {OUTPUT} {START:#x} : {{ "{OBJECT}"({INPUT}) }}',
             f' {TABLE_OUTPUT} {TABLE:#x} : {{ "{OBJECT}"({TABLE_INPUT}) }}',
             " .dynamic 0x673aa0 : { *(.dynamic) }", " .got 0x673b88 : { *(.got.plt) *(.got) }",
             " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }",
             " .hash 0xc00000 : { *(.hash) }", " .dynsym : { *(.dynsym) }", " .dynstr : { *(.dynstr) }",
             " .rel.dyn : { *(.rel.dyn) *(.rel.got) }", " .rel.plt : { *(.rel.plt) }", "}", ""]
    return {**sources, "script": ("context.ld", "\n".join(lines))}


def build_context(obj, output, spec, *, tool, retail=None):
    record = validate_spec(spec)
    obj, output = Path(obj).absolute(), Path(output).absolute()
    require(obj.name == UNIT + ".o" and output.name == UNIT + ".elf" and obj.parent == output.parent
            and obj.resolve() == obj and output.resolve() == output, "HUD blink compiler/linker path differs")
    original = ElfFile.load(str(obj))
    validate_object(original, record)
    if retail is not None:
        validate_retail(retail, spec, record)
    context = expand(record)
    binaries = {name: _binary(name) for name in ("gcc", "as", "ld")}
    dsos = _dsos(binaries["gcc"])
    require([{"name": path.name, "size": path.stat().st_size, "sha256": digest(path.read_bytes())} for path in dsos]
            == record["dsos"], "HUD blink pinned DSO bytes or order differs")
    for path in dsos:
        dso = ElfFile.load(str(path))
        require(dso.soname() == path.name and dso.e_type == ET_DYN and dso.e_machine == EM_ARM
                and dso.e_flags >> 24 in (4, 5), "HUD blink DSO SONAME or ABI differs")
    directory = Path(mkdtemp(prefix=UNIT + ".context-", dir=output.parent))
    require(directory.resolve() == directory, "HUD blink scratch directory is not canonical")
    inputs = [obj, ROOT / SOURCE, ROOT / CONTEXT, ROOT / BASE, *binaries.values(), *dsos]
    if retail is not None and Path(retail.path).is_file():
        retail_path = Path(retail.path).resolve()
        require(retail_blob(retail_path) == retail.data, "HUD blink live retail input changed")
        inputs.append(retail_path)
    require(not output.exists() or all(not output.samefile(path) for path in inputs),
            "HUD blink output aliases an input")
    hashes = _hashes(inputs)
    require(hashes[str(obj)] == digest(original.data) and hashes[str((ROOT / SOURCE).resolve())] == SOURCE_SHA
            and hashes[str((ROOT / CONTEXT).resolve())] == CONTEXT_SHA and hashes[str((ROOT / BASE).resolve())] == BASE_SHA,
            "HUD blink validated inputs changed")
    staged = directory / OBJECT
    with staged.open("xb") as handle:
        handle.write(original.data)
    hashes[str(staged)] = digest(original.data)
    sources = {}
    for role, (name, text) in render(context).items():
        raw = text.encode("ascii")
        require(record["artifacts"][role] == {"name": name, "size": len(raw), "sha256": digest(raw)},
                "HUD blink regenerated context artifact differs")
        sources[role] = path = directory / name
        with path.open("xb") as handle:
            handle.write(raw)
    hashes.update(_hashes(sources.values()))
    commands = []

    def invoke(name, *args, **kwargs):
        _unchanged(hashes)
        result = tool(name, *args, cwd=directory, **kwargs)
        require(result.returncode == 0 and list(map(str, result.args[1:])) == list(map(str, args))
                and Path(shutil.which(result.args[0]) or result.args[0]).resolve() == binaries[name],
                "HUD blink effective tool command differs")
        commands.append(list(map(str, result.args)))
        _unchanged(hashes)
        return result

    for name in ("as", "ld"):
        version = invoke(name, "--version", capture_output=True, text=True).stdout.splitlines()
        require(version and re.search(r"\b2\.19(?:\D|$)", version[0]), "HUD blink requires GNU binutils 2.19")
    seeds = {}
    for role in ("global_source", "import_source"):
        path = sources[role].with_suffix(".o")
        invoke("gcc", *retail_got.HARNESS_FLAGS, "-c", sources[role], "-o", path.name)
        hashes.update(_hashes([path]))
        seeds[path.name] = ElfFile.load(str(path))
    validate_seed_objects(*seeds.values())
    require(all({"name": name, "size": len(elf.data), "sha256": digest(elf.data)} == record["context_elf_objects"][name]
                for name, elf in seeds.items()), "HUD blink rebuilt seed objects differ")
    got_names = {row["name"] for row in context["global_references"]}
    for role, late in (("early_metadata", False), ("late_metadata", True)):
        path = sources[role].with_suffix(".o")
        invoke("as", "-march=armv5te", "-meabi=5", "-o", path.name, sources[role].name)
        hashes.update(_hashes([path]))
        _metadata_object(path, [row for row in context["context_symbols"] if (row[0] in got_names) == late])
        metadata = ElfFile.load(str(path))
        require(not list(relocations(metadata)), "HUD blink context metadata must remain relocation-free")
        require({"name": path.name, "size": len(metadata.data), "sha256": digest(metadata.data)} ==
                record["context_elf_objects"][path.name], "HUD blink rebuilt metadata object bytes differ")
    fresh, map_path = directory / "linked.elf", directory / "context.map"
    invoke("ld", "-shared", "-Bsymbolic", "-L", dsos[0].parent, "-rpath-link", dsos[0].parent,
           "-T", sources["script"].name, "-Map", map_path.name, "-o", fresh.name, "early-context.o", *dsos,
           "global-seed.o", "import-seed.o", OBJECT, "late-context.o")
    linked = ElfFile.load(str(fresh))
    proof = validate_linked(linked, record, context, seeds, map_path.read_bytes(), retail=retail)
    _unchanged(hashes)
    require(digest(fresh.read_bytes()) == proof["elf_sha256"] and digest(map_path.read_bytes()) == proof["map"]["sha256"],
            "HUD blink normal link evidence changed")
    (directory / "provenance.json").write_text(json.dumps({"commands": commands, "proof": proof, "input_sha256": hashes,
        "retail_mode": "live" if retail is not None else "recorded_replay", "credit": ZERO}, indent=2) + "\n", encoding="utf-8")
    os.replace(fresh, output)
    published = ElfFile.load(str(output))
    require(published.data == linked.data, "HUD blink published link differs")
    return published
