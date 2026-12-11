"""Closed Miami link profiles for two BufferStream methods with owned literals."""

from collections import Counter
from dataclasses import dataclass
import json
import os
from pathlib import Path, PurePosixPath
import shutil
import struct
from tempfile import mkdtemp

from . import got_context, retail_got
from .achievement_update_rule import BASE, BASE_SHA, COMMON, ZERO, exact_file_load, program_headers, validate_dynamic
from .character_onspawn_context import validate_seed_objects
from .elf import ElfFile, EM_ARM, ET_REL, SHN_ABS
from .got_build import _binary, _dsos, _hashes, _metadata_object, _unchanged
from .nobits_globals import _same_typed
from .project import ROOT, assert_relocation_free, digest, relocations, retail_blob, select, symbol_bytes
from .statistics_constructor_context import canonical_sha
from .statistics_constructor_link import map_proof, retail_branch, typed
from .statistics_constructor_seeds import verify_linked_seeds
from .thumb_calls import retail_bindings, validate_plt


RESERVE_MODE = "miami_buffer_stream_reserve_v1"
READ_STRING_MODE = "miami_buffer_stream_read_string_v1"
FLAGS = [
    "-O2", "-march=armv5te", "-mthumb", "-fPIC", "-ffunction-sections", "-fdata-sections",
    "-fno-exceptions", "-fno-unwind-tables", "-fno-asynchronous-unwind-tables",
    "-mtune=xscale", "-fno-strict-aliasing",
]
GOT, FILENAME, POOL_SIZE = 0x673B88, 0x5C4F84, 68
GOT_SYMBOL, LABEL = "_GLOBAL_OFFSET_TABLE_", ".LC0"
POOL_INPUT, POOL_OUTPUT = ".rodata.str1.4", ".buffer_filename"
FILENAME_SHA = "d3369f4a4d9c1f70d9341855aa5f229dd58178ff604cea8e0f596441c2e5d06a"
POOL_SHA = "7549aa43231369ab80ed9ea4804469f32c16a8472b71d0cb6e66c5e14e4d897a"


@dataclass(frozen=True)
class Method:
    role: str
    stem: str
    unit: str
    signature: str
    symbol: str
    start: int
    size: int
    literal: int
    sha256: str
    context_sha256: str
    output: str

    @property
    def profile(self):
        return f"miami-buffer-stream-{self.role}-v1"

    @property
    def context(self):
        return f"config/android-arm-buffer-stream-{self.role}-context.json"

    @property
    def source(self):
        return f"src/game/persistence/BufferStream{self.stem}.cpp"

    @property
    def owner(self):
        return self.unit + ".o"

    @property
    def input_section(self):
        return ".text." + self.symbol


METHODS = {
    RESERVE_MODE: Method(
        "reserve", "ReserveBuffer", "buffer-stream-reserve-buffer",
        "BufferStream::ReserveBuffer(int)", "_ZN12BufferStream13ReserveBufferEi",
        0x369168, 120, 100, "0606211adee2f17c67ea8192cd40fa5920989970a867a40e19f952de7ff2078d",
        "1feb56acde97b4e7a5118bd9a980256c43459f42439c23959d9f682ae9e81839", ".buffer_reserve",
    ),
    READ_STRING_MODE: Method(
        "read-string", "ReadString", "buffer-stream-read-string",
        "BufferStream::ReadString(char**)", "_ZN12BufferStream10ReadStringEPPc",
        0x369060, 104, 92, "fb7760b86cd5ee6cf6d007d57c1e66c5d38c5744275193cbaf1105854b471234",
        "bac028f21a6b4b953813d6363cd225e130b386c2f54e4c8c47627338c4947df0", ".buffer_read_string",
    ),
}
MODE_SYMBOLS = {mode: method.symbol for mode, method in METHODS.items()}


def require(ok, message):
    if not ok:
        raise ValueError(message)


def method_for(spec):
    mode = spec.get("verification_mode")
    require(isinstance(mode, str) and mode in METHODS, "Unknown BufferStream verification mode")
    return METHODS[mode]


def pin(raw):
    return {"size": len(raw), "sha256": digest(raw)}


def validate_spec(spec, root=None):
    method = method_for(spec)
    root = ROOT if root is None else root
    raw = (root / method.context).read_bytes()
    require(digest(raw) == method.context_sha256, "BufferStream context manifest differs")
    record = json.loads(raw)
    expected = {
        "source": method.source, "flags": FLAGS,
        "symbols": {method.symbol: {"kind": "code", "address": hex(method.start | 1)}},
        "external_functions": record["external_functions"], "external_globals": {},
        "verification_mode": spec["verification_mode"], "context": method.context,
        "context_sha256": method.context_sha256,
    }
    require(_same_typed(spec, expected) and record["profile"] == method.profile and
            _same_typed(record["credit"], ZERO), "BufferStream closed verification specification differs")
    source = (root / method.source).read_bytes()
    require(b"\r" not in source and digest(source) == record["source_sha256"],
            "BufferStream canonical source differs")
    return record


def validate_unit_record(spec, runtime, record):
    method = method_for(spec)
    expected = {
        "origin": "game", "section": ".text", "size": method.size, "sha256": method.sha256,
        "verification": "got_linked_code", "external_functions": record["external_functions"],
        "external_globals": {}, "context_profile": method.profile, "context_sha256": method.context_sha256,
    }
    require(_same_typed(runtime, expected) and record["profile"] == method.profile,
            "BufferStream selected evidence record differs")
    return record["external_functions"]


def expand(record, method, root=None):
    root = ROOT if root is None else root
    raw = (root / BASE).read_bytes()
    require(digest(raw) == BASE_SHA, "BufferStream base GOT inventory differs")
    base = json.loads(raw)
    require(base["retail"] == record["retail"] and base["dsos"] == record["dsos"] and
            base["context_symbol_fields"] == retail_got.SYMBOL_FIELDS and record["profile"] == method.profile,
            "BufferStream shared GOT identity differs")
    declarations = [row for row in base["context_symbols"] if row[0] != method.symbol]
    require(len(declarations) == len(base["context_symbols"]) - 1, "Expected one removed BufferStream declaration")
    for index, row in record["counterparts"]:
        declarations.insert(index, row)
    require(canonical_sha(declarations) == record["declarations_sha256"],
            "BufferStream context declaration order differs")
    return {
        **{key: base[key] for key in COMMON}, "context_symbols": declarations,
        "context_symbol_fields": retail_got.SYMBOL_FIELDS, "schema_version": 1,
        "profile": method.profile, "credit": ZERO, "retail": record["retail"],
    }


def validate_mapping(elf, section, start, method):
    rows = [
        (s.name.split(".")[0], s.st_value - start, s.st_info, s.st_other, s.st_size)
        for s in elf.defined_symbols(".symtab") if s.st_shndx == section.index
        and start <= s.st_value < start + method.size and s.name.split(".")[0] in ("$a", "$t", "$d")
    ]
    require(sorted(rows) == [("$d", method.literal, 0, 0, 0), ("$t", 0, 0, 0, 0)],
            "BufferStream exact Thumb and literal mappings differ")


def validate_pool(raw):
    require(len(raw) == POOL_SIZE and raw[65:] == bytes(3) and b"\0" not in raw[:65]
            and digest(raw[:66]) == FILENAME_SHA and digest(raw) == POOL_SHA,
            "BufferStream allocator filename or two-byte padding differs")


def storage_shape(section):
    return (section.sh_type, section.sh_flags, section.sh_addr, section.sh_size,
            section.sh_addralign, section.sh_entsize)


def validate_object(elf, method, record):
    require((elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000),
            "BufferStream requires the original ARM EABI5 ET_REL object")
    selected = select(elf, method.symbol, 1, kind="code")
    code = elf.sections[selected.st_shndx]
    pool = elf.section(POOL_INPUT)
    require((selected.st_info, selected.st_other, selected.st_size) == (0x12, 0, method.size) and
            code.name == method.input_section and storage_shape(code) == (1, 6, 0, method.size, 4, 0) and
            pool is not None and storage_shape(pool) == (1, 0x32, 0, POOL_SIZE, 4, 1) and
            [s for s in elf.sections if s.is_alloc and s.sh_size] == [code, pool],
            "BufferStream original code or literal allocation differs")
    validate_mapping(elf, code, 0, method)
    validate_pool(elf.data[pool.sh_offset:pool.sh_offset + POOL_SIZE])
    symbols = [s for s in elf.symbols if s.table == ".symtab"]
    imports = [s for s in symbols if s.st_bind and s.is_undefined]
    require([s for s in symbols if s.st_bind and not s.is_undefined] == [selected] and
            [s.name for s in symbols if s.st_type == 4] == [Path(method.source).name] and
            Counter(s.name for s in imports) == Counter([*record["external_functions"], GOT_SYMBOL]) and
            all((s.st_info, s.st_other, s.st_value, s.st_size) == (0x10, 0, 0, 0) for s in imports),
            "BufferStream original file, export or import identities differ")
    roles = record["roles"]
    rels = [s for s in elf.sections if s.sh_type in (4, 9)]
    require(len(rels) == 1 and rels[0].name == ".rel" + code.name and
            storage_shape(rels[0]) == (9, 0, 0, 8 * len(roles), 4, 8) and
            rels[0].sh_info == code.index and elf.sections[rels[0].sh_link].name == ".symtab",
            "BufferStream original REL table differs")
    body = symbol_bytes(elf, selected)
    for site, (offset, kind, name, word) in zip(relocations(elf), roles, strict=True):
        target = symbols[site.symbol_index]
        require(target.name == name and
                (site.location, site.type_id, site.symbol_table, site.target_section, site.addend, site.overlap_width) ==
                (offset, kind, ".symtab", code.index, None, 4) and body[offset:offset + 4].hex() == word,
                "BufferStream original REL role or in-place addend differs")
        if kind == 24:
            require((target.st_shndx, target.st_value, target.st_info, target.st_other, target.st_size) ==
                    (pool.index, 0, 0, 0, 0), "BufferStream GOTOFF must target the local .LC0")
        else:
            require(target in imports, "BufferStream nonlocal REL target is not undefined")
    require(digest(body) == record["original_body_sha256"] and pin(elf.data) == record["original"],
            "BufferStream complete original compiler object differs")


def validate_consumers(elf, body, method, record, *, live):
    rules = record["consumers"]
    words = struct.unpack_from(f"<{len(rules['words'])}I", body, method.literal)
    got_relative, = struct.unpack_from("<I", body, rules["got_offset"])
    filename_relative, = struct.unpack_from("<I", body, rules["filename_offset"])
    require(list(words) == rules["words"] and method.start + rules["add_pc"] + 4 + got_relative ==
            elf.section(".got").sh_addr == GOT and (GOT + filename_relative) & 0xffffffff == FILENAME,
            "BufferStream field literals, GOT base or local filename resolution differ")
    for offset, kind, name, _ in record["roles"]:
        if kind != 10:
            continue
        entry = record["external_functions"][name]
        address = int(entry["address"], 16)
        require(retail_branch(body, offset, method.start + offset, "blx" if name == "memcpy" else "bl")
                == address & ~1, f"BufferStream call destination differs: {name}")
        if name == "memcpy":
            validate_plt(elf, name, entry)
        elif not live:
            pair = [s for s in elf.symbols if s.name == name]
            require(len(pair) == 2 and {s.table for s in pair} == {".symtab", ".dynsym"} and
                    all((s.st_shndx, s.st_value, s.st_info, s.st_other, s.st_size) ==
                        (SHN_ABS, address, 0x12, 0, entry["size"]) for s in pair),
                    f"BufferStream helper lacks typed native declarations: {name}")


def validate_retail(elf, spec, record):
    method = method_for(spec)
    context = expand(record, method)
    require(digest(elf.data) == record["retail"]["sha256"] and
            elf.needed_libraries() == [row["name"] for row in record["dsos"]] and
            retail_bindings(elf, spec) == record["external_functions"] and
            retail_got._inventory_tables(elf) == tuple(context[key] for key in COMMON),
            "BufferStream live retail image, dependencies or GOT inventory differ")
    selected = select(elf, method.symbol, method.start | 1, kind="code")
    text = elf.sections[selected.st_shndx]
    body = symbol_bytes(elf, selected)
    require((text.name, text.sh_type, text.sh_flags, selected.st_info, selected.st_other, selected.st_size) ==
            (".text", 1, 6, 0x12, 0, method.size) and digest(body) == method.sha256,
            "BufferStream live retail selected extent differs")
    assert_relocation_free(elf, selected)
    validate_mapping(elf, text, method.start, method)
    exact_file_load(elf, text, 5)
    pool = elf.section_for_address(FILENAME)
    require(pool is not None and (pool.name, pool.sh_type, pool.sh_flags) == (".rodata", 1, 2)
            and pool.contains(FILENAME + POOL_SIZE - 1) and not retail_got.normalize_relocations(elf, FILENAME, POOL_SIZE),
            "BufferStream live allocator filename lacks read-only file-backed ownership")
    validate_pool(elf.read_at(FILENAME, POOL_SIZE))
    validate_consumers(elf, body, method, record, live=True)
    return record


def validate_loads(elf, method, record):
    headers = program_headers(elf)
    require([list(row) for row in headers] == record["linked_program_headers"] and
            digest(elf.data[:52]) == record["linked_header_sha256"],
            "BufferStream canonical ELF or complete program header table differs")
    groups = (
        (5, (".plt",)), (5, (method.output,)), (4, (POOL_OUTPUT,)),
        (6, (".dynamic", ".got")), (5, (".seeds",)),
        (4, (".hash", ".dynsym", ".dynstr", ".rel.dyn", ".rel.plt")),
    )
    expected = Counter(name for _, group in groups for name in group)
    actual = Counter(s.name for s in elf.sections if s.is_alloc and s.sh_size)
    require(actual == expected, "BufferStream closed output allocation differs")
    loads, hashes, gaps = {}, [], []
    for index, (flags, names) in enumerate(groups):
        _, offset, _, _, filesz, _, _, _ = headers[index]
        end = offset + filesz
        cursor = 52 + 32 * len(headers) if index == 0 else offset
        for name in names:
            section = elf.section(name)
            loads[name] = exact_file_load(elf, section, flags)
            require(loads[name]["index"] == index and cursor <= section.sh_offset and
                    section.sh_offset + section.sh_size <= end, "BufferStream loaded section layout differs")
            if cursor < section.sh_offset:
                raw = elf.data[cursor:section.sh_offset]
                require(raw == bytes(len(raw)), "BufferStream loaded gap has nonzero bytes")
                gaps.append({"load_index": index, "following_section": name, "offset": cursor, **pin(raw)})
            cursor = section.sh_offset + section.sh_size
        require(cursor == end <= len(elf.data), "BufferStream LOAD has unowned trailing bytes")
        hashes.append([index, digest(elf.data[offset:end])])
    require(gaps == record["linked_zero_gaps"] and hashes == record["linked_full_load_sha256"],
            "BufferStream complete file-backed LOAD bytes differ")
    return loads, hashes


def normalized_map(raw, method, record, dsos=None):
    lines = raw.decode("utf-8").splitlines()
    names = ["early-context.o", *[row["name"] for row in record["dsos"]],
             "global-seed.o", "import-seed.o", method.owner, "late-context.o"]
    inputs = [(index, line[5:]) for index, line in enumerate(lines) if line.startswith("LOAD ")]
    require([PurePosixPath(path.replace("\\", "/")).name for _, path in inputs] == names,
            "BufferStream map linker input identities or order differ")
    for index, ((line, path), name) in enumerate(zip(inputs, names, strict=True)):
        if 1 <= index <= len(record["dsos"]):
            if dsos is not None:
                require(Path(path).resolve() == dsos[index - 1].resolve(),
                        "BufferStream map DSO provenance differs")
            lines[line] = "LOAD " + name
        else:
            require(path == name, "BufferStream map selected or context object path differs")
    require([line for line in lines if line.startswith("OUTPUT(")] ==
            [f"OUTPUT({Path(method.owner).stem}.elf elf32-littlearm)"], "BufferStream map output identity differs")
    return ("\n".join(lines) + "\n").encode()


def validate_linked(elf, method, record, context, seeds, map_raw, *, retail=None, dsos=None):
    selected = select(elf, method.symbol, method.start | 1, kind="code")
    profile = {
        **got_context.PROFILE, "name": method.profile,
        "selected": {method.symbol: {"address": method.start | 1, "size": method.size, "sha256": method.sha256}},
    }
    got_context._validate_linked_context(elf, context, [selected], profile=profile)
    require(elf.needed_libraries() == [row["name"] for row in record["dsos"]],
            "BufferStream ordered dynamic libraries differ")
    loads, hashes = validate_loads(elf, method, record)
    validate_dynamic(elf)
    code = elf.sections[selected.st_shndx]
    public = [s for s in elf.symbols if s.table == ".dynsym" and s.name == method.symbol]
    unnamed = [(s.st_value, s.st_size, s.st_info, s.st_other, s.st_shndx)
               for s in elf.symbols if s.table == ".dynsym" and not s.name]
    require(code.name == method.output and storage_shape(code) == (1, 6, method.start, method.size, 4, 0)
            and (selected.st_info, selected.st_other, selected.st_size) == (0x12, 0, method.size)
            and len(public) == 1 and public[0].st_shndx == code.index and typed(public[0]) == typed(selected)
            and unnamed == [(0, 0, 0, 0, 0), (method.start, 0, 3, 0, code.index)],
            "BufferStream selected export or dynamic section symbol differs")
    validate_mapping(elf, code, method.start, method)
    assert_relocation_free(elf, selected)
    pool = elf.section(POOL_OUTPUT)
    require(storage_shape(pool) == (1, 0x32, FILENAME, POOL_SIZE, 4, 1),
            "BufferStream dedicated read-only filename LOAD differs")
    definitions = [(s.table, s.name, s.st_value, s.st_info, s.st_other, s.st_size)
                   for s in elf.symbols if s.st_shndx == pool.index]
    expected = [(".symtab", "", FILENAME, 3, 0, 0)]
    if record["linked_filename_keeps_lc0"]:
        expected.append((".symtab", LABEL, FILENAME, 0, 0, 0))
    require(definitions == expected, "BufferStream linked filename section ownership differs")
    validate_pool(elf.read_at(FILENAME, POOL_SIZE))
    sites = list(relocations(elf))
    require(len(sites) == profile["relocations"] and all(
        GOT <= r.location and r.location + r.overlap_width <= GOT + 14000 for r in sites),
        "BufferStream has a runtime relocation outside true GOT")
    body = symbol_bytes(elf, selected)
    validate_consumers(elf, body, method, record, live=False)
    if retail is not None:
        for name in (method.output, POOL_OUTPUT, ".got", ".plt"):
            section = elf.section(name)
            require(elf.read_at(section.sh_addr, section.sh_size) == retail.read_at(section.sh_addr, section.sh_size),
                    f"BufferStream linked extent differs from live retail: {name}")
    require(pin(elf.data) == record["linked"], "BufferStream complete canonical linked ELF differs")
    placements = [
        {"output": method.output, "input": method.input_section, "owner": method.owner, "address": method.start,
         "size": method.size, "display": method.signature, "kind": "code"},
        {"output": POOL_OUTPUT, "input": POOL_INPUT, "owner": method.owner, "address": FILENAME,
         "size": POOL_SIZE, "display": None, "kind": "literal"},
    ]
    proof = map_proof(map_raw, placements, seeds, elf)
    require(digest(normalized_map(map_raw, method, record, dsos)) == record["normalized_map_sha256"],
            "BufferStream complete portable linker map differs")
    return {
        "elf_sha256": digest(elf.data), "loads": loads, "full_load_sha256": hashes,
        "seed_proof": verify_linked_seeds(elf, seeds, context), "map": proof, "credit": ZERO,
    }


def render(context, method):
    lines = [
        "SECTIONS {", " .plt 0x27e3c8 : { *(.plt) }",
        f' {method.output} 0x{method.start:x} : {{ "{method.owner}"({method.input_section}) }}',
        f' {POOL_OUTPUT} 0x{FILENAME:x} : {{ "{method.owner}"({POOL_INPUT}) }}',
        " .dynamic 0x673aa0 : { *(.dynamic) }", " .got 0x673b88 : { *(.got.plt) *(.got) }",
        " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }",
        " .hash 0xc00000 : { *(.hash) }", " .dynsym : { *(.dynsym) }", " .dynstr : { *(.dynstr) }",
        " .rel.dyn : { *(.rel.dyn) *(.rel.got) }", " .rel.plt : { *(.rel.plt) }", "}", "",
    ]
    return {**retail_got._render_sources(context), "script": ("context.ld", "\n".join(lines))}


def build_context(obj, output, spec, *, tool, retail=None):
    record = validate_spec(spec)
    method = method_for(spec)
    stem = method.unit
    obj, output = Path(obj).absolute(), Path(output).absolute()
    require(obj.name == method.owner and output.name == stem + ".elf" and obj.parent == output.parent
            and obj.resolve() == obj and output.resolve() == output
            and not obj.is_symlink() and not output.is_symlink(),
            "BufferStream compiler input or link output paths differ")
    original = ElfFile.load(str(obj))
    validate_object(original, method, record)
    if retail is not None:
        validate_retail(retail, spec, record)
    context = expand(record, method)
    binaries = {name: _binary(name) for name in ("gcc", "as", "ld")}
    dsos = _dsos(binaries["gcc"])
    require([{"name": path.name, **pin(path.read_bytes())} for path in dsos] == record["dsos"] and
            all(ElfFile.load(str(path)).soname() == path.name for path in dsos),
            "BufferStream pinned Android-8 DSO bytes or order differ")
    inputs = [obj, ROOT / method.source, ROOT / method.context, ROOT / BASE, *binaries.values(), *dsos]
    retail_path = Path(retail.path).resolve() if retail is not None else None
    if retail_path is not None and retail_path.is_file():
        inputs.append(retail_path)
        require(retail_blob(retail_path) == retail.data, "BufferStream retail input changed")
    require(not output.exists() or all(not output.samefile(path) for path in inputs),
            "BufferStream output aliases an input")
    hashes = _hashes(inputs)
    require(hashes[str(obj)] == record["original"]["sha256"] and
            hashes[str((ROOT / method.source).resolve())] == record["source_sha256"] and
            hashes[str((ROOT / method.context).resolve())] == method.context_sha256 and
            hashes[str((ROOT / BASE).resolve())] == BASE_SHA, "BufferStream validated inputs changed")
    if retail_path is not None and retail_path.is_file():
        require(retail_blob(retail_path) == retail.data, "BufferStream retail snapshot differs")
    directory = Path(mkdtemp(prefix=stem + ".context-", dir=output.parent))
    require(directory.resolve() == directory, "BufferStream context directory is not canonical")
    staged = directory / method.owner
    staged.write_bytes(original.data)
    sources = {}
    for role, (name, text) in render(context, method).items():
        raw = text.encode("ascii")
        require(record["artifacts"][role] == {"name": name, **pin(raw)},
                "BufferStream regenerated context input differs")
        sources[role] = path = directory / name
        with path.open("xb") as handle:
            handle.write(raw)
    hashes.update(_hashes([staged, *sources.values()]))
    require(hashes[str(staged)] == record["original"]["sha256"], "BufferStream staged object differs")
    commands = []

    def run(name, *args):
        _unchanged(hashes)
        result = tool(name, *args, cwd=directory)
        require(result.returncode == 0 and list(map(str, result.args[1:])) == list(map(str, args)) and
                Path(shutil.which(result.args[0]) or result.args[0]).resolve() == binaries[name],
                "BufferStream context native command differs")
        commands.append(list(map(str, result.args)))
        _unchanged(hashes)

    def generated(role):
        path = sources[role].with_suffix(".o")
        require(pin(path.read_bytes()) == record["link_objects"][path.name],
                f"BufferStream canonical context object differs: {path.name}")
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
        require(not list(relocations(ElfFile.load(str(path)))), "BufferStream absolute metadata has relocations")
    linked_path, map_path = directory / output.name, directory / (stem + ".map")
    run("ld", "-shared", "-Bsymbolic", "-L", dsos[0].parent, "-rpath-link", dsos[0].parent,
        "-T", sources["script"], "-Map", map_path.name, "-o", linked_path.name, "early-context.o", *dsos,
        *seeds.keys(), method.owner, "late-context.o")
    linked = ElfFile.load(str(linked_path))
    proof = validate_linked(linked, method, record, context, seeds, map_path.read_bytes(), retail=retail, dsos=dsos)
    _unchanged(hashes)
    require(pin(linked_path.read_bytes()) == record["linked"] and digest(map_path.read_bytes()) == proof["map"]["sha256"],
            "BufferStream verified native outputs changed")
    provenance = {
        "commands": commands, "proof": proof, "input_sha256": hashes,
        "retail_mode": "live" if retail is not None else "recorded_replay", "credit": ZERO,
    }
    (directory / "provenance.json").write_bytes((json.dumps(provenance, indent=2) + "\n").encode())
    os.replace(linked_path, output)
    published = ElfFile.load(str(output))
    require(published.data == linked.data, "BufferStream published ELF differs")
    return published
