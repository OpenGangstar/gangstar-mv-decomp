"""Closed original-address verification for Miami FileStream::Load."""

from collections import Counter
import json
import os
from pathlib import Path
import re
import shutil
import struct
from tempfile import mkdtemp

from . import got_context, retail_got
from .achievement_update_rule import exact_file_load, program_headers, validate_dynamic
from .character_onspawn_context import validate_seed_objects
from .elf import ElfFile, EM_ARM, ET_DYN, ET_REL, SHN_ABS
from .got_build import _binary, _dsos, _hashes, _metadata_object, _unchanged
from .nobits_globals import _same_typed
from .project import ROOT, assert_relocation_free, digest, relocations, retail_blob, select, symbol_bytes
from .side_mission_next_timer import validate_load_fingerprints
from .statistics_constructor_context import canonical_sha
from .statistics_constructor_link import map_proof, retail_branch, typed
from .statistics_constructor_seeds import verify_linked_seeds
from .thumb_calls import validate_plt

MODE = "miami_file_stream_load_v1"
PROFILE = "miami-file-stream-load-v1"
UNIT = "file-stream-load"
SELECTED = "_ZN10FileStream4LoadEPKcPi"
SOURCE = "src/game/persistence/FileStreamLoad.cpp"
SOURCE_SHA = "09111e94599ff96ed644a594dd563e404ebbf8c45954dd2a40e58680f52da71d"
CONTEXT = "config/android-arm-file-stream-load-context.json"
CONTEXT_SHA = "5a223fca423247822b3ec9e85191bf946064061ee4d8ca6a943d7693e3f98291"
BASE = "config/android-arm-got-context.json"
BASE_SHA = "baab7b462d46aa05c8fc2a81a9ea1c1a290045db199c8d177d6d806ac5672a80"
RETAIL_SHA = "3d12b09a8ce1557ba4885b0d36e90635abda10bb8d57803092df2de4b4bb75ec"
ADDRESS, SIZE = 0x369cd1, 148
START = ADDRESS & ~1
INPUT = ".text." + SELECTED
OUTPUT = ".file_stream_load"
OBJECT = "original.o"
FAILURE, GUARD = "__stack_chk_fail", "__stack_chk_guard"
GOT, GUARD_SLOT = 0x673b88, 0x676a50
MAPPINGS = [(0, "$t", 0, 0, 0), (128, "$d", 0, 0, 0)]
CALL_SITES = {
    40: "_ZN10FileStreamC1EPKci", 46: "_ZN10FileStream4SizeEv", 58: "_Z11CustomAllocjPKcii",
    70: "_ZN10FileStream4ReadEPvi", 78: "_ZN10FileStream5CloseEv", 90: "_ZN10FileStreamD1Ev",
    124: FAILURE,
}
ROLES = {**{off: (10, name, bytes.fromhex("fff7feff")) for off, name in CALL_SITES.items()},
         132: (26, GUARD, bytes(4)), 136: (25, "_GLOBAL_OFFSET_TABLE_", bytes.fromhex("6e000000"))}
FLAGS = ("-O2", "-march=armv5te", "-mthumb", "-fpic", "-ffunction-sections", "-fdata-sections",
         "-fno-rtti", "-fno-exceptions", "-fno-unwind-tables", "-fno-asynchronous-unwind-tables",
         "-mtune=xscale", "-fno-strict-aliasing", "-fstack-protector", "-x", "c++")
ZERO = {"code_bytes": 0, "data_bytes": 0, "complete_units": 0}
COMMON = ("got", "plt", "global_references", "plt_imports", "imports")
GOT_PROFILE = {**got_context.PROFILE, "name": PROFILE,
               "selected": {SELECTED: {"address": ADDRESS, "size": SIZE, "sha256": RETAIL_SHA}}}
LOAD_GROUPS = (((".plt",), 5), ((OUTPUT,), 5), ((".dynamic", ".got"), 6), ((".seeds",), 5),
               ((".hash", ".dynsym", ".dynstr", ".rel.dyn", ".rel.plt"), 4))


def require(ok, message):
    if not ok:
        raise ValueError(message)


def identity(elf):
    return {"size": len(elf.data), "sha256": digest(elf.data)}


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


def sym_fields(symbol):
    return symbol.st_value, symbol.st_size, symbol.st_info, symbol.st_other


def mapping(elf, section, start):
    return sorted((s.st_value - start, s.name, s.st_size, s.st_info, s.st_other)
                  for s in elf.defined_symbols(".symtab")
                  if s.st_shndx == section.index and s.name.startswith(("$a", "$t", "$d"))
                  and start <= s.st_value < start + SIZE)


def validate_object(elf, record):
    require((elf.e_type, elf.e_machine, elf.e_flags, elf.e_entry) == (ET_REL, EM_ARM, 0x05000000, 0),
            "FileStream original requires ARM EABI5 ET_REL")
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
            == (rel_name, 9, 0, 0, 72, elf.section(".symtab").index, section.index, 4, 8),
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
    loads = {8: 128, 12: 132, 16: 136, 18: 140, 98: 140, 112: 144}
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
    frame, index, got_pc, guard_pos, restore = struct.unpack_from("<iIIII", body, 128)
    got = elf.section(".got")
    require((frame, guard_pos, restore) == (-0x57c, 0x574, 0x57c)
            and START + 26 + got_pc == got.sh_addr == GOT and GOT + index == GUARD_SLOT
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


def verify_section_layout(elf, headers, record):
    data = elf.data
    phoff, shoff = struct.unpack_from("<II", data, 28)
    ehsize, phsize, phnum, shsize, shnum, shstrndx = struct.unpack_from("<6H", data, 40)
    phend, shend = phoff + phnum * phsize, shoff + shnum * shsize
    require((ehsize, phoff, phsize, phnum, shsize) == (52, 52, 32, len(headers), 40)
            and len(elf.sections) == shnum and 0 < shstrndx < shnum
            and phend <= shoff < shend <= len(data) and shoff % 4 == 0
            and data[shoff:shoff + 40] == bytes(40), "FileStream ELF32 section/program table geometry differs")
    names = elf.sections[shstrndx]
    symtab, strtab = elf.section(".symtab"), elf.section(".strtab")
    require(names.name == ".shstrtab" and names.sh_type == 3 and not names.is_alloc
            and symtab is not None and strtab is not None and not symtab.is_alloc and not strtab.is_alloc
            and (symtab.sh_type, symtab.sh_link, symtab.sh_entsize, strtab.sh_type) == (2, strtab.index, 16, 3),
            "FileStream GNU symbol and section string tables differ")
    names_end = names.sh_offset + names.sh_size
    require(names.sh_size > 0 and shoff == (names_end + 3) & ~3
            and data[names_end:shoff] == bytes(shoff - names_end)
            and symtab.sh_offset == shend and symtab.sh_size > 0 and symtab.sh_size % 16 == 0
            and strtab.sh_offset == symtab.sh_offset + symtab.sh_size
            and strtab.sh_size > 0 and strtab.sh_offset + strtab.sh_size == len(data),
            "FileStream section table or symbol tables violate the GNU EOF layout")
    load_ranges = [(ph[1], ph[1] + ph[4]) for ph in headers if ph[0] == 1 and ph[4]]
    require(all(0 <= low < high <= len(data) and not (low < shend and shoff < high)
                for low, high in load_ranges), "FileStream section table overlaps a file-backed LOAD")
    ranges = [(0, phend, "ELF/program headers"), (shoff, shend, "section headers")]
    for index, section in enumerate(elf.sections):
        name_offset, = struct.unpack_from("<I", data, shoff + index * shsize)
        name_start = names.sh_offset + name_offset
        require(name_start < names_end and data.find(b"\0", name_start, names_end) != -1,
                f"FileStream section name extends past its string table: {section.name}")
        if not index or section.is_nobits or not section.sh_size:
            continue
        start, end = section.sh_offset, section.sh_offset + section.sh_size
        require(phend <= start < end <= len(data)
                and (section.sh_addralign <= 1 or start % section.sh_addralign == 0),
                f"FileStream section extent is out of bounds or misaligned: {section.name}")
        if not section.is_alloc:
            require(all(not (low < end and start < high) for low, high in load_ranges),
                    f"FileStream nonallocated section aliases a LOAD: {section.name}")
        ranges.append((start, end, section.name))
    ranges.sort()
    require(all(a[1] <= b[0] for a,b in zip(ranges, ranges[1:])), "FileStream overlapping section file extents")
    proof = {"section_table_offset": shoff, "section_table_end": shend, "section_count": shnum,
             "file_end": len(data), "file_backed_ranges_checked": len(ranges)}
    require(_same_typed(proof, record["section_file_layout"]), "FileStream canonical section file layout differs")
    return proof


def verify_loader(elf, record):
    headers = program_headers(elf)
    require((elf.e_type, elf.e_machine, elf.e_flags, elf.e_entry) == (ET_DYN, EM_ARM, 0x05000002, 0xb094c0),
            "FileStream linked ARM image identity differs")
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
             "size": SIZE, "display": "FileStream::Load(char const*, int*)"}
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

    def invoke(name, *args, **kwargs):
        _unchanged(hashes)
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
    invoke("ld", "-shared", "-Bsymbolic", "-L", dsos[0].parent, "-rpath-link", dsos[0].parent,
           "-T", sources["script"].name, "-Map", map_path.name, "-o", fresh.name, "early-context.o", *dsos,
           "global-seed.o", "import-seed.o", OBJECT, "late-context.o")
    linked = ElfFile.load(str(fresh))
    proof = validate_linked(linked, record, context, seeds, map_path.read_bytes())
    _unchanged(hashes)
    require(digest(fresh.read_bytes()) == proof["elf_sha256"] and digest(map_path.read_bytes()) == proof["map"]["sha256"],
            "FileStream linked proof files changed")
    (directory / "provenance.json").write_text(json.dumps({"commands": commands, "proof": proof,
        "input_sha256": hashes, "retail_mode": "live" if retail is not None else "recorded_replay",
        "credit": ZERO}, indent=2) + "\n", encoding="utf-8")
    os.replace(fresh, output)
    published = ElfFile.load(str(output))
    require(published.data == linked.data, "FileStream published linked bytes differ")
    return published
