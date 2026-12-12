"""Original-address GOT link proof for Character::removeCollisions only."""
from collections import Counter
import json
import os
from pathlib import Path
import shutil
from tempfile import mkdtemp

from . import got_context, retail_got
from .achievement_update_rule import program_headers
from .character_blood_puddle_objects import identity, require, validate_code, validate_mapping
from .character_free_blood import validate_storage_slot
from .character_onspawn_context import validate_seed_objects
from .elf import ElfFile, EM_ARM, ET_DYN, ET_REL, SHN_ABS
from .got_build import _binary, _dsos, _hashes, _metadata_object, _unchanged
from .hit_warning_constructors import validate_header, validate_ordered_dynamic
from .item_setup_scene_node import normalize_map
from .load_spawn_points import BASE, BASE_SHA, COMMON, ZERO
from .nobits_globals import _same_typed
from .project import ROOT, digest, relocations, retail_blob, select, symbol_bytes
from .side_mission_next_timer import validate_load_fingerprints
from .statistics_constructor_context import canonical_sha
from .statistics_constructor_link import map_proof, typed
from .statistics_constructor_seeds import verify_linked_seeds
from .thumb_calls import retail_bindings

MODE = "miami_character_remove_collisions_v1"
PROFILE = "miami-character-remove-collisions-v1"
UNIT = "character-remove-collisions"
SOURCE = "src/game/characters/CharacterCollisions.cpp"
SOURCE_SHA = "8ec4169fb0a13fe58e7091370c92aaff8e1345bc12cdadc9ee7518e659f643c9"
LICENSE = "src/game/rendering/WCH-LICENSE.txt"
CONTEXT = "config/android-arm-character-remove-collisions-context.json"
CONTEXT_SHA = "06103a1afce7c3826d2b81f1d7e86b354e2285618ff2439ed7ef8dcf4e6afee2"
HIT_CONTEXT = "config/android-arm-hit-warning-constructors-context.json"
HIT_CONTEXT_SHA = "124ca8f4f888c04de7a483c310655253d4c73c0ba9446b78d3d95f9bf25b25e2"
RETAIL_SHA = "ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21"
ORIGINAL_SHA = "7945700d54af8d927734f259c4fc2add9b9c1226ca6be98d1243b226e0e0e901"
LINKED_SHA = "bb174a3d37e01f58671555d3f58c15ec470fed2041d668570609f65503fba447"
FLAGS = ("-O2", "-march=armv5te", "-mthumb", "-fPIC", "-ffunction-sections", "-fdata-sections",
         "-fno-exceptions", "-fno-unwind-tables", "-fno-asynchronous-unwind-tables",
         "-mtune=xscale", "-fno-strict-aliasing")
REMOVE = "_ZN9Character16removeCollisionsEv"
RESET = "_ZN9Character15resetCollisionsEv"
TARGETS = ((REMOVE, 0x310b8d, 72, 64, ".character_remove_collisions"),)
SELECTED = (REMOVE,)
DSOS = ("libc.so", "libGLESv2.so", "libGLESv1_CM.so", "libstdc++.so", "libm.so", "libdl.so", "liblog.so")


def unit_spec(record):
    return {"source": SOURCE, "flags": list(FLAGS),
            "symbols": {name: {"kind": "code", "address": hex(address)} for name, address, *_ in TARGETS},
            "external_functions": record["external_functions"], "external_globals": record["external_globals"],
            "verification_mode": MODE, "context": CONTEXT, "context_sha256": CONTEXT_SHA}


def validate_spec(spec, root=ROOT):
    raw = (root / CONTEXT).read_bytes()
    require(digest(raw) == CONTEXT_SHA, "Character collision context changed")
    record = json.loads(raw)
    source = (root / SOURCE).read_bytes()
    license_ = (root / LICENSE).read_bytes()
    require(_same_typed(spec, unit_spec(record)) and _same_typed(record["schema_version"], 1)
            and record["profile"] == PROFILE and _same_typed(record["credit"], ZERO)
            and record["discarded"]["name"] == RESET and _same_typed(record["discarded"]["credit"], ZERO)
            and tuple(record["targets"]) == SELECTED and record["retail"]["sha256"] == RETAIL_SHA
            and digest(source) == SOURCE_SHA and record["source"] == {"size": len(source), "sha256": SOURCE_SHA}
            and record["license"] == {"size": len(license_), "sha256": digest(license_)},
            "Character collision specification, source or license changed")
    return record


def validate_unit_record(spec, runtime, record):
    expected = {"origin": "game", "section": ".text", "size": runtime.get("size"), "sha256": runtime.get("sha256"),
                "verification": "got_linked_code", "external_functions": record["external_functions"],
                "external_globals": record["external_globals"], "context_profile": PROFILE, "context_sha256": CONTEXT_SHA}
    sizes = {(size, record["targets"][name]["sha256"]) for name, _, size, *_ in TARGETS}
    require(_same_typed(spec, unit_spec(record)) and _same_typed(runtime, expected)
            and type(runtime["size"]) is int and (runtime["size"], runtime["sha256"]) in sizes,
            "Character collision recorded evidence changed")
    return record["external_functions"]


def expand(record, root=ROOT):
    base_raw = (root / BASE).read_bytes()
    hit_raw = (root / HIT_CONTEXT).read_bytes()
    require(digest(base_raw) == BASE_SHA and digest(hit_raw) == HIT_CONTEXT_SHA, "Character GOT anchors changed")
    base, hit = json.loads(base_raw), json.loads(hit_raw)
    require(base["retail"] == record["retail"] and base["dsos"] == record["dsos"]
            and base["context_symbol_fields"] == retail_got.SYMBOL_FIELDS, "Character GOT anchor identity differs")
    declarations = list(base["context_symbols"])
    for index, row in hit["counterparts"]:
        declarations.insert(index, row)
    retained = [row for row in declarations if row[0] not in (REMOVE, RESET)]
    require(len(declarations) - len(retained) == 2
            and record["declarations"] == {"count": len(retained), "sha256": canonical_sha(retained)},
            "Character GOT declaration order or identity differs")
    return {**{key: base[key] for key in COMMON}, "schema_version": 1, "profile": PROFILE,
            "retail": record["retail"], "context_symbols": retained, "context_symbol_fields": retail_got.SYMBOL_FIELDS,
            "credit": ZERO}


def render(context):
    source = retail_got._render_sources(context)
    lines = ["SECTIONS {", " .plt 0x27e3c8 : { *(.plt) }",
             f' .character_remove_collisions 0x310b8c : {{ KEEP("original.o"(.text.{REMOVE})) }}',
             f' /DISCARD/ : {{ "original.o"(.text.{RESET}) }}',
             " .dynamic 0x673aa0 : { *(.dynamic) }", " .got 0x673b88 : { *(.got.plt) *(.got) }",
             " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }",
             " .hash 0xc00000 : { *(.hash) }", " .dynsym : { *(.dynsym) }", " .dynstr : { *(.dynstr) }",
             " .rel.dyn : { *(.rel.dyn) *(.rel.got) }", " .rel.plt : { *(.rel.plt) }", "}", ""]
    return {**source, "script": ("context.ld", "\n".join(lines))}


def validate_object(elf, record):
    require((elf.e_machine, elf.e_type, elf.e_flags, len(elf.data)) == (EM_ARM, ET_REL, 0x05000000, 1564)
            and digest(elf.data) == ORIGINAL_SHA, "Character original object identity differs")
    symbols = [s for s in elf.symbols if s.table == ".symtab"]
    sites = list(relocations(elf))
    definitions = {s.name for s in symbols if s.st_bind and not s.is_undefined}
    expected_imports = {"_GLOBAL_OFFSET_TABLE_", *record["external_functions"], *record["external_globals"]}
    imports = [s for s in symbols if s.st_bind and s.is_undefined]
    require(definitions == {REMOVE, RESET} and Counter(s.name for s in imports) == Counter(expected_imports)
            and all((s.st_info, s.st_value, s.st_size, s.st_other, s.st_shndx) == (16, 0, 0, 0, 0) for s in imports)
            and Counter(s.name for s in elf.sections if s.is_alloc and s.sh_size) == Counter([".text." + REMOVE, ".text." + RESET])
            and len(sites) == 6, "Character original allocation or symbol scope differs")
    proved = {}
    # Reset belongs to the input fingerprint only. Its section is discarded at link.
    for name, size, pool in ((REMOVE, 72, 64), (RESET, 96, 84)):
        symbol = select(elf, name, 1, kind="code")
        sec = elf.sections[symbol.st_shndx]
        body = symbol_bytes(elf, symbol)
        require((sec.name, sec.sh_addr, sec.sh_type, sec.sh_flags, sec.sh_size, sec.sh_addralign)
                == (".text." + name, 0, 1, 6, size, 4)
                and (symbol.st_size, symbol.st_info, symbol.st_other) == (size, 18, 0),
                "Character compiler-selected section or symbol differs")
        validate_mapping(elf, symbol, pool)
        local = [r for r in sites if r.target_section == sec.index]
        require(all(r.section == ".rel" + sec.name and r.symbol_table == ".symtab" and r.addend is None
                    and r.overlap_width == 4 for r in local), "Character compiler REL ownership differs")
        roles = [[r.location, r.type_id, symbols[r.symbol_index].name, body[r.location:r.location + 4].hex()] for r in local]
        target = record["targets"][name] if name == REMOVE else record["discarded"]
        require(roles == target["roles"], "Character exact relocation roles or implicit bytes differ")
        omitted = {i for offset, *_ in roles for i in range(offset, offset + 4)}
        fixed = bytes(byte for i, byte in enumerate(body) if i not in omitted)
        require(digest(fixed) == target["fixed_sha256"], "Character fixed original instruction bytes differ")
        require(len(fixed) == size - 12 and len(roles) == 3, "Unexpected Character REL coverage")
        if name == REMOVE:
            proved[name] = {"roles": roles, "fixed_bytes": len(fixed)}
    return proved


def validate_retail_storage(elf, name, entry):
    address = 0xaa19e0
    world = select(elf, name, address, kind="data")
    section = elf.sections[world.st_shndx]
    aliases = [s for s in elf.symbols if s.name == name]
    require(len(aliases) == 2 and {s.table for s in aliases} == {".dynsym", ".symtab"}
            and all((s.st_value, s.st_size, s.st_info, s.st_other, s.st_shndx)
                    == (address, 4, 17, 0, section.index) for s in aliases),
            "Physics world symbol identity differs")
    loads = [p for p in program_headers(elf) if p[0] == 1 and p[2] < address + 4 and address < p[2] + p[5]]
    require(len(loads) == 1 and loads[0][6] == 6 and loads[0][2] + loads[0][4] <= address
            and address + 4 <= loads[0][2] + loads[0][5] and section.is_nobits and section.sh_flags == 3
            and section.sh_addr <= address < address + 4 <= section.sh_addr + section.sh_size
            and not retail_got.normalize_relocations(elf, address, 4), "Physics world must be NOBITS storage")
    require(_same_typed(entry["storage"], {"kind": "elf_nobits", "section": section.name, "index": section.index,
            "address": hex(section.sh_addr), "size": section.sh_size, "alignment": section.sh_addralign,
            "load": list(loads[0])}), "Physics world storage owner differs")
    validate_storage_slot(elf, name, entry)


def validate_discard(elf, raw_map, headers):
    # This linker leaves a SysV-visible absolute dynamic symbol even after /DISCARD/.
    residual = [s for s in elf.symbols if s.name == RESET]
    dyn = [s for s in elf.symbols if s.table == ".dynsym"]
    require(len(residual) == 1 and len(dyn) > 815 and dyn[815] == residual[0]
            and residual[0].st_shndx == SHN_ABS and typed(residual[0]) == (RESET, "0x1", 96, 1, 2, 0, False)
            and not any(RESET in s.name for s in elf.sections), "Unexpected reset symbol or section")
    require(not any(r.symbol_table == ".dynsym" and r.symbol_index == 815 for r in relocations(elf))
            and all(h[2] >= 96 and (h[2] >= 0x310ac4 + 96 or h[2] + h[5] <= 0x310ac4)
                    for h in headers if h[0] == 1), "Reset has a reference or loaded extent")
    lines = [line.split() for line in raw_map.decode("utf-8").splitlines() if line.strip()]
    require(lines[:3] == [["Discarded", "input", "sections"], [".text." + RESET],
                          ["0x00000000", "0x0", "original.o"]]
            and lines.count(["/DISCARD/"]) == 1
            and lines[lines.index(["/DISCARD/"]) + 1] == ["original.o(.text." + RESET + ")"]
            and raw_map.count(RESET.encode()) == 2, "Missing explicit reset discard")


def validate_retail(elf, spec, record, root=ROOT):
    context = expand(record, root)
    require(digest(elf.data) == RETAIL_SHA and tuple(elf.needed_libraries()) == DSOS
            and retail_bindings(elf, spec) == record["external_functions"]
            and retail_got._inventory_tables(elf) == tuple(context[key] for key in COMMON),
            "Character live retail or full GOT/PLT inventory differs")
    require(select(elf, RESET, 0x310ac5, kind="code").st_size == 92, "Retail reset extent changed")
    for name, row in record["helpers"].items():
        require(list(typed(select(elf, name, kind="code"))) == row, f"{name}: retail callable type differs")
    for name, entry in record["external_globals"].items():
        validate_retail_storage(elf, name, entry)
    for name, address, size, pool, _ in TARGETS:
        validate_code(elf, select(elf, name, address, kind="code"), name, address, size, pool, record, ".text", 5)
    return record


def validate_linked(elf, record, context, seeds, raw_map, *, retail=None):
    expected = record["linked"]
    require(len(elf.data) == expected["size"] and digest(elf.data) == LINKED_SHA == expected["sha256"],
            "Character whole normal-link ELF changed")
    validate_header(elf, expected["elf_header"])
    headers = validate_load_fingerprints(elf, expected["loader"])
    dynamic = validate_ordered_dynamic(elf)
    require(_same_typed(dynamic, expected["dynamic"]), "Character ordered loader tags changed")
    selected = [select(elf, name, address, kind="code") for name, address, *_ in TARGETS]
    profile = {**got_context.PROFILE, "name": PROFILE, "selected": {
        name: {"address": address, "size": size, "sha256": record["targets"][name]["sha256"]}
        for name, address, size, *_ in TARGETS}}
    got_context._validate_linked_context(elf, context, selected, profile=profile)
    actual_named = Counter(typed(s) for s in elf.symbols if s.table == ".dynsym" and s.name)
    expected_named = Counter(tuple(row) for row in context["context_symbols"])
    validate_discard(elf, raw_map, headers)
    expected_named[(RESET, "0x1", 96, 1, 2, 0, False)] += 1
    expected_named.update(typed(s) for s in [*selected, select(elf, "seed_globals"), select(elf, "seed_imports")])
    require(actual_named == expected_named, "Character complete dynamic declarations differ")
    global_rows = {name: (name, item["address"], item["size"], 1, 1, 0, False)
                   for name, item in record["external_globals"].items()}
    for name, row in {**record["helpers"], **global_rows}.items():
        anchors = [s for s in elf.symbols if s.name == name]
        va, size = int(row[1], 16) & ~1 if row[4] == 2 else int(row[1], 16), row[2]
        require(Counter(s.table for s in anchors) == Counter({".symtab": 1, ".dynsym": 1})
                and all(s.st_shndx == SHN_ABS and typed(s) == tuple(row) for s in anchors)
                and not any(h[0] == 1 and h[2] < va + size and va < h[2] + h[5] for h in headers),
                f"{name}: Character context anchor changed type or owns loaded bytes")
    for name, entry in record["external_globals"].items():
        validate_storage_slot(elf, name, entry)
    owners = []
    for symbol, (name, address, size, pool, output) in zip(selected, TARGETS, strict=True):
        body = validate_code(elf, symbol, name, address, size, pool, record, output, 5)
        require(retail is None or body == retail.read_at(address & ~1, size), "Character code differs from live retail")
        exports = [s for s in elf.symbols if s.table == ".dynsym" and s.name == name]
        require(len(exports) == 1 and exports[0].st_shndx == symbol.st_shndx and typed(exports[0]) == typed(symbol),
                "Character linked export has the wrong code owner")
        owners.append({"output": output, "input": ".text." + name, "owner": "original.o",
                       "address": address & ~1, "size": size, "display": record["targets"][name]["display"], "kind": "code"})
    require(digest(normalize_map(raw_map, list(DSOS))) == expected["normalized_map_sha256"],
            "Character complete normalized map differs")
    return {"elf_sha256": LINKED_SHA, "map": map_proof(raw_map, owners, seeds, elf),
            "seeds": verify_linked_seeds(elf, seeds, context), "loader": expected["loader"],
            "dynamic": dynamic, "credit": ZERO}


def build_context(obj, output, spec, *, tool, retail=None, root=ROOT):
    record = validate_spec(spec, root)
    obj, output = Path(obj).absolute(), Path(output).absolute()
    require(obj.name == UNIT + ".o" and output.name == UNIT + ".elf" and obj.parent == output.parent
            and obj.resolve() == obj and output.resolve() == output, "Character build paths differ")
    original = ElfFile.load(str(obj))
    validate_object(original, record)
    if retail is not None:
        validate_retail(retail, spec, record, root)
    context = expand(record, root)
    binaries = {name: _binary(name) for name in ("gcc", "as", "ld")}
    dsos = _dsos(binaries["gcc"])
    require([identity(path) for path in dsos] == record["dsos"], "Character SDK bytes or order differ")
    for path in dsos:
        dso = ElfFile.load(str(path))
        require((dso.soname(), dso.e_type, dso.e_machine, dso.e_flags >> 24) in
                ((path.name, ET_DYN, EM_ARM, 4), (path.name, ET_DYN, EM_ARM, 5)), "Character SDK DSO ABI differs")
    inputs = [obj, *[root / name for name in (SOURCE, LICENSE, CONTEXT, BASE, HIT_CONTEXT)],
              *binaries.values(), *dsos]
    if retail is not None and Path(retail.path).is_file():
        path = Path(retail.path).resolve()
        require(retail_blob(path) == retail.data, "Character live retail input changed")
        inputs.append(path)
    require(not output.exists() or all(not output.samefile(path) for path in inputs),
            "Character output aliases an input")
    hashes = _hashes(inputs)
    require(hashes[str(obj)] == ORIGINAL_SHA and all(hashes[str((root / name).resolve())] == expected
            for name, expected in ((SOURCE, SOURCE_SHA), (LICENSE, record["license"]["sha256"]),
                                   (CONTEXT, CONTEXT_SHA), (BASE, BASE_SHA), (HIT_CONTEXT, HIT_CONTEXT_SHA))),
            "Character validated inputs changed")
    directory = Path(mkdtemp(prefix=UNIT + ".context-", dir=output.parent))
    require(directory.resolve() == directory, "Character context directory is not canonical")
    staged = directory / "original.o"
    sources = {}
    with staged.open("xb") as handle:
        handle.write(original.data)
    for role, (name, text) in render(context).items():
        data = text.encode("ascii")
        require(record["artifacts"][role] == {"name": name, "size": len(data), "sha256": digest(data)},
                "Character regenerated context inputs changed")
        sources[role] = path = directory / name
        with path.open("xb") as handle:
            handle.write(data)
    hashes.update(_hashes([staged, *sources.values()]))
    commands = []

    def invoke(name, *args):
        _unchanged(hashes)
        result = tool(name, *args, cwd=directory)
        require(result.returncode == 0 and list(map(str, result.args[1:])) == list(map(str, args))
                and Path(shutil.which(result.args[0]) or result.args[0]).resolve() == binaries[name],
                "Character effective build command differs")
        commands.append(list(map(str, result.args)))
        _unchanged(hashes)

    objects = {}
    globals_ = {row["name"] for row in context["global_references"]}
    for role in ("global_source", "import_source", "early_metadata", "late_metadata"):
        source = sources[role]
        dest = source.with_suffix(".o")
        if role.endswith("_source"):
            invoke("gcc", *retail_got.HARNESS_FLAGS, "-c", source, "-o", dest.name)
        else:
            invoke("as", "-march=armv5te", "-meabi=5", "-o", dest.name, source.name)
            _metadata_object(dest, [row for row in context["context_symbols"] if
                                    (row[0] in globals_) == (role == "late_metadata")])
        require(identity(dest) == record["metadata_objects"][dest.name], "Character rebuilt seed or metadata differs")
        hashes.update(_hashes([dest]))
        objects[dest.name] = ElfFile.load(str(dest))
        if role.endswith("_metadata"):
            require(not list(relocations(objects[dest.name])), "Character metadata introduces relocations")
    seeds = {name: objects[name] for name in ("global-seed.o", "import-seed.o")}
    validate_seed_objects(*seeds.values())
    linked, map_path = directory / "linked.elf", directory / "context.map"
    invoke("ld", "-shared", "-Bsymbolic", "-L", dsos[0].parent, "-rpath-link", dsos[0].parent, "-T", sources["script"].name,
           "-Map", map_path.name, "-o", linked.name, "early-context.o", *dsos, *seeds, staged.name, "late-context.o")
    image = ElfFile.load(str(linked))
    proof = validate_linked(image, record, context, seeds, map_path.read_bytes(), retail=retail)
    require(symbol_bytes(original, select(original, RESET, 1, kind="code")) not in image.data,
            "Discarded code survives in the linked file")
    _unchanged(hashes)
    require(digest(linked.read_bytes()) == LINKED_SHA and digest(map_path.read_bytes()) == proof["map"]["sha256"],
            "Character retained native outputs changed")
    (directory / "provenance.json").write_text(json.dumps({"commands": commands, "proof": proof,
        "input_sha256": hashes, "retail_mode": "live" if retail is not None else "recorded_replay", "credit": ZERO},
        indent=2) + "\n", encoding="utf-8")
    os.replace(linked, output)
    published = ElfFile.load(str(output))
    require(published.data == image.data, "Character published link changed")
    return published
