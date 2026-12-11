"""Closed retail-address verification for Stream::Write(Stream&, int)."""

import json
import os
from pathlib import Path
import re
import shutil
import struct
from tempfile import mkdtemp

from . import got_context, retail_got
from .achievement_update_rule import exact_file_load, validate_dynamic
from .elf import ElfFile, EM_ARM, ET_DYN, ET_REL
from .got_build import _binary, _dsos, _hashes, _metadata_object, _unchanged
from .nobits_globals import _same_typed
from .project import ROOT, assert_relocation_free, digest, relocations, retail_blob, select, symbol_bytes
from .race_reset_context import validate_seed_objects
from .side_mission_next_timer import validate_load_fingerprints
from .statistics_constructor_context import canonical_sha
from .statistics_constructor_link import map_proof
from .statistics_constructor_seeds import verify_linked_seeds
from .thumb_calls import validate_plt


MODE = "miami_stream_write_stream_v1"
PROFILE = "miami-stream-write-stream-v1"
UNIT = "stream-write-stream"
SELECTED = "_ZN6Stream5WriteERS_i"
SOURCE = "src/game/persistence/StreamWriteStream.cpp"
CONTEXT = "config/android-arm-stream-write-stream-context.json"
BASE = "config/android-arm-got-context.json"
SOURCE_SHA = "0b36c74adf532af2d1cd055b000c088e17f133ed436943c940765fc9481445d0"
CONTEXT_SHA = "c13d2197718b77fb1db61b6093b02f625f9896f013ce45033c011ebed31237fe"
BASE_SHA = "baab7b462d46aa05c8fc2a81a9ea1c1a290045db199c8d177d6d806ac5672a80"
BODY_SHA = "14782be9ab1da8627f5c711e93fc8ebde7567366e40da995b7cad8816d9bf4b3"
RETAIL_SHA = "22b7065ef2eefed8531b73586647c7bf9a1ac57988d1b8ba6a0e9d34a876a6c4"
ADDRESS = 0x36a09d
START = ADDRESS & ~1
SIZE = 160
INPUT = ".text." + SELECTED
OUTPUT = ".stream_write_stream"
OBJECT = UNIT + ".o"
FAILURE = "__stack_chk_fail"
GUARD = "__stack_chk_guard"
GOT, SLOT = 0x673b88, 0x676a50
MAPPING = [(0, "$t", 0, 0, 0), (140, "$d", 0, 0, 0)]
CALLS = {
    FAILURE: {"address": "0x27e850", "size": 12, "plt_got": "0x673d10",
              "sha256": "32cc2bffb6f67d890542c51cb572d5938a8673b66b05cf66b4b46e3c31d9a794"},
}
ROLES = {
    134: (10, FAILURE, bytes.fromhex("fff7feff")),
    140: (25, "_GLOBAL_OFFSET_TABLE_", bytes.fromhex("74000000")),
    144: (26, GUARD, bytes(4)),
}
FLAGS = ("-O2", "-march=armv5te", "-mthumb", "-fpic", "-ffunction-sections", "-fdata-sections", "-fno-rtti",
         "-fno-exceptions", "-fno-unwind-tables", "-fno-asynchronous-unwind-tables", "-mtune=xscale",
         "-fno-strict-aliasing", "-fstack-protector", "-x", "c++")
ZERO = {"code_bytes": 0, "data_bytes": 0, "complete_units": 0}
COMMON = ("got", "plt", "global_references", "plt_imports", "imports")
GOT_PROFILE = {**got_context.PROFILE, "name": PROFILE,
               "selected": {SELECTED: {"address": ADDRESS, "size": SIZE, "sha256": RETAIL_SHA}}}
COUNTERPARTS = ((12197, ["_ZN10AnimObjectC2Ev", "0x36306d", 44, 1, 2, 0, False]),
                (17045, ["_ZN10AnimObjectC1Ev", "0x363041", 44, 1, 2, 0, False]))
LOAD_GROUPS = (((".plt",), 5), ((OUTPUT,), 5), ((".dynamic", ".got"), 6), ((".seeds",), 5),
               ((".hash", ".dynsym", ".dynstr", ".rel.dyn", ".rel.plt"), 4))


def check(ok, reason):
    if not ok:
        raise ValueError(reason)


def file_identity(elf):
    return {"size": len(elf.data), "sha256": digest(elf.data)}


def unit_spec():
    return {"source": SOURCE, "flags": list(FLAGS), "symbols": {SELECTED: {"kind": "code", "address": hex(ADDRESS)}},
            "external_functions": CALLS, "external_globals": {}, "verification_mode": MODE,
            "context": CONTEXT, "context_sha256": CONTEXT_SHA}


def validate_spec(spec, root=ROOT):
    raw = (root / CONTEXT).read_bytes()
    check(digest(raw) == CONTEXT_SHA, "Stream context bytes differ")
    record = json.loads(raw)
    check(_same_typed(spec, unit_spec()) and record["profile"] == PROFILE
          and _same_typed(record["schema_version"], 1) and _same_typed(record["credit"], ZERO),
          "Stream closed unit specification differs")
    check(digest((root / SOURCE).read_bytes()) == SOURCE_SHA, "Stream source bytes differ")
    return record


def check_record(spec, runtime, manifest=None):
    if manifest is None:
        validate_spec(spec)
    expected = {"origin": "game", "section": ".text", "size": SIZE, "sha256": RETAIL_SHA,
                "verification": "got_linked_code", "external_functions": CALLS, "external_globals": {},
                "context_profile": PROFILE, "context_sha256": CONTEXT_SHA}
    check(_same_typed(runtime, expected), "Stream verification record differs")
    return CALLS


def expand(record, root=ROOT):
    raw = (root / BASE).read_bytes()
    check(digest(raw) == BASE_SHA == record["anchor_sha256"], "Stream shared context anchor differs")
    baseline = json.loads(raw)
    check(baseline["retail"] == record["retail"] and baseline["dsos"] == record["dsos"]
          and baseline["context_symbol_fields"] == retail_got.SYMBOL_FIELDS, "Stream shared context identity differs")
    rows = [row for row in baseline["context_symbols"] if row[0] != SELECTED]
    check(len(rows) == len(baseline["context_symbols"]) - 1, "Expected exactly one Stream definition to be excluded")
    for index, row in COUNTERPARTS:
        rows.insert(index, row)
    check(canonical_sha(rows) == record["declarations_sha256"], "Stream declaration identity or order differs")
    return {**{key: baseline[key] for key in COMMON}, "schema_version": 1, "profile": PROFILE,
            "retail": record["retail"], "credit": ZERO, "context_symbols": rows,
            "context_symbol_fields": retail_got.SYMBOL_FIELDS}


def validate_consumers(elf, body):
    insn = {offset: struct.unpack_from("<H", body, offset)[0] for offset in (12, 16, 20, 76, 80, 88, 94)}
    check(insn == {12: 0x4b1f, 16: 0x491f, 20: 0x44f9, 76: 0x68db, 80: 0x4798, 88: 0x691b, 94: 0x4798},
          "Stream virtual or literal instructions differ")
    for offset, literal in ((12, 140), (16, 144)):
        check(((START + offset + 4) & ~3) + 4 * (insn[offset] & 255) == START + literal,
              "Stream literal load destination differs")
    first, second = struct.unpack_from("<HH", body, 134)
    check(first & 0xf800 == 0xf000 and second & 0xf801 == 0xe800,
          "Stream failure edge must be immediate Thumb BLX")
    displacement = ((first & 0x7ff) << 12) | ((second & 0x7ff) << 1)
    if displacement & 0x400000:
        displacement -= 0x800000
    check(((START + 138) & ~3) + displacement == int(CALLS[FAILURE]["address"], 16),
          "Stream failure edge differs from the original PLT address")
    validate_plt(elf, FAILURE, CALLS[FAILURE])
    got_pc, guard_index = struct.unpack_from("<II", body, 140)
    got = elf.section(".got")
    check(START + 24 + got_pc == got.sh_addr == GOT and GOT + guard_index == SLOT
          and SLOT + 4 <= got.sh_addr + got.sh_size and elf.read_at(SLOT,4) == bytes(4),
          "Stream guard consumer differs from its original zero-initialized GOT slot")
    sites = [r for r in relocations(elf) if r.type_id and r.location < SLOT + 4 and SLOT < r.location + r.overlap_width]
    check(len(sites) == 1, "Stream guard needs one loader relocation")
    site = sites[0]
    dyn = [s for s in elf.symbols if s.table == ".dynsym"]
    imported = dyn[site.symbol_index]
    check((site.location, site.type_id, site.section, site.overlap_width, site.symbol_table, site.target_section, site.addend)
          == (SLOT, 21, ".rel.dyn", 4, ".dynsym", None, None)
          and imported.name == GUARD and imported.is_undefined and symbol_tuple(imported) == (0, 0, 0x11, 0)
          and not any(s.name in (GUARD, FAILURE) and not s.is_undefined for s in elf.symbols),
          "Stream stack checks require the original undefined runtime imports")


def validate_retail(retail, spec, manifest):
    check(digest(retail.data) == manifest["retail"]["sha256"]
          and retail.needed_libraries() == [row["name"] for row in manifest["dsos"]],
          "Stream retail image or DSO order differs")
    context = expand(manifest)
    check(retail_got._inventory_tables(retail) == tuple(context[key] for key in COMMON),
          "Stream retail GOT and PLT inventory differs")
    selected = select(retail, SELECTED, ADDRESS, kind="code")
    body = symbol_bytes(retail, selected)
    section = retail.sections[selected.st_shndx]
    check(symbol_tuple(selected) == (ADDRESS, SIZE, 0x12, 0) and section.name == ".text"
          and section.sh_flags == 6 and digest(body) == RETAIL_SHA
          and mapping(retail,section,START) == MAPPING, "Stream retail selected extent differs")
    assert_relocation_free(retail, selected)
    exact_file_load(retail, section, 5)
    validate_consumers(retail, body)
    return manifest


def validate_linked(elf, record, context, seeds, map_raw):
    check(elf.needed_libraries() == [row["name"] for row in record["dsos"]], "Stream linked DSO order differs")
    view = select(elf, SELECTED, ADDRESS, kind="code")
    got_context._validate_linked_context(elf, context, [view], profile=GOT_PROFILE)
    check(len(list(relocations(elf))) == GOT_PROFILE["relocations"], "Stream linked relocation lies outside the measured GOT")
    validate_load_fingerprints(elf, record["linked_loader"])
    validate_dynamic(elf)
    check([tag for tag, _ in elf.dynamic_entries()] == [1] * 7 + [16, 4, 5, 6, 10, 11, 3, 2, 20, 23, 17, 18, 19, 0x6ffffffa, 0],
          "Stream linked loader tag inventory differs")
    expected = {name for names,_ in LOAD_GROUPS for name in names}
    allocations = [s for s in elf.sections if s.is_alloc and s.sh_size]
    check(len(allocations) == len(expected) and {s.name for s in allocations} == expected,
          "Stream linked allocation inventory differs")
    loads = {name: exact_file_load(elf, elf.section(name), flags) for names,flags in LOAD_GROUPS for name in names}
    section = elf.sections[view.st_shndx]
    public = [s for s in elf.defined_symbols(".dynsym") if s.name == SELECTED]
    body = symbol_bytes(elf, view)
    check((section.name, section.sh_addr, section.sh_size, section.sh_type, section.sh_flags,
           section.sh_addralign, section.sh_entsize) == (OUTPUT, START, SIZE, 1, 6, 4, 0)
          and mapping(elf,section,START) == MAPPING and digest(body) == RETAIL_SHA
          and len(public) == 1 and public[0].st_shndx == section.index
          and symbol_tuple(public[0]) == symbol_tuple(view) == (ADDRESS, SIZE, 0x12, 0),
          "Stream linked extent, mapping or symbol differs")
    assert_relocation_free(elf, view)
    validate_consumers(elf, body)
    owned = {"kind": "code", "input": INPUT, "output": OUTPUT, "owner": OBJECT,
             "address": START, "size": SIZE, "display": "Stream::Write(Stream&, int)"}
    proof = {"elf_sha256": digest(elf.data), "selected_sha256": digest(body), "loads": loads,
             "loader": record["linked_loader"], "map": map_proof(map_raw, [owned], seeds, elf),
             "seeds": verify_linked_seeds(elf, seeds, context), "credit": ZERO}
    check(file_identity(elf) == record["linked_elf"], "Stream full original-address linked ELF differs")
    return proof


def symbol_tuple(symbol):
    return (symbol.st_value, symbol.st_size, symbol.st_info, symbol.st_other)


def mapping(elf, section, start):
    return sorted((s.st_value - start, s.name, s.st_size, s.st_info, s.st_other)
                  for s in elf.defined_symbols(".symtab")
                  if s.st_shndx == section.index and s.name.startswith(("$a", "$d", "$t"))
                  and (section.name != ".text" or start <= s.st_value < start + SIZE))


def validate_object(elf, record):
    check((elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000), "Stream original is not ARM EABI5 ET_REL")
    symbol = select(elf, SELECTED, 1, kind="code")
    section = elf.sections[symbol.st_shndx]
    check(symbol_tuple(symbol) == (1, SIZE, 0x12, 0)
          and (section.name, section.sh_type, section.sh_flags, section.sh_addr, section.sh_size,
               section.sh_addralign, section.sh_entsize) == (INPUT, 1, 6, 0, SIZE, 4, 0)
          and [s for s in elf.sections if s.is_alloc and s.sh_size] == [section]
          and mapping(elf, section, 0) == MAPPING, "Stream original code section or mapping differs")
    symbols = [s for s in elf.symbols if s.table == ".symtab"]
    check([s for s in symbols if s.st_bind and not s.is_undefined] == [symbol]
          and [(s.name,s.st_info,s.st_other,s.st_shndx,s.st_value,s.st_size)
               for s in symbols if s.st_type==4] == [(Path(SOURCE).name,4,0,0xfff1,0,0)]
          and sorted(s.name for s in symbols if s.name and s.is_undefined) == sorted(role[1] for role in ROLES.values()),
          "Stream original source or symbol ownership differs")
    rel_name = ".rel" + INPUT
    rel_sections = [s for s in elf.sections if s.sh_type in (4, 9) or s.name.startswith((".rel.", ".rela."))]
    check(len(rel_sections) == 1, "Stream original has an unexpected relocation section")
    rel = rel_sections[0]
    check((rel.name, rel.sh_type, rel.sh_flags, rel.sh_addr, rel.sh_size, rel.sh_link,
           rel.sh_info, rel.sh_addralign, rel.sh_entsize)
          == (rel_name, 9, 0, 0, 24, elf.section(".symtab").index, section.index, 4, 8),
          "Stream original REL section differs")
    raw = symbol_bytes(elf, symbol)
    sites = list(relocations(elf))
    check(sorted(site.location for site in sites) == sorted(ROLES), "Stream original REL inventory differs")
    for site in sites:
        kind, name, word = ROLES[site.location]
        target = symbols[site.symbol_index]
        check((site.type_id, site.target_section, site.symbol_table, site.section, site.addend, site.overlap_width)
              == (kind, section.index, ".symtab", rel_name, None, 4)
              and target.is_undefined and target.name == name and symbol_tuple(target) == (0, 0, 0x10, 0)
              and raw[site.location:site.location + 4] == word, "Stream original relocation role or addend differs")
    check(digest(raw) == BODY_SHA, "Stream original selected body differs")
    check(file_identity(elf) == record["original_object"], "Stream full original object differs")
    return symbol


def render(context):
    sources = retail_got._render_sources(context)
    script = ["SECTIONS {", " .plt 0x27e3c8 : { *(.plt) }",
              f' {OUTPUT} {START:#x} : {{ "{OBJECT}"({INPUT}) }}',
              " .dynamic 0x673aa0 : { *(.dynamic) }", " .got 0x673b88 : { *(.got.plt) *(.got) }",
              " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }",
              " .hash 0xc00000 : { *(.hash) }", " .dynsym : { *(.dynsym) }", " .dynstr : { *(.dynstr) }",
              " .rel.dyn : { *(.rel.dyn) *(.rel.got) }", " .rel.plt : { *(.rel.plt) }", "}", ""]
    return {**sources, "script": ("context.ld", "\n".join(script))}


def build_context(obj, output, placements, spec, *, tool, retail=None):
    record = validate_spec(spec)
    check(placements == {INPUT: START}, "Stream canonical linker placement differs")
    obj, output = Path(obj).absolute(), Path(output).absolute()
    check(obj.name == OBJECT and output.name == UNIT + ".elf" and obj.parent == output.parent
          and obj.resolve() == obj and output.resolve() == output, "Stream object or linked output path differs")
    original = ElfFile.load(str(obj))
    validate_object(original, record)
    if retail is not None:
        validate_retail(retail, spec, record)
    context = expand(record)
    binaries = {name: _binary(name) for name in ("gcc", "as", "ld")}
    dsos = _dsos(binaries["gcc"])
    check([{"name": p.name, "sha256": digest(p.read_bytes()), "size": p.stat().st_size} for p in dsos] == record["dsos"],
          "Stream pinned DSO bytes or order differs")
    for path in dsos:
        dso = ElfFile.load(str(path))
        check(dso.soname() == path.name and dso.e_type == ET_DYN and dso.e_machine == EM_ARM
              and dso.e_flags >> 24 in (4, 5), "Stream DSO SONAME or ABI differs")
    directory = Path(mkdtemp(prefix=UNIT + ".context-", dir=output.parent))
    check(directory.resolve() == directory, "Stream scratch directory differs")
    inputs = [obj, ROOT / SOURCE, ROOT / CONTEXT, ROOT / BASE, *binaries.values(), *dsos]
    if retail is not None and Path(retail.path).is_file():
        retail_path = Path(retail.path).resolve()
        check(retail_blob(retail_path) == retail.data, "Stream live retail input changed")
        inputs.append(retail_path)
    check(not output.exists() or all(not output.samefile(p) for p in inputs), "Stream linked output aliases a sealed input")
    hashes = _hashes(inputs)
    check(hashes[str(obj)] == digest(original.data)
          and hashes[str((ROOT / SOURCE).resolve())] == SOURCE_SHA
          and hashes[str((ROOT / CONTEXT).resolve())] == CONTEXT_SHA
          and hashes[str((ROOT / BASE).resolve())] == BASE_SHA, "Stream original or profile input changed")
    owned = directory / OBJECT
    with owned.open("xb") as handle:
        handle.write(original.data)
    hashes[str(owned)] = digest(original.data)
    sources = {}
    for role, (name, text) in render(context).items():
        raw = text.encode("ascii")
        check(record["artifacts"][role] == {"name": name, "size": len(raw), "sha256": digest(raw)},
              "Stream rendered context input differs")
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
              "Stream effective native command differs")
        commands.append(list(map(str, result.args)))
        _unchanged(hashes)
        return result

    for name in ("as", "ld"):
        version = invoke(name, "--version", capture_output=True, text=True).stdout.splitlines()
        check(version and re.search(r"\b2\.19(?:\D|$)", version[0]), f"Stream needs GNU binutils 2.19 for {name}")
    seeds = {}
    for role in ("global_source", "import_source"):
        path = sources[role].with_suffix(".o")
        invoke("gcc", *retail_got.HARNESS_FLAGS, "-c", sources[role], "-o", path.name)
        hashes.update(_hashes([path]))
        seeds[path.name] = ElfFile.load(str(path))
    validate_seed_objects(*seeds.values())
    check(all(digest(seed.data) == record["seed_objects"][name] for name, seed in seeds.items()),
          "Stream rebuilt seed bytes differ")
    got_names = {row["name"] for row in context["global_references"]}
    for role, late in (("early_metadata", False), ("late_metadata", True)):
        path = sources[role].with_suffix(".o")
        invoke("as", "-march=armv5te", "-meabi=5", "-o", path.name, sources[role])
        hashes.update(_hashes([path]))
        _metadata_object(path, [row for row in context["context_symbols"] if (row[0] in got_names) == late])
        metadata = ElfFile.load(str(path))
        check(not list(relocations(metadata)) and not any(s.is_alloc and s.sh_size for s in metadata.sections),
              "Stream context declarations allocate bytes or relocations")
        if late:
            check(digest(metadata.data) == record["seed_objects"][path.name],
                  "Stream rebuilt late metadata bytes differ")
    fresh, link_map = directory / "linked.elf", directory / "context.map"
    invoke("ld", "-shared", "-Bsymbolic", "-L", dsos[0].parent, "-rpath-link", dsos[0].parent,
           "-T", sources["script"], "-Map", link_map.name, "-o", fresh, "early-context.o", *dsos,
           "global-seed.o", "import-seed.o", OBJECT, "late-context.o")
    linked = ElfFile.load(str(fresh))
    proof = validate_linked(linked, record, context, seeds, link_map.read_bytes())
    _unchanged(hashes)
    check(digest(fresh.read_bytes()) == proof["elf_sha256"] and digest(link_map.read_bytes()) == proof["map"]["sha256"],
          "Stream linked proof files changed")
    (directory / "provenance.json").write_text(json.dumps({"commands": commands, "proof": proof,
        "input_sha256": hashes, "retail_mode": "live" if retail is not None else "recorded_replay",
        "credit": ZERO}, indent=2) + "\n", encoding="utf-8")
    os.replace(fresh, output)
    published = ElfFile.load(str(output))
    check(published.data == linked.data, "Stream published image differs")
    return published
