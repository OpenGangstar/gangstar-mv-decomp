"""Closed original-address verification for Miami's CarSounds unregister method."""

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
from .branch_fingerprint import direct_branch
from .elf import ElfFile, EM_ARM, ET_DYN, ET_REL, SHN_ABS
from .got_build import _binary, _dsos, _hashes, _metadata_object, _unchanged
from .nobits_globals import _same_typed
from .project import ROOT, assert_relocation_free, digest, relocations, retail_blob, select, symbol_bytes
from .race_reset_context import validate_seed_objects
from .statistics_constructor_context import canonical_sha
from .statistics_constructor_link import map_proof
from .statistics_constructor_seeds import verify_linked_seeds
from .thumb_calls import retail_bindings

MODE = "miami_car_sounds_unregister_v1"
PROFILE = "miami-car-sounds-unregister-v1"
UNIT = "car-sounds-unregister"
SOURCE = "src/game/audio/CarSoundsUnregisterCallbacks.cpp"
HEADER = "src/game/audio/CarSoundCallbacks.h"
CONTEXT = "config/android-arm-car-sounds-unregister-context.json"
CONTEXT_SHA = "304957a098875acd2f7b5f9305dcdc916660576d9a1616d2a7607ae3fb8b2b70"
BASE = "config/android-arm-got-context.json"
BASE_SHA = "baab7b462d46aa05c8fc2a81a9ea1c1a290045db199c8d177d6d806ac5672a80"
SELECTED = "_ZN9CarSounds19UnregisterCallbacksEv"
INPUT_SECTION = ".text." + SELECTED
OUTPUT_SECTION = ".car_sounds_unregister"
OBJECT = UNIT + ".o"
START = 0x36A3DC
SIZE = 44
CALLBACKS = "_ZN9CarSounds16s_SoundCallbacksE"
STORAGE = 0xAA9454
STORAGE_SIZE = 20
SLOT = 0x6769F0
GOT = 0x673B88
ZERO = {"code_bytes": 0, "data_bytes": 0, "complete_units": 0}
COMMON = ("got", "plt", "global_references", "plt_imports", "imports")


def require(condition, message):
    if not condition:
        raise ValueError(message)


def read_manifest(spec, root=ROOT):
    raw = (root / CONTEXT).read_bytes()
    require(digest(raw) == CONTEXT_SHA and b"\r" not in raw, "CarSounds versioned context differs")
    record = json.loads(raw)
    require(_same_typed(record["schema_version"], 1) and record["profile"] == PROFILE
            and _same_typed(record["credit"], ZERO) and record["anchor"] == {"path": BASE, "sha256": BASE_SHA}
            and record["source"]["path"] == SOURCE and record["source"]["header"]["path"] == HEADER
            and record["selected"]["symbol"] == SELECTED and set(record["external_globals"]) == {CALLBACKS},
            "CarSounds closed context identity differs")
    expected = {
        "source": SOURCE, "flags": record["source"]["flags"],
        "symbols": {SELECTED: {"kind": "code", "address": hex(START | 1)}},
        "external_functions": record["external_functions"], "external_globals": record["external_globals"],
        "verification_mode": MODE, "context": CONTEXT, "context_sha256": CONTEXT_SHA,
    }
    require(_same_typed(spec, expected), "CarSounds closed unit specification differs")
    require(digest((root / SOURCE).read_bytes()) == record["source"]["sha256"]
            and digest((root / HEADER).read_bytes()) == record["source"]["header"]["sha256"],
            "CarSounds canonical source or shared declaration differs")
    return record


def check_record(spec, runtime, record):
    expected = {"origin": "game", "section": ".text", "size": SIZE, "verification": "got_linked_code",
                "external_globals": record["external_globals"], "external_functions": record["external_functions"],
                "context_sha256": spec["context_sha256"], "context_profile": PROFILE,
                "sha256": record["selected"]["retail_sha256"]}
    require(_same_typed(runtime, expected), "CarSounds verification record differs")
    return record["external_functions"]


def expand(record, root=ROOT):
    raw = (root / BASE).read_bytes()
    require(digest(raw) == BASE_SHA, "CarSounds shared GOT anchor differs")
    base = json.loads(raw)
    require(base["retail"] == record["retail"] and base["dsos"] == record["dsos"]
            and base["context_symbol_fields"] == retail_got.SYMBOL_FIELDS, "CarSounds shared context identity differs")
    slot = record["external_got_slot"]
    require([row for row in base["global_references"] if row["slot"] == hex(SLOT)] == [slot],
            "CarSounds callback GOT anchor differs")
    declarations = record["declarations"]
    rows = [row for row in base["context_symbols"] if row[0] != SELECTED]
    require(len(rows) == len(base["context_symbols"]) - 1, "CarSounds declaration exclusion differs")
    for index, row in declarations["insert_rows_at_final_indexes"]:
        rows.insert(index, row)
    require(canonical_sha(rows) == declarations["declarations_sha256"], "CarSounds absolute declaration order differs")
    return {**{key: base[key] for key in COMMON}, "schema_version": 1, "profile": PROFILE, "credit": ZERO,
            "retail": record["retail"], "context_symbols": rows, "context_symbol_fields": retail_got.SYMBOL_FIELDS}


def placement():
    return {"symbol": SELECTED, "input": INPUT_SECTION, "output": OUTPUT_SECTION, "owner": OBJECT,
            "address": START, "size": SIZE, "kind": "code", "display": "CarSounds::UnregisterCallbacks()"}


def validate_mapping(elf, section, start):
    actual = [(s.st_value - start, s.name, s.st_size, s.st_info, s.st_other)
              for s in elf.defined_symbols(".symtab") if s.st_shndx == section.index
              and s.name.startswith(("$a", "$d", "$t")) and start <= s.st_value < start + SIZE]
    require(actual == [(0, "$t", 0, 0, 0), (36, "$d", 0, 0, 0)], "CarSounds Thumb/data mapping differs")


def validate_object(elf, record):
    require((elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000),
            "CarSounds compiler object requires ARM EABI5 ET_REL")
    original = record["original_object"]
    roles = {int(offset): tuple(role) for offset, role in original["relocations"].items()}
    symbols = [s for s in elf.symbols if s.table == ".symtab"]
    defined = [s for s in symbols if s.st_bind and not s.is_undefined]
    imports = [s for s in symbols if s.st_bind and s.is_undefined]
    require([s.name for s in defined] == [SELECTED]
            and Counter(s.name for s in imports) == Counter(role[1] for role in roles.values())
            and all((s.st_value, s.st_size, s.st_info, s.st_other, s.st_shndx) == (0, 0, 0x10, 0, 0) for s in imports)
            and [s.name for s in symbols if s.st_type == 4] == [Path(SOURCE).name],
            "CarSounds compiler symbol ownership differs")
    symbol = select(elf, SELECTED, 1, kind="code")
    section = elf.sections[symbol.st_shndx]
    require((symbol.st_size, symbol.st_info, symbol.st_other) == (SIZE, 18, 0)
            and (section.name, section.sh_type, section.sh_flags, section.sh_addr, section.sh_size,
                 section.sh_addralign, section.sh_entsize) == (INPUT_SECTION, 1, 6, 0, SIZE, 4, 0)
            and [s.index for s in elf.sections if s.is_alloc and s.sh_size] == [section.index],
            "CarSounds original section or selected extent differs")
    validate_mapping(elf, section, 0)
    rel_name = ".rel" + INPUT_SECTION
    rel_sections = [s for s in elf.sections if s.sh_type == 9 and s.sh_info == section.index]
    sites = list(relocations(elf))
    require(len(rel_sections) == 1
            and (rel_sections[0].name, rel_sections[0].sh_size, rel_sections[0].sh_entsize) == (rel_name, 40, 8)
            and Counter(r.location for r in sites) == Counter(roles.keys())
            and all(0 < site.symbol_index < len(symbols) for site in sites), "CarSounds original REL sites differ")
    body = symbol_bytes(elf, symbol)
    for site in sites:
        target = symbols[site.symbol_index]
        word = body[site.location:site.location + 4].hex()
        require((site.type_id, target.name, word) == roles[site.location] and target in imports
                and (site.target_section, site.section, site.symbol_table, site.addend, site.overlap_width)
                == (section.index, rel_name, ".symtab", None, 4), "CarSounds canonical original REL role differs")
    require(digest(body) == original["selected_sha256"], "CarSounds complete original compiler body differs")
    require(len(elf.data) == original["size"] and digest(elf.data) == original["sha256"],
            "CarSounds original compiler ELF differs")


def symbol_identity(symbol):
    return symbol.st_value, symbol.st_size, symbol.st_info, symbol.st_other


def named_pair(elf, name, section_index, metadata):
    matches = [s for s in elf.symbols if s.name == name]
    require(len(matches) == 2 and {s.table for s in matches} == {".symtab", ".dynsym"}
            and all(s.st_shndx == section_index and symbol_identity(s) == metadata for s in matches),
            f"CarSounds symbol identity differs for {name}")


def overlaps_storage(start, size):
    return size > 0 and start < STORAGE + STORAGE_SIZE and STORAGE < start + size


def validate_storage(elf, descriptor):
    owner = select(elf, CALLBACKS, STORAGE, kind="data")
    section = elf.sections[owner.st_shndx]
    section_descriptor = {
        "kind": "elf_nobits", "section": section.name, "section_index": section.index,
        "section_type": section.sh_type, "section_flags": section.sh_flags, "section_address": hex(section.sh_addr),
        "section_size": section.sh_size, "section_alignment": section.sh_addralign, "symbol_alignment": 4,
        "symbol_offset": hex(STORAGE - section.sh_addr),
    }
    storage = descriptor["storage"]
    require(section.name == ".bss" and section.sh_type == 8 and section.sh_flags == 3
            and STORAGE % 4 == 0 and section.sh_addr <= STORAGE
            and STORAGE + STORAGE_SIZE <= section.sh_addr + section.sh_size,
            "CarSounds callback object is outside writable NOBITS")
    named_pair(elf, CALLBACKS, section.index, (STORAGE, STORAGE_SIZE, 17, 0))
    require(not any(s.name and s.name != CALLBACKS and not s.is_undefined and s.st_type in (0, 1, 2, 6)
                    and overlaps_storage(s.st_value, max(1, s.st_size)) for s in elf.symbols)
            and not any(s.index != section.index and s.is_alloc and overlaps_storage(s.sh_addr, s.sh_size)
                        for s in elf.sections), "CarSounds callback NOBITS has another owner")
    assert_relocation_free(elf, owner)
    loads = [(i, p) for i, p in enumerate(program_headers(elf)) if p[0] == 1 and overlaps_storage(p[2], p[5])]
    require(len(loads) == 1, "CarSounds callback storage needs exactly one LOAD")
    index, header = loads[0]
    _, file_offset, start, _, file_size, memory_size, flags, _ = header
    require(flags == 6 and file_size <= memory_size and file_offset + file_size <= len(elf.data)
            and start + file_size <= STORAGE and STORAGE + STORAGE_SIZE <= start + memory_size,
            "CarSounds LOAD lacks writable zero-fill coverage")
    expected = {"address": hex(STORAGE), "size": STORAGE_SIZE, "binding": 1, "type": 1,
                "visibility": 0, "relocations": [],
                "storage": {**section_descriptor, "program_header_index": index, "program_header_words": list(header),
                            "program_header_sha256": digest(struct.pack("<8I", *header))}}
    require(_same_typed(descriptor, expected), "CarSounds 20-byte NOBITS descriptor differs")


def validate_consumers(elf, body, record):
    helpers = record["external_functions"]
    for offset, (kind, target, _) in record["original_object"]["relocations"].items():
        if kind == 10:
            pc_offset = int(offset)
            destination = int(helpers[target]["address"], 16) & ~1
            require(direct_branch(body, pc_offset, START + pc_offset, "thumb") == (4, 0xF000D000, destination),
                    "CarSounds direct Thumb helper destination differs")
    for offset, literal, register in ((8, 36, 4), (14, 40, 3)):
        ldr, = struct.unpack_from("<H", body, offset)
        require(ldr & 0xFF00 == 0x4800 | register << 8
                and ((START + offset + 4) & ~3) + (ldr & 255) * 4 == START + literal,
                "CarSounds literal LDR differs")
    delta, index = struct.unpack_from("<II", body, 36)
    require(body[16:18] == b"\x7c\x44" and body[20:22] == b"\xe0\x58"
            and START + 20 + delta == GOT and GOT + index == SLOT
            and elf.read_at(SLOT, 4) == struct.pack("<I", STORAGE), "CarSounds resolved GOT consumer differs")
    sites = [r for r in relocations(elf) if r.location == SLOT]
    require(len(sites) == 1 and (sites[0].type_id, sites[0].symbol_index, sites[0].section, sites[0].addend)
            == (23, 0, ".rel.dyn", None), "CarSounds callback slot relocation differs")


def validate_retail(elf, spec, record, root=ROOT):
    require(digest(elf.data) == record["retail"]["sha256"]
            and (elf.e_type, elf.e_machine, elf.e_flags) == (ET_DYN, EM_ARM, 0x05000002)
            and elf.needed_libraries() == [row["name"] for row in record["dsos"]]
            and retail_bindings(elf, spec) == record["external_functions"],
            "CarSounds live retail image, dependency order or native Thumb identity differs")
    context = expand(record, root)
    require(retail_got._inventory_tables(elf) == tuple(context[key] for key in COMMON),
            "CarSounds live GOT/PLT inventory differs")
    validate_storage(elf, record["external_globals"][CALLBACKS])
    for name, entry in record["external_functions"].items():
        helper = select(elf, name, int(entry["address"], 16), kind="code")
        require(symbol_identity(helper) == (int(entry["address"], 16), entry["size"], 18, 0),
                "CarSounds live canonical helper metadata differs")
    symbol = select(elf, SELECTED, START | 1, kind="code")
    section = elf.sections[symbol.st_shndx]
    body = symbol_bytes(elf, symbol)
    require(section.name == ".text" and section.sh_flags == 6 and symbol_identity(symbol) == (START | 1, SIZE, 18, 0)
            and digest(body) == record["selected"]["retail_sha256"], "CarSounds live selected body differs")
    assert_relocation_free(elf, symbol)
    validate_mapping(elf, section, START)
    exact_file_load(elf, section, 5)
    validate_consumers(elf, body, record)
    return record


def validate_loader(elf, expected):
    rows = program_headers(elf)
    require(_same_typed([list(row) for row in rows], expected["program_headers"]),
            "CarSounds linked program headers differ")
    file_spans = []
    memory_spans = []
    load_hashes = []
    for kind, offset, address, physical, file_size, memory_size, flags, align in rows:
        if kind != 1:
            continue
        require(0 < file_size == memory_size and offset + file_size <= len(elf.data)
                and address == physical and address + memory_size <= 0x100000000
                and flags in (4, 5, 6) and align > 0 and align & (align - 1) == 0
                and offset % align == address % align, "CarSounds invalid linked LOAD extent or permissions")
        file_spans.append((offset, offset + file_size))
        memory_spans.append((address, address + memory_size))
        load_hashes.append(digest(elf.data[offset:offset + file_size]))
    for spans in (sorted(file_spans), sorted(memory_spans)):
        require(all(left[1] <= right[0] for left, right in zip(spans, spans[1:])),
                "CarSounds linked LOAD spans overlap")
    require(_same_typed(load_hashes, expected["load_file_sha256"]), "CarSounds complete linked LOAD bytes differ")
    return rows


def validate_linked(elf, record, context, seeds, map_raw):
    symbol = select(elf, SELECTED, START | 1, kind="code")
    entry = {"address": START | 1, "size": SIZE, "sha256": record["selected"]["retail_sha256"]}
    profile = {**got_context.PROFILE, "name": PROFILE, "selected": {SELECTED: entry}}
    require(elf.needed_libraries() == [item["name"] for item in record["dsos"]], "CarSounds linked DSO order differs")
    got_context._validate_linked_context(elf, context, [symbol], profile=profile)
    require(len(list(relocations(elf))) == profile["relocations"], "CarSounds relocation lies outside the proven GOT")
    headers = validate_loader(elf, record["linked_loader"])
    validate_dynamic(elf)
    allocated = [s for s in elf.sections if s.is_alloc and s.sh_size]
    allocations = record["observed_normal_allocations"]
    require(Counter(s.name for s in allocated) == Counter(allocations.keys()), "CarSounds linked allocation inventory differs")
    for key in ("sh_addr", "sh_offset"):
        spans = sorted((getattr(s, key), getattr(s, key) + s.sh_size) for s in allocated)
        require(all(left[1] <= right[0] for left, right in zip(spans, spans[1:])), "CarSounds linked allocations overlap")
    loads = {}
    for section in allocated:
        row = {"address": hex(section.sh_addr), "size": section.sh_size, "type": section.sh_type,
               "flags": section.sh_flags, "alignment": section.sh_addralign, "entsize": section.sh_entsize,
               "sha256": digest(elf.read_at(section.sh_addr, section.sh_size))}
        require(_same_typed(row, allocations[section.name]), f"CarSounds linked allocation differs for {section.name}")
        loads[section.name] = exact_file_load(elf, section, 5 if section.is_exec else 6 if section.sh_flags & 1 else 4)
    named_pair(elf, CALLBACKS, SHN_ABS, (STORAGE, STORAGE_SIZE, 17, 0))
    require(not any(row[0] == 1 and overlaps_storage(row[2], row[5]) for row in headers),
            "CarSounds link allocated replacement callback storage")
    for name, row in record["external_functions"].items():
        named_pair(elf, name, SHN_ABS, (int(row["address"], 16), row["size"], 18, 0))
    section = elf.sections[symbol.st_shndx]
    require(section.name == OUTPUT_SECTION and section.sh_addr == START, "CarSounds selected section differs")
    named_pair(elf, SELECTED, section.index, (START | 1, SIZE, 18, 0))
    assert_relocation_free(elf, symbol)
    validate_mapping(elf, section, START)
    validate_consumers(elf, symbol_bytes(elf, symbol), record)
    return {"elf_sha256": digest(elf.data), "loads": loads, "loader": record["linked_loader"],
            "seed_proof": verify_linked_seeds(elf, seeds, context),
            "map": map_proof(map_raw, [placement()], seeds, elf), "credit": ZERO}


def render(context):
    sources = retail_got._render_sources(context)
    lines = [
        "SECTIONS {", " .plt 0x27e3c8 : { *(.plt) }",
        f' {OUTPUT_SECTION} {START:#x} : {{ "{OBJECT}"({INPUT_SECTION}) }}',
        " .dynamic 0x673aa0 : { *(.dynamic) }", " .got 0x673b88 : { *(.got.plt) *(.got) }",
        " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }",
        " .hash 0xc00000 : { *(.hash) }", " .dynsym : { *(.dynsym) }", " .dynstr : { *(.dynstr) }",
        " .rel.dyn : { *(.rel.dyn) *(.rel.got) }", " .rel.plt : { *(.rel.plt) }", "}", "",
    ]
    return {**sources, "script": ("context.ld", "\n".join(lines))}


def build_context(obj, output, addresses, spec, *, tool, retail=None):
    record = read_manifest(spec)
    require(addresses == {INPUT_SECTION: START},
            "CarSounds canonical linker placements differ")
    obj, output = Path(obj).absolute(), Path(output).absolute()
    require(obj.name == UNIT + ".o" and output.name == UNIT + ".elf" and obj.parent == output.parent
            and not obj.is_symlink() and not output.is_symlink(), "CarSounds object/link paths differ")
    original = ElfFile.load(str(obj))
    validate_object(original, record)
    if retail is not None:
        validate_retail(retail, spec, record)
    context = expand(record)
    binaries = {name: _binary(name) for name in ("gcc", "as", "ld")}
    dsos = _dsos(binaries["gcc"])
    require([{"name": p.name, "sha256": digest(p.read_bytes()), "size": p.stat().st_size} for p in dsos] == record["dsos"],
            "CarSounds DSO bytes or order differ")
    for path in dsos:
        dso = ElfFile.load(str(path))
        require(dso.soname() == path.name and dso.e_machine == EM_ARM and dso.e_type == ET_DYN
                and dso.e_flags >> 24 in (4, 5), "CarSounds DSO headers or SONAME differ")
    directory = Path(mkdtemp(prefix=UNIT + ".context-", dir=output.parent))
    require(directory.resolve() == directory, "CarSounds scratch is not canonical")
    inputs = [obj, ROOT / SOURCE, ROOT / HEADER, ROOT / CONTEXT, ROOT / BASE, *binaries.values(), *dsos]
    retail_path = Path(retail.path).resolve() if retail is not None else None
    if retail_path is not None and retail_path.is_file():
        require(retail_blob(retail_path) == retail.data, "CarSounds live retail input changed")
        inputs.append(retail_path)
    require(not output.exists() or all(not output.samefile(p) for p in inputs), "CarSounds output aliases an input")
    hashes = _hashes(inputs)
    require(hashes[str(obj)] == digest(original.data) and hashes[str((ROOT / SOURCE).resolve())] == record["source"]["sha256"]
            and hashes[str((ROOT / HEADER).resolve())] == record["source"]["header"]["sha256"]
            and hashes[str((ROOT / CONTEXT).resolve())] == CONTEXT_SHA
            and hashes[str((ROOT / BASE).resolve())] == BASE_SHA, "CarSounds link input changed")
    staged = directory / OBJECT
    with staged.open("xb") as handle:
        handle.write(original.data)
    hashes[str(staged)] = digest(original.data)
    sources = {}
    for role, (name, text) in render(context).items():
        raw = text.encode("ascii")
        require(record["artifacts"][role] == {"name": name, "size": len(raw), "sha256": digest(raw)},
                "CarSounds generated link input differs")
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
                "CarSounds native tool or effective command differs")
        commands.append(list(map(str, result.args)))
        _unchanged(hashes)
        return result

    for name in ("as", "ld"):
        version = invoke(name, "--version", capture_output=True, text=True).stdout.splitlines()
        require(version and re.search(r"\b2\.19(?:\D|$)", version[0]), f"CarSounds needs GNU binutils 2.19 for {name}")
    seeds = {}
    for role in ("global_source", "import_source"):
        path = sources[role].with_suffix(".o")
        invoke("gcc", *retail_got.HARNESS_FLAGS, "-c", sources[role], "-o", path.name)
        hashes.update(_hashes([path]))
        seeds[path.name] = ElfFile.load(str(path))
    validate_seed_objects(*seeds.values())
    got_names = {row["name"] for row in context["global_references"]}
    for role, late in (("early_metadata", False), ("late_metadata", True)):
        path = sources[role].with_suffix(".o")
        invoke("as", "-march=armv5te", "-meabi=5", "-o", path.name, sources[role])
        hashes.update(_hashes([path]))
        _metadata_object(path, [row for row in context["context_symbols"] if (row[0] in got_names) == late])
        require(not list(relocations(ElfFile.load(str(path)))), "CarSounds metadata unexpectedly allocates relocations")
    linked_path, link_map = directory / "linked.elf", directory / "context.map"
    invoke("ld", "-shared", "-Bsymbolic", "-L", dsos[0].parent, "-rpath-link", dsos[0].parent,
           "-T", sources["script"], "-Map", link_map.name, "-o", linked_path, "early-context.o", *dsos,
           *seeds.keys(), OBJECT, "late-context.o")
    linked = ElfFile.load(str(linked_path))
    proof = validate_linked(linked, record, context, seeds, link_map.read_bytes())
    _unchanged(hashes)
    require(digest(linked_path.read_bytes()) == proof["elf_sha256"]
            and digest(link_map.read_bytes()) == proof["map"]["sha256"], "CarSounds link proof inputs changed")
    (directory / "provenance.json").write_text(json.dumps({"commands": commands, "proof": proof,
        "input_sha256": hashes, "retail_mode": "live" if retail is not None else "recorded_replay",
        "credit": ZERO}, indent=2) + "\n", encoding="utf-8")
    os.replace(linked_path, output)
    published = ElfFile.load(str(output))
    require(published.data == linked.data, "CarSounds published ELF differs")
    return published
