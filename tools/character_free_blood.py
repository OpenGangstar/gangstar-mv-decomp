"""Closed original-address verifier for Character::freeBloodObjects."""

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
from .character_onspawn_context import validate_seed_objects
from .elf import ElfFile, EM_ARM, ET_DYN, ET_REL, SHN_ABS
from .got_build import _binary, _dsos, _hashes, _metadata_object, _unchanged
from .nobits_globals import _same_typed
from .project import ROOT, assert_relocation_free, digest, relocations, retail_blob, select, symbol_bytes
from .statistics_constructor_context import canonical_sha
from .statistics_constructor_link import map_proof, typed
from .statistics_constructor_seeds import verify_linked_seeds
from .thumb_calls import retail_bindings

MODE = "miami_character_free_blood_v1"
PROFILE = "miami-character-free-blood-v1"
SELECTED = "_ZN9Character16freeBloodObjectsEv"
UNIT = "character-free-blood-objects"
SOURCE = "src/game/characters/CharacterFreeBloodObjects.cpp"
SOURCE_SHA = "a94b75aa0c2351fbb0a051385b8803e162cc5179ab0dce011894348ba8a8ae7c"
CONTEXT = "config/android-arm-character-free-blood-context.json"
CONTEXT_SHA = "8be6cfbf13d11a1a88d762adfd71bac0b37a66c08b7e3c64ed30c03511260b26"
BASE = "config/android-arm-got-context.json"
BASE_SHA = "baab7b462d46aa05c8fc2a81a9ea1c1a290045db199c8d177d6d806ac5672a80"
ADDRESS = 0x310055
SIZE = 88
START = ADDRESS & ~1
INPUT = ".text." + SELECTED
OUTPUT = ".character_free_blood"
OBJECT = f"../{UNIT}.o"
GOT = 0x673B88
ZERO = {"code_bytes": 0, "data_bytes": 0, "complete_units": 0}
COMMON = ("got", "plt", "global_references", "plt_imports", "imports")
FLAGS = ("-O2", "-march=armv5te", "-mthumb", "-fPIC", "-ffunction-sections", "-fdata-sections",
         "-fno-exceptions", "-fno-unwind-tables", "-fno-asynchronous-unwind-tables", "-mtune=xscale",
         "-fno-strict-aliasing")
INSTANCE = "_ZN16SceneNodeManager11getInstanceEv"
DROP = "_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE"
BLOOD_FLAG = "_ZN9Character11b_isBloodOnE"
PUDDLE_POOL = "_ZN9Character13s_bloodpuddleE"
SPLASH_POOL = "_ZN9Character13s_bloodsplashE"
SPLASH_NODE = "_ZN9Character13m_bloodSplashE"
CALLS = {16: INSTANCE, 28: DROP, 32: INSTANCE, 48: DROP}
GLOBALS = {72: BLOOD_FLAG, 76: PUDDLE_POOL, 80: SPLASH_POOL, 84: SPLASH_NODE}
ROLES = {**{off: (10, name, "fff7feff") for off, name in CALLS.items()},
         68: (25, "_GLOBAL_OFFSET_TABLE_", "3a000000"),
         **{off: (26, name, "00000000") for off, name in GLOBALS.items()}}
RESTORED_ANIMOBJECT = (
    (12197, ["_ZN10AnimObjectC2Ev", "0x36306d", 44, 1, 2, 0, False]),
    (17046, ["_ZN10AnimObjectC1Ev", "0x363041", 44, 1, 2, 0, False]),
)


def require(condition, message):
    if not condition:
        raise ValueError(message)


def validate_spec(spec, root=ROOT):
    raw = (root / CONTEXT).read_bytes()
    require(digest(raw) == CONTEXT_SHA and b"\r" not in raw, "Character cleanup versioned context differs")
    record = json.loads(raw)
    expected = {"source": SOURCE, "flags": list(FLAGS), "symbols": {SELECTED: {"kind": "code", "address": hex(ADDRESS)}},
                "external_functions": record["external_functions"], "external_globals": record["external_globals"],
                "verification_mode": MODE, "context": CONTEXT, "context_sha256": CONTEXT_SHA}
    require(_same_typed(spec, expected) and _same_typed(record["schema_version"], 1) and record["profile"] == PROFILE
            and record["anchor_sha256"] == BASE_SHA and _same_typed(record["credit"], ZERO)
            and set(record["external_functions"]) == set(CALLS.values())
            and set(record["external_globals"]) == set(GLOBALS.values()), "Character cleanup closed unit specification differs")
    require(digest((root / SOURCE).read_bytes()) == SOURCE_SHA, "Character cleanup canonical source differs")
    return record


def check_record(spec, runtime, record):
    expected = {"origin": "game", "section": ".text", "size": SIZE, "verification": "got_linked_code",
                "external_globals": record["external_globals"], "external_functions": record["external_functions"],
                "context_sha256": spec["context_sha256"], "context_profile": PROFILE,
                "sha256": record["selected"]["retail_sha256"]}
    require(_same_typed(runtime, expected), "Character cleanup verification record differs")
    return record["external_functions"]


def expand(record, root=ROOT):
    raw = (root / BASE).read_bytes()
    require(digest(raw) == BASE_SHA, "Character cleanup shared GOT anchor differs")
    base = json.loads(raw)
    require(base["retail"] == record["retail"] and base["dsos"] == record["dsos"]
            and base["context_symbol_fields"] == retail_got.SYMBOL_FIELDS, "Character cleanup shared context differs")
    rows = [row for row in base["context_symbols"] if row[0] != SELECTED]
    require(len(rows) == len(base["context_symbols"]) - 1, "Character cleanup declaration exclusion differs")
    for index, row in RESTORED_ANIMOBJECT:
        rows.insert(index, row)
    require(canonical_sha(rows) == record["declarations_sha256"], "Character cleanup absolute declaration order differs")
    return {**{key: base[key] for key in COMMON}, "schema_version": 1, "profile": PROFILE, "credit": ZERO,
            "retail": record["retail"], "context_symbols": rows, "context_symbol_fields": retail_got.SYMBOL_FIELDS}


def validate_mapping(elf, section, start):
    markers = [(s.st_value - start, s.name, s.st_size, s.st_info, s.st_other)
               for s in elf.defined_symbols(".symtab") if s.st_shndx == section.index
               and s.name.startswith(("$a", "$t", "$d")) and start <= s.st_value < start + SIZE]
    require(markers == [(0, "$t", 0, 0, 0), (68, "$d", 0, 0, 0)], "Character cleanup Thumb/data mapping differs")


def validate_object(elf, record):
    require((elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000),
            "Character cleanup original object requires ARM EABI5 ET_REL")
    symbol = select(elf, SELECTED, 1, kind="code")
    section = elf.sections[symbol.st_shndx]
    require((symbol.st_size, symbol.st_info, symbol.st_other) == (SIZE, 0x12, 0)
            and (section.name, section.sh_type, section.sh_flags, section.sh_addr, section.sh_size,
                 section.sh_addralign) == (INPUT, 1, 6, 0, SIZE, 4)
            and [s for s in elf.sections if s.is_alloc and s.sh_size] == [section],
            "Character cleanup original object introduces an extra allocation or wrong selected extent")
    validate_mapping(elf, section, 0)
    symbols = [s for s in elf.symbols if s.table == ".symtab"]
    imports = [s for s in symbols if s.st_bind and s.is_undefined]
    require([s for s in symbols if s.st_bind and not s.is_undefined] == [symbol]
            and sorted(s.name for s in imports) == sorted({row[1] for row in ROLES.values()})
            and all((s.st_value, s.st_size, s.st_info, s.st_other, s.st_shndx) == (0, 0, 0x10, 0, 0) for s in imports)
            and [s.name for s in symbols if s.st_type == 4] == [Path(SOURCE).name],
            "Character cleanup original object symbol ownership differs")
    sites = list(relocations(elf))
    body = symbol_bytes(elf, symbol)
    require(sorted(site.location for site in sites) == sorted(ROLES), "Character cleanup original REL sites differ")
    for site in sites:
        at = site.location
        target = symbols[site.symbol_index]
        require((site.type_id, target.name, body[at:at + 4].hex()) == ROLES[at]
                and target in imports and (site.target_section, site.section, site.symbol_table,
                                            site.addend, site.overlap_width)
                == (section.index, ".rel" + INPUT, ".symtab", None, 4), "Character cleanup original REL role differs")
    require(digest(body) == record["selected"]["object_body_sha256"]
            and digest(elf.data) == record["selected"]["object_sha256"],
            "Character cleanup original object differs from the private compiler output")


def extent_has_no_linked_storage(loads, start, size):
    return not any(row[0] == 1 and row[2] < start + size and start < row[2] + row[5] for row in loads)


def validate_retail_storage(elf, name, entry):
    address, size = int(entry["address"], 16), entry["size"]
    descriptor = entry["storage"]
    object_symbol = select(elf, name, address, kind="data")
    section = elf.sections[object_symbol.st_shndx]
    aliases = [s for s in elf.symbols if s.name == name]
    require(len(aliases) == 2 and {s.table for s in aliases} == {".symtab", ".dynsym"}
            and all((s.st_value, s.st_size, s.st_info, s.st_other, s.st_shndx) ==
                    (address, size, 0x11, 0, section.index) for s in aliases),
            f"{name}: original Character storage symbol differs")
    require((section.name, section.index, section.sh_type, section.sh_flags, hex(section.sh_addr), section.sh_size,
             section.sh_addralign, hex(address - section.sh_addr))
            == tuple(descriptor[k] for k in ("section", "section_index", "section_type", "section_flags",
                                              "section_address", "section_size", "section_alignment", "symbol_offset"))
            and section.sh_addr <= address < address + size <= section.sh_addr + section.sh_size
            and _same_typed(retail_got.normalize_relocations(elf, address, size), entry["relocations"]),
            f"{name}: original Character section or storage relocations differ")
    load = descriptor["load_segment"]
    owner, = [(i, row) for i, row in enumerate(program_headers(elf))
              if row[0] == 1 and row[2] < address + size and address < row[2] + row[5]]
    index, row = owner
    require(index == load["index"] and list(row) == load["program_header"]
            and digest(struct.pack("<8I", *row)) == load["sha256"]
            and row[2] <= address < address + size <= row[2] + row[5] and row[6] == 6,
            f"{name}: original writable PT_LOAD differs")
    if section.is_nobits:
        require(name == SPLASH_NODE and descriptor["kind"] == "elf_nobits"
                and descriptor["section_file_offset"] is None and descriptor["initial_file_sha256"] is None
                and row[2] + row[4] <= address, f"{name}: NOBITS storage has an unexpected file payload")
    else:
        file_offset = section.sh_offset + address - section.sh_addr
        require(name != SPLASH_NODE and descriptor["kind"] == "initialized_mutable"
                and descriptor["section_file_offset"] == hex(section.sh_offset)
                and file_offset == row[1] + address - row[2] and address + size <= row[2] + row[4]
                and digest(elf.data[file_offset:file_offset + size]) == descriptor["initial_file_sha256"],
                f"{name}: initialized storage or file congruence differs")
    validate_storage_slot(elf, name, entry)


def validate_storage_slot(elf, name, entry):
    slot = int(entry["got_slot"], 16)
    address = int(entry["address"], 16)
    rows = retail_got.normalize_relocations(elf, slot, 4)
    require(len(rows) == 1 and (rows[0]["section"], rows[0]["type"], rows[0]["width"], rows[0]["addend"],
                                rows[0]["symbol"], rows[0]["raw_value"])
            == (".rel.dyn", 23, 4, None, "", hex(address))
            and elf.read_at(slot, 4) == struct.pack("<I", address), f"{name}: original R_ARM_RELATIVE GOT slot differs")


def validate_retail(elf, spec, record, root=ROOT):
    require(digest(elf.data) == record["retail"]["sha256"]
            and elf.needed_libraries() == [row["name"] for row in record["dsos"]]
            and retail_bindings(elf, spec) == record["external_functions"],
            "Character cleanup live retail or direct Thumb dependencies differ")
    context = expand(record, root)
    require(retail_got._inventory_tables(elf) == tuple(context[key] for key in COMMON),
            "Character cleanup full retail GOT/PLT differs")
    for name, entry in record["external_globals"].items():
        validate_retail_storage(elf, name, entry)
    selected = select(elf, SELECTED, ADDRESS, kind="code")
    section = elf.sections[selected.st_shndx]
    require(section.name == ".text" and selected.st_size == SIZE
            and digest(symbol_bytes(elf, selected)) == record["selected"]["retail_sha256"],
            "Character cleanup selected retail bytes differ")
    assert_relocation_free(elf, selected)
    validate_mapping(elf, section, START)
    exact_file_load(elf, section, 5)
    return record


def validate_consumers(body, record):
    for offset, name in CALLS.items():
        target = int(record["external_functions"][name]["address"], 16) & ~1
        require(direct_branch(body, offset, START + offset, "thumb") == (4, 0xf000d000, target),
                "Character cleanup linked direct Thumb call uses an unexpected helper or veneer")
    for op, literal, register in ((2, 68, 4), (4, 72, 3), (20, 76, 3), (36, 80, 3), (40, 84, 3)):
        ldr, = struct.unpack_from("<H", body, op)
        require(ldr & 0xff00 == (0x4800 | register << 8) and
                ((START + op + 4) & ~3) + (ldr & 255) * 4 == START + literal,
                "Character cleanup PC-relative LDR consumer differs")
    require(START + 10 + struct.unpack_from("<I", body, 68)[0] == GOT and body[6:8] == b"\x7c\x44",
            "Character cleanup resolved GOTPC word differs")
    for offset, name in GLOBALS.items():
        require(GOT + struct.unpack_from("<I", body, offset)[0] == int(record["external_globals"][name]["got_slot"], 16),
                "Character cleanup resolved GOT_BREL word differs")


def typed_absolute(elf, name, address, size, info, loads):
    matches = [s for s in elf.symbols if s.name == name]
    require(len(matches) == 2 and {s.table for s in matches} == {".symtab", ".dynsym"}
            and all((s.st_value, s.st_size, s.st_info, s.st_other, s.st_shndx) ==
                    (address, size, info, 0, SHN_ABS) for s in matches)
            and extent_has_no_linked_storage(loads, address & ~int(info == 0x12), size),
            f"{name}: Character cleanup added allocated dependency bytes or wrong absolute metadata")


def validate_complete_loads(elf, expected):
    headers = program_headers(elf)
    loads = [(index, row) for index, row in enumerate(headers) if row[0] == 1]
    require(len(loads) == len(expected) == 5 and
            all(_same_typed({"index": index, "program_header": list(row)},
                            {key: pin[key] for key in ("index", "program_header")})
                for (index, row), pin in zip(loads, expected, strict=True)),
            "Character cleanup complete PT_LOAD headers differ")
    file_spans = []
    memory_spans = []
    for (index, row), pin in zip(loads, expected, strict=True):
        _, offset, address, physical, stored, memory, flags, align = row
        require(0 < stored == memory and offset + stored <= len(elf.data)
                and address <= 0x100000000 - memory and physical == address
                and flags in (4, 5, 6) and align == 4096 and offset % align == address % align,
                f"Character cleanup invalid complete PT_LOAD range at index {index}")
        require(digest(elf.data[offset:offset + stored]) == pin["file_sha256"],
                f"Character cleanup complete PT_LOAD file bytes differ at index {index}")
        file_spans.append((offset, offset + stored))
        memory_spans.append((address, address + memory))
    for spans in (file_spans, memory_spans):
        spans.sort()
        require(all(left[1] <= right[0] for left, right in zip(spans, spans[1:])),
                "Character cleanup complete PT_LOAD ranges overlap")
    return headers


def validate_linked_payload(elf, record, context, seeds):
    selected = select(elf, SELECTED, ADDRESS, kind="code")
    profile = {**got_context.PROFILE, "name": PROFILE,
               "selected": {SELECTED: {"address": ADDRESS, "size": SIZE, "sha256": record["selected"]["retail_sha256"]}}}
    require(elf.needed_libraries() == [row["name"] for row in record["dsos"]],
            "Character cleanup linked DSO order differs")
    got_context._validate_linked_context(elf, context, [selected], profile=profile)
    require(len(list(relocations(elf))) == profile["relocations"], "Character cleanup linked relocation inventory differs")
    validate_dynamic(elf)
    allocations = [section for section in elf.sections if section.is_alloc and section.sh_size]
    require(len(allocations) == len(record["linked_allocations"])
            and {s.name for s in allocations} == set(record["linked_allocations"]),
            "Character cleanup linked allocation inventory differs")
    for key in ("sh_addr", "sh_offset"):
        spans = sorted((getattr(s, key), getattr(s, key) + s.sh_size) for s in allocations)
        require(all(left[1] <= right[0] for left, right in zip(spans, spans[1:])), "Character cleanup allocated spans overlap")
    coverage = {}
    for section in allocations:
        identity = [section.sh_type, section.sh_flags, hex(section.sh_addr), section.sh_size,
                    section.sh_addralign, section.sh_entsize, digest(elf.read_at(section.sh_addr, section.sh_size))]
        require(identity == record["linked_allocations"][section.name], f"{section.name}: Character cleanup linked bytes differ")
        flags = 5 if section.is_exec else 6 if section.sh_flags & 1 else 4
        coverage[section.name] = exact_file_load(elf, section, flags)
    loads = validate_complete_loads(elf, record["linked_loads"])
    require({pin["index"] for pin in record["linked_loads"]} == {item["index"] for item in coverage.values()},
            "Character cleanup PT_LOAD ownership differs")
    for name, row in record["external_functions"].items():
        typed_absolute(elf, name, int(row["address"], 16), row["size"], 0x12, loads)
    for name, row in record["external_globals"].items():
        typed_absolute(elf, name, int(row["address"], 16), row["size"], 0x11, loads)
        validate_storage_slot(elf, name, row)
    section = elf.sections[selected.st_shndx]
    dynamic, = [s for s in elf.defined_symbols(".dynsym") if s.name == SELECTED]
    require(section.name == OUTPUT and typed(dynamic) == typed(selected) and dynamic.st_shndx == section.index
            and not any(s.name and s.name != SELECTED and s.st_size and s.st_shndx == section.index for s in elf.symbols),
            "Character cleanup export or an extra selected-section alias differs")
    assert_relocation_free(elf, selected)
    validate_mapping(elf, section, START)
    validate_consumers(symbol_bytes(elf, selected), record)
    return {"elf_sha256": digest(elf.data), "loads": coverage, "complete_loads": record["linked_loads"],
            "seeds": verify_linked_seeds(elf, seeds, context), "credit": ZERO}


def placement(record):
    return {"symbol": SELECTED, "input": INPUT, "output": OUTPUT, "owner": OBJECT, "address": START,
            "size": SIZE, "kind": "code", "display": "Character::freeBloodObjects()",
            "sha256": record["selected"]["retail_sha256"]}


def render(context, record):
    selected = placement(record)
    lines = ["SECTIONS {", " .plt 0x27e3c8 : { *(.plt) }",
             f' {selected["output"]} {selected["address"]:#x} : {{ "{selected["owner"]}"({selected["input"]}) }}',
             " .dynamic 0x673aa0 : { *(.dynamic) }", " .got 0x673b88 : { *(.got.plt) *(.got) }",
             " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }",
             " .hash 0xc00000 : { *(.hash) }", " .dynsym : { *(.dynsym) }", " .dynstr : { *(.dynstr) }",
             " .rel.dyn : { *(.rel.dyn) *(.rel.got) }", " .rel.plt : { *(.rel.plt) }", "}", ""]
    return {**retail_got._render_sources(context), "script": ("context.ld", "\n".join(lines))}


def build_context(obj, output, placements, spec, *, tool, retail=None):
    record = validate_spec(spec)
    require(placements == {INPUT: START}, "Character cleanup canonical placement differs")
    obj, output = Path(obj).absolute(), Path(output).absolute()
    require(obj.name == UNIT + ".o" and output.name == UNIT + ".elf" and obj.parent == output.parent
            and not obj.is_symlink() and not output.is_symlink(), "Character cleanup object/link paths differ")
    original = ElfFile.load(str(obj))
    validate_object(original, record)
    if retail is not None:
        validate_retail(retail, spec, record)
    context = expand(record)
    binaries = {name: _binary(name) for name in ("gcc", "as", "ld")}
    dsos = _dsos(binaries["gcc"])
    require([{"name": p.name, "sha256": digest(p.read_bytes()), "size": p.stat().st_size} for p in dsos] == record["dsos"],
            "Character cleanup DSO bytes or order differs")
    for path in dsos:
        dso = ElfFile.load(str(path))
        require(dso.soname() == path.name and dso.e_machine == EM_ARM and dso.e_type == ET_DYN
                and dso.e_flags >> 24 in (4, 5), "Character cleanup DSO headers or SONAME differ")

    directory = Path(mkdtemp(prefix=UNIT + ".context-", dir=output.parent))
    require(directory.resolve() == directory and (directory / OBJECT).resolve() == obj, "Character cleanup noncanonical scratch")
    inputs = [obj, ROOT / SOURCE, ROOT / CONTEXT, ROOT / BASE, *binaries.values(), *dsos]
    retail_path = Path(retail.path).resolve() if retail is not None else None
    if retail_path is not None and retail_path.is_file():
        require(retail_blob(retail_path) == retail.data, "Character cleanup live retail input changed")
        inputs.append(retail_path)
    require(not output.exists() or all(not output.samefile(p) for p in inputs), "Character cleanup output aliases an input")
    hashes = _hashes(inputs)
    require(hashes[str(obj)] == record["selected"]["object_sha256"]
            and all(hashes[str((ROOT / path).resolve())] == sha for path, sha in
                    ((SOURCE, SOURCE_SHA), (CONTEXT, CONTEXT_SHA), (BASE, BASE_SHA))),
            "Character cleanup link input changed")
    sources = {}
    for role, (name, text) in render(context, record).items():
        raw = text.encode("ascii")
        require(record["artifacts"][role] == {"name": name, "size": len(raw), "sha256": digest(raw)},
                "Character cleanup generated link input differs")
        path = sources[role] = directory / name
        with path.open("xb") as handle:
            handle.write(raw)
    hashes.update(_hashes(sources.values()))
    commands = []

    def invoke(name, *args, **kwargs):
        _unchanged(hashes)
        result = tool(name, *args, cwd=directory, **kwargs)
        require(result.returncode == 0 and list(map(str, result.args[1:])) == list(map(str, args))
                and Path(shutil.which(result.args[0]) or result.args[0]).resolve() == binaries[name],
                "Character cleanup native tool or effective command differs")
        commands.append(list(map(str, result.args)))
        _unchanged(hashes)
        return result

    for name in ("as", "ld"):
        version = invoke(name, "--version", capture_output=True, text=True).stdout.splitlines()
        require(version and re.search(r"\b2\.19(?:\D|$)", version[0]), f"Character cleanup needs GNU binutils 2.19 for {name}")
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
        require(not list(relocations(ElfFile.load(str(path)))), "Character cleanup metadata unexpectedly has relocations")
    linked_path, link_map = directory / "linked.elf", directory / "context.map"
    invoke("ld", "-shared", "-Bsymbolic", "-L", dsos[0].parent, "-rpath-link", dsos[0].parent,
           "-T", sources["script"], "-Map", link_map.name, "-o", linked_path, "early-context.o", *dsos,
           *seeds.keys(), OBJECT, "late-context.o")
    linked = ElfFile.load(str(linked_path))
    proof = validate_linked_payload(linked, record, context, seeds)
    proof["map"] = map_proof(link_map.read_bytes(), [placement(record)], seeds, linked)
    _unchanged(hashes)
    require(digest(linked_path.read_bytes()) == proof["elf_sha256"]
            and digest(link_map.read_bytes()) == proof["map"]["sha256"], "Character cleanup link proof inputs changed")
    (directory / "provenance.json").write_text(json.dumps({"commands": commands, "proof": proof, "input_sha256": hashes,
        "retail_mode": "live" if retail is not None else "recorded_replay", "credit": ZERO}, indent=2) + "\n", encoding="utf-8")
    os.replace(linked_path, output)
    published = ElfFile.load(str(output))
    require(published.data == linked.data, "Character cleanup published ELF differs")
    return published
