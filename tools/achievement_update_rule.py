"""Verification for the isolated Miami AchievementManager::updateRule unit."""

from collections import Counter
import json
import os
from pathlib import Path
import re
import shutil
import struct
from tempfile import mkdtemp

from . import got_context, retail_got
from .character_onspawn_context import validate_seed_objects
from .elf import ElfFile, EM_ARM, ET_DYN, ET_REL, SHN_ABS
from .got_build import _binary, _dsos, _hashes, _metadata_object, _unchanged
from .nobits_globals import _same_typed
from .project import ROOT, assert_relocation_free, digest, relocations, select, symbol_bytes
from .statistics_constructor_context import canonical_sha
from .statistics_constructor_link import file_segment, map_proof, retail_branch
from .statistics_constructor_seeds import verify_linked_seeds
from .thumb_calls import retail_bindings

MODE = "miami_achievement_update_rule_v1"
PROFILE = "miami-achievement-update-rule-v1"
UNIT = "achievement-update-rule"
SELECTED = "_ZN18AchievementManager10updateRuleEi"
RULES = "_ZN18AchievementManager7s_rulesE"
SOURCE = "src/game/meta/AchievementUpdateRule.cpp"
HEADER = "src/game/meta/AchievementManager.h"
CONTEXT = "config/android-arm-achievement-update-rule-context.json"
BASE = "config/android-arm-got-context.json"
BASE_SHA = "baab7b462d46aa05c8fc2a81a9ea1c1a290045db199c8d177d6d806ac5672a80"
CANONICAL_SHA = "3b0ccce0f9ec072bec460f8bd0d9e38405c85d16ece45b933fabc7ad00f52fdb"
SOURCE_SHA = "1d8da97d952e60e9ed0199abb8eaf7c7287a1be636a46538d005cac82fc60e2d"
HEADER_SHA = "9266307a473c9cbdfe6b8e2b0295587bc508b29830a9db7a7ac9f2bd5643a62b"
CONTEXT_SHA = "e5ffe4bc37e9da9661a94c5adcabec39a9292166a36774b49febe008a2d7e361"
BODY_SHA = "8fe39cd4dc3a2b5ec91709870731de3e2335ab3d502cb2645e8ead5e25ddaca5"
RETAIL_SHA = "f411b720613153e56feb625f6c5298c00fc3d2b0c20502f676318b992d764f31"
SELECTED_ADDRESS = 0x2CD139
START = SELECTED_ADDRESS & ~1
SIZE = 104
INPUT = ".text." + SELECTED
OUTPUT = ".achievement_update_rule"
OBJECT = "../" + UNIT + ".o"
MAPPING = [("$t", 0), ("$d", 96)]
FLAGS = ("-O2", "-march=armv5te", "-mthumb", "-fPIC", "-ffunction-sections", "-fdata-sections",
         "-fno-exceptions", "-fno-unwind-tables", "-fno-asynchronous-unwind-tables", "-mtune=xscale")
EVALUATE = "_ZNK18AchievementManager12evaluateRuleERNS_15AchievementRuleE"
CHECK = "_ZN18AchievementManager16checkAchievementEi"
CALLS = {
    EVALUATE: {
        "address": "0x2ccc51", "size": 172,
        "sha256": "e1ad8e5b110bedadcb0fa5e16c6e410994643287d8dd5848fc6b54d84434aaee"},
    CHECK: {
        "address": "0x2cd0f5", "size": 68,
        "sha256": "47598f43e073397084dd4f2de5b189b50888d0a0c1a694cf158432b1f6382a68"},
}
ROLES = {
    30: (10, EVALUATE, b"\xff\xf7\xfe\xff"),
    78: (10, CHECK, b"\xff\xf7\xfe\xff"),
    96: (25, "_GLOBAL_OFFSET_TABLE_", b"\x4e\x00\x00\x00"),
    100: (26, RULES, bytes(4)),
}
COUNTERPARTS = (
    (12197, ["_ZN10AnimObjectC2Ev", "0x36306d", 44, 1, 2, 0, False]),
    (17046, ["_ZN10AnimObjectC1Ev", "0x363041", 44, 1, 2, 0, False]),
)
GOT_ADDR = 0x673B88
GOT_SLOT = 0x675760
STORAGE = 0xAA54A8
ZERO = {"code_bytes": 0, "data_bytes": 0, "complete_units": 0}
COMMON = ("got", "plt", "global_references", "plt_imports", "imports")
GOT_PROFILE = {**got_context.PROFILE, "name": PROFILE,
               "selected": {SELECTED: {"address": SELECTED_ADDRESS, "size": SIZE, "sha256": RETAIL_SHA}}}


def check(condition, message):
    if not condition:
        raise ValueError(message)


def validate_spec(spec, root=ROOT):
    raw = (root / CONTEXT).read_bytes()
    check(digest(raw) == CONTEXT_SHA and b"\r" not in raw, "Achievement pinned context differs")
    record = json.loads(raw)
    expected = {"source": SOURCE, "flags": list(FLAGS),
                "symbols": {SELECTED: {"kind": "code", "address": hex(SELECTED_ADDRESS)}},
                "external_functions": CALLS, "external_globals": record["external_globals"],
                "verification_mode": MODE, "context": CONTEXT, "context_sha256": CONTEXT_SHA}
    check(_same_typed(spec, expected), "Achievement closed unit specification differs")
    check(digest((root / SOURCE).read_bytes()) == SOURCE_SHA and digest((root / HEADER).read_bytes()) == HEADER_SHA,
          "Achievement source or shared ABI declaration differs")
    return record


def validate_unit_record(spec, runtime, record):
    expected = {"origin": "game", "section": ".text", "size": SIZE, "sha256": RETAIL_SHA,
                "verification": "got_linked_code", "external_functions": CALLS,
                "external_globals": record["external_globals"], "context_profile": PROFILE,
                "context_sha256": spec["context_sha256"]}
    check(_same_typed(runtime, expected), "Achievement verification record differs")
    return CALLS


def expand(record, root=ROOT):
    raw = (root / BASE).read_bytes()
    check(digest(raw) == BASE_SHA, "Achievement shared GOT record differs")
    base = json.loads(raw)
    check(base["retail"] == record["retail"] and base["dsos"] == record["dsos"]
          and base["context_symbol_fields"] == retail_got.SYMBOL_FIELDS, "Achievement shared GOT identity differs")
    rows = [row for row in base["context_symbols"] if row[0] != SELECTED]
    check(len(rows) == len(base["context_symbols"]) - 1, "Achievement must exclude its only selected definition")
    for index, row in COUNTERPARTS:
        rows.insert(index, row)
    check(canonical_sha(rows) == record["declarations_sha256"], "Achievement absolute declaration order differs")
    return {**{key: base[key] for key in COMMON}, "context_symbols": rows,
            "context_symbol_fields": retail_got.SYMBOL_FIELDS, "schema_version": 1,
            "credit": ZERO, "profile": PROFILE, "retail": record["retail"]}


def validate_mapping(elf, section, start):
    rows = [(s.name, s.st_value - start, s.st_size, s.st_info, s.st_other)
            for s in elf.defined_symbols(".symtab") if s.st_shndx == section.index
            and s.name.startswith(("$a", "$t", "$d")) and start <= s.st_value < start + SIZE]
    check(rows == [(name, offset, 0, 0, 0) for name, offset in MAPPING], "Achievement Thumb/data mapping differs")


def validate_object(elf):
    check((elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000),
          "Achievement compiler object requires ARM EABI5 ET_REL")
    selected = select(elf, SELECTED, 1, kind="code")
    section = elf.sections[selected.st_shndx]
    check((selected.st_size, selected.st_info, selected.st_other) == (SIZE, 0x12, 0)
          and (section.name, section.sh_type, section.sh_flags, section.sh_addr, section.sh_size,
               section.sh_addralign, section.sh_entsize) == (INPUT, 1, 6, 0, SIZE, 4, 0)
          and [s for s in elf.sections if s.is_alloc and s.sh_size] == [section],
          "Achievement original code section or allocated extent differs")
    symbols = [s for s in elf.symbols if s.table == ".symtab"]
    defined = [s for s in symbols if s.st_bind and not s.is_undefined]
    undefined = [s for s in symbols if s.st_bind and s.is_undefined]
    check(defined == [selected] and [s.name for s in symbols if s.st_type == 4] == [Path(SOURCE).name]
          and Counter(s.name for s in undefined) == Counter(role[1] for role in ROLES.values())
          and all((s.st_value, s.st_size, s.st_info, s.st_other) == (0, 0, 0x10, 0) for s in undefined),
          "Achievement compiler source or symbol ownership differs")
    validate_mapping(elf, section, 0)
    sites = list(relocations(elf))
    rel_sections = [s for s in elf.sections if s.sh_type == 9 and s.sh_info == section.index]
    check(len(rel_sections) == 1 and (rel_sections[0].name, rel_sections[0].sh_size,
                                    rel_sections[0].sh_entsize) == (".rel" + INPUT, 32, 8)
          and Counter(r.location for r in sites) == Counter(ROLES.keys()), "Achievement REL inventory differs")
    body = symbol_bytes(elf, selected)
    for site in sites:
        kind, name, word = ROLES[site.location]
        target = symbols[site.symbol_index]
        check(target in undefined and target.name == name and
              (site.section, site.type_id, site.target_section, site.symbol_table, site.overlap_width, site.addend)
              == (".rel" + INPUT, kind, section.index, ".symtab", 4, None)
              and body[site.location:site.location + 4] == word, "Achievement canonical REL role differs")
    check(digest(body) == BODY_SHA, "Achievement compiler body bytes differ")
    return selected


def program_headers(elf):
    offset, = struct.unpack_from("<I", elf.data, 28)
    size, count = struct.unpack_from("<HH", elf.data, 42)
    check(size == 32 and 0 < count and offset + size * count <= len(elf.data),
          "Invalid Achievement program table")
    return [struct.unpack_from("<8I", elf.data, offset + index * size) for index in range(count)]


def exact_file_load(elf, section, flags):
    coverage = file_segment(elf, section, flags)
    _, offset, _, _, file_size, mem_size, access, align = (int(v, 16) for v in coverage["program_header"])
    check(access == flags and file_size <= mem_size and offset + file_size <= len(elf.data)
          and align & (align - 1) == 0, "Achievement LOAD permissions, extent or alignment differs")
    return coverage


def validate_retail(elf, spec, record):
    check(digest(elf.data) == record["retail"]["sha256"]
          and elf.needed_libraries() == [row["name"] for row in record["dsos"]]
          and retail_bindings(elf, spec) == CALLS, "Achievement live image or native calls differ")
    expanded = expand(record)
    check(retail_got._inventory_tables(elf) == tuple(expanded[k] for k in COMMON),
          "Achievement live GOT and PLT differ")
    selected = select(elf, SELECTED, SELECTED_ADDRESS, kind="code")
    text = elf.sections[selected.st_shndx]
    assert_relocation_free(elf, selected)
    check(text.name == ".text" and text.sh_flags == 6 and selected.st_size == SIZE
          and digest(symbol_bytes(elf, selected)) == RETAIL_SHA, "Achievement live Thumb bytes differ")
    validate_mapping(elf, text, START)
    exact_file_load(elf, text, 5)
    identity = record["external_globals"][RULES]
    storage = select(elf, RULES, STORAGE, kind="data")
    bss = elf.sections[storage.st_shndx]
    load = [ph for ph in program_headers(elf) if ph[0] == 1
            and ph[2] < STORAGE + 4 and STORAGE < ph[2] + ph[5]]
    check((storage.st_size, storage.st_info, storage.st_other) == (4, 0x11, 0)
          and (bss.name, bss.sh_type, bss.sh_flags, bss.sh_addr, bss.sh_size, bss.sh_addralign)
          == (".bss", 8, 3, 0x681050, 4593584, 8)
          and bss.sh_addr <= STORAGE < STORAGE + 4 <= bss.sh_addr + bss.sh_size
          and len(load) == 1 and load[0][6] == 6 and load[0][2] + load[0][4] <= STORAGE
          and STORAGE + 4 <= load[0][2] + load[0][5]
          and digest(struct.pack("<8I", *load[0])) == identity["storage"]["load_header_sha256"]
          and not retail_got.normalize_relocations(elf, STORAGE, 4), "Achievement original NOBITS identity differs")
    return record


def validate_dynamic(elf):
    dynamic, got, plt, rel, jump, dynsym, dynstr, hash_ = (elf.section(name) for name in
        (".dynamic", ".got", ".plt", ".rel.dyn", ".rel.plt", ".dynsym", ".dynstr", ".hash"))
    check((dynamic.sh_type, dynamic.sh_flags, dynamic.sh_addr, dynamic.sh_entsize, dynamic.sh_link) ==
          (6, 3, 0x673AA0, 8, dynstr.index)
          and rel.sh_link == jump.sh_link == dynsym.index and jump.sh_info == plt.index
          and dynsym.sh_link == dynstr.index and hash_.sh_link == dynsym.index
          and (rel.sh_type, jump.sh_type, rel.sh_entsize, jump.sh_entsize, dynsym.sh_entsize) == (9, 9, 8, 8, 16)
          and (rel.sh_size, jump.sh_size) == (3194 * 8, 303 * 8)
          and rel.sh_addr + rel.sh_size == jump.sh_addr, "Achievement dynamic tables differ")
    check([p for p in program_headers(elf) if p[0] == 2] ==
          [(2, dynamic.sh_offset, dynamic.sh_addr, dynamic.sh_addr, dynamic.sh_size, dynamic.sh_size, 6, 4)],
          "Achievement PT_DYNAMIC does not describe .dynamic")
    tags = list(elf.dynamic_entries())
    expected = {2: jump.sh_size, 3: got.sh_addr, 4: hash_.sh_addr, 5: dynstr.sh_addr, 6: dynsym.sh_addr,
                10: dynstr.sh_size, 11: 16, 16: 0, 17: rel.sh_addr, 18: rel.sh_size, 19: 8, 20: 17, 23: jump.sh_addr}
    check(all([v for t, v in tags if t == key] == [value] for key, value in expected.items())
          and tags[-1:] == [(0, 0)] and not any(t in {7, 8, 9, 22} for t, _ in tags),
          "Achievement runtime dynamic tag or pointer differs")
    relative = [v for t, v in tags if t == 0x6FFFFFFA]
    check(relative in ([], [3187]), "Achievement DT_RELCOUNT differs")
    if relative:
        info = [value for _, value in struct.iter_unpack("<II", elf.read_at(rel.sh_addr, rel.sh_size))]
        check(info[:3187] == [23] * 3187 and all(value & 255 == 21 for value in info[3187:]),
              "Achievement DT_RELCOUNT does not delimit the RELATIVE prefix")


def validate_consumers(elf, body):
    for off, name in ((30, ROLES[30][1]), (78, ROLES[78][1])):
        binding = CALLS[name]
        helper, = [s for s in elf.defined_symbols(".symtab") if s.name == name]
        target = int(binding["address"], 16)
        check((helper.st_shndx, helper.st_value, helper.st_size, helper.st_info, helper.st_other)
              == (SHN_ABS, target, binding["size"], 0x12, 0)
              and retail_branch(body, off, START + off, "bl") == target & ~1,
              "Achievement direct Thumb binding differs")
    for off, literal, reg in ((8, 96, 5), (10, 100, 2)):
        ldr, = struct.unpack_from("<H", body, off)
        check(ldr & 0xFF00 == 0x4800 | reg << 8
              and ((START + off + 4) & ~3) + (ldr & 255) * 4 == START + literal,
              "Achievement GOT literal consumer differs")
    consumers = ((14, 0x447D), (16, 0x58AC), (22, 0x6821), (26, 0x4690),
                 (38, 0x6822), (60, 0x4642), (62, 0x58AB), (64, 0x681B))
    check(all(struct.unpack_from("<H", body, offset) == (encoding,) for offset, encoding in consumers),
          "Achievement GOT register/storage chain differs")
    base, relative = struct.unpack_from("<II", body, 96)
    check(START + 18 + base == GOT_ADDR and GOT_ADDR + relative == GOT_SLOT
          and elf.read_at(GOT_SLOT, 4) == struct.pack("<I", STORAGE),
          "Achievement GOT slot does not resolve the pinned storage")
    check(not any(p[0] == 1 and p[2] < STORAGE + 4 and STORAGE < p[2] + p[5]
                  for p in program_headers(elf)), "Achievement linked image adds rules storage")


def validate_linked(elf, record, context, seeds, map_raw):
    check(elf.needed_libraries() == [row["name"] for row in record["dsos"]], "Achievement linked DSO order differs")
    selected = select(elf, SELECTED, SELECTED_ADDRESS, kind="code")
    got_context._validate_linked_context(elf, context, [selected], profile=GOT_PROFILE)
    expected_sections = (OUTPUT, ".plt", ".dynamic", ".got", ".seeds", ".hash", ".dynsym",
                         ".dynstr", ".rel.dyn", ".rel.plt")
    sections = [s for s in elf.sections if s.is_alloc and s.sh_size]
    check(Counter(s.name for s in sections) == Counter(expected_sections),
          "Achievement unexpected allocated output section")
    regions = {}
    previous_end = 0
    for section in sorted(sections, key=lambda s: s.sh_addr):
        check(section.sh_addr >= previous_end, "Achievement allocated output sections overlap")
        previous_end = section.sh_addr + section.sh_size
        regions[section.name] = exact_file_load(elf, section, 5 if section.is_exec else 6 if section.sh_flags & 1 else 4)
    section = elf.sections[selected.st_shndx]
    body = symbol_bytes(elf, selected)
    public = [s for s in elf.defined_symbols(".dynsym") if s.name == SELECTED]
    check((section.name, section.sh_addr, section.sh_type, section.sh_flags, section.sh_size, section.sh_addralign)
          == (OUTPUT, START, 1, 6, SIZE, 4) and selected.st_value == SELECTED_ADDRESS
          and (selected.st_size, selected.st_info, selected.st_other) == (SIZE, 0x12, 0)
          and len(public) == 1 and
          (public[0].st_value, public[0].st_size, public[0].st_info, public[0].st_other, public[0].st_shndx)
          == (SELECTED_ADDRESS, SIZE, 0x12, 0, section.index)
          and digest(body) == RETAIL_SHA, "Achievement selected linked extent differs")
    validate_mapping(elf, section, START)
    check(len(list(relocations(elf))) == GOT_PROFILE["relocations"], "Achievement relocation outside the proven GOT")
    validate_dynamic(elf)
    validate_consumers(elf, body)
    seed_proof = verify_linked_seeds(elf, seeds, context)
    placement = {"output": OUTPUT, "input": INPUT, "owner": OBJECT, "address": START, "size": SIZE,
                 "display": "AchievementManager::updateRule(int)", "kind": "code"}
    return {"elf_sha256": digest(elf.data), "selected_sha256": digest(body), "loads": regions,
            "map": map_proof(map_raw, [placement], seeds, elf), "seed_proof": seed_proof, "credit": ZERO}


def render(context):
    sources = retail_got._render_sources(context)
    lines = ["SECTIONS {",
             " .plt 0x27e3c8 : { *(.plt) }",
             f' {OUTPUT} 0x{START:x} : {{ "{OBJECT}"({INPUT}) }}',
             " .dynamic 0x673aa0 : { *(.dynamic) }",
             " .got 0x673b88 : { *(.got.plt) *(.got) }",
             " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }",
             " .hash 0xc00000 : { *(.hash) }",
             " .dynsym : { *(.dynsym) }", " .dynstr : { *(.dynstr) }",
             " .rel.dyn : { *(.rel.dyn) *(.rel.got) }", " .rel.plt : { *(.rel.plt) }", "}", ""]
    return {**sources, "script": ("context.ld", "\n".join(lines))}


def build_context(obj, output, spec, *, tool, retail=None):
    record = validate_spec(spec)
    obj, output = Path(obj).absolute(), Path(output).absolute()
    check(obj.name == UNIT + ".o" and output.name == UNIT + ".elf" and obj.parent == output.parent
          and not obj.is_symlink() and not output.is_symlink(), "Achievement object/link paths differ")
    original = ElfFile.load(str(obj))
    validate_object(original)
    if retail is not None:
        validate_retail(retail, spec, record)
    context = expand(record)
    tools = {name: _binary(name) for name in ("gcc", "as", "ld")}
    dsos = _dsos(tools["gcc"])
    check([{"name": p.name, "sha256": digest(p.read_bytes()), "size": p.stat().st_size} for p in dsos] == record["dsos"],
          "Achievement DSO replay pins or order differ")
    for path in dsos:
        dso = ElfFile.load(str(path))
        check(dso.soname() == path.name and dso.e_machine == EM_ARM and dso.e_type == ET_DYN
              and dso.e_flags >> 24 in (4, 5), "Achievement DSO header or SONAME differs")
    directory = Path(mkdtemp(prefix=UNIT + ".context-", dir=output.parent))
    check(directory.resolve() == directory and (directory / OBJECT).resolve() == obj,
          "Achievement context directory is not canonical")
    inputs = [obj, ROOT / SOURCE, ROOT / HEADER, ROOT / CONTEXT, ROOT / BASE, *tools.values(), *dsos]
    check(not output.exists() or all(not output.samefile(p) for p in inputs), "Achievement linked output aliases input")
    hashes = _hashes(inputs)
    check(hashes[str(obj)] == digest(original.data)
          and hashes[str((ROOT / SOURCE).resolve())] == SOURCE_SHA
          and hashes[str((ROOT / HEADER).resolve())] == HEADER_SHA
          and hashes[str((ROOT / CONTEXT).resolve())] == CONTEXT_SHA
          and hashes[str((ROOT / BASE).resolve())] == BASE_SHA, "Achievement link inputs changed")
    sources = {}
    for role, (name, contents) in render(context).items():
        raw = contents.encode("ascii")
        check(record["artifacts"][role] == {"name": name, "size": len(raw), "sha256": digest(raw)},
              "Achievement rendered link input differs")
        path = directory / name
        path.write_bytes(raw)
        sources[role] = path
    hashes.update(_hashes(sources.values()))
    commands = []

    def invoke(name, *args, **kwargs):
        _unchanged(hashes)
        result = tool(name, *args, cwd=directory, **kwargs)
        check(result.returncode == 0 and list(map(str, result.args[1:])) == list(map(str, args))
              and Path(shutil.which(result.args[0]) or result.args[0]).resolve() == tools[name],
              "Achievement native command differs")
        commands.append(list(map(str, result.args)))
        _unchanged(hashes)
        return result

    for name in ("as", "ld"):
        version = invoke(name, "--version", capture_output=True, text=True).stdout.splitlines()
        check(version and re.search(r"\b2\.19(?:\D|$)", version[0]), f"Achievement expected GNU binutils 2.19 for {name}")
    seeds = {}
    for role in ("global_source", "import_source"):
        name = sources[role].with_suffix(".o").name
        invoke("gcc", *retail_got.HARNESS_FLAGS, "-c", sources[role], "-o", name)
        path = directory / name
        hashes.update(_hashes([path]))
        seeds[name] = ElfFile.load(str(path))
    validate_seed_objects(*seeds.values())
    got_names = {row["name"] for row in context["global_references"]}
    for role, late in (("early_metadata", False), ("late_metadata", True)):
        name = sources[role].with_suffix(".o").name
        invoke("as", "-march=armv5te", "-meabi=5", "-o", name, sources[role])
        path = directory / name
        hashes.update(_hashes([path]))
        expected = [row for row in context["context_symbols"] if (row[0] in got_names) == late]
        _metadata_object(path, expected)
        check(not list(relocations(ElfFile.load(str(path)))), "Achievement metadata allocates relocations")
    fresh = directory / "linked.elf"
    output_map = directory / "context.map"
    invoke("ld", "-shared", "-Bsymbolic", "-L", dsos[0].parent, "-rpath-link", dsos[0].parent,
           "-T", sources["script"], "-Map", output_map.name, "-o", fresh, "early-context.o", *dsos,
           *seeds.keys(), OBJECT, "late-context.o")
    linked = ElfFile.load(str(fresh))
    proof = validate_linked(linked, record, context, seeds, output_map.read_bytes())
    _unchanged(hashes)
    check(digest(fresh.read_bytes()) == proof["elf_sha256"]
          and digest(output_map.read_bytes()) == proof["map"]["sha256"], "Achievement link proof files changed")
    (directory / "provenance.json").write_text(json.dumps({"commands": commands, "proof": proof,
        "input_sha256": hashes, "retail_mode": "live" if retail is not None else "recorded_replay",
        "credit": ZERO}, indent=2) + "\n", encoding="utf-8")
    os.replace(fresh, output)
    published = ElfFile.load(str(output))
    check(published.data == linked.data, "Achievement published linked image differs")
    return published
