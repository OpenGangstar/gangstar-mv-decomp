"""Closed normal-link verification for SceneNodeManager::getPoolID(char const*)."""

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
from .character_onspawn_context import validate_seed_objects
from .elf import ElfFile, EM_ARM, ET_DYN, ET_REL, SHN_ABS, SHT_REL, SHT_RELA, STT_SECTION
from .got_build import _binary, _dsos, _hashes, _metadata_object, _unchanged
from .nobits_globals import _same_typed
from .project import ROOT, assert_relocation_free, digest, relocations, retail_blob, select, symbol_bytes
from .side_mission_next_timer import validate_load_fingerprints
from .statistics_constructor_context import canonical_sha
from .statistics_constructor_link import map_proof, retail_branch, typed
from .statistics_constructor_seeds import verify_linked_seeds
from .thumb_calls import retail_bindings, validate_plt


MODE = "miami_scene_node_pool_name_v1"
PROFILE = "miami-scene-node-pool-name-v1"
UNIT = "scene-node-manager-get-pool-id"
SELECTED = "_ZNK16SceneNodeManager9getPoolIDEPKc"
SOURCE = "src/game/world/SceneNodeManagerGetPoolID.cpp"
CONTEXT = "config/android-arm-scene-node-pool-name-context.json"
BASE = "config/android-arm-got-context.json"
SOURCE_SHA = "3c24a6a741af19aa65f4d014674cb4aebbba6a4d35a375d7c14bab62fec7f3e8"
CONTEXT_SHA = "578a9791283ccf1dfe81fbcbc4a3d0560ea02aeda1eac9dd7c97367052293bcf"
BASE_SHA = "baab7b462d46aa05c8fc2a81a9ea1c1a290045db199c8d177d6d806ac5672a80"
OBJECT_BODY_SHA = "ee3ea7479e86c8fa1798976d0457d99fa7188aef36b20ddd987ce35d017b5d87"
RETAIL_BODY_SHA = "337106993b0494ebb657e2915fa7ceb3ad9f4cbc2589cb6290852385d1c5f0fb"
START, SIZE = 0x2B3DF4, 196
ADDRESS = START | 1
INPUT, OUTPUT, OBJECT = ".text." + SELECTED, ".pool_name", "original.o"
GUARD, FAILURE = "__stack_chk_guard", "__stack_chk_fail"
MAPPING = [("$t", 0, 0, 0, 0), ("$d", 184, 0, 0, 0)]
FLAGS = ("-O2", "-march=armv5te", "-mthumb", "-fpic", "-ffunction-sections", "-fdata-sections",
         "-fno-rtti", "-fno-exceptions", "-fno-unwind-tables", "-fno-asynchronous-unwind-tables",
         "-mtune=xscale", "-fno-strict-aliasing", "-fstack-protector")
ZERO = {"code_bytes": 0, "data_bytes": 0, "complete_units": 0}
COMMON = ("got", "plt", "global_references", "plt_imports", "imports")
GOT_PROFILE = {**got_context.PROFILE, "name": PROFILE,
               "selected": {SELECTED: {"address": ADDRESS, "size": SIZE, "sha256": RETAIL_BODY_SHA}}}
LOAD_GROUPS = (((".plt",), 5), ((OUTPUT,), 5), ((".dynamic", ".got"), 6), ((".seeds",), 5),
               ((".hash", ".dynsym", ".dynstr", ".rel.dyn", ".rel.plt"), 4))


def require(ok, message):
    if not ok:
        raise ValueError(message)


def _read_record(root):
    raw = (root / CONTEXT).read_bytes()
    require(digest(raw) == CONTEXT_SHA, "Pool-name context manifest hash differs")
    record = json.loads(raw)
    require(record["profile"] == PROFILE and record["schema_version"] == 1
            and _same_typed(record["credit"], ZERO) and record["external_globals"] == {},
            "Pool-name profile or context credit differs")
    return record


def unit_spec(record=None):
    record = _read_record(ROOT) if record is None else record
    return {"source": SOURCE, "flags": list(FLAGS), "symbols": {SELECTED: {"kind": "code", "address": hex(ADDRESS)}},
            "external_functions": record["external_functions"], "external_globals": {}, "verification_mode": MODE,
            "context": CONTEXT, "context_sha256": CONTEXT_SHA}


def validate_spec(spec, root=None):
    root = ROOT if root is None else root
    record = _read_record(root)
    require(_same_typed(spec, unit_spec(record)), "Pool-name closed verification specification differs")
    require(digest((root / SOURCE).read_bytes()) == SOURCE_SHA, "Pool-name source bytes differ")
    return record


def validate_unit_record(spec, runtime, record):
    expected = {"origin": "game", "section": ".text", "size": SIZE, "sha256": RETAIL_BODY_SHA,
                "verification": "got_linked_code", "external_functions": record["external_functions"],
                "external_globals": {}, "context_profile": PROFILE, "context_sha256": CONTEXT_SHA}
    require(_same_typed(spec, unit_spec(record)) and _same_typed(runtime, expected),
            "Pool-name recorded verification differs")
    return record["external_functions"]


def expand(record, root=None):
    root = ROOT if root is None else root
    raw = (root / BASE).read_bytes()
    require(digest(raw) == BASE_SHA == record["baseline_context_sha256"], "Pool-name base GOT context differs")
    base = json.loads(raw)
    require(base["retail"] == record["retail"] and base["dsos"] == record["dsos"]
            and base["context_symbol_fields"] == retail_got.SYMBOL_FIELDS
            and record["remove_selected_context"] == SELECTED, "Pool-name shared GOT identities differ")
    declarations = [row for row in base["context_symbols"] if row[0] != SELECTED]
    require(len(base["context_symbols"]) - len(declarations) == 1, "Expected one removed Pool-name declaration")
    for index, row in record["restore_removed_constructor_context"]:
        declarations.insert(index, row)
    require(len(declarations) == record["declarations_count"]
            and canonical_sha(declarations) == record["declarations_sha256"],
            "Pool-name context declaration identity or order differs")
    return {**{key: base[key] for key in COMMON}, "context_symbols": declarations,
            "context_symbol_fields": retail_got.SYMBOL_FIELDS, "schema_version": 1, "profile": PROFILE,
            "credit": ZERO, "retail": record["retail"]}


def validate_mapping(elf, section, start):
    rows = [s for s in elf.symbols if s.table == ".symtab"
            and s.name.split(".", 1)[0] in ("$a", "$d", "$t")
            and (start <= s.st_value < start + SIZE or (section.name != ".text" and s.st_shndx == section.index))
            and (elf.e_type != ET_REL or s.st_shndx == section.index)]
    observed = [(s.name, s.st_value - start, s.st_size, s.st_info, s.st_other) for s in rows]
    require(observed == MAPPING and all(s.st_shndx == section.index for s in rows),
            "Pool-name Thumb/data mapping or ownership differs")


def validate_object(elf, record):
    require((elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000),
            "Pool-name original requires ARM EABI5 ET_REL")
    symbol = select(elf, SELECTED, 1, kind="code")
    section = elf.sections[symbol.st_shndx]
    require((symbol.st_info, symbol.st_other, symbol.st_size) == (0x12, 0, SIZE)
            and (section.name, section.sh_type, section.sh_flags, section.sh_addr, section.sh_size,
                 section.sh_addralign, section.sh_entsize, section.sh_info, section.sh_link) == (INPUT, 1, 6, 0, SIZE, 4, 0, 0, 0)
            and [s for s in elf.sections if s.is_alloc and s.sh_size] == [section],
            "Pool-name original extent or allocation differs")
    validate_mapping(elf, section, 0)
    symbols = [s for s in elf.symbols if s.table == ".symtab"]
    roles = record["selected"]["roles"]
    names = {row["symbol"] for row in roles}
    imports = [s for s in symbols if s.st_bind and s.is_undefined]
    require([s for s in symbols if s.st_bind and not s.is_undefined] == [symbol]
            and [s.name for s in symbols if s.st_type == 4] == [Path(SOURCE).name]
            and Counter(s.name for s in imports) == Counter({name: 1 for name in names})
            and all((s.st_info, s.st_other, s.st_value, s.st_size) == (0x10, 0, 0, 0) for s in imports),
            "Pool-name original symbol identity, ownership or imports differ")
    tables = [s for s in elf.sections if s.sh_type in (SHT_REL, SHT_RELA)]
    symtabs = [s for s in elf.sections if s.name == ".symtab" or s.sh_type == 2]
    require(len(tables) == len(symtabs) == 1 and symtabs[0].sh_type == 2
            and (tables[0].name, tables[0].sh_type, tables[0].sh_flags, tables[0].sh_addr, tables[0].sh_size,
                 tables[0].sh_link, tables[0].sh_info, tables[0].sh_addralign, tables[0].sh_entsize) ==
            (".rel" + INPUT, SHT_REL, 0, 0, 80, symtabs[0].index, section.index, 4, 8),
            "Pool-name original REL table differs")
    body = symbol_bytes(elf, symbol)
    sites = list(relocations(elf))
    require(len(sites) == len(roles) == 10, "Pool-name original REL count differs")
    for rel, role in zip(sites, roles, strict=True):
        offset = int(role["offset"], 16)
        imported = symbols[rel.symbol_index]
        require(imported in imports and imported.name == role["symbol"]
                and (rel.location, rel.type_id, rel.symbol_table, rel.target_section, rel.addend, rel.overlap_width)
                == (offset, role["type"], ".symtab", section.index, None, 4)
                and body[offset:offset + 4].hex() == role["object_le_hex"], "Pool-name canonical original REL role differs")
    require(digest(body) == OBJECT_BODY_SHA, "Pool-name complete original function body differs")


def validate_stack_consumers(elf, body, record):
    for offset, literal, register in ((12, 184, 5), (14, 188, 2), (36, 192, 3)):
        instruction, = struct.unpack_from("<H", body, offset)
        require(instruction & 0xff00 == 0x4800 | register << 8
                and ((START + offset + 4) & ~3) + 4 * (instruction & 255) == START + literal,
                "Pool-name literal consumer differs")
    gotpc, guard_offset, app_field = struct.unpack_from("<3I", body, 184)
    got = elf.section(".got")
    require(struct.unpack_from("<H", body, 18) == (0x447d,)
            and START + 22 + gotpc == got.sh_addr == 0x673B88 and got.sh_addr + guard_offset == 0x676A50
            and app_field == 0x179BC, "Pool-name GOT or application literal differs")
    require(retail_got.normalize_relocations(elf, 0x676A50, 4) == record["guard_context"]["guard_relocations"]
            and not any(s.name in (GUARD, FAILURE) and not s.is_undefined for s in elf.symbols),
            "Pool-name stack guard/failure must remain loader imports")
    validate_plt(elf, FAILURE, record["external_functions"][FAILURE])
    require(retail_branch(body, 180, START + 180, "blx") == 0x27E850
            and retail_got.normalize_relocations(elf, 0x673D10, 4) == record["failure_context"]["failure_relocations"],
            "Pool-name stack failure BLX or jump slot differs")


def validate_calls(elf, body, record, *, linked):
    calls = record["external_functions"]
    for role in record["selected"]["roles"]:
        offset, name = int(role["offset"], 16), role["symbol"]
        require(body[offset:offset + 4].hex() == role["retail_le_hex"],
                "Pool-name resolved call or literal bytes differ")
        if role["type"] != 10 or name == FAILURE:
            continue
        helper = calls[name]
        address = int(helper["address"], 16)
        native = select(elf, name, address, kind="code") if not linked else None
        helpers = [s for s in elf.defined_symbols(".symtab") if s.name == name] if linked else [native]
        info, other = record["defined_thumb_symbol_metadata"][name]
        require(len(helpers) == 1 and
                (helpers[0].st_value, helpers[0].st_size, helpers[0].st_info, helpers[0].st_other) ==
                (address, helper["size"], info, other) and
                (not linked or helpers[0].st_shndx == SHN_ABS) and
                retail_branch(body, offset, START + offset, "bl") == address & ~1,
                f"Pool-name direct Thumb helper or weak/global identity differs: {name}")


def validate_retail(elf, spec, record):
    context = expand(record)
    require(digest(elf.data) == record["retail"]["sha256"]
            and elf.needed_libraries() == [row["name"] for row in record["dsos"]]
            and retail_bindings(elf, spec) == record["external_functions"]
            and retail_got._inventory_tables(elf) == tuple(context[key] for key in COMMON),
            "Pool-name pinned retail, DSO or loader context differs")
    selected = select(elf, SELECTED, ADDRESS, kind="code")
    section = elf.sections[selected.st_shndx]
    body = symbol_bytes(elf, selected)
    require((section.name, section.sh_flags, section.sh_type, selected.st_size, selected.st_info, selected.st_other)
            == (".text", 6, 1, SIZE, 0x12, 0) and digest(body) == RETAIL_BODY_SHA,
            "Pool-name pinned retail extent differs")
    validate_mapping(elf, section, START)
    assert_relocation_free(elf, selected)
    exact_file_load(elf, section, 5)
    validate_calls(elf, body, record, linked=False)
    validate_stack_consumers(elf, body, record)
    return record


def validate_relocation_scope(elf, record):
    tables = [s for s in elf.sections if s.sh_type in (SHT_REL, SHT_RELA)]
    require(Counter(s.name for s in tables) == Counter((".rel.dyn", ".rel.plt"))
            and all(s.sh_type == SHT_REL and s.is_alloc for s in tables), "Pool-name linked REL allocation differs")
    sites = list(relocations(elf))
    require(len(sites) == record["dynamic_relocations"] == GOT_PROFILE["relocations"]
            and Counter(site.section for site in sites) == {".rel.dyn": 3194, ".rel.plt": 303},
            "Pool-name complete linked relocation inventory differs")


def validate_linked(elf, record, context, seeds, map_raw):
    selected = select(elf, SELECTED, ADDRESS, kind="code")
    got_context._validate_linked_context(elf, context, [selected], profile=GOT_PROFILE)
    validate_relocation_scope(elf, record)
    validate_dynamic(elf)
    require(elf.needed_libraries() == [row["name"] for row in record["dsos"]], "Pool-name linked DSO order differs")
    validate_load_fingerprints(elf, record["linked_loader"])
    expected_sections = {name for names, _ in LOAD_GROUPS for name in names}
    allocated = sorted((s for s in elf.sections if s.is_alloc and s.sh_size), key=lambda s: s.sh_addr)
    require(len(allocated) == len(expected_sections) and {s.name for s in allocated} == expected_sections
            and all(a.sh_addr + a.sh_size <= b.sh_addr for a, b in zip(allocated, allocated[1:])),
            "Pool-name linked allocated extent inventory differs")
    loads = {name: exact_file_load(elf, elf.section(name), flags) for names, flags in LOAD_GROUPS for name in names}
    body = symbol_bytes(elf, selected)
    sec = elf.sections[selected.st_shndx]
    public = [s for s in elf.symbols if s.table == ".dynsym" and s.name == SELECTED]
    require((sec.name, sec.sh_addr, sec.sh_type, sec.sh_flags, sec.sh_size, sec.sh_addralign, sec.sh_entsize)
            == (OUTPUT, START, 1, 6, SIZE, 4, 0)
            and (selected.st_info, selected.st_other) == (0x12, 0) and digest(body) == RETAIL_BODY_SHA
            and len(public) == 1 and typed(public[0]) == typed(selected) and public[0].st_shndx == sec.index,
            "Pool-name linked selected bytes, section or export differs")
    validate_mapping(elf, sec, START)
    assert_relocation_free(elf, selected)
    validate_calls(elf, body, record, linked=True)
    validate_stack_consumers(elf, body, record)
    expected_exports = Counter(tuple(row) for row in context["context_symbols"])
    expected_exports.update((typed(selected), typed(select(elf, "seed_globals", kind="code")),
                             typed(select(elf, "seed_imports", kind="code")), ("", "0x0", 0, 0, 0, 0, True),
                             ("", hex(START), 0, 0, STT_SECTION, 0, False)))
    require(Counter(typed(s) for s in elf.symbols if s.table == ".dynsym") == expected_exports,
            "Pool-name complete dynamic symbol inventory differs")
    owned = {"output": OUTPUT, "input": INPUT, "owner": OBJECT, "address": START, "size": SIZE,
             "display": "SceneNodeManager::getPoolID(char const*) const", "kind": "code"}
    return {"elf_sha256": digest(elf.data), "selected_sha256": digest(body), "loads": loads,
            "loader": record["linked_loader"], "map": map_proof(map_raw, [owned], seeds, elf),
            "seeds": verify_linked_seeds(elf, seeds, context), "credit": ZERO}


def render(context):
    sources = retail_got._render_sources(context)
    script = ["SECTIONS {", " .plt 0x27e3c8 : { *(.plt) }",
              f' {OUTPUT} {START:#x} : {{ "{OBJECT}"({INPUT}) }}',
              " .dynamic 0x673aa0 : { *(.dynamic) }", " .got 0x673b88 : { *(.got.plt) *(.got) }",
              " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }",
              " .hash 0xc00000 : { *(.hash) }", " .dynsym : { *(.dynsym) }", " .dynstr : { *(.dynstr) }",
              " .rel.dyn : { *(.rel.dyn) *(.rel.got) }", " .rel.plt : { *(.rel.plt) }", "}", ""]
    return {**sources, "script": ("context.ld", "\n".join(script))}


def build_context(obj, output, spec, *, tool, retail=None):
    record = validate_spec(spec)
    obj, output = Path(obj).absolute(), Path(output).absolute()
    require(obj.name == UNIT + ".o" and output.name == UNIT + ".elf" and obj.parent == output.parent
            and obj.resolve() == obj and output.resolve() == output, "Pool-name compiler/linker path differs")
    original = ElfFile.load(str(obj))
    validate_object(original, record)
    if retail is not None:
        validate_retail(retail, spec, record)
    context = expand(record)
    binaries = {name: _binary(name) for name in ("gcc", "as", "ld")}
    dsos = _dsos(binaries["gcc"])
    require([{"name": path.name, "size": path.stat().st_size, "sha256": digest(path.read_bytes())} for path in dsos]
            == record["dsos"], "Pool-name pinned DSO bytes or order differs")
    for path in dsos:
        dso = ElfFile.load(str(path))
        require(dso.soname() == path.name and dso.e_type == ET_DYN and dso.e_machine == EM_ARM
                and dso.e_flags >> 24 in (4, 5), "Pool-name DSO SONAME or ABI differs")
    directory = Path(mkdtemp(prefix=UNIT + ".context-", dir=output.parent))
    require(directory.resolve() == directory, "Pool-name scratch directory is not canonical")
    inputs = [obj, ROOT / SOURCE, ROOT / CONTEXT, ROOT / BASE, *binaries.values(), *dsos]
    if retail is not None and Path(retail.path).is_file():
        retail_path = Path(retail.path).resolve()
        require(retail_blob(retail_path) == retail.data, "Pool-name live retail input changed")
        inputs.append(retail_path)
    require(not output.exists() or all(not output.samefile(path) for path in inputs),
            "Pool-name output aliases an input")
    hashes = _hashes(inputs)
    require(hashes[str(obj)] == digest(original.data) and hashes[str((ROOT / SOURCE).resolve())] == SOURCE_SHA
            and hashes[str((ROOT / CONTEXT).resolve())] == CONTEXT_SHA and hashes[str((ROOT / BASE).resolve())] == BASE_SHA,
            "Pool-name validated inputs changed")
    staged = directory / OBJECT
    with staged.open("xb") as handle:
        handle.write(original.data)
    hashes[str(staged)] = digest(original.data)
    sources = {}
    for role, (name, text) in render(context).items():
        raw = text.encode("ascii")
        require(record["artifacts"][role] == {"name": name, "size": len(raw), "sha256": digest(raw)},
                "Pool-name regenerated context artifact differs")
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
                "Pool-name effective tool command differs")
        commands.append(list(map(str, result.args)))
        _unchanged(hashes)
        return result

    for name in ("as", "ld"):
        version = invoke(name, "--version", capture_output=True, text=True).stdout.splitlines()
        require(version and re.search(r"\b2\.19(?:\D|$)", version[0]), "Pool-name requires GNU binutils 2.19")
    seeds = {}
    for role in ("global_source", "import_source"):
        path = sources[role].with_suffix(".o")
        invoke("gcc", *retail_got.HARNESS_FLAGS, "-c", sources[role], "-o", path.name)
        hashes.update(_hashes([path]))
        seeds[path.name] = ElfFile.load(str(path))
    validate_seed_objects(*seeds.values())
    require(all(digest(elf.data) == record["seed_objects"][name] for name, elf in seeds.items()),
            "Pool-name rebuilt seed objects differ")
    got_names = {row["name"] for row in context["global_references"]}
    for role, late in (("early_metadata", False), ("late_metadata", True)):
        path = sources[role].with_suffix(".o")
        invoke("as", "-march=armv5te", "-meabi=5", "-o", path.name, sources[role].name)
        hashes.update(_hashes([path]))
        _metadata_object(path, [row for row in context["context_symbols"] if (row[0] in got_names) == late])
        metadata = ElfFile.load(str(path))
        require(not list(relocations(metadata)), "Pool-name context metadata must remain relocation-free")
        if late:
            require(digest(metadata.data) == record["seed_objects"][path.name], "Pool-name late context bytes differ")
    fresh, map_path = directory / "linked.elf", directory / "context.map"
    invoke("ld", "-shared", "-Bsymbolic", "-L", dsos[0].parent, "-rpath-link", dsos[0].parent,
           "-T", sources["script"].name, "-Map", map_path.name, "-o", fresh.name, "early-context.o", *dsos,
           "global-seed.o", "import-seed.o", OBJECT, "late-context.o")
    linked = ElfFile.load(str(fresh))
    proof = validate_linked(linked, record, context, seeds, map_path.read_bytes())
    _unchanged(hashes)
    require(digest(fresh.read_bytes()) == proof["elf_sha256"] and digest(map_path.read_bytes()) == proof["map"]["sha256"],
            "Pool-name normal link evidence changed")
    (directory / "provenance.json").write_text(json.dumps({"commands": commands, "proof": proof, "input_sha256": hashes,
        "retail_mode": "live" if retail is not None else "recorded_replay", "credit": ZERO}, indent=2) + "\n", encoding="utf-8")
    os.replace(fresh, output)
    published = ElfFile.load(str(output))
    require(published.data == linked.data, "Pool-name published link differs")
    return published
