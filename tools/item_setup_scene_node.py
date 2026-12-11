"""Closed normal-link verification for Miami Item::setupSceneNode."""

from collections import Counter
from dataclasses import asdict
import json
import os
from pathlib import Path
import shutil
import struct
from tempfile import mkdtemp

from . import got_context, retail_got
from .achievement_update_rule import exact_file_load, program_headers, validate_dynamic
from .character_onspawn_context import validate_seed_objects
from .elf import ElfFile, EM_ARM, ET_DYN, ET_REL, SHN_ABS, SHT_REL, SHT_RELA, STT_SECTION
from .got_build import _binary, _dsos, _hashes, _metadata_object, _unchanged
from .load_spawn_points import BASE, BASE_SHA, COMMON, ZERO
from .nobits_globals import _same_typed
from .project import ROOT, assert_relocation_free, digest, relocations, retail_blob, select, symbol_bytes
from .statistics_constructor_context import canonical_sha
from .statistics_constructor_link import map_proof, retail_branch, typed
from .statistics_constructor_seeds import verify_linked_seeds
from .thumb_calls import retail_bindings

MODE = "miami_item_setup_scene_node_v1"
PROFILE = "miami-item-setup-scene-node-v1"
UNIT = "item-setup-scene-node"
SELECTED = "_ZN4Item14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv"
SOURCE = "src/game/meta/ItemSetupSceneNode.cpp"
CONTEXT = "config/android-arm-item-setup-scene-node-context.json"
SOURCE_SHA = "3589747bd53e7a7e57c4fb5ea74495b58f66114f0c9acff5fcdaf76dee61c9c7"
CONTEXT_SHA = "9e7409c0dab627b24e0b49c3e7bf154f306bdfd24a56b7c5143a96852dee9eb7"
RETAIL_BODY_SHA = "12c972d1702f66bf3dce45a6481253772567bb5cdd97bd5dda0fe2d0e0affec2"
ADDRESS, SIZE, INSTRUCTIONS = 0x32289D, 152, 124
START = ADDRESS & ~1
INPUT, OUTPUT, OBJECT = ".text." + SELECTED, ".item_setup", "original.o"
TABLE = "_ZN11LevelObject21s_nodePoolMinimumSizeE"
FACTORY = "_ZL18s_billboardFactory"
FACTORY_ROW = [FACTORY, "0xaa639c", 4, 1, 1, 2, False]
GOT, SLOT = 0x673B88, 0x676800
FLAGS = ("-O2", "-march=armv5te", "-mthumb", "-fPIC", "-ffunction-sections", "-fdata-sections",
         "-fno-exceptions", "-fno-unwind-tables", "-fno-asynchronous-unwind-tables",
         "-mtune=xscale", "-fno-strict-aliasing")
READONLY = (
    (".item_collectible_uid", ".rodata.item_collectible_glow", 0x5BDB10, 28),
    (".item_badge_uid", ".rodata.item_badge_glow", 0x5BDB2C, 24),
    (".item_badge_asset", ".rodata.item_badge_scene", 0x5BDB44, 24),
    (".item_collectible_asset", ".rodata.item_collectible_scene", 0x5BDB5C, 28),
)
LOAD_GROUPS = (((".plt",), 5), ((OUTPUT,), 5), (tuple(row[0] for row in READONLY), 4),
               ((".dynamic", ".got"), 6), ((".seeds",), 5),
               ((".hash", ".dynsym", ".dynstr", ".rel.dyn", ".rel.plt"), 4))
GOT_PROFILE = {**got_context.PROFILE, "name": PROFILE,
               "selected": {SELECTED: {"address": ADDRESS, "size": SIZE, "sha256": RETAIL_BODY_SHA}}}


def require(ok, message):
    if not ok:
        raise ValueError(message)


def identity(raw):
    return {"size": len(raw), "sha256": digest(raw)}


def context_record(root=ROOT):
    raw = (root / CONTEXT).read_bytes()
    require(digest(raw) == CONTEXT_SHA, "Item setup context hash differs")
    return json.loads(raw)


def unit_spec(record=None):
    record = context_record() if record is None else record
    return {"source": SOURCE, "flags": list(FLAGS), "symbols": {SELECTED: {"kind": "code", "address": hex(ADDRESS)}},
            "external_functions": record["external_functions"], "external_globals": record["external_globals"],
            "verification_mode": MODE, "context": CONTEXT, "context_sha256": CONTEXT_SHA}


def validate_spec(spec, root=None):
    root = ROOT if root is None else root
    record = context_record(root)
    require(_same_typed(spec, unit_spec(record)) and record["profile"] == PROFILE
            and _same_typed(record["schema_version"], 1) and _same_typed(record["credit"], ZERO),
            "Item setup closed verification specification differs")
    require(digest((root / SOURCE).read_bytes()) == SOURCE_SHA == record["source_sha256"],
            "Item setup source hash differs")
    return record


def validate_unit_record(spec, runtime, record):
    expected = {"origin": "game", "section": ".text", "size": SIZE, "sha256": RETAIL_BODY_SHA,
                "verification": "got_linked_code", "external_functions": record["external_functions"],
                "external_globals": record["external_globals"], "context_profile": PROFILE,
                "context_sha256": CONTEXT_SHA}
    require(_same_typed(spec, unit_spec(record)) and _same_typed(runtime, expected),
            "Item setup recorded verification differs")
    return record["external_functions"]


def expand(record, root=None):
    root = ROOT if root is None else root
    data = (root / BASE).read_bytes()
    require(digest(data) == BASE_SHA == record["base_sha256"], "Item setup shared GOT context differs")
    base = json.loads(data)
    require(base["retail"] == record["retail"] and base["dsos"] == record["dsos"]
            and base["context_symbol_fields"] == retail_got.SYMBOL_FIELDS, "Item setup shared GOT metadata differs")
    declarations = [row for row in base["context_symbols"] if row[0] != SELECTED]
    require(len(declarations) == len(base["context_symbols"]) - 1, "Item setup ABS counterpart is ambiguous")
    for index, row in record["declaration_additions"]:
        declarations.insert(index, row)
    require(canonical_sha(declarations) == record["declarations_sha256"], "Item setup declaration order differs")
    return {**{key: base[key] for key in COMMON}, "retail": record["retail"], "dsos": record["dsos"],
            "schema_version": 1, "profile": PROFILE, "credit": ZERO, "context_symbols": declarations,
            "context_symbol_fields": retail_got.SYMBOL_FIELDS}


def metadata_rows(context, *, late):
    got_names = {row["name"] for row in context["global_references"]}
    rows = [row for row in context["context_symbols"] if (row[0] in got_names) == late]
    return rows if late else [*rows, FACTORY_ROW]


def render(context):
    sources = retail_got._render_sources(context)
    early_name, early = sources["early_metadata"]
    factory = (f".global {FACTORY}\n.hidden {FACTORY}\n.type {FACTORY}, %object\n"
               f".set {FACTORY}, 0xaa639c\n.size {FACTORY}, 4\n")
    lines = ["SECTIONS {", " .plt 0x27e3c8 : { *(.plt) }",
             f' {OUTPUT} 0x{START:x} : {{ "{OBJECT}"({INPUT}) }}',
             *(f' {out} 0x{at:x} : {{ "{OBJECT}"({source}) }}' for out, source, at, _ in READONLY),
             " .dynamic 0x673aa0 : { *(.dynamic) }", " .got 0x673b88 : { *(.got.plt) *(.got) }",
             " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }",
             " .hash 0xc00000 : { *(.hash) }", " .dynsym : { *(.dynsym) }",
             " .dynstr : { *(.dynstr) }", " .rel.dyn : { *(.rel.dyn) *(.rel.got) }",
             " .rel.plt : { *(.rel.plt) }", "}", ""]
    return {**sources, "early_metadata": (early_name, early + factory), "script": ("context.ld", "\n".join(lines))}


def validate_mapping(elf, section, start):
    markers = [(s.name, s.st_value - start, s.st_info, s.st_other, s.st_size)
               for s in elf.defined_symbols(".symtab")
               if s.st_shndx == section.index and start <= s.st_value < start + SIZE
               and s.name.startswith(("$a", "$t", "$d"))]
    require(markers == [("$t", 0, 0, 0, 0), ("$d", INSTRUCTIONS, 0, 0, 0)],
            "Item setup Thumb and literal mapping differs")


def readonly_record(record, source):
    row, = [row for row in record["readonly"] if row["input_section"] == source]
    return row


def validate_readonly(raw, row):
    value = row["value"].encode("ascii") + b"\0"
    require(len(value) == row["string_bytes"] and len(raw) == row["extent"]
            and raw == value + bytes(row["padding_bytes"]) and digest(raw) == row["sha256"],
            "Item setup readonly string or padding differs")


def validate_object(elf, record):
    require((elf.e_machine, elf.e_type, elf.e_flags) == (EM_ARM, ET_REL, 0x05000000),
            "Item setup original object ABI differs")
    chosen = select(elf, SELECTED, 1, kind="code")
    text = elf.sections[chosen.st_shndx]
    require((chosen.st_info, chosen.st_other, chosen.st_size) == (0x12, 0, SIZE)
            and (text.name, text.sh_type, text.sh_flags, text.sh_addr, text.sh_size, text.sh_addralign) ==
            (INPUT, 1, 6, 0, SIZE, 4), "Item setup original executable section differs")
    validate_mapping(elf, text, 0)
    syms = [s for s in elf.symbols if s.table == ".symtab"]
    require([s for s in syms if s.st_bind and not s.is_undefined] == [chosen]
            and [s.name for s in syms if s.st_type == 4] == [Path(SOURCE).name],
            "Item setup original source or exported owner differs")
    allocations = [s.name for s in elf.sections if s.is_alloc and s.sh_size]
    require(Counter(allocations) == Counter([INPUT, *(r[1] for r in READONLY)]),
            "Item setup original allocated payload differs")
    for _, source, _, size in READONLY:
        section = elf.section(source)
        require((section.sh_type, section.sh_flags, section.sh_size, section.sh_addralign) == (1, 2, size, 4),
                "Item setup original readonly section differs")
        validate_readonly(elf.data[section.sh_offset:section.sh_offset + size], readonly_record(record, source))
    table, = [s for s in elf.sections if s.sh_type in (SHT_REL, SHT_RELA)]
    require((table.name, table.sh_type, table.sh_flags, table.sh_addr, table.sh_size, table.sh_info,
             table.sh_link, table.sh_addralign, table.sh_entsize) ==
            (".rel" + INPUT, SHT_REL, 0, 0, 112, text.index, elf.section(".symtab").index, 4, 8),
            "Item setup original REL table differs")
    body = symbol_bytes(elf, chosen)
    sites = list(relocations(elf))
    roles = record["original"]["roles"]
    require(len(sites) == len(roles) == 14, "Item setup relocation count differs")
    for rel, role in zip(sites, roles, strict=True):
        off = int(role["offset"], 16)
        require((rel.location, rel.type_id, rel.symbol_table, rel.target_section, rel.addend, rel.overlap_width)
                == (off, role["type"], ".symtab", text.index, None, 4)
                and asdict(syms[rel.symbol_index]) == role["reference"]
                and body[off:off + 4].hex() == role["original_word"],
                f"Item setup original relocation differs at {off:#x}")
    require(digest(body) == record["original"]["body_sha256"]
            and identity(elf.data) == {k: record["original"][k] for k in ("size", "sha256")},
            "Item setup complete compiler object differs")
    return chosen


def validate_storage(elf, record):
    for name, role in record["external_globals"].items():
        at, length = int(role["address"], 16), role["size"]
        symbol = select(elf, name, at, kind="data")
        expected_tables = {".symtab", ".dynsym"} if name == TABLE else {".symtab"}
        syms = [s for s in elf.symbols if s.name == name]
        section = elf.sections[symbol.st_shndx]
        require({s.table for s in syms} == expected_tables and len(syms) == len(expected_tables)
                and all((s.st_value, s.st_size, s.st_info, s.st_other, s.st_shndx) ==
                        (at, length, role["binding"] << 4 | 1, 0, section.index) for s in syms)
                and section.is_nobits and section.name == ".bss" and at % 4 == 0
                and section.sh_addr <= at < at + length <= section.sh_addr + section.sh_size,
                "Item setup native NOBITS symbol differs")
        covering = [p for p in program_headers(elf)
                    if p[0] == 1 and p[2] <= at < at + length <= p[2] + p[5]]
        require(covering == [tuple(role["load_header"])] and covering[0][6] == 6
                and at >= covering[0][2] + covering[0][4], "Item setup native storage LOAD differs")
        assert_relocation_free(elf, symbol)


def validate_consumers(elf, body, record):
    observed = struct.unpack_from("<7I", body, INSTRUCTIONS)
    require(observed == tuple(record["literal_words"]) and struct.unpack_from("<H", body, 0x1a) == (0x447c,)
            and START + 0x1e + observed[0] == GOT == elf.section(".got").sh_addr
            and GOT + observed[2] == SLOT and elf.read_at(SLOT, 4) == struct.pack("<I", 0x9ED85C)
            and GOT + observed[4] == 0xAA639C, "Item setup literal or storage consumers differ")
    for role in record["original"]["roles"]:
        off = int(role["offset"], 16)
        require(body[off:off + 4].hex() == role["retail_word"], f"Item setup resolved word differs at {off:#x}")
        if role["type"] == 10:
            address = int(record["external_functions"][role["role"]]["address"], 16)
            require(retail_branch(body, off, START + off, "bl") == address & ~1,
                    "Item setup direct Thumb target differs")
    slots = [r for r in relocations(elf) if r.type_id and r.location < SLOT + 4 and SLOT < r.location + r.overlap_width]
    require([asdict(r) for r in slots] == [record["external_globals"][TABLE]["got_relocation"]],
            "Item setup minimum-size GOT relocation differs")


def validate_retail(elf, spec, record):
    context = expand(record)
    require(_same_typed(spec, unit_spec(record)) and digest(elf.data) == record["retail"]["sha256"]
            and elf.needed_libraries() == [row["name"] for row in record["dsos"]]
            and retail_bindings(elf, spec) == record["external_functions"]
            and retail_got._inventory_tables(elf) == tuple(context[key] for key in COMMON),
            "Item setup pinned retail or loader context differs")
    target = select(elf, SELECTED, ADDRESS, kind="code")
    text = elf.sections[target.st_shndx]
    body = symbol_bytes(elf, target)
    require((text.name, target.st_size, target.st_info, target.st_other) == (".text", SIZE, 0x12, 0)
            and digest(body) == RETAIL_BODY_SHA, "Item setup pinned retail selection differs")
    assert_relocation_free(elf, target)
    validate_mapping(elf, text, START)
    validate_storage(elf, record)
    validate_consumers(elf, body, record)
    for _, source, at, size in READONLY:
        section = elf.section_for_address(at)
        require(section.name == ".rodata" and section.contains(at + size - 1),
                "Item setup retail readonly owner differs")
        validate_readonly(elf.read_at(at, size), readonly_record(record, source))
    return record


def normalize_map(raw, dsos):
    """Normalize only the path prefixes on the seven ordered DSO LOAD rows."""
    lines = raw.decode("utf-8").splitlines()
    indices = [i for i, line in enumerate(lines) if line.startswith("LOAD ") and line.endswith(".so")]
    recorded = [lines[i].replace("\\", "/").rsplit("/", 1)[-1].removeprefix("LOAD ") for i in indices]
    require(recorded == dsos, "Item setup map DSO input order differs")
    for index, name in zip(indices, dsos, strict=True):
        lines[index] = "LOAD " + name
    return ("\n".join(lines) + "\n").encode("utf-8")


def validate_loader(elf, record):
    pinned = record["linked"]
    raw = elf.data
    ident, kind, machine, version, entry, phoff, shoff, flags, ehsize, phent, phnum, shent, shnum, shstr = (
        struct.unpack_from("<16sHHIIIIIHHHHHH", raw))
    require((ident, kind, machine, version, entry, phoff, flags, ehsize, phent, phnum, shent) ==
            (b"\x7fELF\x01\x01\x01" + bytes(9), ET_DYN, EM_ARM, 1, 0xB094C0, 52, 0x05000002, 52, 32, 8, 40),
            "Item setup canonical ELF header differs")
    names = ("", *(name for group, _ in LOAD_GROUPS for name in group),
             ".comment", ".ARM.attributes", ".shstrtab", ".symtab", ".strtab")
    require(tuple(s.name for s in elf.sections) == names and shnum == len(names) and shstr == shnum - 3,
            "Item setup entire section table inventory differs")
    strings, symtab, tail = elf.sections[shstr:]
    name_end = strings.sh_offset + strings.sh_size
    framing = {"ehdr_sha256": digest(raw[:ehsize]), "section_headers_sha256": digest(raw[shoff:symtab.sh_offset]),
               "section_header_offset": hex(shoff), "section_count": shnum, "entry": hex(entry)}
    require(shoff == (name_end + 3) & ~3 and raw[name_end:shoff] == bytes(shoff - name_end)
            and raw[shoff:shoff + shent] == bytes(shent)
            and symtab.sh_offset == shoff + shnum * shent and tail.sh_offset == symtab.sh_offset + symtab.sh_size
            and tail.sh_offset + tail.sh_size == len(raw) and framing == pinned["framing"],
            "Item setup canonical section table framing differs")
    headers = program_headers(elf)
    require([list(p) for p in headers] == pinned["loader"]["program_headers"]
            and headers[0][1:4] == (0, 0x27E000, 0x27E000)
            and headers[-1] == (0x6474E551, 0, 0, 0, 0, 0, 7, 4),
            "Item setup complete program header inventory differs")
    expected_loads = pinned["loader"]["load_fingerprints"]
    for index, ((group, access), row) in enumerate(zip(LOAD_GROUPS, expected_loads, strict=True)):
        h = headers[index]
        off, va, size = h[1], h[2], h[4]
        require(list(h) == row["words"] and list(group) == row["sections"] and h[0] == 1 and h[6] == access
                and digest(struct.pack("<8I", *h)) == row["header_sha256"], "Item setup named LOAD header differs")
        cursor = phoff + phnum * phent if index == 0 else off
        for name in group:
            section = elf.section(name)
            exact_file_load(elf, section, access)
            require(section.sh_offset == off + section.sh_addr - va and cursor <= section.sh_offset
                    and not any(raw[cursor:section.sh_offset]), "Item setup loaded padding differs")
            cursor = section.sh_offset + section.sh_size
        require(cursor == off + size and digest(raw[off:cursor]) == row["payload_sha256"],
                "Item setup complete LOAD bytes differ")
    return pinned["loader"]


def validate_linked(elf, record, context, seeds, map_raw, *, retail=None):
    selected = select(elf, SELECTED, ADDRESS, kind="code")
    got_context._validate_linked_context(elf, context, [selected], profile=GOT_PROFILE)
    dsos = [row["name"] for row in record["dsos"]]
    require(elf.needed_libraries() == dsos, "Item setup DT_NEEDED order differs")
    validate_dynamic(elf)
    require([tag for tag, _ in elf.dynamic_entries()] ==
            [1] * 7 + [16, 4, 5, 6, 10, 11, 3, 2, 20, 23, 17, 18, 19, 0x6ffffffa, 0],
            "Item setup full dynamic tag order differs")
    require([(s.name, s.sh_type, s.sh_flags) for s in elf.sections if s.sh_type in (SHT_REL, SHT_RELA)] ==
            [(".rel.dyn", SHT_REL, 2), (".rel.plt", SHT_REL, 2)]
            and Counter(r.section for r in relocations(elf)) == {".rel.dyn": 3194, ".rel.plt": 303},
            "Item setup complete linked REL inventory differs")
    loader = validate_loader(elf, record)
    section = elf.sections[selected.st_shndx]
    export, = [s for s in elf.symbols if s.table == ".dynsym" and s.name == SELECTED]
    require((section.name, section.sh_addr, section.sh_size, section.sh_flags, section.sh_addralign) ==
            (OUTPUT, START, SIZE, 6, 4) and typed(export) == typed(selected)
            and export.st_shndx == section.index, "Item setup selected export differs")
    validate_mapping(elf, section, START)
    body = symbol_bytes(elf, selected)
    validate_consumers(elf, body, record)
    exports = Counter(tuple(row) for row in context["context_symbols"])
    exports.update((typed(selected), typed(select(elf, "seed_globals", kind="code")),
                    typed(select(elf, "seed_imports", kind="code")), ("", "0x0", 0, 0, 0, 0, True),
                    ("", hex(START), 0, 0, STT_SECTION, 0, False)))
    require(Counter(typed(s) for s in elf.symbols if s.table == ".dynsym") == exports,
            "Item setup complete dynamic symbol inventory differs")
    factory, = [s for s in elf.symbols if s.name == FACTORY]
    require((factory.table, factory.st_value, factory.st_size, factory.st_info, factory.st_other, factory.st_shndx)
            == (".symtab", 0xAA639C, 4, 1, 2, SHN_ABS), "Item setup local hidden absolute factory differs")
    table = [s for s in elf.symbols if s.name == TABLE]
    require(len(table) == 2 and {s.table for s in table} == {".symtab", ".dynsym"}
            and all((s.st_value, s.st_size, s.st_info, s.st_other, s.st_shndx) == (0x9ED85C, 256, 0x11, 0, SHN_ABS)
                    for s in table), "Item setup pool table absolute metadata differs")
    for native in record["external_globals"].values():
        start = int(native["address"], 16)
        require(not any(p[0] == 1 and start < p[2] + p[5] and p[2] < start + native["size"]
                        for p in program_headers(elf)), "Item setup linked output includes retail NOBITS storage")
    placements = [{"output": OUTPUT, "input": INPUT, "owner": OBJECT, "address": START, "size": SIZE,
                   "display": "Item::setupSceneNode(int, glitch::scene::ISceneNode*, int, void**)", "kind": "code"}]
    for output, source, at, size in READONLY:
        sec = elf.section(output)
        require((sec.sh_addr, sec.sh_size, sec.sh_flags, sec.sh_type, sec.sh_addralign) == (at, size, 2, 1, 4),
                "Item setup readonly linked section differs")
        raw = elf.read_at(at, size)
        validate_readonly(raw, readonly_record(record, source))
        require(retail is None or raw == retail.read_at(at, size), "Item setup live readonly linked bytes differ")
        placements.append({"output": output, "input": source, "owner": OBJECT, "address": at,
                           "size": size, "display": None, "kind": "literal"})
    if retail is not None:
        require(body == retail.read_at(START, SIZE), "Item setup live selected bytes differ")
        for name in (".got", ".plt"):
            sec = elf.section(name)
            require(elf.read_at(sec.sh_addr, sec.sh_size) == retail.read_at(sec.sh_addr, sec.sh_size),
                    "Item setup live full GOT or PLT bytes differ")
    proof_map = map_proof(map_raw, placements, seeds, elf)
    require(digest(normalize_map(map_raw, dsos)) == record["linked"]["normalized_map_sha256"],
            "Item setup complete normalized link map differs")
    proof_seeds = verify_linked_seeds(elf, seeds, context)
    require(identity(elf.data) == {k: record["linked"][k] for k in ("size", "sha256")},
            "Item setup entire linked ELF differs")
    return {"elf_sha256": digest(elf.data), "selected_sha256": RETAIL_BODY_SHA, "loader": loader,
            "map": proof_map, "seeds": proof_seeds, "credit": ZERO}


def build_context(obj, output, spec, *, tool, retail=None):
    record = validate_spec(spec)
    obj, output = Path(obj).absolute(), Path(output).absolute()
    require(obj.name == UNIT + ".o" and output.name == UNIT + ".elf" and obj.parent == output.parent
            and not obj.is_symlink() and not output.is_symlink(), "Item setup canonical build paths differ")
    original = ElfFile.load(str(obj))
    validate_object(original, record)
    if retail is not None:
        validate_retail(retail, spec, record)
    context = expand(record)
    binaries = {name: _binary(name) for name in ("gcc", "as", "ld")}
    dsos = _dsos(binaries["gcc"])
    require([{"name": p.name, **identity(p.read_bytes())} for p in dsos] == record["dsos"]
            and all(ElfFile.load(str(p)).soname() == p.name for p in dsos), "Item setup pinned DSO inventory differs")
    directory = Path(mkdtemp(prefix=UNIT + ".context-", dir=output.parent))
    require(directory.resolve() == directory, "Item setup private link directory is ambiguous")
    inputs = [obj, ROOT / SOURCE, ROOT / CONTEXT, ROOT / BASE, *binaries.values(), *dsos]
    retail_path = Path(retail.path).resolve() if retail is not None else None
    if retail_path is not None and retail_path.is_file():
        require(retail_blob(retail_path) == retail.data, "Item setup live retail input changed")
        inputs.append(retail_path)
    require(not output.exists() or all(not output.samefile(path) for path in inputs),
            "Item setup output aliases a native input")
    hashes = _hashes(inputs)
    require(hashes[str(obj.resolve())] == record["original"]["sha256"]
            and hashes[str((ROOT / SOURCE).resolve())] == SOURCE_SHA
            and hashes[str((ROOT / CONTEXT).resolve())] == CONTEXT_SHA
            and hashes[str((ROOT / BASE).resolve())] == BASE_SHA, "Item setup validated input changed")
    staged = directory / OBJECT
    staged.write_bytes(original.data)
    require(digest(staged.read_bytes()) == record["original"]["sha256"], "Item setup staged input changed")
    sources = {}
    for role, (name, text) in render(context).items():
        raw = text.encode("ascii")
        require({"name": name, **identity(raw)} == record["artifacts"][role], "Item setup generated input differs")
        path = directory / name
        with path.open("xb") as stream:
            stream.write(raw)
        sources[role] = path
    hashes.update(_hashes([staged, *sources.values()]))
    commands = []

    def run(name, *args):
        _unchanged(hashes)
        result = tool(name, *args, cwd=directory)
        require(result.returncode == 0 and list(map(str, result.args[1:])) == list(map(str, args))
                and Path(shutil.which(result.args[0]) or result.args[0]).resolve() == binaries[name],
                f"Item setup effective {name} command differs")
        commands.append(list(map(str, result.args)))
        _unchanged(hashes)

    seeds = {}
    for role in ("global_source", "import_source"):
        source = sources[role]
        path = source.with_suffix(".o")
        run("gcc", *retail_got.HARNESS_FLAGS, "-c", source, "-o", path.name)
        seeds[path.name] = ElfFile.load(str(path))
        require(digest(seeds[path.name].data) == record["seed_objects"][path.name],
                "Item setup rebuilt seed differs")
        hashes.update(_hashes([path]))
    validate_seed_objects(*seeds.values())
    for role, late in (("early_metadata", False), ("late_metadata", True)):
        source = sources[role]
        path = source.with_suffix(".o")
        run("as", "-march=armv5te", "-meabi=5", "-o", path.name, source.name)
        _metadata_object(path, metadata_rows(context, late=late))
        metadata = ElfFile.load(str(path))
        require(not list(relocations(metadata)) and digest(metadata.data) == record["seed_objects"][path.name],
                "Item setup rebuilt ABS context differs")
        hashes.update(_hashes([path]))
    linked_path, map_path = directory / "linked.elf", directory / "context.map"
    run("ld", "-shared", "-Bsymbolic", "-L", dsos[0].parent, "-rpath-link", dsos[0].parent,
        "-T", sources["script"].name, "-Map", map_path.name, "-o", linked_path.name,
        "early-context.o", *dsos, *seeds.keys(), OBJECT, "late-context.o")
    linked = ElfFile.load(str(linked_path))
    proof = validate_linked(linked, record, context, seeds, map_path.read_bytes(), retail=retail)
    _unchanged(hashes)
    require(digest(linked_path.read_bytes()) == proof["elf_sha256"]
            and digest(map_path.read_bytes()) == proof["map"]["sha256"], "Item setup linked outputs changed")
    (directory / "provenance.json").write_text(json.dumps({"commands": commands, "proof": proof,
        "input_sha256": hashes, "retail_mode": "live" if retail is not None else "recorded_replay",
        "credit": ZERO}, indent=2) + "\n", encoding="utf-8")
    os.replace(linked_path, output)
    published = ElfFile.load(str(output))
    require(published.data == linked.data, "Item setup published output changed")
    return published
