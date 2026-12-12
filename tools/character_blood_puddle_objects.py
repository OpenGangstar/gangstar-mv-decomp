"""Original-address GOT link proof for the Miami Character blood-object pair."""
from collections import Counter
import json
import os
from pathlib import Path
import shutil
from struct import unpack_from
from tempfile import mkdtemp

from . import got_context, retail_got
from .achievement_update_rule import exact_file_load
from .branch_fingerprint import direct_branch
from .character_free_blood import validate_retail_storage, validate_storage_slot
from .character_onspawn_context import validate_seed_objects
from .elf import ElfFile, EM_ARM, ET_DYN, ET_REL, SHN_ABS
from .got_build import _binary, _dsos, _hashes, _metadata_object, _unchanged
from .hit_warning_constructors import validate_header, validate_ordered_dynamic
from .item_setup_scene_node import normalize_map
from .load_spawn_points import BASE, BASE_SHA, COMMON, ZERO
from .nobits_globals import _same_typed
from .project import ROOT, assert_relocation_free, digest, relocations, retail_blob, select, symbol_bytes
from .side_mission_next_timer import validate_load_fingerprints
from .statistics_constructor_context import canonical_sha
from .statistics_constructor_link import map_proof, typed
from .statistics_constructor_seeds import verify_linked_seeds
from .thumb_calls import retail_bindings

MODE = "miami_character_blood_puddle_objects_v1"
PROFILE = "miami-character-blood-puddle-objects-v1"
UNIT = "character-blood-puddle-objects"
SOURCE = "src/game/characters/CharacterBloodPuddleObjects.cpp"
SOURCE_SHA = "9343e079c0e4a0249d31b48a19d5b4668d2b7d2edc94de56dce2b5cdaf1c9680"
LICENSE = "src/game/rendering/WCH-LICENSE.txt"
CONTEXT = "config/android-arm-character-blood-puddle-context.json"
CONTEXT_SHA = "ad582484b7da97fd3efc83a51a81f2c87ce4d1a54994f2cea6be983945740737"
HIT_CONTEXT = "config/android-arm-hit-warning-constructors-context.json"
HIT_CONTEXT_SHA = "124ca8f4f888c04de7a483c310655253d4c73c0ba9446b78d3d95f9bf25b25e2"
GOT = 0x673b88
RETAIL_SHA = "ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21"
ORIGINAL_SHA = "76a0c2354a669f20dcbc8437aae9209e7c75856d6b56aeb942fdd0c3baa27bec"
LINKED_SHA = "e34802b043edd09e9d68a9340f1f00ef9a8d555fd07b7f1d09b769974796bb26"
FLAGS = ("-O2", "-march=armv5te", "-mthumb", "-fPIC", "-ffunction-sections", "-fdata-sections",
         "-fno-exceptions", "-fno-unwind-tables", "-fno-asynchronous-unwind-tables",
         "-mtune=xscale", "-fno-strict-aliasing")
TARGETS = (
    ("_ZN9Character17removeBloodPuddleEv", 0x30c881, 68, 60, ".character_remove_puddle"),
    ("_ZN9Character16loadBloodObjectsEPKcS1_", 0x310289, 96, 80, ".character_load_blood"),
)
SELECTED = tuple(row[0] for row in TARGETS)
PLACEMENTS = {".text." + name: address & ~1 for name, address, *_ in TARGETS}
DSOS = ("libc.so", "libGLESv2.so", "libGLESv1_CM.so", "libstdc++.so", "libm.so", "libdl.so", "liblog.so")


def require(condition, message):
    if not condition:
        raise ValueError(message)


def identity(path):
    return {"name": path.name, "size": path.stat().st_size, "sha256": digest(path.read_bytes())}


def unit_spec(record):
    return {"source": SOURCE, "flags": list(FLAGS),
            "symbols": {name: {"kind": "code", "address": hex(address)} for name, address, *_ in TARGETS},
            "external_functions": record["external_functions"], "external_globals": record["external_globals"],
            "verification_mode": MODE, "context": CONTEXT, "context_sha256": CONTEXT_SHA}


def validate_spec(spec, root=ROOT):
    raw = (root / CONTEXT).read_bytes()
    require(digest(raw) == CONTEXT_SHA, "Character blood-object context changed")
    record = json.loads(raw)
    source = (root / SOURCE).read_bytes()
    license_ = (root / LICENSE).read_bytes()
    require(_same_typed(spec, unit_spec(record)) and _same_typed(record["schema_version"], 1)
            and record["profile"] == PROFILE and _same_typed(record["credit"], ZERO)
            and tuple(record["targets"]) == SELECTED and record["retail"]["sha256"] == RETAIL_SHA
            and digest(source) == SOURCE_SHA and record["source"] == {"size": len(source), "sha256": SOURCE_SHA}
            and record["license"] == {"size": len(license_), "sha256": digest(license_)},
            "Character blood-object specification, source or license changed")
    return record


def validate_unit_record(spec, runtime, record):
    expected = {"origin": "game", "section": ".text", "size": runtime.get("size"), "sha256": runtime.get("sha256"),
                "verification": "got_linked_code", "external_functions": record["external_functions"],
                "external_globals": record["external_globals"], "context_profile": PROFILE, "context_sha256": CONTEXT_SHA}
    sizes = {(size, record["targets"][name]["sha256"]) for name, _, size, *_ in TARGETS}
    require(_same_typed(spec, unit_spec(record)) and _same_typed(runtime, expected)
            and type(runtime["size"]) is int and (runtime["size"], runtime["sha256"]) in sizes,
            "Character blood-object recorded evidence changed")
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
    retained = [row for row in declarations if row[0] not in SELECTED]
    require(len(declarations) - len(retained) == len(SELECTED)
            and record["declarations"] == {"count": len(retained), "sha256": canonical_sha(retained)},
            "Character GOT declaration order or identity differs")
    return {**{key: base[key] for key in COMMON}, "schema_version": 1, "profile": PROFILE,
            "retail": record["retail"], "context_symbols": retained, "context_symbol_fields": retail_got.SYMBOL_FIELDS,
            "credit": ZERO}


def render(context):
    source = retail_got._render_sources(context)
    lines = ["SECTIONS {", " .plt 0x27e3c8 : { *(.plt) }",
             *[f' {output} {address & ~1:#x} : {{ "original.o"(.text.{name}) }}'
               for name, address, _, _, output in TARGETS],
             " .dynamic 0x673aa0 : { *(.dynamic) }", " .got 0x673b88 : { *(.got.plt) *(.got) }",
             " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }",
             " .hash 0xc00000 : { *(.hash) }", " .dynsym : { *(.dynsym) }", " .dynstr : { *(.dynstr) }",
             " .rel.dyn : { *(.rel.dyn) *(.rel.got) }", " .rel.plt : { *(.rel.plt) }", "}", ""]
    return {**source, "script": ("context.ld", "\n".join(lines))}


def validate_mapping(elf, symbol, pool):
    start = symbol.st_value & ~1
    observed = Counter((s.st_value - start, s.name.split(".", 1)[0], s.st_info, s.st_other, s.st_size)
                       for s in elf.symbols if s.table == ".symtab" and s.st_shndx == symbol.st_shndx
                       and start <= s.st_value < start + symbol.st_size and s.name.startswith("$"))
    require(observed == Counter({(0, "$t", 0, 0, 0): 1, (pool, "$d", 0, 0, 0): 1}),
            "Character Thumb/literal mapping differs")


def validate_object(elf, record):
    require((elf.e_machine, elf.e_type, elf.e_flags, len(elf.data)) == (EM_ARM, ET_REL, 0x05000000, 1872)
            and digest(elf.data) == ORIGINAL_SHA, "Character original object identity differs")
    symbols = [s for s in elf.symbols if s.table == ".symtab"]
    sites = list(relocations(elf))
    definitions = {s.name for s in symbols if s.st_bind and not s.is_undefined}
    expected_imports = {"_GLOBAL_OFFSET_TABLE_", *record["external_functions"], *record["external_globals"]}
    imports = [s for s in symbols if s.st_bind and s.is_undefined]
    require(definitions == set(SELECTED) and Counter(s.name for s in imports) == Counter(expected_imports)
            and all((s.st_info, s.st_value, s.st_size, s.st_other, s.st_shndx) == (16, 0, 0, 0, 0) for s in imports)
            and Counter(s.name for s in elf.sections if s.is_alloc and s.sh_size) == Counter(PLACEMENTS.keys())
            and len(sites) == 12, "Character original allocation or symbol scope differs")
    proved = {}
    total = 0
    for name, _, size, pool, _ in TARGETS:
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
        target = record["targets"][name]
        require(roles == target["roles"], "Character exact relocation roles or implicit bytes differ")
        omitted = {i for offset, *_ in roles for i in range(offset, offset + 4)}
        fixed = bytes(byte for i, byte in enumerate(body) if i not in omitted)
        require(digest(fixed) == target["fixed_sha256"], "Character fixed original instruction bytes differ")
        total += len(fixed)
        proved[name] = {"roles": roles, "fixed_bytes": len(fixed)}
    require(total == 116 and sum(len(row["roles"]) for row in proved.values()) == 12, "Character original proof incomplete")
    return proved


def validate_consumers(body, name, address, record):
    start = address & ~1
    for offset, r_type, target, implicit in record["targets"][name]["roles"]:
        if r_type == 10:
            destination = int(record["external_functions"][target]["address"], 16) & ~1
            require(direct_branch(body, offset, start + offset, "thumb") == (4, 0xf000d000, destination),
                    "Character Thumb helper call target differs")
        else:
            value, = unpack_from("<I", body, offset)
            if r_type == 25:
                require(value + start + offset - int.from_bytes(bytes.fromhex(implicit), "little") == GOT,
                        "Character GOTPC origin differs")
            else:
                require(value + GOT == int(record["external_globals"][target]["got_slot"], 16),
                        "Character GOT operand bound to the wrong global")
    for offset, slot in record["targets"][name]["virtual_slots"]:
        load, call = unpack_from("<HH", body, offset - 2)
        require(call == 0x4798 and (load & 0xf83f, ((load >> 6) & 31) * 4) == (0x681b, slot),
                "Character measured direct-register virtual call or slot differs")


def validate_code(elf, symbol, name, address, size, pool, record, output, flags):
    sec = elf.sections[symbol.st_shndx]
    body = symbol_bytes(elf, symbol)
    require((symbol.st_size, symbol.st_info, symbol.st_other, sec.name) == (size, 18, 0, output)
            and digest(body) == record["targets"][name]["sha256"], "Character selected code bytes or ownership differ")
    assert_relocation_free(elf, symbol)
    validate_mapping(elf, symbol, pool)
    validate_consumers(body, name, address, record)
    exact_file_load(elf, sec, flags)
    return body


def validate_retail(elf, spec, record, root=ROOT):
    context = expand(record, root)
    require(digest(elf.data) == RETAIL_SHA and tuple(elf.needed_libraries()) == DSOS
            and retail_bindings(elf, spec) == record["external_functions"]
            and retail_got._inventory_tables(elf) == tuple(context[key] for key in COMMON),
            "Character live retail or full GOT/PLT inventory differs")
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
