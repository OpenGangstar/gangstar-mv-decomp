"""Closed original-address verification for the Miami WarmUp family.

got-tools-v3.7.3: the closed profile accepts exactly the pinned variants in VARIANTS. The original
variant selects all three WarmUp methods. The Item+NPC variant lets Vehicle::WarmUp leave the family,
to be verified inside the Vehicle.cpp TU unit as an ordinary miami_tu_v1 function. Each variant pins
its own canonical source and context SHA-256; every byte, relocation and link check is unchanged and
runs over the variant's members.
"""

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
from .character_onspawn_context import validate_seed_objects
from .elf import ElfFile, EM_ARM, ET_DYN, ET_REL, SHN_ABS
from .got_build import _binary, _dsos, _hashes, _metadata_object, _unchanged
from .initialized_mutable_globals import describe_global, validate_descriptor
from .nobits_globals import _same_typed
from .project import ROOT, assert_relocation_free, digest, relocations, retail_blob, select, symbol_bytes
from .statistics_constructor_context import canonical_sha
from .statistics_constructor_link import map_proof, typed
from .statistics_constructor_seeds import verify_linked_seeds
from .thumb_calls import retail_bindings

MODE = "miami_warmup_family_v1"
PROFILE = "miami-warmup-family-v1"
UNIT = "warmup-family"
SOURCE = "src/game/world/WarmUpFamily.cpp"
CONTEXT = "config/android-arm-warmup-family-context.json"
BASE = "config/android-arm-got-context.json"
BASE_SHA = "baab7b462d46aa05c8fc2a81a9ea1c1a290045db199c8d177d6d806ac5672a80"
OBJECT = "../" + UNIT + ".o"
SIZE = 52
TABLE = "_ZN11LevelObject12s_nodePoolIDE"
STORAGE = 0x6773F8
SLOT = 0x6759FC
GOT = 0x673B88
ZERO = {"code_bytes": 0, "data_bytes": 0, "complete_units": 0}
COMMON = ("got", "plt", "global_references", "plt_imports", "imports")
FLAGS = ("-O2", "-march=armv5te", "-mthumb", "-fPIC", "-ffunction-sections", "-fdata-sections",
         "-fno-exceptions", "-fno-unwind-tables", "-fno-asynchronous-unwind-tables", "-mtune=xscale",
         "-fno-strict-aliasing")
# Every method the family profile may verify (also the report-area table of bytematch).
SELECTED = {
    "_ZN4Item6WarmUpEv": ("Item", 0x3227F5, 2),
    "_ZN3NPC6WarmUpEv": ("NPC", 0x326571, 9),
    "_ZN7Vehicle6WarmUpEv": ("Vehicle", 0x348A09, 17),
}
# Methods that may only be verified here. Vehicle::WarmUp may instead be selected by a TU unit.
REQUIRED = ("_ZN4Item6WarmUpEv", "_ZN3NPC6WarmUpEv")
REPORT_AREAS = {
    "_ZN4Item6WarmUpEv": "meta",
    "_ZN3NPC6WarmUpEv": "ai",
    "_ZN7Vehicle6WarmUpEv": "vehicles",
}
BASE_WARMUP = "_ZN11LevelObject6WarmUpEv"
INSTANCE = "_ZN16SceneNodeManager11getInstanceEv"
MANAGE = "_ZN16SceneNodeManager6manageEiP11LevelObjecti"
ROLES = {
    6: (10, BASE_WARMUP, "fff7feff"), 26: (10, INSTANCE, "fff7feff"),
    38: (10, MANAGE, "fff7feff"), 44: (25, "_GLOBAL_OFFSET_TABLE_", "1c000000"),
    48: (26, TABLE, "00000000"),
}
ANIM_C2 = ["_ZN10AnimObjectC2Ev", "0x36306d", 44, 1, 2, 0, False]
ANIM_C1 = ["_ZN10AnimObjectC1Ev", "0x363041", 44, 1, 2, 0, False]
# Context digest -> members (in order), canonical source digest and the positions at which the
# omitted AnimObject constructors are restored. Vehicle::WarmUp's retail declaration row precedes
# both positions, so keeping it as a declaration shifts them by one.
VARIANTS = {
    "f08bedda8927f507d1768690b71adc0716c7dc32c19970944153c631dd3dfe20": {
        "members": ("_ZN4Item6WarmUpEv", "_ZN3NPC6WarmUpEv", "_ZN7Vehicle6WarmUpEv"),
        "source_sha256": "c3562887a857d5fba508e490da02a2bd0cfc838684160dfcb88d45faaab6ced3",
        "counterparts": ((12196, ANIM_C2), (17044, ANIM_C1)),
    },
    "6b33462dd9712b56457c74d135fbdb9dc31d1f4c11e5ac2b59229239f54ec4d0": {
        "members": ("_ZN4Item6WarmUpEv", "_ZN3NPC6WarmUpEv"),
        "source_sha256": "9d51d709aa395088295829e8170fb30df1d1899f87955f755c85e953db3ef73d",
        "counterparts": ((12197, ANIM_C2), (17045, ANIM_C1)),
    },
}


def variant(record):
    """The pinned variant whose members the record selects."""
    members = tuple(record["selected"])
    found = [entry for entry in VARIANTS.values() if entry["members"] == members]
    require(len(found) == 1, "WarmUp family members are not a pinned variant")
    return found[0]


def members(record):
    return variant(record)["members"]


def family_set_allowed(names):
    """For build.verification_mode: the selected family methods form a pinned variant."""
    return any(set(entry["members"]) == set(names) for entry in VARIANTS.values())


def require(condition, message):
    if not condition:
        raise ValueError(message)


def read_manifest(spec, root=ROOT):
    raw = (root / CONTEXT).read_bytes()
    pinned = VARIANTS.get(digest(raw))
    require(pinned is not None and b"\r" not in raw, "WarmUp versioned context differs")
    record = json.loads(raw)
    require(tuple(record["selected"]) == pinned["members"], "WarmUp versioned context differs")
    chosen = pinned["members"]
    symbols = {name: {"kind": "code", "address": hex(SELECTED[name][1])} for name in chosen}
    expected = {"source": SOURCE, "flags": list(FLAGS), "symbols": symbols,
                "external_functions": record["external_functions"], "external_globals": record["external_globals"],
                "verification_mode": MODE, "context": CONTEXT, "context_sha256": digest(raw)}
    require(_same_typed(spec, expected) and list(spec["symbols"]) == list(chosen)
            and _same_typed(record["schema_version"], 1) and record["profile"] == PROFILE
            and record["anchor_sha256"] == BASE_SHA and _same_typed(record["credit"], ZERO)
            and list(record["selected"]) == list(chosen)
            and set(record["external_functions"]) == {BASE_WARMUP, INSTANCE, MANAGE}
            and set(record["external_globals"]) == {TABLE}, "WarmUp closed unit specification differs")
    validate_descriptor(TABLE, record["external_globals"][TABLE])
    require(digest((root / SOURCE).read_bytes()) == pinned["source_sha256"], "WarmUp canonical source bytes differ")
    return record


def check_record(spec, runtime, record):
    allowed = {"origin": "game", "section": ".text", "size": SIZE, "verification": "got_linked_code",
               "external_globals": record["external_globals"], "external_functions": record["external_functions"],
               "context_sha256": spec["context_sha256"], "context_profile": PROFILE}
    require(set(runtime) == set(allowed) | {"sha256"}
            and all(_same_typed(runtime[key], value) for key, value in allowed.items())
            and runtime["sha256"] in {info["retail_sha256"] for info in record["selected"].values()},
            "WarmUp verification record differs")
    return record["external_functions"]


def expand(record, root=ROOT):
    raw = (root / BASE).read_bytes()
    require(digest(raw) == BASE_SHA, "WarmUp shared GOT anchor differs")
    base = json.loads(raw)
    require(base["retail"] == record["retail"] and base["dsos"] == record["dsos"]
            and base["context_symbol_fields"] == retail_got.SYMBOL_FIELDS, "WarmUp shared context identity differs")
    chosen = members(record)
    rows = [row for row in base["context_symbols"] if row[0] not in chosen]
    require(len(rows) == len(base["context_symbols"]) - len(chosen), "WarmUp declaration exclusions differ")
    for index, row in variant(record)["counterparts"]:
        rows.insert(index, row)
    require(canonical_sha(rows) == record["declarations_sha256"], "WarmUp absolute declaration order differs")
    return {**{key: base[key] for key in COMMON}, "schema_version": 1, "profile": PROFILE, "credit": ZERO,
            "retail": record["retail"], "context_symbols": rows, "context_symbol_fields": retail_got.SYMBOL_FIELDS}


def placements(record):
    return [{"symbol": name, "input": ".text." + name, "output": f".{label.lower()}_warmup",
             "owner": OBJECT, "address": address & ~1, "size": SIZE, "kind": "code",
             "display": f"{label}::WarmUp()", "category": category,
             "sha256": record["selected"][name]["retail_sha256"]}
            for name, (label, address, category) in ((n, SELECTED[n]) for n in members(record))]


def mapping(elf, section, start):
    return [(s.st_value - start, s.name, s.st_size, s.st_info, s.st_other)
            for s in elf.defined_symbols(".symtab") if s.st_shndx == section.index
            and s.name.startswith(("$a", "$d", "$t")) and start <= s.st_value < start + SIZE]


def validate_mapping(elf, section, start):
    require(mapping(elf, section, start) == [(0, "$t", 0, 0, 0), (44, "$d", 0, 0, 0)],
            "WarmUp Thumb/data mapping differs")


def validate_object(elf, record):
    require((elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000),
            "WarmUp compiler object requires ARM EABI5 ET_REL")
    symbols = [s for s in elf.symbols if s.table == ".symtab"]
    allocated = {s.index for s in elf.sections if s.is_alloc and s.sh_size}
    defined = [s for s in symbols if s.st_bind and not s.is_undefined]
    imports = [s for s in symbols if s.st_bind and s.is_undefined]
    chosen = members(record)
    require(Counter(s.name for s in defined) == Counter(chosen)
            and Counter(s.name for s in imports) == Counter(r[1] for r in ROLES.values())
            and all((s.st_value, s.st_size, s.st_info, s.st_other, s.st_shndx) == (0, 0, 0x10, 0, 0) for s in imports)
            and [s.name for s in symbols if s.st_type == 4] == [Path(SOURCE).name],
            "WarmUp compiler symbol ownership differs")
    all_rels = list(relocations(elf))
    sections = set()
    for row in placements(record):
        name = row["symbol"]
        symbol = select(elf, name, 1, kind="code")
        section = elf.sections[symbol.st_shndx]
        require((symbol.st_size, symbol.st_info, symbol.st_other) == (SIZE, 18, 0)
                and (section.name, section.sh_type, section.sh_flags, section.sh_addr, section.sh_size,
                     section.sh_addralign, section.sh_entsize) == (row["input"], 1, 6, 0, SIZE, 4, 0),
                "WarmUp original section or selected extent differs")
        validate_mapping(elf, section, 0)
        sections.add(section.index)
        rel_name = ".rel" + section.name
        rela = [s for s in elf.sections if s.sh_type == 9 and s.sh_info == section.index]
        sites = [r for r in all_rels if r.target_section == section.index]
        require(len(rela) == 1 and (rela[0].name, rela[0].sh_size, rela[0].sh_entsize) == (rel_name, 40, 8)
                and Counter(r.location for r in sites) == Counter(ROLES.keys()), "WarmUp original REL sites differ")
        body = symbol_bytes(elf, symbol)
        for site in sites:
            role = ROLES[site.location]
            target = symbols[site.symbol_index]
            word = body[site.location:site.location + 4].hex()
            require((site.type_id, target.name, word) == role and target in imports
                    and (site.section, site.symbol_table, site.addend, site.overlap_width) == (rel_name, ".symtab", None, 4),
                    "WarmUp canonical original REL role differs")
        require(digest(body) == record["selected"][name]["object_body_sha256"],
                "WarmUp complete original compiler body differs")
    require(allocated == sections and len(sections) == len(chosen) and len(all_rels) == 5 * len(chosen),
            "WarmUp allocated extent or total relocation inventory differs")


def validate_retail(elf, spec, record, root=ROOT):
    require(digest(elf.data) == record["retail"]["sha256"]
            and elf.needed_libraries() == [row["name"] for row in record["dsos"]]
            and retail_bindings(elf, spec) == record["external_functions"],
            "WarmUp live retail image, dependency order or native Thumb identity differs")
    expected = expand(record, root)
    require(retail_got._inventory_tables(elf) == tuple(expected[k] for k in COMMON)
            and describe_global(elf, TABLE) == record["external_globals"][TABLE],
            "WarmUp live GOT/PLT or initialized mutable storage differs")
    sites = [r for r in relocations(elf) if r.location == SLOT]
    require(len(sites) == 1 and (sites[0].type_id, sites[0].symbol_index, sites[0].section, sites[0].addend)
            == (23, 0, ".rel.dyn", None) and elf.read_at(SLOT, 4) == struct.pack("<I", STORAGE),
            "WarmUp original initialized storage slot differs")
    for row in placements(record):
        symbol = select(elf, row["symbol"], row["address"] | 1, kind="code")
        section = elf.sections[symbol.st_shndx]
        assert_relocation_free(elf, symbol)
        require(section.name == ".text" and section.sh_flags == 6 and symbol.st_size == SIZE
                and digest(symbol_bytes(elf, symbol)) == row["sha256"], "WarmUp live selected body differs")
        validate_mapping(elf, section, row["address"])
        exact_file_load(elf, section, 5)
    return record


def validate_consumers(elf, body, row, helpers):
    start = row["address"]
    for offset, (kind, target, _) in ROLES.items():
        if kind == 10:
            width, opcode, branch = direct_branch(body, offset, start + offset, "thumb")
            require((width, opcode, branch) == (4, 0xF000D000, int(helpers[target]["address"], 16) & ~1),
                    "WarmUp linked direct helper destination differs")
    for offset, literal, register in ((2, 44, 4), (10, 48, 3)):
        ldr, = struct.unpack_from("<H", body, offset)
        require(ldr & 0xFF00 == 0x4800 | register << 8
                and ((start + offset + 4) & ~3) + (ldr & 255) * 4 == start + literal,
                "WarmUp linked literal LDR differs")
    relative, offset = struct.unpack_from("<II", body, 44)
    require(start + 16 + relative == GOT and GOT + offset == SLOT
            and elf.read_at(SLOT, 4) == struct.pack("<I", STORAGE)
            and body[12:14] == bytes.fromhex("7c44") and body[16:24] == bytes.fromhex("e458ab5de35cff2b")
            and body[30:36] == bytes.fromhex("ab5d2a1ce15c")
            and struct.unpack_from("<H", body, 36) == (0x2300 | row["category"],),
            "WarmUp resolved GOT, sentinel, post-call reload or category differs")


def validate_linked(elf, record, context, seeds, map_raw):
    positioned = placements(record)
    entries = {p["symbol"]: {"address": p["address"] | 1, "size": SIZE, "sha256": p["sha256"]} for p in positioned}
    profile = {**got_context.PROFILE, "name": PROFILE, "selected": entries}
    symbols = [select(elf, n, row["address"], kind="code") for n, row in entries.items()]
    require(elf.needed_libraries() == [item["name"] for item in record["dsos"]], "WarmUp linked DSO order differs")
    got_context._validate_linked_context(elf, context, symbols, profile=profile)
    require(len(list(relocations(elf))) == profile["relocations"], "WarmUp relocation lies outside the proven GOT")
    validate_dynamic(elf)
    allocated = [s for s in elf.sections if s.is_alloc and s.sh_size]
    expected_names = {p["output"] for p in positioned} | {".plt", ".dynamic", ".got", ".seeds", ".hash",
                                                          ".dynsym", ".dynstr", ".rel.dyn", ".rel.plt"}
    require(Counter(s.name for s in allocated) == Counter(expected_names), "WarmUp linked allocation inventory differs")
    for key in ("sh_addr", "sh_offset"):
        spans = sorted((getattr(s, key), getattr(s, key) + s.sh_size) for s in allocated)
        require(all(left[1] <= right[0] for left, right in zip(spans, spans[1:])), "WarmUp linked allocations overlap")
    loads = {s.name: exact_file_load(elf, s, 5 if s.is_exec else 6 if s.sh_flags & 1 else 4) for s in allocated}
    table_symbols = [s for s in elf.symbols if s.name == TABLE and s.table in (".symtab", ".dynsym")]
    require(len(table_symbols) == 2 and {s.table for s in table_symbols} == {".symtab", ".dynsym"}
            and all((s.st_value, s.st_size, s.st_info, s.st_other, s.st_shndx) == (STORAGE, 256, 17, 0, SHN_ABS)
                    for s in table_symbols)
            and not any(p[0] == 1 and p[2] < STORAGE + 256 and STORAGE < p[2] + p[5] for p in program_headers(elf)),
            "WarmUp link does not preserve the original initialized ABS table identity")
    helpers = record["external_functions"]
    for name, row in helpers.items():
        matches = [s for s in elf.symbols if s.name == name and s.table in (".symtab", ".dynsym")]
        require(len(matches) == 2 and {s.table for s in matches} == {".symtab", ".dynsym"}
                and all((s.st_value, s.st_size, s.st_info, s.st_other, s.st_shndx) ==
                        (int(row["address"], 16), row["size"], 18, 0, SHN_ABS) for s in matches),
                "WarmUp linked original Thumb helper identity differs")
    for row, symbol in zip(positioned, symbols, strict=True):
        section = elf.sections[symbol.st_shndx]
        dynamic = [s for s in elf.defined_symbols(".dynsym") if s.name == symbol.name]
        require((section.name, section.sh_addr, section.sh_type, section.sh_flags, section.sh_size,
                 section.sh_addralign) == (row["output"], row["address"], 1, 6, SIZE, 4)
                and len(dynamic) == 1 and typed(dynamic[0]) == typed(symbol) and dynamic[0].st_shndx == section.index,
                "WarmUp linked selected section or export differs")
        assert_relocation_free(elf, symbol)
        validate_mapping(elf, section, row["address"])
        validate_consumers(elf, symbol_bytes(elf, symbol), row, helpers)
    return {"elf_sha256": digest(elf.data), "loads": loads, "seed_proof": verify_linked_seeds(elf, seeds, context),
            "map": map_proof(map_raw, positioned, seeds, elf), "credit": ZERO}


def render(context, record):
    sources = retail_got._render_sources(context)
    lines = ["SECTIONS {", " .plt 0x27e3c8 : { *(.plt) }"]
    lines.extend(f' {p["output"]} {p["address"]:#x} : {{ "{OBJECT}"({p["input"]}) }}' for p in placements(record))
    lines.extend((" .dynamic 0x673aa0 : { *(.dynamic) }", " .got 0x673b88 : { *(.got.plt) *(.got) }",
                  " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }",
                  " .hash 0xc00000 : { *(.hash) }", " .dynsym : { *(.dynsym) }", " .dynstr : { *(.dynstr) }",
                  " .rel.dyn : { *(.rel.dyn) *(.rel.got) }", " .rel.plt : { *(.rel.plt) }", "}", ""))
    return {**sources, "script": ("context.ld", "\n".join(lines))}


def build_context(obj, output, addresses, spec, *, tool, retail=None):
    record = read_manifest(spec)
    require(addresses == {p["input"]: p["address"] for p in placements(record)},
            "WarmUp canonical linker placements differ")
    obj, output = Path(obj).absolute(), Path(output).absolute()
    require(obj.name == UNIT + ".o" and output.name == UNIT + ".elf" and obj.parent == output.parent
            and not obj.is_symlink() and not output.is_symlink(), "WarmUp object/link paths differ")
    original = ElfFile.load(str(obj))
    validate_object(original, record)
    if retail is not None:
        validate_retail(retail, spec, record)
    context = expand(record)
    binaries = {name: _binary(name) for name in ("gcc", "as", "ld")}
    dsos = _dsos(binaries["gcc"])
    require([{"name": p.name, "sha256": digest(p.read_bytes()), "size": p.stat().st_size} for p in dsos] == record["dsos"],
            "WarmUp DSO bytes or order differ")
    for path in dsos:
        dso = ElfFile.load(str(path))
        require(dso.soname() == path.name and dso.e_machine == EM_ARM and dso.e_type == ET_DYN
                and dso.e_flags >> 24 in (4, 5), "WarmUp DSO headers or SONAME differ")
    directory = Path(mkdtemp(prefix=UNIT + ".context-", dir=output.parent))
    require(directory.resolve() == directory and (directory / OBJECT).resolve() == obj, "WarmUp scratch is not canonical")
    inputs = [obj, ROOT / SOURCE, ROOT / CONTEXT, ROOT / BASE, *binaries.values(), *dsos]
    retail_path = Path(retail.path).resolve() if retail is not None else None
    if retail_path is not None and retail_path.is_file():
        require(retail_blob(retail_path) == retail.data, "WarmUp live retail input changed")
        inputs.append(retail_path)
    require(not output.exists() or all(not output.samefile(p) for p in inputs), "WarmUp output aliases an input")
    hashes = _hashes(inputs)
    require(hashes[str(obj)] == digest(original.data)
            and hashes[str((ROOT / SOURCE).resolve())] == variant(record)["source_sha256"]
            and hashes[str((ROOT / CONTEXT).resolve())] == spec["context_sha256"]
            and hashes[str((ROOT / BASE).resolve())] == BASE_SHA, "WarmUp link input changed")
    sources = {}
    for role, (name, text) in render(context, record).items():
        raw = text.encode("ascii")
        require(record["artifacts"][role] == {"name": name, "size": len(raw), "sha256": digest(raw)},
                "WarmUp generated link input differs")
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
                "WarmUp native tool or effective command differs")
        commands.append(list(map(str, result.args)))
        _unchanged(hashes)
        return result

    for name in ("as", "ld"):
        version = invoke(name, "--version", capture_output=True, text=True).stdout.splitlines()
        require(version and re.search(r"\b2\.19(?:\D|$)", version[0]), f"WarmUp needs GNU binutils 2.19 for {name}")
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
        require(not list(relocations(ElfFile.load(str(path)))), "WarmUp metadata unexpectedly allocates relocations")
    linked_path, link_map = directory / "linked.elf", directory / "context.map"
    invoke("ld", "-shared", "-Bsymbolic", "-L", dsos[0].parent, "-rpath-link", dsos[0].parent,
           "-T", sources["script"], "-Map", link_map.name, "-o", linked_path, "early-context.o", *dsos,
           *seeds.keys(), OBJECT, "late-context.o")
    linked = ElfFile.load(str(linked_path))
    proof = validate_linked(linked, record, context, seeds, link_map.read_bytes())
    _unchanged(hashes)
    require(digest(linked_path.read_bytes()) == proof["elf_sha256"]
            and digest(link_map.read_bytes()) == proof["map"]["sha256"], "WarmUp link proof inputs changed")
    (directory / "provenance.json").write_text(json.dumps({"commands": commands, "proof": proof,
        "input_sha256": hashes, "retail_mode": "live" if retail is not None else "recorded_replay",
        "credit": ZERO}, indent=2) + "\n", encoding="utf-8")
    os.replace(linked_path, output)
    published = ElfFile.load(str(output))
    require(published.data == linked.data, "WarmUp published ELF differs")
    return published

