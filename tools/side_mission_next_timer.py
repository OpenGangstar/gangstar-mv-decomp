"""Closed original-address verification for SideMissionManager::setNextMissionTimer."""

import json
import os
from pathlib import Path
import re
import shutil
import struct
from tempfile import mkdtemp

from . import got_context, retail_got
from .achievement_update_rule import COUNTERPARTS, exact_file_load, program_headers, validate_dynamic
from .elf import ElfFile, EM_ARM, ET_DYN, ET_REL, SHN_ABS
from .got_build import _binary, _dsos, _hashes, _metadata_object, _unchanged
from .nobits_globals import _same_typed
from .project import ROOT, assert_relocation_free, digest, relocations, retail_blob, select, symbol_bytes
from .race_reset_context import validate_seed_objects
from .statistics_constructor_context import canonical_sha
from .statistics_constructor_link import map_proof, retail_branch
from .statistics_constructor_seeds import verify_linked_seeds
from .thumb_calls import validate_plt

MODE = "miami_side_mission_next_timer_v1"
PROFILE = "miami-side-mission-next-timer-v1"
UNIT = "side-mission-next-timer"
SELECTED = "_ZN18SideMissionManager19setNextMissionTimerEv"
TIMER = "_ZN18SideMissionManager18s_nextMissionTimerE"
SOURCE = "src/game/missions/SideMissionManagerNextTimer.cpp"
CONTEXT = "config/android-arm-side-mission-next-timer-context.json"
BASE = "config/android-arm-got-context.json"
SOURCE_SHA = "db47c6625be603903c4dcadff99a29a1715f9fc312b03dc337570906bae641e3"
CONTEXT_SHA = "f98597308d6160d2a3ded4d9b990feda23d440a296ab831ae34eca33fa4a9e75"
BASE_SHA = "baab7b462d46aa05c8fc2a81a9ea1c1a290045db199c8d177d6d806ac5672a80"
BODY_SHA = "3aa503d66898f71dc6f7b504e88e016b97ec4d5c98a705c864875bb207a6b7e5"
RETAIL_SHA = "b929b66d70d905f3266a0da4eba941e1c4004852dae3c8896ee2399660f0e1ac"
ADDRESS = 0x2E42D9
START = ADDRESS & ~1
SIZE = 40
INPUT = ".text." + SELECTED
OUTPUT = ".side_mission_next_timer"
OBJECT = UNIT + ".o"
TIMER_ADDR, GOT, SLOT = 0xAA586C, 0x673B88, 0x674D68
MAPPING = [(0, "$t", 0, 0, 0), (32, "$d", 0, 0, 0)]
CALLS = {
    "lrand48": {"address": "0x27f1c8", "size": 12, "plt_got": "0x674038",
                "sha256": "9861f4e1e4d77761e741a56d8a7e873d9057aa98fd41bce8a6f201c6be6e22a8"},
    "__aeabi_idivmod": {"address": "0x27ed30", "size": 12, "plt_got": "0x673eb0",
                       "sha256": "0b3c774124b825a140a906d763e0d73f344a4cec17f666d130316e1295ffcf81"},
}
ROLES = {
    4: (10, "lrand48", b"\xff\xf7\xfe\xff"),
    18: (10, "__aeabi_idivmod", b"\xff\xf7\xfe\xff"),
    32: (25, "_GLOBAL_OFFSET_TABLE_", b"\x10\0\0\0"),
    36: (26, TIMER, bytes(4)),
}
FLAGS = ("-O2", "-march=armv5te", "-mthumb", "-fPIC", "-ffunction-sections", "-fdata-sections",
         "-fno-exceptions", "-fno-unwind-tables", "-fno-asynchronous-unwind-tables", "-mtune=xscale")
ZERO = {"code_bytes": 0, "data_bytes": 0, "complete_units": 0}
COMMON = ("got", "plt", "global_references", "plt_imports", "imports")
GOT_PROFILE = {**got_context.PROFILE, "name": PROFILE,
               "selected": {SELECTED: {"address": ADDRESS, "size": SIZE, "sha256": RETAIL_SHA}}}


def check(ok, reason):
    if not ok:
        raise ValueError(reason)


def unit_spec(record):
    return {"source": SOURCE, "flags": list(FLAGS),
            "symbols": {SELECTED: {"kind": "code", "address": hex(ADDRESS)}},
            "external_functions": CALLS, "external_globals": record["external_globals"],
            "verification_mode": MODE, "context": CONTEXT, "context_sha256": CONTEXT_SHA}


def validate_spec(spec, root=ROOT):
    raw = (root / CONTEXT).read_bytes()
    check(digest(raw) == CONTEXT_SHA and b"\r" not in raw, "Timer context bytes differ")
    record = json.loads(raw)
    check(_same_typed(spec, unit_spec(record)) and record["profile"] == PROFILE
          and _same_typed(record["schema_version"], 1) and _same_typed(record["credit"], ZERO)
          and set(record["external_globals"]) == {TIMER}, "Timer closed unit specification differs")
    check(digest((root / SOURCE).read_bytes()) == SOURCE_SHA, "Timer source bytes differ")
    return record


read_manifest = validate_spec


def check_record(spec, runtime, manifest=None):
    manifest = validate_spec(spec) if manifest is None else manifest
    expected = {"origin": "game", "section": ".text", "size": SIZE, "sha256": RETAIL_SHA,
                "verification": "got_linked_code", "external_functions": CALLS,
                "external_globals": manifest["external_globals"], "context_profile": PROFILE,
                "context_sha256": CONTEXT_SHA}
    check(_same_typed(runtime, expected), "Timer verification record differs")
    return CALLS


validate_unit_record = check_record


def expand(record, root=ROOT):
    raw = (root / BASE).read_bytes()
    check(digest(raw) == BASE_SHA == record["anchor_sha256"], "Timer shared context anchor differs")
    baseline = json.loads(raw)
    check(baseline["retail"] == record["retail"] and baseline["dsos"] == record["dsos"]
          and baseline["context_symbol_fields"] == retail_got.SYMBOL_FIELDS, "Timer shared context identity differs")
    rows = [row for row in baseline["context_symbols"] if row[0] != SELECTED]
    check(len(rows) == len(baseline["context_symbols"]) - 1, "Expected exactly one selected definition to be excluded")
    for index, row in COUNTERPARTS:
        rows.insert(index, row)
    check(canonical_sha(rows) == record["declarations_sha256"], "Timer declaration identity or order differs")
    return {**{key: baseline[key] for key in COMMON}, "schema_version": 1, "profile": PROFILE,
            "retail": record["retail"], "credit": ZERO, "context_symbols": rows,
            "context_symbol_fields": retail_got.SYMBOL_FIELDS}


def symbol_tuple(symbol):
    return (symbol.st_value, symbol.st_size, symbol.st_info, symbol.st_other)


def mapping(elf, section, start):
    return sorted((s.st_value - start, s.name, s.st_size, s.st_info, s.st_other)
                  for s in elf.defined_symbols(".symtab")
                  if s.st_shndx == section.index and s.name.startswith(("$a", "$d", "$t"))
                  and (section.name != ".text" or start <= s.st_value < start + SIZE))


def validate_object(elf):
    check((elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000), "Timer original is not ARM EABI5 ET_REL")
    symbol = select(elf, SELECTED, 1, kind="code")
    section = elf.sections[symbol.st_shndx]
    check(symbol_tuple(symbol) == (1, SIZE, 0x12, 0)
          and (section.name, section.sh_type, section.sh_flags, section.sh_addr, section.sh_size,
               section.sh_addralign, section.sh_entsize) == (INPUT, 1, 6, 0, SIZE, 4, 0)
          and [s for s in elf.sections if s.is_alloc and s.sh_size] == [section]
          and mapping(elf, section, 0) == MAPPING, "Timer original code section or mapping differs")
    symbols = [s for s in elf.symbols if s.table == ".symtab"]
    check([s for s in symbols if s.st_bind and not s.is_undefined] == [symbol]
          and [s.name for s in symbols if s.st_type == 4] == [Path(SOURCE).name]
          and sorted(s.name for s in symbols if s.name and s.is_undefined) == sorted(role[1] for role in ROLES.values()),
          "Timer original source or symbol ownership differs")
    rel_name = ".rel" + INPUT
    rel_sections = [s for s in elf.sections if s.sh_type in (4, 9) or s.name.startswith((".rel.", ".rela."))]
    check(len(rel_sections) == 1, "Timer original has an unexpected relocation section")
    rel = rel_sections[0]
    check((rel.name, rel.sh_type, rel.sh_flags, rel.sh_addr, rel.sh_size, rel.sh_link,
           rel.sh_info, rel.sh_addralign, rel.sh_entsize)
          == (rel_name, 9, 0, 0, 32, elf.section(".symtab").index, section.index, 4, 8),
          "Timer original REL section differs")
    raw = symbol_bytes(elf, symbol)
    sites = list(relocations(elf))
    check(sorted(site.location for site in sites) == sorted(ROLES), "Timer original REL inventory differs")
    for site in sites:
        kind, name, word = ROLES[site.location]
        target = symbols[site.symbol_index]
        check((site.type_id, site.target_section, site.symbol_table, site.section, site.addend, site.overlap_width)
              == (kind, section.index, ".symtab", rel_name, None, 4)
              and target.is_undefined and target.name == name and symbol_tuple(target) == (0, 0, 0x10, 0)
              and raw[site.location:site.location + 4] == word, "Timer original relocation role or addend differs")
    check(digest(raw) == BODY_SHA, "Timer original selected body differs")
    return symbol


def validate_storage(retail, descriptor):
    owner = select(retail, TIMER, TIMER_ADDR, kind="data")
    bss = retail.sections[owner.st_shndx]
    cover = [(i, ph) for i, ph in enumerate(program_headers(retail))
             if ph[0] == 1 and ph[2] < TIMER_ADDR + 4 and TIMER_ADDR < ph[2] + ph[5]]
    check(symbol_tuple(owner) == (TIMER_ADDR, 4, 0x11, 0) and TIMER_ADDR % 4 == 0
          and (bss.name, bss.sh_type, bss.sh_flags, bss.sh_addr, bss.sh_size, bss.sh_addralign)
          == (".bss", 8, 3, 0x681050, 4593584, 8)
          and bss.sh_addr <= TIMER_ADDR < TIMER_ADDR + 4 <= bss.sh_addr + bss.sh_size
          and len(cover) == 1, "Timer retail NOBITS extent or LOAD differs")
    index, ph = cover[0]
    storage = {"kind": "elf_nobits", "section": bss.name, "section_index": bss.index, "section_type": bss.sh_type,
               "section_flags": bss.sh_flags, "section_address": hex(bss.sh_addr), "section_size": bss.sh_size,
               "section_alignment": bss.sh_addralign, "symbol_alignment": 4, "symbol_offset": hex(TIMER_ADDR - bss.sh_addr),
               "program_header_index": index, "program_header_words": list(ph),
               "program_header_sha256": digest(struct.pack("<8I", *ph))}
    check(_same_typed(descriptor, {"address": hex(TIMER_ADDR), "size": 4, "binding": 1, "type": 1,
                                  "visibility": 0, "relocations": [], "storage": storage})
          and ph[6] == 6 and ph[4] <= ph[5] and ph[1] + ph[4] <= len(retail.data)
          and ph[2] + ph[4] <= TIMER_ADDR and TIMER_ADDR + 4 <= ph[2] + ph[5],
          "Timer is not the pinned writable zero-fill storage")
    matches = [s for s in retail.symbols if s.name == TIMER]
    check(len(matches) == 2 and {s.table for s in matches} == {".symtab", ".dynsym"}
          and all(symbol_tuple(s) == symbol_tuple(owner) and s.st_shndx == bss.index for s in matches)
          and not any(s.name and s.name != TIMER and not s.is_undefined and s.st_type in (0, 1, 2, 6)
                      and s.st_value < TIMER_ADDR + 4 and TIMER_ADDR < s.st_value + max(s.st_size, 1)
                      for s in retail.symbols)
          and not any(s.index != bss.index and s.is_alloc and s.sh_addr < TIMER_ADDR + 4
                      and TIMER_ADDR < s.sh_addr + s.sh_size for s in retail.sections),
          "Timer retail NOBITS ownership differs")
    assert_relocation_free(retail, owner)


def validate_consumers(elf, body):
    for offset in (4, 18):
        name = ROLES[offset][1]
        descriptor = CALLS[name]
        destination = int(descriptor["address"], 16)
        check(retail_branch(body, offset, START + offset, "blx") == destination,
              "Timer Thumb BLX targets the wrong ARM PLT entry")
        validate_plt(elf, name, descriptor)
        check(not any(s.name == name and not s.is_undefined for s in elf.symbols
                      if s.table in (".symtab", ".dynsym")), "Timer import became a definition")
    for offset, pool, register in ((2, 32, 4), (8, 36, 3)):
        half, = struct.unpack_from("<H", body, offset)
        check(half & 0xff00 == 0x4800 | (register << 8)
              and ((START + offset + 4) & ~3) + (half & 255) * 4 == START + pool,
              "Timer literal load target differs")
    delta, displacement = struct.unpack_from("<II", body, 32)
    check(all(struct.unpack_from("<H", body, offset) == (word,)
              for offset, word in ((12, 0x447c), (16, 0x58e4), (28, 0x6021)))
          and START + 16 + delta == GOT and GOT + displacement == SLOT
          and elf.read_at(SLOT, 4) == struct.pack("<I", TIMER_ADDR), "Timer GOT consumer differs")


def validate_retail(retail, spec, manifest):
    check(digest(retail.data) == manifest["retail"]["sha256"]
          and retail.needed_libraries() == [row["name"] for row in manifest["dsos"]], "Timer retail image or DSO order differs")
    validate_storage(retail, manifest["external_globals"][TIMER])
    context = expand(manifest)
    check(retail_got._inventory_tables(retail) == tuple(context[key] for key in COMMON),
          "Timer retail GOT and PLT inventory differs")
    selected = select(retail, SELECTED, ADDRESS, kind="code")
    body = symbol_bytes(retail, selected)
    section = retail.sections[selected.st_shndx]
    check(symbol_tuple(selected) == (ADDRESS, SIZE, 0x12, 0) and section.name == ".text"
          and section.sh_flags == 6 and digest(body) == RETAIL_SHA, "Timer retail selected extent differs")
    assert_relocation_free(retail, selected)
    check(mapping(retail, section, START) == MAPPING, "Timer retail mapping differs")
    exact_file_load(retail, section, 5)
    validate_consumers(retail, body)
    return manifest


def validate_load_fingerprints(elf, expected):
    headers = program_headers(elf)
    check(_same_typed([list(header) for header in headers], expected["program_headers"]),
          "Timer linked program headers differ")
    hashes = []
    for kind, offset, _, _, size, _, _, _ in headers:
        if kind == 1:
            check(0 < size and offset + size <= len(elf.data), "Timer linked LOAD file bounds differ")
            hashes.append(digest(elf.data[offset:offset + size]))
    check(_same_typed(hashes, expected["load_file_sha256"]), "Timer complete linked LOAD bytes differ")
    return headers


def validate_loader(elf, expected_fingerprints):
    headers = validate_load_fingerprints(elf, expected_fingerprints)
    validate_dynamic(elf)
    tags = [tag for tag, _ in elf.dynamic_entries()]
    check(tags == [1] * 7 + [16, 4, 5, 6, 10, 11, 3, 2, 20, 23, 17, 18, 19, 0x6ffffffa, 0],
          "Timer linked loader tag inventory differs")
    groups = [((".plt",), 5), ((OUTPUT,), 5), ((".dynamic", ".got"), 6),
              ((".seeds",), 5), ((".hash", ".dynsym", ".dynstr", ".rel.dyn", ".rel.plt"), 4)]
    expected = {name for names, _ in groups for name in names}
    allocated = [s for s in elf.sections if s.is_alloc and s.sh_size]
    check(len(allocated) == len(expected) and {s.name for s in allocated} == expected, "Timer linked allocation inventory differs")
    end = 0
    for section in sorted(allocated, key=lambda s: s.sh_addr):
        check(section.sh_addr >= end and not section.is_nobits, "Timer linked allocated sections overlap or contain new NOBITS")
        end = section.sh_addr + section.sh_size
    loads = {index: ph for index, ph in enumerate(headers) if ph[0] == 1}
    regions = {}
    seen = set()
    for names, flags in groups:
        for name in names:
            regions[name] = exact_file_load(elf, elf.section(name), flags)
        indexes = {regions[name]["index"] for name in names}
        check(len(indexes) == 1, "Timer allocated group needs one file-backed LOAD")
        index = indexes.pop()
        seen.add(index)
        load = loads[index]
        first, last = elf.section(names[0]), elf.section(names[-1])
        head = (first.sh_addr & ~4095) if names == (".plt",) else first.sh_addr
        check(load[2] == load[3] == head and load[4] == load[5] == last.sh_addr + last.sh_size - head
              and (load[6], load[7]) == (flags, 4096), "Timer linked LOAD extent, permissions or alignment differs")
    check(len(loads) == len(groups) and set(loads) == seen, "Timer linked LOAD inventory differs")
    for spans in (sorted((ph[2], ph[2] + ph[5]) for ph in loads.values()),
                  sorted((ph[1], ph[1] + ph[4]) for ph in loads.values())):
        check(all(a[1] <= b[0] for a, b in zip(spans, spans[1:])), "Timer linked LOAD spans overlap")
    return regions


def validate_linked(elf, record, context, seeds, map_raw):
    check(elf.needed_libraries() == [item["name"] for item in record["dsos"]], "Timer linked DSO order differs")
    symbol = select(elf, SELECTED, ADDRESS, kind="code")
    got_context._validate_linked_context(elf, context, [symbol], profile=GOT_PROFILE)
    check(len(list(relocations(elf))) == GOT_PROFILE["relocations"], "Timer linked relocation lies outside the measured GOT")
    loads = validate_loader(elf, record["linked_loader"])
    section = elf.sections[symbol.st_shndx]
    public = [s for s in elf.defined_symbols(".dynsym") if s.name == SELECTED]
    body = symbol_bytes(elf, symbol)
    check((section.name, section.sh_addr, section.sh_size, section.sh_type, section.sh_flags, section.sh_addralign)
          == (OUTPUT, START, SIZE, 1, 6, 4)
          and mapping(elf, section, START) == MAPPING and digest(body) == RETAIL_SHA
          and len(public) == 1 and public[0].st_shndx == section.index
          and symbol_tuple(public[0]) == symbol_tuple(symbol) == (ADDRESS, SIZE, 0x12, 0),
          "Timer linked selected extent differs")
    assert_relocation_free(elf, symbol)
    storage = [s for s in elf.symbols if s.name == TIMER]
    check(len(storage) == 2 and {s.table for s in storage} == {".symtab", ".dynsym"}
          and all(symbol_tuple(s) == (TIMER_ADDR, 4, 0x11, 0) and s.st_shndx == SHN_ABS for s in storage)
          and not any(ph[0] == 1 and ph[2] < TIMER_ADDR + 4 and TIMER_ADDR < ph[2] + ph[5]
                      for ph in program_headers(elf)), "Timer linked must preserve ABS NOBITS identity with no allocation")
    validate_consumers(elf, body)
    owned = {"kind": "code", "input": INPUT, "output": OUTPUT, "owner": OBJECT,
             "address": START, "size": SIZE, "display": "SideMissionManager::setNextMissionTimer()"}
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


def build_context(obj, output, placements, spec, *, tool, retail=None):
    record = validate_spec(spec)
    check(placements == {INPUT: START}, "Timer canonical linker placement differs")
    obj, output = Path(obj).absolute(), Path(output).absolute()
    check(obj.name == OBJECT and output.name == UNIT + ".elf" and obj.parent == output.parent
          and obj.resolve() == obj and output.resolve() == output, "Timer object or linked output path differs")
    original = ElfFile.load(str(obj))
    validate_object(original)
    if retail is not None:
        validate_retail(retail, spec, record)
    context = expand(record)
    binaries = {name: _binary(name) for name in ("gcc", "as", "ld")}
    dsos = _dsos(binaries["gcc"])
    check([{"name": p.name, "sha256": digest(p.read_bytes()), "size": p.stat().st_size} for p in dsos] == record["dsos"],
          "Timer pinned DSO bytes or order differs")
    for path in dsos:
        dso = ElfFile.load(str(path))
        check(dso.soname() == path.name and dso.e_type == ET_DYN and dso.e_machine == EM_ARM
              and dso.e_flags >> 24 in (4, 5), "Timer DSO SONAME or ABI differs")
    directory = Path(mkdtemp(prefix=UNIT + ".context-", dir=output.parent))
    check(directory.resolve() == directory, "Timer scratch directory differs")
    inputs = [obj, ROOT / SOURCE, ROOT / CONTEXT, ROOT / BASE, *binaries.values(), *dsos]
    if retail is not None and Path(retail.path).is_file():
        retail_path = Path(retail.path).resolve()
        check(retail_blob(retail_path) == retail.data, "Timer live retail input changed")
        inputs.append(retail_path)
    check(not output.exists() or all(not output.samefile(p) for p in inputs), "Timer linked output aliases a sealed input")
    hashes = _hashes(inputs)
    check(hashes[str(obj)] == digest(original.data)
          and hashes[str((ROOT / SOURCE).resolve())] == SOURCE_SHA
          and hashes[str((ROOT / CONTEXT).resolve())] == CONTEXT_SHA
          and hashes[str((ROOT / BASE).resolve())] == BASE_SHA, "Timer original or profile input changed")
    owned = directory / OBJECT
    with owned.open("xb") as handle:
        handle.write(original.data)
    hashes[str(owned)] = digest(original.data)
    sources = {}
    for role, (name, text) in render(context).items():
        raw = text.encode("ascii")
        check(record["artifacts"][role] == {"name": name, "size": len(raw), "sha256": digest(raw)},
              "Timer rendered context input differs")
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
              "Timer effective native command differs")
        commands.append(list(map(str, result.args)))
        _unchanged(hashes)
        return result

    for name in ("as", "ld"):
        version = invoke(name, "--version", capture_output=True, text=True).stdout.splitlines()
        check(version and re.search(r"\b2\.19(?:\D|$)", version[0]), f"Timer needs GNU binutils 2.19 for {name}")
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
        check(not list(relocations(ElfFile.load(str(path)))), "Timer context declarations allocate a relocation")
    fresh, link_map = directory / "linked.elf", directory / "context.map"
    invoke("ld", "-shared", "-Bsymbolic", "-L", dsos[0].parent, "-rpath-link", dsos[0].parent,
           "-T", sources["script"], "-Map", link_map.name, "-o", fresh, "early-context.o", *dsos,
           "global-seed.o", "import-seed.o", OBJECT, "late-context.o")
    linked = ElfFile.load(str(fresh))
    proof = validate_linked(linked, record, context, seeds, link_map.read_bytes())
    _unchanged(hashes)
    check(digest(fresh.read_bytes()) == proof["elf_sha256"] and digest(link_map.read_bytes()) == proof["map"]["sha256"],
          "Timer linked proof files changed")
    (directory / "provenance.json").write_text(json.dumps({"commands": commands, "proof": proof,
        "input_sha256": hashes, "retail_mode": "live" if retail is not None else "recorded_replay",
        "credit": ZERO}, indent=2) + "\n", encoding="utf-8")
    os.replace(fresh, output)
    published = ElfFile.load(str(output))
    check(published.data == linked.data, "Timer published image differs")
    return published

