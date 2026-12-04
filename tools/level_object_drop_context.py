"""Build and prove the sole closed LevelObject normal retail context."""
from dataclasses import asdict
import json
import os
import shutil
from pathlib import Path
import re
import struct
from tempfile import TemporaryDirectory

from . import retail_got
from .character_onspawn_context import validate_seed_objects
from .elf import EM_ARM, ET_DYN, SHN_ABS, ElfFile
from .got_build import _binary, _dsos, _hashes, _metadata_object, _unchanged
from .got_context import _global_bindings, _got_relocations, _metadata, _multiset, _section
from .initialized_mutable_globals import GLOBAL, validate_descriptor
from .level_object_drop import (
    CALLS, CONTEXT, CONTEXT_SHA256, CREDIT, EXTERNAL_FUNCTIONS, GOT_NAME, INPUT, OBJECT_NAME,
    OBJECT_SHA256, OUTPUT, PROFILE, RETAIL_SHA256, SELECTED_SHA256, SEMANTIC_SHA256, SIZE, SOURCE,
    SOURCE_SHA256, START, TARGET, mappings, require, section_bytes, thumb_bl, validate_object,
)
from .local_string_map import _block
from .nobits_globals import _same_typed
from .project import ROOT, digest, relocations, retail_blob

# Complete measurements from the independently audited ordinary research link.
ALLOCATED = {
    '.plt': [1, 6, 2614216, 3656, 4, 4] + [
        'ca5d74670217f37bc5cd76485fd6da2d380b3eaeca64ffeb2b98f80798b34604'],
    '.level_object_drop': [1, 6, 2760180, 100, 4, 0] + [
        'a13687128b9aa9e461230e3cf905764ee4e8d5e01fa60a39da873ae462c686fa'],
    '.dynamic': [6, 3, 6765216, 208, 4, 8] + [
        '9a50775d5ff5ce3d86a06779179125ee8cf328fee8eefb7a4f3b4bfae7857ae9'],
    '.got': [1, 3, 6765448, 14000, 4, 4] + [
        'b68aebebfe3e5dc915cc6a914273606dddb9e6632b8cd465e59077dff27fc44a'],
    '.seeds': [1, 6, 11534336, 38080, 8, 0] + [
        '8a3863fe583a2ed3932038ed7118d43a50ffb8d52d867d7416a847428331900c'],
    '.hash': [5, 2, 12582912, 172188, 4, 4] + [
        '2f7d59c524d0d4e3811495973da21cbe81378063299bc6e27eb52211f58d4623'],
    '.dynsym': [11, 2, 12755100, 426144, 4, 16] + [
        'b167825a0f405a7f998ba6ce313b91a22d2dd21b90f663f1724eaf2a036fa27d'],
    '.dynstr': [3, 2, 13181244, 1636477, 1, 0] + [
        '672175662e5c75af2a1bfa34819de19ab3e5ef1877a01e86aa83188e49f2620f'],
    '.rel.plt': [9, 2, 14843276, 2424, 4, 8] + [
        '916ad4989006acb9699b789fca311538c326bc135c6c89ade78459cd015cefe1'],
    '.rel.dyn': [9, 2, 14817724, 25552, 4, 8] + [
        'ebee0b9bb11574068bcfbfba27e2cf267365b0efbf7cf2c8f4a3cef14c92b849'],
}
SOURCE_PINS = {'global_source': '9667d934d6df067dd22c97ce40a5883f7528c97e8fd37316e3c1a87864a3bb12',
 'import_source': 'f909ab2d3cceb467166ece6f739b3772bc8275f8232c876cd4ea596fc0bc2a1d',
 'early_metadata': 'bd9df177d1969d00a330ae5461cceae9130582509e5ac49321a0a5fa6c922baf',
 'late_metadata': 'e9653f659da10ed712bcb93bf52bc6fe87111a28dc096a1ab1a4b3310c556f47'}
SCRIPT = r"""SECTIONS {
 .plt 0x27e3c8 : { *(.plt) }
 .level_object_drop 0x2a1df4 : { "level-object-drop-scene-node.o"(.text._ZN11LevelObject13dropSceneNodeEv) }
 .dynamic 0x673aa0 : { *(.dynamic) }
 .got 0x673b88 : { *(.got.plt) *(.got) }
 .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }
 .hash 0xc00000 : { *(.hash) }
 .dynsym : { *(.dynsym) }
 .dynstr : { *(.dynstr) }
 .rel.dyn : { *(.rel.dyn) }
 .rel.plt : { *(.rel.plt) }
}
"""


def validate_manifest(manifest):
    keys = set(retail_got.CONTEXT_KEYS) | {"schema_version", "profile", "retail", "selected_objects",
        "dsos", "credit", "context_sha256", "artifacts", "build_hints"}
    require(set(manifest) == keys and _same_typed(manifest["schema_version"], 1)
            and manifest["profile"] == PROFILE and _same_typed(manifest["credit"], CREDIT)
            and _same_typed(manifest["retail"], {"name": "libGangster2.so", "sha256": RETAIL_SHA256})
            and _same_typed(manifest["build_hints"], retail_got._build_hints("arm-eabi-")),
            "LevelObject dedicated context schema differs")
    require(_same_typed(manifest["selected_objects"], [
        {"name": OBJECT_NAME, "sha256": OBJECT_SHA256, "definitions": [TARGET]}]),
        "LevelObject dedicated context selected object differs")
    require(type(manifest["external_globals"]) is dict and set(manifest["external_globals"]) == {GLOBAL},
            "LevelObject context must bind only the original mutable array")
    validate_descriptor(GLOBAL, manifest["external_globals"][GLOBAL])
    canonical = json.dumps({key: manifest[key] for key in retail_got.CONTEXT_KEYS},
                           sort_keys=True, separators=(",", ":")).encode("ascii")
    require(manifest["context_sha256"] == digest(canonical) == SEMANTIC_SHA256,
            "LevelObject dedicated context semantic hash differs")
    require(digest((json.dumps(manifest, separators=(",", ":")) + "\n").encode("ascii")) == CONTEXT_SHA256,
            "LevelObject dedicated context manifest hash differs")


def map_ownership(raw):
    text = raw.decode("utf-8")
    require("\0" not in text and text.count("Linker script and memory map") == 1, "Invalid LevelObject GNU map")
    lines = text.splitlines()
    headers = [i for i, line in enumerate(lines) if re.match(re.escape(OUTPUT) + r"(?:\s|$)", line)]
    require(len(headers) == 1, "Require one LevelObject selected output map block")
    selector = f"{OBJECT_NAME}({INPUT})"
    require(sum(line.strip() == selector for line in lines) == 1, "Require one exact LevelObject selected selector")
    require(sum(line.strip() == selector or re.match(re.escape(INPUT) + r"(?:\s|$)", line.lstrip())
                is not None for line in lines) == 2, "LevelObject selected input outside its map contribution")
    return _block(lines, headers[0], OUTPUT, INPUT, START, SIZE, input_object=OBJECT_NAME,
                  code_output=OUTPUT, filename_output=".dynamic", demangled="LevelObject::dropSceneNode()")


def stored_loads(elf, sections):
    offset, = struct.unpack_from("<I", elf.data, 28)
    stride, count = struct.unpack_from("<HH", elf.data, 42)
    require(offset >= 52 and stride == 32 and count > 0 and offset + stride * count <= len(elf.data),
            "Malformed LevelObject linked program header table")
    loads = []
    for i in range(count):
        row = struct.unpack_from("<8I", elf.data, offset + stride * i)
        kind, file_offset, address, _, stored, memory, _, alignment = row
        if kind != 1:
            continue
        require(stored <= memory and file_offset + stored <= len(elf.data)
                and address + memory <= 0x100000000
                and (alignment <= 1 or (alignment & (alignment - 1) == 0 and file_offset % alignment == address % alignment)),
                "Invalid LevelObject linked PT_LOAD extent")
        require(not (address < 0x6774f8 and 0x6773f8 < address + stored),
                "LevelObject linked PT_LOAD would duplicate the mutable pool payload")
        loads.append((i, row))
    owners = {}
    for section in sections:
        end = section.sh_addr + section.sh_size
        hits = [(i, row) for i, row in loads if section.sh_addr < row[2] + row[5] and row[2] < end]
        require(len(hits) == 1, f"{section.name}: missing or ambiguous LevelObject PT_LOAD owner")
        i, row = hits[0]
        _, file_offset, address, _, stored, _, flags, _ = row
        required = 4 | (2 if section.sh_flags & 1 else 0) | (1 if section.is_exec else 0)
        require(address <= section.sh_addr and end <= address + stored
                and file_offset + section.sh_addr - address == section.sh_offset and flags & required == required,
                f"{section.name}: LevelObject linked PT_LOAD does not own section bytes")
        owners[section.name] = i
    return owners


def typed_pair(elf, name, value, size, info, section):
    found = [s for s in elf.symbols if s.name == name]
    require(len(found) == 2 and {s.table for s in found} == {".symtab", ".dynsym"}
            and all((s.st_value, s.st_size, s.st_info, s.st_other, s.st_shndx) ==
                    (value, size, info, 0, section) for s in found),
            f"LevelObject linked symbol identity differs for {name}")


def validate_linked(elf, manifest):
    validate_manifest(manifest)
    require((elf.e_type, elf.e_machine, elf.e_flags) == (ET_DYN, EM_ARM, 0x05000002),
            "LevelObject requires a normal ARM EABI5 linked image")
    require(elf.needed_libraries() == [row["name"] for row in manifest["dsos"]],
            "LevelObject linked DSO identities or order differ")
    allocated = [section for section in elf.sections if section.is_alloc and section.sh_size]
    require(len(allocated) == len(ALLOCATED) and {s.name for s in allocated} == set(ALLOCATED),
            "LevelObject linked allocated inventory differs")
    for section in allocated:
        measured = [section.sh_type, section.sh_flags, section.sh_addr, section.sh_size,
                    section.sh_addralign, section.sh_entsize, digest(section_bytes(elf, section))]
        require(measured == ALLOCATED[section.name],
                f"{section.name}: LevelObject complete linked allocation differs")
    for start in ("sh_addr", "sh_offset"):
        spans = sorted((getattr(s, start), getattr(s, start) + s.sh_size) for s in allocated)
        require(all(left[1] <= right[0] for left, right in zip(spans, spans[1:])),
                "Overlapping LevelObject linked allocated sections")
    owners = stored_loads(elf, allocated)
    selected = elf.section(OUTPUT)
    code = section_bytes(elf, selected)
    require(len(code) == SIZE and digest(code) == SELECTED_SHA256
            and mappings(elf, selected) == [(0, "t"), (92, "d")],
            "LevelObject full original-address bytes or mappings differ")
    typed_pair(elf, TARGET, START + 1, SIZE, 0x12, selected.index)
    require(not any(s.name and s.name != TARGET and s.st_type in (1, 2) and s.st_size
                    and s.st_shndx == selected.index for s in elf.symbols), "Extra LevelObject sized code/data alias")
    for offset, name in CALLS:
        helper = EXTERNAL_FUNCTIONS[name]
        address = int(helper["address"], 16)
        require(thumb_bl(code, offset, START) == address - 1, f"{name}: LevelObject linked Thumb call differs")
        typed_pair(elf, name, address, helper["size"], 0x12, SHN_ABS)
    require(code[54:62].hex() == "036800219b6c9847", "LevelObject linked visibility dispatch differs")
    got, got_data = _section(elf, ".got", manifest["got"])
    _section(elf, ".plt", manifest["plt"])
    origins = [s for s in elf.symbols if s.name == GOT_NAME]
    require(len(origins) == 1 and (origins[0].table, origins[0].st_shndx, origins[0].st_value,
            origins[0].st_info, origins[0].st_size, origins[0].st_other) ==
            (".symtab", SHN_ABS, 0x673b88, 1, 0, 2), "LevelObject linked GOT origin differs")
    sites = list(relocations(elf))
    require(all(s.type_id and got.sh_addr + 12 <= s.location and
                s.location + s.overlap_width <= got.sh_addr + got.sh_size for s in sites),
            "LevelObject linked dynamic relocation outside the real GOT")
    layout = {"got": manifest["got"], "relocations": 3497, "roles": {23: 3187, 22: 303, 21: 7},
              "global_references": 3194}
    rows = _got_relocations(elf, sites, got, got_data, profile=layout)
    require(_multiset(rows) == _multiset(manifest["got"]["relocations"]),
            "LevelObject complete normalized GOT roles differ")
    _global_bindings(elf, manifest, got, got_data, rows, {TARGET}, profile=layout)
    imports = [_metadata(s) for s in elf.symbols if s.table == ".dynsym" and s.name and s.is_undefined]
    require(len(imports) == 310 and _multiset(imports) == _multiset(manifest["imports"]),
            "LevelObject exact linked import set differs")
    for offset, register, literal in ((2, 5, 92), (4, 6, 96)):
        op, = struct.unpack_from("<H", code, offset)
        require(op & 0xf800 == 0x4800 and (op >> 8) & 7 == register
                and ((offset + 4) & ~3) + (op & 255) * 4 == literal,
                "LevelObject linked literal consumers differ")
    require(code[8:12].hex() == "7d44aa59" and code[68:70].hex() == "aa59",
            "LevelObject linked mutable GOT reload differs")
    delta, index = struct.unpack_from("<II", code, 92)
    require(START + 12 + delta == got.sh_addr == 0x673b88 and index == 0x1e74
            and got.sh_addr + index == 0x6759fc and struct.unpack_from("<I", got_data, index)[0] == 0x6773f8,
            "LevelObject linked GOT producer/slot/storage join differs")
    slot = [row for row in rows if row["offset"] == index]
    require(len(slot) == 1 and slot[0]["type"] == 23 and slot[0]["raw_value"] == "0x6773f8",
            "LevelObject pool slot lacks its canonical RELATIVE identity")
    typed_pair(elf, GLOBAL, 0x6773f8, 256, 0x11, SHN_ABS)
    return owners


def context_sources(manifest, dsos, retail):
    validate_manifest(manifest)
    pinned = []
    for path, (name, digest_pin) in zip(dsos, retail_got.DSO_PINS, strict=True):
        image = ElfFile.load(str(path))
        require(image.e_type == ET_DYN and image.e_machine == EM_ARM and image.soname() == name
                and digest(image.data) == digest_pin, "LevelObject pinned Android DSO differs")
        pinned.append({"name": name, "sha256": digest_pin, "size": len(image.data)})
    require(_same_typed(pinned, manifest["dsos"]), "LevelObject dedicated DSO record differs")
    if retail is not None:
        from .level_object_drop import validate_retail
        validate_retail(retail, manifest)
        fresh = retail_got._inventory_tables(retail)
        for name, value in zip(("got", "plt", "global_references", "plt_imports", "imports"), fresh, strict=True):
            require(_same_typed(manifest[name], value), f"LevelObject fresh retail {name} differs")
        require(retail.needed_libraries() == [row["name"] for row in pinned], "LevelObject retail DSO order differs")
    sources = retail_got._render_sources(manifest)
    for key, (name, text) in sources.items():
        raw = text.encode("ascii")
        require(digest(raw) == SOURCE_PINS[key] and _same_typed(manifest["artifacts"][key],
                {"path": name, "size": len(raw), "sha256": SOURCE_PINS[key]}),
                f"LevelObject generated context input differs for {key}")
    return sources


def build_context(obj, output, placements, manifest, *, tool, retail=None):
    """Build the normal image and retain map provenance only after full validation."""
    obj, output = Path(obj).resolve(), Path(output).resolve()
    require(obj.name == OBJECT_NAME and placements == {INPUT: START}, "LevelObject canonical input or placement differs")
    compiled = ElfFile.load(str(obj))
    validate_manifest(manifest)
    validate_object(compiled, EXTERNAL_FUNCTIONS, manifest["external_globals"])
    binaries = {name: _binary(name) for name in ("gcc", "as", "ld")}
    dsos = _dsos(binaries["gcc"])
    source, context = ROOT / SOURCE, ROOT / CONTEXT
    inputs = [obj, source, context, *binaries.values(), *dsos]
    if retail is not None:
        inputs.append(Path(retail.path))
        require(retail_blob(Path(retail.path)) == retail.data, "LevelObject parsed/file retail differs")
    require(output not in {path.resolve() for path in inputs}
            and (not output.exists() or not any(output.samefile(path) for path in inputs)),
            "LevelObject output aliases a protected input")
    pins = _hashes(inputs)
    require(pins[str(source.resolve())] == SOURCE_SHA256 and pins[str(context.resolve())] == CONTEXT_SHA256
            and pins[str(obj)] == digest(compiled.data), "LevelObject object/source/context snapshot differs")
    sources = context_sources(manifest, dsos, retail)
    output.parent.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(prefix="lod-", dir=output.parent) as work:
        directory = Path(work)
        tmp_image, tmp_map = directory / output.name, directory / "context.map"
        paths = {}
        for key, (name, text) in sources.items():
            paths[key] = directory / name
            paths[key].write_bytes(text.encode("ascii"))
        script = directory / "context.ld"
        script.write_bytes(SCRIPT.encode("ascii"))
        pins.update(_hashes([*paths.values(), script]))
        args_log = []

        def invoke(name, *args, **kwargs):
            _unchanged(pins)
            result = tool(name, *args, capture_output=True, text=True, **kwargs)
            executable = shutil.which(os.fspath(result.args[0]))
            require(result.returncode == 0 and executable is not None
                    and Path(executable).resolve() == binaries[name]
                    and list(map(str, result.args[1:])) == list(map(str, args)),
                    f"LevelObject {name} invocation differs or failed")
            _unchanged(pins)
            args_log.append({"tool": name, "argv": list(map(str, result.args)),
                             "stdout": result.stdout, "stderr": result.stderr})
            return result.stdout

        for name in ("as", "ld"):
            version = invoke(name, "--version")
            require(re.search(r"\b2\.19(?:\D|$)", version.splitlines()[0] if version else ""),
                    "LevelObject requires GNU binutils 2.19")
        objects = {key: path.with_suffix(".o") for key, path in paths.items()}
        for key in ("global_source", "import_source"):
            invoke("gcc", *retail_got.HARNESS_FLAGS, "-c", paths[key], "-o", objects[key])
            pins.update(_hashes([objects[key]]))
        validate_seed_objects(objects["global_source"], objects["import_source"])
        got_names = {row["name"] for row in manifest["global_references"]}
        for key, late in (("early_metadata", False), ("late_metadata", True)):
            invoke("as", "-march=armv5te", "-meabi=5", "-o", objects[key], paths[key])
            _metadata_object(objects[key], [row for row in manifest["context_symbols"]
                                            if (row[0] in got_names) == late])
            pins.update(_hashes([objects[key]]))
        invoke("ld", "-shared", "-Bsymbolic", "-L", dsos[0].parent, "-rpath-link", dsos[0].parent,
               "-T", script, "-Map", tmp_map, "-o", tmp_image, objects["early_metadata"], *dsos,
               objects["global_source"], objects["import_source"], obj.name, objects["late_metadata"],
               cwd=obj.parent)
        linked = ElfFile.load(str(tmp_image))
        owners = validate_linked(linked, manifest)
        raw_map = tmp_map.read_bytes()
        owner = map_ownership(raw_map)
        _unchanged(pins)
        require(digest(tmp_image.read_bytes()) == digest(linked.data) and tmp_map.read_bytes() == raw_map,
                "LevelObject normal link output changed during verification")
        os.replace(tmp_image, output)
        linked.path = str(output)
        artifacts = output.with_suffix(".context")
        artifacts.mkdir(exist_ok=True)
        (artifacts / "context.map").write_bytes(raw_map)
        provenance = {"profile": PROFILE, "argv_and_streams": args_log, "input_sha256": pins,
                      "normal_elf_sha256": digest(linked.data), "selected_sha256": SELECTED_SHA256,
                      "map_sha256": digest(raw_map), "map_sole_owner": asdict(owner),
                      "load_owners": owners, "credit": CREDIT}
        (artifacts / "provenance.json").write_text(json.dumps(provenance, indent=2) + "\n", encoding="ascii")
        return linked
