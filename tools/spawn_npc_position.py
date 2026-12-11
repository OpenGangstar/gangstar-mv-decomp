"""Closed original-address verification for the Miami positional NPC spawn."""

from dataclasses import asdict
import json
import os
from pathlib import Path
import re
import shutil
import struct
from tempfile import mkdtemp

from . import got_context, retail_got
from .achievement_update_rule import exact_file_load, validate_dynamic
from .character_onspawn_context import validate_seed_objects
from .elf import ElfFile, EM_ARM, ET_DYN, ET_REL, SHN_ABS
from .got_build import _binary, _dsos, _hashes, _metadata_object, _unchanged
from .nobits_globals import _same_typed
from .project import ROOT, assert_relocation_free, digest, relocations, retail_blob, select, symbol_bytes
from .side_mission_next_timer import validate_load_fingerprints
from .statistics_constructor_context import canonical_sha
from .statistics_constructor_link import map_proof, retail_branch
from .statistics_constructor_seeds import verify_linked_seeds
from .thumb_calls import retail_bindings

MODE = "miami_spawn_npc_position_v1"
PROFILE = "miami-spawn-npc-position-v1"
UNIT = "spawn-npc"
SELECTED = "_ZN17GameObjectManager8spawnNPCEiiN6glitch4core8vector3dIfEEtt"
SOURCE = "src/game/world/GameObjectManagerSpawnNPCAtPosition.cpp"
SOURCE_SHA = "ec03470855548182b7ad92defc8f8e74f2f078dfabcbd4e4e15d8d6dc315a1a3"
CONTEXT = "config/android-arm-spawn-npc-position-context.json"
CONTEXT_SHA = "a87cd1f36896646cf921c09d819d89d0a528955a1f90281e5a4297a47aa39923"
ANCHOR = "config/android-arm-character-onspawn-context.json"
ANCHOR_SHA = "31bbf2d8fd2b80534ce918aa5ad2168cfd92510c57e765fc797932d22db59cbe"
BODY_SHA = "a941bdaa61e0bece08f8501986c4baec397ac0213e3a523ead489b5f4c4c949f"
RETAIL_SHA = "1169fc2ba43bfcd5d82610a9bdc1e34cc29fbcb87d4bcedcb27192188f8c6abd"
ADDRESS = 0x29ef9d
START = ADDRESS & ~1
SIZE = 140
INPUT = ".text." + SELECTED
OUTPUT = ".spawn_npc"
OBJECT = UNIT + ".o"
TABLE = "_ZN11LevelObject6s_typeE"
TABLE_ADDRESS, TABLE_SIZE = 0x6772f8, 256
TABLE_FILE_SHA = "bf747ad2897664e3a11507c37a46cc0699c7c20f2e7369659d69234d0322b676"
GOT, SLOT = 0x673b88, 0x67412c
MAPPING = [(0, "$t", 0, 0, 0), (132, "$d", 0, 0, 0)]
CALLS = {
    "_ZN17GameObjectManager8spawnNPCEiii": {
        "address": "0x29ee7d", "size": 286,
        "sha256": "1315a52f7b62faef3276a8bb0662a873203ee7877c17419478d112546941826e"},
    "_ZN16PhysicAttributes4InitEttRKN6glitch4core8vector3dIfEE": {
        "address": "0x2afb25", "size": 532,
        "sha256": "b6e508a37646365664308b3558a2640c89aba144959a6e80a848bfef0d718bf9"},
    "_ZN17GameObjectManager19AddGameObjectOfTypeEi": {
        "address": "0x29d8a9", "size": 20,
        "sha256": "7a12f444a165a28d2240d83662954f7d3e75a97498e3ff1016549a6a6289dd67"},
}
CALL_SITES = {
    38: "_ZN17GameObjectManager8spawnNPCEiii",
    84: "_ZN16PhysicAttributes4InitEttRKN6glitch4core8vector3dIfEE",
    110: "_ZN17GameObjectManager19AddGameObjectOfTypeEi",
}
ROLES = {**{offset: (10, name, bytes.fromhex("fff7feff")) for offset, name in CALL_SITES.items()},
         132: (25, "_GLOBAL_OFFSET_TABLE_", bytes.fromhex("52000000")),
         136: (26, TABLE, bytes(4))}
FLAGS = ("-O2", "-march=armv5te", "-mthumb", "-fPIC", "-ffunction-sections", "-fdata-sections",
         "-fno-exceptions", "-fno-unwind-tables", "-fno-asynchronous-unwind-tables", "-mtune=xscale",
         "-fno-strict-aliasing")
ZERO = {"code_bytes": 0, "data_bytes": 0, "complete_units": 0}
COMMON = ("got", "plt", "global_references", "plt_imports", "imports")
GOT_PROFILE = {**got_context.PROFILE, "name": PROFILE,
               "selected": {SELECTED: {"address": ADDRESS, "size": SIZE, "sha256": RETAIL_SHA}}}
COUNTERPART = ["_ZN9Character7OnSpawnEv", "0x31067d", 152, 1, 2, 0, False]
LOAD_GROUPS = (((".plt",), 5), ((OUTPUT,), 5), ((".dynamic", ".got"), 6), ((".seeds",), 5),
               ((".hash", ".dynsym", ".dynstr", ".rel.dyn", ".rel.plt"), 4))


def check(ok, reason):
    if not ok:
        raise ValueError(reason)


def file_identity(elf):
    return {"size": len(elf.data), "sha256": digest(elf.data)}


def storage_descriptor():
    return {
        "address": hex(TABLE_ADDRESS), "size": TABLE_SIZE, "binding": 1, "type": 1,
        "visibility": 0, "relocations": [], "retail_sha256": retail_got.RETAIL_SHA256,
        "storage": {
            "kind": "initialized_mutable", "runtime_values": "unasserted",
            "section": ".data", "section_index": 15, "section_type": 1, "section_flags": 3,
            "section_address": "0x677238", "section_file_offset": "0x676238",
            "section_size": 40472, "section_alignment": 4, "symbol_offset": "0xc0",
            "initial_file_sha256": TABLE_FILE_SHA,
            "mapping_symbol": {"name": "$d", "st_value": TABLE_ADDRESS, "st_size": 0,
                               "st_info": 0, "st_other": 0, "st_shndx": 15, "table": ".symtab"},
            "load_segment": {
                "index": 2, "type": 1, "offset": "0x63bbdc", "address": "0x63cbdc",
                "physical_address": "0x63cbdc", "file_size": "0x44474", "memory_size": "0x4a5c24",
                "flags": 6, "alignment": "0x1000",
                "header_sha256": "ddb9a2fc4f7bb2883a1c1274b0fa06932add1702b45cf9e206da95697ea60e81",
            },
        },
    }


def unit_spec():
    return {"source": SOURCE, "flags": list(FLAGS), "verification_mode": MODE,
            "symbols": {SELECTED: {"kind": "code", "address": hex(ADDRESS)}},
            "external_functions": {name: dict(entry) for name, entry in CALLS.items()},
            "external_globals": {TABLE: storage_descriptor()},
            "context": CONTEXT, "context_sha256": CONTEXT_SHA}


def validate_spec(spec, root=ROOT):
    raw = (root / CONTEXT).read_bytes()
    check(digest(raw) == CONTEXT_SHA, "SpawnNPC context bytes differ")
    record = json.loads(raw)
    check(_same_typed(spec, unit_spec()) and record["profile"] == PROFILE
          and _same_typed(record["schema_version"], 1) and _same_typed(record["credit"], ZERO)
          and _same_typed(record["external_functions"], CALLS)
          and _same_typed(record["external_globals"], {TABLE: storage_descriptor()}),
          "SpawnNPC closed unit specification differs")
    check(digest((root / SOURCE).read_bytes()) == SOURCE_SHA, "SpawnNPC source bytes differ")
    return record


def check_record(spec, runtime, manifest=None):
    record = validate_spec(spec)
    check(manifest is None or _same_typed(record, manifest), "SpawnNPC manifest differs")
    expected = {"origin": "game", "section": ".text", "size": SIZE, "sha256": RETAIL_SHA,
                "verification": "got_linked_code", "external_functions": CALLS,
                "external_globals": {TABLE: storage_descriptor()},
                "context_profile": PROFILE, "context_sha256": CONTEXT_SHA}
    check(_same_typed(runtime, expected), "SpawnNPC verification record differs")
    return unit_spec()["external_functions"]


def expand(record, root=ROOT):
    raw = (root / ANCHOR).read_bytes()
    check(digest(raw) == ANCHOR_SHA == record["anchor_sha256"], "SpawnNPC context anchor differs")
    anchor = json.loads(raw)
    check(anchor["retail"] == record["retail"] and anchor["dsos"] == record["dsos"]
          and anchor["context_symbol_fields"] == retail_got.SYMBOL_FIELDS, "SpawnNPC anchor identity differs")
    rows = [row for row in anchor["context_symbols"] if row[0] != SELECTED]
    check(len(rows) == len(anchor["context_symbols"]) - 1
          and record["restored_anchor_caller_index"] == 11449
          and record["restored_anchor_caller"] == COUNTERPART
          and not any(row[0] == COUNTERPART[0] for row in rows), "SpawnNPC selected/counterpart declarations differ")
    rows.insert(11449, COUNTERPART)
    check(canonical_sha(rows) == record["declarations_sha256"], "SpawnNPC declaration order differs")
    context = {**{key: anchor[key] for key in COMMON}, "schema_version": 1, "profile": PROFILE,
               "retail": record["retail"], "dsos": record["dsos"], "credit": ZERO,
               "external_globals": {TABLE: storage_descriptor()}, "selected_objects": record["selected_objects"],
               "context_symbols": rows, "context_symbol_fields": retail_got.SYMBOL_FIELDS}
    check(retail_got._onspawn_research_digest(context) == record["semantic_sha256"],
          "SpawnNPC generated context digest differs")
    return context


def symbol_tuple(symbol):
    return symbol.st_value, symbol.st_size, symbol.st_info, symbol.st_other


def mapping(elf, section, start):
    return sorted((s.st_value - start, s.name, s.st_size, s.st_info, s.st_other)
                  for s in elf.defined_symbols(".symtab")
                  if s.st_shndx == section.index and s.name.startswith(("$a", "$d", "$t"))
                  and start <= s.st_value < start + SIZE)


def overlaps(start, size, other, width):
    return start < other + width and other < start + size


def verify_storage(retail):
    """Verify the existing initialized symbol without copying its data."""
    desc = storage_descriptor()["storage"]
    symbols = [s for s in retail.symbols if s.name == TABLE]
    check(len(symbols) == 2 and {s.table for s in symbols} == {".symtab", ".dynsym"}
          and all(s.st_shndx == 15 and symbol_tuple(s) == (TABLE_ADDRESS, TABLE_SIZE, 0x11, 0) for s in symbols),
          "SpawnNPC mutable table symbol identity differs")
    candidates = [s for s in retail.defined_symbols() if s.name and s.name != TABLE
                  and s.st_type in (0, 1, 2, 6)
                  and overlaps(TABLE_ADDRESS, TABLE_SIZE, s.st_value, max(1, s.st_size))]
    check(len(candidates) == 1 and _same_typed(asdict(candidates[0]), desc["mapping_symbol"]),
          "SpawnNPC table mapping symbol or storage alias differs")
    section = retail.section(".data")
    check((section.index, section.sh_type, section.sh_flags, section.sh_addr, section.sh_offset,
           section.sh_size, section.sh_addralign) == (15, 1, 3, 0x677238, 0x676238, 40472, 4),
          "SpawnNPC initialized storage section differs")
    check(not any(other is not section and other.is_alloc and other.sh_size
                  and overlaps(section.sh_addr, section.sh_size, other.sh_addr, other.sh_size)
                  for other in retail.sections), "SpawnNPC initialized storage allocation overlaps")
    raw = retail.data
    phoff, = struct.unpack_from("<I", raw, 28)
    stride, count = struct.unpack_from("<HH", raw, 42)
    check((phoff, stride, count) == (52, 32, 5), "SpawnNPC original loader geometry differs")
    hits = []
    for index in range(count):
        header = raw[phoff + index * stride:phoff + (index + 1) * stride]
        row = struct.unpack("<8I", header)
        if row[0] == 1 and overlaps(TABLE_ADDRESS, TABLE_SIZE, row[2], row[5]):
            hits.append((index, header, row))
    check(len(hits) == 1, "SpawnNPC table requires one stored LOAD owner")
    index, header, row = hits[0]
    check(index == 2 and row == (1, 0x63bbdc, 0x63cbdc, 0x63cbdc, 0x44474, 0x4a5c24, 6, 0x1000)
          and digest(header) == desc["load_segment"]["header_sha256"]
          and row[2] <= TABLE_ADDRESS and TABLE_ADDRESS + TABLE_SIZE <= row[2] + row[4],
          "SpawnNPC original writable file-backed LOAD differs")
    offset = row[1] + TABLE_ADDRESS - row[2]
    check(offset == 0x6762f8 == section.sh_offset + TABLE_ADDRESS - section.sh_addr
          and digest(raw[offset:offset + TABLE_SIZE]) == TABLE_FILE_SHA,
          "SpawnNPC initial stored table differs")
    check(not any(r.type_id and r.overlap_width and
                  overlaps(TABLE_ADDRESS, TABLE_SIZE, r.location, r.overlap_width) for r in relocations(retail)),
          "SpawnNPC effective relocation overlaps the runtime table")


def validate_consumers(elf, body):
    expected = {30: 0x4d19, 46: 0x447d, 48: 0x6c5b, 58: 0x6edb, 62: 0x69a3, 72: 0x6ddb,
                94: 0x6edb, 98: 0x4b09, 102: 0x58ea, 104: 0x2324, 106: 0x5ce3, 108: 0x56d1}
    check(len(body) == SIZE and all(struct.unpack_from("<H", body, offset) == (insn,)
                                  for offset, insn in expected.items()),
          "SpawnNPC virtual slots, signed table consumer or literal operands differ")
    for off, literal in ((30, 132), (98, 136)):
        check(((START + off + 4) & ~3) + 4 * (expected[off] & 255) == START + literal,
              "SpawnNPC literal load destination differs")
    for off, name in CALL_SITES.items():
        check(retail_branch(body, off, START + off, "bl") == (int(CALLS[name]["address"], 16) & ~1),
              "SpawnNPC direct Thumb call destination differs")
    pc_word, index = struct.unpack_from("<II", body, 132)
    got = elf.section(".got")
    check(START + 50 + pc_word == got.sh_addr == GOT and GOT + index == SLOT
          and SLOT + 4 <= got.sh_addr + got.sh_size
          and elf.read_at(SLOT, 4) == struct.pack("<I", TABLE_ADDRESS), "SpawnNPC selected GOT context differs")
    sites = [r for r in relocations(elf) if r.type_id and overlaps(SLOT, 4, r.location, r.overlap_width)]
    check(len(sites) == 1, "SpawnNPC table requires one loader relocation")
    site = sites[0]
    check((site.location, site.type_id, site.section, site.symbol_table, site.symbol_index,
           site.target_section, site.addend, site.overlap_width) == (SLOT, 23, ".rel.dyn", ".dynsym", 0, None, None, 4),
          "SpawnNPC table requires the exact anonymous GOT relocation")


def validate_retail(retail, spec, manifest):
    check(_same_typed(spec, unit_spec()) and digest(retail.data) == retail_got.RETAIL_SHA256
          and retail_blob(Path(retail.path)) == retail.data
          and retail.needed_libraries() == [row["name"] for row in manifest["dsos"]],
          "SpawnNPC retail image, source snapshot or DSO order differs")
    context = expand(manifest)
    check(retail_got._inventory_tables(retail) == tuple(context[key] for key in COMMON),
          "SpawnNPC retail GOT and PLT inventory differs")
    selected = select(retail, SELECTED, ADDRESS, kind="code")
    body = symbol_bytes(retail, selected)
    section = retail.sections[selected.st_shndx]
    check(symbol_tuple(selected) == (ADDRESS, SIZE, 0x12, 0) and section.name == ".text"
          and section.sh_flags == 6 and digest(body) == RETAIL_SHA and mapping(retail, section, START) == MAPPING,
          "SpawnNPC retail selected extent differs")
    exact_file_load(retail, section, 5)
    assert_relocation_free(retail, selected)
    verify_storage(retail)
    check(_same_typed(retail_bindings(retail, spec), CALLS), "SpawnNPC retail Thumb helper identities differ")
    validate_consumers(retail, body)
    check(retail_blob(Path(retail.path)) == retail.data, "SpawnNPC live retail input changed")
    return manifest


def validate_object(elf, record):
    check((elf.e_type, elf.e_machine, elf.e_flags, elf.e_entry) == (ET_REL, EM_ARM, 0x05000000, 0),
          "SpawnNPC original is not ARM EABI5 ET_REL")
    selected = select(elf, SELECTED, 1, kind="code")
    section = elf.sections[selected.st_shndx]
    check(symbol_tuple(selected) == (1, SIZE, 0x12, 0)
          and (section.name, section.sh_type, section.sh_flags, section.sh_addr,
               section.sh_size, section.sh_addralign, section.sh_entsize) == (INPUT, 1, 6, 0, SIZE, 4, 0)
          and [s for s in elf.sections if s.is_alloc and s.sh_size] == [section] and mapping(elf, section, 0) == MAPPING,
          "SpawnNPC original symbol, section or mapping differs")
    symbols = [s for s in elf.symbols if s.table == ".symtab"]
    check(len(symbols) == len(elf.symbols) == 18
          and [s for s in symbols if s.st_bind and not s.is_undefined] == [selected]
          and [(s.name, s.st_info, s.st_other, s.st_shndx, s.st_value, s.st_size)
               for s in symbols if s.st_type == 4] == [(Path(SOURCE).name, 4, 0, SHN_ABS, 0, 0)]
          and sorted(s.name for s in symbols if s.name and s.is_undefined) == sorted(role[1] for role in ROLES.values()),
          "SpawnNPC original source or symbol ownership differs")
    rel_name = ".rel" + INPUT
    candidates = [s for s in elf.sections if s.sh_type in (4, 9) or s.name.startswith((".rel.", ".rela."))]
    check(len(candidates) == 1, "SpawnNPC original relocation-section inventory differs")
    rel = candidates[0]
    check((rel.name, rel.sh_type, rel.sh_flags, rel.sh_addr, rel.sh_size, rel.sh_link,
           rel.sh_info, rel.sh_addralign, rel.sh_entsize) ==
          (rel_name, 9, 0, 0, 40, elf.section(".symtab").index, section.index, 4, 8),
          "SpawnNPC original REL table differs")
    raw = symbol_bytes(elf, selected)
    sites = list(relocations(elf))
    check([s.location for s in sites] == list(ROLES), "SpawnNPC original REL inventory or order differs")
    for site in sites:
        kind, name, word = ROLES[site.location]
        target = symbols[site.symbol_index]
        check((site.type_id, site.target_section, site.symbol_table, site.section, site.addend, site.overlap_width)
              == (kind, section.index, ".symtab", rel_name, None, 4)
              and target.is_undefined and target.name == name and symbol_tuple(target) == (0, 0, 0x10, 0)
              and raw[site.location:site.location + 4] == word, "SpawnNPC original relocation role or addend differs")
    check(digest(raw) == BODY_SHA and file_identity(elf) == record["original_object"],
          "SpawnNPC complete original compiler object differs")
    return selected


def require_binding(elf, name, addr, size, info):
    symbols = [s for s in elf.symbols if s.name == name]
    check(len(symbols) == 2 and {s.table for s in symbols} == {".symtab", ".dynsym"}
          and all(s.st_shndx == SHN_ABS and symbol_tuple(s) == (addr, size, info, 0) for s in symbols),
          f"SpawnNPC typed absolute binding differs: {name}")


def validate_linked(elf, record, context, seeds, map_raw):
    check(elf.needed_libraries() == [row["name"] for row in record["dsos"]], "SpawnNPC linked DSO order differs")
    selected = select(elf, SELECTED, ADDRESS, kind="code")
    got_context._validate_linked_context(elf, context, [selected], profile=GOT_PROFILE)
    check(len(list(relocations(elf))) == GOT_PROFILE["relocations"], "SpawnNPC linked relocation lies outside its GOT")
    headers = validate_load_fingerprints(elf, record["linked_loader"])
    validate_dynamic(elf)
    expected = {name for names, _ in LOAD_GROUPS for name in names}
    allocations = [s for s in elf.sections if s.is_alloc and s.sh_size]
    check(len(allocations) == len(expected) and {s.name for s in allocations} == expected,
          "SpawnNPC linked allocation inventory differs")
    check(not any(row[0] == 1 and overlaps(TABLE_ADDRESS, TABLE_SIZE, row[2], row[5]) for row in headers),
          "SpawnNPC normalized link allocates original runtime storage")
    loads = {name: exact_file_load(elf, elf.section(name), flags) for names, flags in LOAD_GROUPS for name in names}
    section = elf.sections[selected.st_shndx]
    public = [s for s in elf.symbols if s.table == ".dynsym" and s.name == SELECTED]
    body = symbol_bytes(elf, selected)
    check((section.name, section.sh_addr, section.sh_size, section.sh_type, section.sh_flags,
           section.sh_addralign, section.sh_entsize) == (OUTPUT, START, SIZE, 1, 6, 4, 0)
          and mapping(elf, section, START) == MAPPING and digest(body) == RETAIL_SHA
          and len(public) == 1 and public[0].st_shndx == section.index
          and symbol_tuple(public[0]) == symbol_tuple(selected) == (ADDRESS, SIZE, 0x12, 0),
          "SpawnNPC linked extent, mapping or symbol differs")
    assert_relocation_free(elf, selected)
    require_binding(elf, TABLE, TABLE_ADDRESS, TABLE_SIZE, 0x11)
    require_binding(elf, COUNTERPART[0], 0x31067d, 152, 0x12)
    for name, dep in CALLS.items():
        require_binding(elf, name, int(dep["address"], 16), dep["size"], 0x12)
    validate_consumers(elf, body)
    owned = {"kind": "code", "input": INPUT, "output": OUTPUT, "owner": OBJECT, "address": START,
             "size": SIZE, "display": ("GameObjectManager::spawnNPC(int, int, glitch::core::vector3d<float>, "
                                       "unsigned short, unsigned short)")}
    proof = {"elf_sha256": digest(elf.data), "selected_sha256": digest(body), "loads": loads,
             "loader": record["linked_loader"], "map": map_proof(map_raw, [owned], seeds, elf),
             "seeds": verify_linked_seeds(elf, seeds, context), "credit": ZERO}
    check(file_identity(elf) == record["linked_elf"], "SpawnNPC full original-address linked ELF differs")
    return proof


def render(context):
    sources = retail_got._render_sources(context)
    script = ["SECTIONS {", " .plt 0x27e3c8 : { *(.plt) }",
              f' {OUTPUT} {START:#x} : {{ "{OBJECT}"({INPUT}) }}',
              " .dynamic 0x673aa0 : { *(.dynamic) }", " .got 0x673b88 : { *(.got.plt) *(.got) }",
              " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }",
              " .hash 0xc00000 : { *(.hash) }", " .dynsym : { *(.dynsym) }", " .dynstr : { *(.dynstr) }",
              " .rel.dyn : { *(.rel.dyn) }", " .rel.plt : { *(.rel.plt) }", "}", ""]
    return {**sources, "script": ("context.ld", "\n".join(script))}


def build_context(obj, output, placements, spec, *, tool, retail=None):
    record = validate_spec(spec)
    check(placements == {INPUT: START}, "SpawnNPC canonical linker placement differs")
    obj, output = Path(obj).absolute(), Path(output).absolute()
    check(obj.name == OBJECT and output.name == UNIT + ".elf" and obj.parent == output.parent
          and obj.resolve() == obj and output.resolve() == output, "SpawnNPC object or linked output path differs")
    original = ElfFile.load(str(obj))
    validate_object(original, record)
    if retail is not None:
        validate_retail(retail, spec, record)
    context = expand(record)
    binaries = {name: _binary(name) for name in ("gcc", "as", "ld")}
    dsos = _dsos(binaries["gcc"])
    check([{"name": p.name, "sha256": digest(p.read_bytes()), "size": p.stat().st_size} for p in dsos] == record["dsos"],
          "SpawnNPC pinned DSO bytes or order differs")
    for path in dsos:
        dso = ElfFile.load(str(path))
        check(dso.soname() == path.name and dso.e_type == ET_DYN and dso.e_machine == EM_ARM
              and dso.e_flags >> 24 in (4, 5), "SpawnNPC DSO SONAME or ABI differs")
    directory = Path(mkdtemp(prefix=UNIT + ".context-", dir=output.parent))
    check(directory.resolve() == directory, "SpawnNPC scratch directory differs")
    inputs = [obj, ROOT / SOURCE, ROOT / CONTEXT, ROOT / ANCHOR, *binaries.values(), *dsos]
    if retail is not None and Path(retail.path).is_file():
        retail_path = Path(retail.path).resolve()
        check(retail_blob(retail_path) == retail.data, "SpawnNPC live retail input changed")
        inputs.append(retail_path)
    check(not output.exists() or all(not output.samefile(p) for p in inputs), "SpawnNPC linked output aliases a sealed input")
    hashes = _hashes(inputs)
    check(hashes[str(obj)] == digest(original.data)
          and hashes[str((ROOT / SOURCE).resolve())] == SOURCE_SHA
          and hashes[str((ROOT / CONTEXT).resolve())] == CONTEXT_SHA
          and hashes[str((ROOT / ANCHOR).resolve())] == ANCHOR_SHA, "SpawnNPC original or profile input changed")
    owned = directory / OBJECT
    with owned.open("xb") as handle:
        handle.write(original.data)
    hashes[str(owned)] = digest(original.data)
    sources = {}
    for role, (name, text) in render(context).items():
        raw = text.encode("ascii")
        check(record["artifacts"][role] == {"name": name, "size": len(raw), "sha256": digest(raw)},
              "SpawnNPC rendered context input differs")
        sources[role] = path = directory / name
        with path.open("xb") as handle:
            handle.write(raw)
    hashes.update(_hashes(sources.values()))
    commands = []

    def invoke(name, *args, **kwargs):
        _unchanged(hashes)
        result = tool(name, *args, cwd=directory, **kwargs)
        check(result.returncode == 0 and list(map(str, result.args[1:])) == list(map(str, args))
              and Path(shutil.which(result.args[0]) or result.args[0]).resolve() == binaries[name],
              "SpawnNPC effective native command differs")
        commands.append(list(map(str, result.args)))
        _unchanged(hashes)
        return result

    for name in ("as", "ld"):
        version = invoke(name, "--version", capture_output=True, text=True).stdout.splitlines()
        check(version and re.search(r"\b2\.19(?:\D|$)", version[0]), f"SpawnNPC needs GNU binutils 2.19 for {name}")
    seeds = {}
    for role in ("global_source", "import_source"):
        path = sources[role].with_suffix(".o")
        invoke("gcc", *retail_got.HARNESS_FLAGS, "-c", sources[role], "-o", path.name)
        hashes.update(_hashes([path]))
        seeds[path.name] = ElfFile.load(str(path))
    validate_seed_objects(*seeds.values())
    check(all(digest(seed.data) == record["seed_objects"][name] for name, seed in seeds.items()),
          "SpawnNPC rebuilt seed bytes differ")
    got_names = {row["name"] for row in context["global_references"]}
    for role, late in (("early_metadata", False), ("late_metadata", True)):
        path = sources[role].with_suffix(".o")
        invoke("as", "-march=armv5te", "-meabi=5", "-o", path.name, sources[role].name)
        hashes.update(_hashes([path]))
        _metadata_object(path, [row for row in context["context_symbols"] if (row[0] in got_names) == late])
        metadata = ElfFile.load(str(path))
        check(not list(relocations(metadata)) and not any(s.is_alloc and s.sh_size for s in metadata.sections),
              "SpawnNPC context declarations allocate bytes or relocations")
        check(digest(metadata.data) == record["seed_objects"][path.name],
              "SpawnNPC rebuilt metadata bytes differ")
    fresh, link_map = directory / "linked.elf", directory / "context.map"
    invoke("ld", "-shared", "-Bsymbolic", "-L", dsos[0].parent, "-rpath-link", dsos[0].parent,
           "-T", sources["script"], "-Map", link_map.name, "-o", fresh, "early-context.o", *dsos,
           "global-seed.o", "import-seed.o", OBJECT, "late-context.o")
    linked = ElfFile.load(str(fresh))
    proof = validate_linked(linked, record, context, seeds, link_map.read_bytes())
    _unchanged(hashes)
    check(digest(fresh.read_bytes()) == proof["elf_sha256"] and digest(link_map.read_bytes()) == proof["map"]["sha256"],
          "SpawnNPC linked proof files changed")
    (directory / "provenance.json").write_text(json.dumps({"commands": commands, "proof": proof,
        "input_sha256": hashes, "retail_mode": "live" if retail is not None else "recorded_replay",
        "credit": ZERO}, indent=2) + "\n", encoding="utf-8")
    os.replace(fresh, output)
    published = ElfFile.load(str(output))
    check(published.data == linked.data, "SpawnNPC published image differs")
    return published
