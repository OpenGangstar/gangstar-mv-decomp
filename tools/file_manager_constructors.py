"""Closed two-constructor FileManager verification against normal Miami addresses."""
from collections import Counter
import json
import os
from pathlib import Path, PurePosixPath
import shutil
import struct
from tempfile import mkdtemp

from . import got_context, retail_got
from .achievement_update_rule import BASE, BASE_SHA, COMMON, ZERO, exact_file_load, program_headers, validate_dynamic
from .character_onspawn_context import validate_seed_objects
from .elf import ElfFile, EM_ARM, ET_DYN, ET_REL, SHN_ABS
from .got_build import _binary, _dsos, _hashes, _metadata_object, _unchanged
from .load_metatypes import absolute_pair
from .nobits_globals import _same_typed
from .project import ROOT, assert_relocation_free, digest, relocations, retail_blob, select, symbol_bytes
from .statistics_constructor_context import canonical_sha
from .statistics_constructor_link import map_proof, retail_branch, typed
from .statistics_constructor_seeds import verify_linked_seeds
from .thumb_calls import retail_bindings, validate_plt

MODE = "miami_file_manager_ctors_v1"
PROFILE, UNIT = "miami-file-manager-constructors-v1", "file-manager-constructors"
SOURCE = "src/game/persistence/FileManagerConstructors.cpp"
CONTEXT = "config/android-arm-file-manager-constructors-context.json"
CONTEXT_SHA = "677b054c3fdb8dbe35eaf1ef0dd93a0c2a638ae3c31a6077720b6b7e5cbd2e7e"
SELECTED = ("_ZN11FileManagerC1Eb", "_ZN11FileManagerC2Eb")
STARTS, SIZE, POOL_START = (0x281cbc, 0x281e64), 328, 0x5b730c
OUTPUTS = (".file_manager_ctor_c1", ".file_manager_ctor_c2")
POOL, POOL_INPUT = ".file_manager_strings", ".rodata.str1.4"
GOT, VTABLE, GUARD, FAILURE = 0x673b88, "_ZTV6Stream", "__stack_chk_guard", "__stack_chk_fail"
FLAGS = ["-O2", "-march=armv5te", "-mthumb", "-fpic", "-ffunction-sections", "-fdata-sections",
         "-fno-rtti", "-fno-exceptions", "-fno-unwind-tables", "-fno-asynchronous-unwind-tables",
         "-mtune=xscale", "-fno-strict-aliasing", "-fstack-protector"]
OBJECT, DISPLAY = UNIT + ".o", "FileManager::FileManager(bool)"


def require(predicate, message):
    if not predicate:
        raise ValueError(message)


def fingerprint(raw):
    return {"size": len(raw), "sha256": digest(raw)}


def unit_spec(record):
    return {"source": SOURCE, "flags": FLAGS,
            "symbols": {name: {"kind": "code", "address": hex(start | 1)} for name, start in zip(SELECTED, STARTS)},
            "external_functions": record["external_functions"], "external_globals": record["external_globals"],
            "verification_mode": MODE, "context": CONTEXT, "context_sha256": CONTEXT_SHA}


def validate_spec(spec, root=None):
    root = ROOT if root is None else root
    raw = (root / CONTEXT).read_bytes()
    require(digest(raw) == CONTEXT_SHA, "FileManager constructor context differs")
    record = json.loads(raw)
    require(_same_typed(spec, unit_spec(record)) and record["profile"] == PROFILE
            and tuple(record["selected"]) == SELECTED and _same_typed(record["credit"], ZERO),
            "FileManager constructor closed pair, flags or dependency specification differs")
    source = (root / SOURCE).read_bytes()
    require(source.endswith(b"}\n") and b"\r" not in source and digest(source) == record["source_sha256"],
            "FileManager constructor canonical source differs")
    return record


def validate_unit_record(spec, runtime, record):
    require(_same_typed(spec, unit_spec(record)), "FileManager constructor unit specification differs")
    common = {"origin": "game", "section": ".text", "size": SIZE, "verification": "got_linked_code",
              "external_functions": record["external_functions"], "external_globals": record["external_globals"],
              "context_profile": PROFILE, "context_sha256": CONTEXT_SHA}
    require(any(_same_typed(runtime, common | {"sha256": method["sha256"]}) for method in record["selected"].values()),
            "FileManager constructor selected evidence differs")
    return record["external_functions"]


def expand(record, root=None):
    root = ROOT if root is None else root
    raw = (root / BASE).read_bytes()
    require(digest(raw) == BASE_SHA, "FileManager shared GOT context differs")
    base = json.loads(raw)
    require(base["retail"] == record["retail"] and base["dsos"] == record["dsos"]
            and base["context_symbol_fields"] == retail_got.SYMBOL_FIELDS
            and all(row["name"] not in SELECTED for row in base["global_references"]),
            "FileManager closed retail context differs")
    declarations = [row for row in base["context_symbols"] if row[0] not in SELECTED]
    require(len(declarations) == len(base["context_symbols"]) - 2, "Missing selected context counterparts")
    for index, row in record["counterparts"]:
        declarations.insert(index, row)
    require(canonical_sha(declarations) == record["declarations_sha256"],
            "FileManager context declaration identity or order differs")
    return {**{key: base[key] for key in COMMON}, "schema_version": 1, "profile": PROFILE, "retail": base["retail"],
            "credit": ZERO, "context_symbols": declarations, "context_symbol_fields": retail_got.SYMBOL_FIELDS}


def section_bytes(elf, section):
    require(section is not None and not section.is_nobits and section.sh_size > 0
            and 0 <= section.sh_offset <= section.sh_offset + section.sh_size <= len(elf.data),
            "FileManager invalid file-backed section")
    return elf.data[section.sh_offset:section.sh_offset + section.sh_size]


def shape(section):
    return (section.sh_type, section.sh_flags, section.sh_addr, section.sh_size, section.sh_addralign, section.sh_entsize)


def pool(elf, name, address, record):
    section = elf.section(name)
    raw = section_bytes(elf, section)
    require(shape(section) == (1, 0x32, address, 76, 4, 1)
            and fingerprint(raw) == record["strings"]["pool"] and raw[-3:] == bytes(3),
            "FileManager constructor string pool or padding differs")
    return section


def check_mapping(elf, section, start):
    rows = [(s.name, s.st_value - start, s.st_info, s.st_other, s.st_size) for s in elf.defined_symbols(".symtab")
            if s.st_shndx == section.index and start <= s.st_value < start + SIZE and s.name.startswith(("$a", "$t", "$d"))]
    require(rows == [("$t", 0, 0, 0, 0), ("$d", 296, 0, 0, 0)], "FileManager constructor Thumb/pool mapping differs")



def fixed_bytes(body, roles):
    excluded = {byte for offset, _, _, _ in roles for byte in range(offset, offset + 4)}
    require(len(body) == SIZE and len(excluded) == 76, "FileManager constructor fixed-byte measurement differs")
    return bytes(value for index, value in enumerate(body) if index not in excluded)

def validate_object(elf, record):
    require((elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000),
            "FileManager constructor object must be ARM EABI5 ET_REL")
    symbols = [s for s in elf.symbols if s.table == ".symtab"]
    chosen = [select(elf, name, 1, kind="code") for name in SELECTED]
    sections = [elf.sections[s.st_shndx] for s in chosen]
    strings = pool(elf, POOL_INPUT, 0, record)
    require([s for s in elf.sections if s.is_alloc and s.sh_size] == [*sections, strings]
            and [s for s in symbols if s.st_bind and not s.is_undefined] == chosen
            and [s.name for s in symbols if s.st_type == 4] == [Path(SOURCE).name],
            "FileManager constructor original allocation, public definitions or source ownership differs")
    labels = {name: offset for name, offset in ((".LC0", 0), (".LC1", 12))}
    rels = [s for s in elf.sections if s.sh_type in (4, 9)]
    require([s.name for s in rels] == [".rel" + section.name for section in sections],
            "FileManager constructor original REL inventory differs")
    imports = {name for _, kind, name, _ in record["roles"] if kind != 24}
    require(Counter(s.name for s in symbols if s.st_bind and s.is_undefined) == Counter(imports),
            "FileManager constructor original dependency inventory differs")
    sites = list(relocations(elf))
    for symbol, section, rel in zip(chosen, sections, rels, strict=True):
        check_mapping(elf, section, 0)
        require((symbol.st_info, symbol.st_other, symbol.st_size) == (0x12, 0, SIZE)
                and section.name == ".text." + symbol.name and shape(section) == (1, 6, 0, SIZE, 4, 0)
                and shape(rel) == (9, 0, 0, 19 * 8, 4, 8) and rel.sh_info == section.index
                and rel.sh_link == elf.section(".symtab").index, "FileManager original selected or REL header differs")
        raw = symbol_bytes(elf, symbol)
        target_sites = [site for site in sites if site.target_section == section.index]
        require(len(target_sites) == 19, "FileManager original REL count differs")
        for site, (offset, kind, name, word) in zip(target_sites, record["roles"], strict=True):
            target = symbols[site.symbol_index]
            require((site.location, site.type_id, site.symbol_table, site.addend, site.overlap_width) ==
                    (offset, kind, ".symtab", None, 4) and target.name == name and raw[offset:offset + 4].hex() == word,
                    "FileManager original relocation target, type or implicit addend differs")
            expected = (labels[name], 0, 0, 0, strings.index) if kind == 24 else (0, 0, 0x10, 0, 0)
            require((target.st_value, target.st_size, target.st_info, target.st_other, target.st_shndx) == expected,
                    "FileManager original relocation target metadata differs")
        require(digest(raw) == record["original_body_sha256"]
                and fingerprint(fixed_bytes(raw, record["roles"])) == record["fixed_body"],
                "FileManager original constructor or fixed-byte coverage differs")
    require(fingerprint(elf.data) == record["original"], "Complete original FileManager compiler object differs")


def consumers(elf, body, start, record):
    words = struct.unpack_from("<8I", body, 296)
    require(struct.unpack_from("<H", body, 20)[0] == 0x44f8 and start + 24 + words[0] == GOT
            and words[1:] == (0x2ec8, 0xfffffbbc, 0x43c, 0xfff43784, 0xfff43790, 0x2348, 0x444),
            "FileManager GOT and stack literal pool differs")
    for off, literal, reg in ((12, 296, 1), (14, 300, 2), (16, 304, 4), (30, 308, 2), (44, 312, 0),
                              (84, 316, 1), (238, 320, 3), (264, 308, 1), (276, 324, 3)):
        instruction, = struct.unpack_from("<H", body, off)
        require(instruction & 0xff00 == 0x4800 | reg << 8
                and ((start + off + 4) & ~3) + (instruction & 255) * 4 == start + literal,
                "FileManager constructor LDR-pool operand differs")
    require((GOT + words[4]) & 0xffffffff == POOL_START
            and (GOT + words[5]) & 0xffffffff == POOL_START + 12, "FileManager constructor local GOTOFF target differs")
    for slot, offset, value in (("guard", 1, 0x676a50), ("vtable", 6, 0x675ed0)):
        require(GOT + words[offset] == value
                and retail_got.normalize_relocations(elf, value, 4) == record[slot + "_got"],
                "FileManager stack guard or Stream vtable runtime identity differs")
    calls = record["external_functions"]
    for off, kind, name, _ in record["roles"]:
        if kind == 10:
            require(retail_branch(body, off, start + off, "blx" if name == FAILURE else "bl") ==
                    int(calls[name]["address"], 16) & ~1, "FileManager constructor external branch differs")
    validate_plt(elf, FAILURE, calls[FAILURE])


def validate_retail(retail, spec, record):
    context = expand(record)
    require(digest(retail.data) == record["retail"]["sha256"]
            and retail.needed_libraries() == [row["name"] for row in record["dsos"]]
            and retail_bindings(retail, spec) == record["external_functions"]
            and retail_got._inventory_tables(retail) == tuple(context[key] for key in COMMON),
            "FileManager retail image, dependencies or loader context differs")
    for name, start in zip(SELECTED, STARTS, strict=True):
        symbol = select(retail, name, start | 1, kind="code")
        section = retail.sections[symbol.st_shndx]
        assert_relocation_free(retail, symbol)
        body = symbol_bytes(retail, symbol)
        require((symbol.st_size, symbol.st_info, symbol.st_other, section.name, section.sh_flags) == (SIZE, 0x12, 0, ".text", 6)
                and digest(body) == record["selected"][name]["sha256"]
                and fingerprint(fixed_bytes(body, record["roles"])) == record["fixed_body"],
                "FileManager complete retail constructor or fixed-byte coverage differs")
        check_mapping(retail, section, start)
        exact_file_load(retail, section, 5)
        consumers(retail, body, start, record)
    vtable = select(retail, VTABLE, 0x651610, kind="data")
    desc = record["external_globals"][VTABLE]
    require(digest(symbol_bytes(retail, vtable)) == desc["sha256"]
            and retail_got.normalize_relocations(retail, 0x651610, 44) == desc["relocations"]
            and fingerprint(retail.read_at(POOL_START, 76)) == record["strings"]["pool"],
            "FileManager retail Stream vtable or string pool differs")
    return record


def validate_loads(elf, record):
    expected = record["layout"]
    headers = program_headers(elf)
    require([list(row) for row in headers] == expected["headers"],
            "FileManager canonical program-header rows differ")
    require(digest(elf.data[:52]) == expected["header_sha256"]
            and elf.e_entry == 0xb094c0 and len(elf.data) == expected["file_size"],
            "FileManager canonical ELF header or file closure differs")
    for item in expected["loads"]:
        _, offset, _, _, length, _, permissions, _ = headers[item["index"]]
        require(0 <= offset < offset + length <= len(elf.data)
                and digest(elf.data[offset:offset + length]) == item["sha256"],
                "FileManager complete file-backed LOAD span differs")
        for name in item["sections"]:
            require(exact_file_load(elf, elf.section(name), permissions)["index"] == item["index"],
                    "FileManager section LOAD ownership differs")
        for gap in item["zero_gaps"]:
            require(elf.data[gap["start"]:gap["end"]] == bytes(gap["size"]), "FileManager executable LOAD padding differs")
    for gap in expected["unloaded_zero_gaps"]:
        require(elf.data[gap["start"]:gap["end"]] == bytes(gap["size"]), "FileManager file alignment padding differs")
    shoff, = struct.unpack_from("<I", elf.data, 32)
    trailer = expected["trailer"]
    require(digest(elf.data[shoff:shoff + len(elf.sections) * 40]) == trailer["section_headers"]
            and all(digest(section_bytes(elf, elf.section(name))) == checksum
                    for name, checksum in trailer.items() if name != "section_headers"),
            "FileManager SHT or linked trailer differs")
    return expected


def placements():
    rows = [{"output": output, "input": ".text." + name, "owner": OBJECT, "address": address, "size": SIZE,
             "display": DISPLAY, "kind": "code"} for name, output, address in zip(SELECTED, OUTPUTS, STARTS, strict=True)]
    return [*rows, {"output": POOL, "input": POOL_INPUT, "owner": OBJECT, "address": POOL_START,
                    "size": 76, "display": None, "kind": "literal"}]


def normalized_map(raw, record, dsos=None):
    lines = raw.decode("utf-8").splitlines()
    names = ["early-context.o", *[row["name"] for row in record["dsos"]], "global-seed.o", "import-seed.o",
             OBJECT, "late-context.o"]
    inputs = [(index, line[5:]) for index, line in enumerate(lines) if line.startswith("LOAD ")]
    require([PurePosixPath(path.replace("\\", "/")).name for _, path in inputs] == names,
            "FileManager map linker input identities or order differ")
    for index, ((line, path), name) in enumerate(zip(inputs, names, strict=True)):
        if 1 <= index <= len(record["dsos"]):
            if dsos is not None:
                require(Path(path).resolve() == dsos[index - 1].resolve(), "FileManager map DSO provenance differs")
            lines[line] = "LOAD " + name
        else:
            require(path == name, "FileManager map object path differs")
    require([line for line in lines if line.startswith("OUTPUT(")] == [f"OUTPUT({UNIT}.elf elf32-littlearm)"],
            "FileManager map output identity differs")
    return ("\n".join(lines) + "\n").encode()


def validate_linked(elf, record, context, seeds, map_raw, *, retail=None, dsos=None):
    chosen = [select(elf, name, start | 1, kind="code") for name, start in zip(SELECTED, STARTS, strict=True)]
    profile = {**got_context.PROFILE, "name": PROFILE, "selected": {
        name: {"address": start | 1, "size": SIZE, "sha256": record["selected"][name]["sha256"]}
        for name, start in zip(SELECTED, STARTS, strict=True)}}
    got_context._validate_linked_context(elf, context, chosen, profile=profile)
    require((elf.e_type, elf.e_machine, elf.e_flags) == (ET_DYN, EM_ARM, 0x05000002)
            and elf.needed_libraries() == [row["name"] for row in record["dsos"]]
            and len(list(relocations(elf))) == 3497, "FileManager linked loader, ABI or relocation inventory differs")
    require([s.name for s in elf.sections if s.is_alloc and s.sh_size] == record["allocated"],
            "FileManager linked allocatable section inventory differs")
    validate_loads(elf, record)
    validate_dynamic(elf)
    require(list(elf.dynamic_entries()) == list(map(tuple, record["dynamic_entries"])), "FileManager dynamic row identity differs")
    for symbol, output, start in zip(chosen, OUTPUTS, STARTS, strict=True):
        section = elf.sections[symbol.st_shndx]
        rows = [s for s in elf.symbols if s.table == ".dynsym" and s.name == symbol.name]
        require(section.name == output and shape(section) == (1, 6, start, SIZE, 4, 0)
                and len(rows) == 1 and rows[0].st_shndx == section.index and typed(rows[0]) == typed(symbol),
                "FileManager linked constructor ownership or dynamic export differs")
        check_mapping(elf, section, start)
        assert_relocation_free(elf, symbol)
        consumers(elf, symbol_bytes(elf, symbol), start, record)
    require(len({s.st_shndx for s in chosen}) == 2, "FileManager linked C1 and C2 must occupy separate sections")
    for name, entry in record["external_functions"].items():
        if name != FAILURE:
            absolute_pair(elf, name, int(entry["address"], 16), entry["size"], 0x12)
    absolute_pair(elf, VTABLE, 0x651610, 44, 0x11)
    pool(elf, POOL, POOL_START, record)
    if retail is not None:
        for name in (*OUTPUTS, POOL, ".got", ".plt"):
            section = elf.section(name)
            require(section_bytes(elf, section) == retail.read_at(section.sh_addr, section.sh_size),
                    f"FileManager linked {name} differs from live retail")
    require(fingerprint(elf.data) == record["linked"], "FileManager full canonical linked image differs")
    require(digest(normalized_map(map_raw, record, dsos)) == record["normalized_map_sha256"],
            "FileManager complete portable linker map differs")
    return {"elf_sha256": digest(elf.data), "selected": record["selected"], "loads": record["layout"]["loads"],
            "seeds": verify_linked_seeds(elf, seeds, context), "map": map_proof(map_raw, placements(), seeds, elf), "credit": ZERO}


def render(context):
    script = ["SECTIONS {", " .plt 0x27e3c8 : { *(.plt) }"]
    script.extend(f' {row["output"]} 0x{row["address"]:x} : {{ "{OBJECT}"({row["input"]}) }}' for row in placements())
    script.extend([" .dynamic 0x673aa0 : { *(.dynamic) }", " .got 0x673b88 : { *(.got.plt) *(.got) }",
                   " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }",
                   " .hash 0xc00000 : { *(.hash) }", " .dynsym : { *(.dynsym) }", " .dynstr : { *(.dynstr) }",
                   " .rel.dyn : { *(.rel.dyn) *(.rel.got) }", " .rel.plt : { *(.rel.plt) }", "}", ""])
    return {**retail_got._render_sources(context), "script": ("context.ld", "\n".join(script))}


def build_context(obj, output, spec, *, tool, retail=None):
    record = validate_spec(spec)
    stem = UNIT
    obj, output = Path(obj).absolute(), Path(output).absolute()
    require(obj.name == OBJECT and output.name == stem + ".elf" and obj.parent == output.parent
            and obj.resolve() == obj and output.resolve() == output
            and not obj.is_symlink() and not output.is_symlink(),
            "FileManager constructor compiler input or link output paths differ")
    original = ElfFile.load(str(obj))
    validate_object(original, record)
    if retail is not None:
        validate_retail(retail, spec, record)
    context = expand(record)
    binaries = {name: _binary(name) for name in ("gcc", "as", "ld")}
    dsos = _dsos(binaries["gcc"])
    require([{"name": path.name, **fingerprint(path.read_bytes())} for path in dsos] == record["dsos"] and
            all(ElfFile.load(str(path)).soname() == path.name for path in dsos),
            "FileManager constructor pinned Android-8 DSO bytes or order differ")
    inputs = [obj, ROOT / SOURCE, ROOT / CONTEXT, ROOT / BASE, *binaries.values(), *dsos]
    retail_path = Path(retail.path).resolve() if retail is not None else None
    if retail_path is not None and retail_path.is_file():
        inputs.append(retail_path)
        require(retail_blob(retail_path) == retail.data, "FileManager constructor retail input changed")
    require(not output.exists() or all(not output.samefile(path) for path in inputs),
            "FileManager constructor output aliases an input")
    hashes = _hashes(inputs)
    require(hashes[str(obj)] == record["original"]["sha256"] and
            hashes[str((ROOT / SOURCE).resolve())] == record["source_sha256"] and
            hashes[str((ROOT / CONTEXT).resolve())] == CONTEXT_SHA and
            hashes[str((ROOT / BASE).resolve())] == BASE_SHA, "FileManager constructor validated inputs changed")
    if retail_path is not None and retail_path.is_file():
        require(retail_blob(retail_path) == retail.data, "FileManager constructor retail snapshot differs")
    directory = Path(mkdtemp(prefix=stem + ".context-", dir=output.parent))
    require(directory.resolve() == directory, "FileManager constructor context directory is not canonical")
    staged = directory / OBJECT
    staged.write_bytes(original.data)
    sources = {}
    for role, (name, text) in render(context).items():
        raw = text.encode("ascii")
        require(record["artifacts"][role] == {"name": name, **fingerprint(raw)},
                "FileManager constructor regenerated context input differs")
        sources[role] = path = directory / name
        with path.open("xb") as handle:
            handle.write(raw)
    hashes.update(_hashes([staged, *sources.values()]))
    require(hashes[str(staged)] == record["original"]["sha256"], "FileManager constructor staged object differs")
    commands = []

    def run(name, *args):
        _unchanged(hashes)
        result = tool(name, *args, cwd=directory)
        require(result.returncode == 0 and list(map(str, result.args[1:])) == list(map(str, args)) and
                Path(shutil.which(result.args[0]) or result.args[0]).resolve() == binaries[name],
                "FileManager constructor context native command differs")
        commands.append(list(map(str, result.args)))
        _unchanged(hashes)

    def generated(role):
        path = sources[role].with_suffix(".o")
        require(fingerprint(path.read_bytes()) == record["link_objects"][path.name],
                f"FileManager constructor canonical context object differs: {path.name}")
        hashes.update(_hashes([path]))
        return path

    seeds = {}
    for role in ("global_source", "import_source"):
        run("gcc", *retail_got.HARNESS_FLAGS, "-c", sources[role], "-o", sources[role].with_suffix(".o").name)
        path = generated(role)
        seeds[path.name] = ElfFile.load(str(path))
    validate_seed_objects(*seeds.values())
    got_names = {row["name"] for row in context["global_references"]}
    for role, late in (("early_metadata", False), ("late_metadata", True)):
        run("as", "-march=armv5te", "-meabi=5", "-o", sources[role].with_suffix(".o").name, sources[role])
        path = generated(role)
        _metadata_object(path, [row for row in context["context_symbols"] if (row[0] in got_names) == late])
        require(not list(relocations(ElfFile.load(str(path)))), "FileManager constructor absolute metadata has relocations")
    linked_path, map_path = directory / output.name, directory / (stem + ".map")
    run("ld", "-shared", "-Bsymbolic", "-L", dsos[0].parent, "-rpath-link", dsos[0].parent,
        "-T", sources["script"], "-Map", map_path.name, "-o", linked_path.name, "early-context.o", *dsos,
        *seeds.keys(), OBJECT, "late-context.o")
    linked = ElfFile.load(str(linked_path))
    proof = validate_linked(linked, record, context, seeds, map_path.read_bytes(), retail=retail, dsos=dsos)
    _unchanged(hashes)
    require(fingerprint(linked_path.read_bytes()) == record["linked"] and digest(map_path.read_bytes()) == proof["map"]["sha256"],
            "FileManager constructor verified native outputs changed")
    provenance = {
        "commands": commands, "proof": proof, "input_sha256": hashes,
        "retail_mode": "live" if retail is not None else "recorded_replay", "credit": ZERO,
    }
    (directory / "provenance.json").write_bytes((json.dumps(provenance, indent=2) + "\n").encode())
    os.replace(linked_path, output)
    published = ElfFile.load(str(output))
    require(published.data == linked.data, "FileManager constructor published ELF differs")
    return published
