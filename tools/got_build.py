"""Fixed, uncredited Miami context build; no caller-selected linker policy."""

import json
import os
from pathlib import Path
import re
import shutil

from . import retail_got
from .elf import ElfFile, EM_ARM, ET_DYN, ET_REL, SHN_ABS
from .got_context import validate_linked_context
from .project import digest, select


SELECTED = ("_ZN10AnimObjectC1Ev", "_ZN10AnimObjectC2Ev")
PLACEMENTS = {".text." + SELECTED[0]: 0x363040, ".text." + SELECTED[1]: 0x36306c}


def _require(condition, message):
    if not condition:
        raise ValueError(message)


def _binary(name):
    found = shutil.which(os.environ.get("ARM_PREFIX", "arm-eabi-") + name)
    _require(found is not None, f"missing ARM tool: {name}")
    return Path(found).resolve()


def _dsos(compiler):
    override = os.environ.get("MIAMI_GOT_DSO_DIR")
    if override:
        directory = Path(override).resolve()
    else:
        directories = [parent / "build/platforms/android-8/arch-arm/usr/lib"
                       for parent in compiler.parents]
        directory = next((candidate for candidate in directories
                          if all((candidate / name).is_file() for name, _ in retail_got.DSO_PINS)), None)
        _require(directory is not None, "cannot locate pinned Android-8 DSOs; set MIAMI_GOT_DSO_DIR")
    paths = [directory / name for name, _ in retail_got.DSO_PINS]
    for path, (_, expected_hash) in zip(paths, retail_got.DSO_PINS):
        _require(path.is_file() and digest(path.read_bytes()) == expected_hash,
                 f"pinned DSO bytes differ: {path.name}")
    return paths


def _hashes(paths):
    return {str(path.resolve()): digest(path.read_bytes()) for path in paths}


def _unchanged(expected):
    for filename, expected_hash in expected.items():
        path = Path(filename)
        _require(path.is_file() and digest(path.read_bytes()) == expected_hash,
                 f"context input changed during build: {filename}")


def _metadata_object(path, expected):
    elf = ElfFile.load(str(path))
    _require(elf.e_machine == EM_ARM and elf.e_type == ET_REL and elf.e_flags == 0x05000000,
             f"{path.name}: metadata must be ARM EABI5 ET_REL")
    _require(not any(section.is_alloc and section.sh_size for section in elf.sections),
             f"{path.name}: metadata allocates bytes")
    actual = [symbol for symbol in elf.symbols if symbol.table == ".symtab" and symbol.name
              and symbol.st_bind > 0]
    _require(len(actual) == len(expected), f"{path.name}: metadata public symbol count differs")
    fields = ("name", "address", "size", "binding", "type", "visibility", "undefined")
    for symbol, row in zip(actual, expected):
        _require([retail_got.symbol_metadata(symbol)[key] for key in fields] == row,
                 f"{path.name}: metadata public identity/order differs")
        _require(symbol.is_undefined or symbol.st_shndx == SHN_ABS,
                 f"{path.name}: metadata definition is not absolute")
        _require(not symbol.is_undefined or not (symbol.st_value or symbol.st_size),
                 f"{path.name}: import has an assigned value or size")


def build_context(obj, output, placements, manifest, *, tool, retail=None):
    """Build the fixed ET_DYN profile from pinned inputs and prove all context.

    tool has the existing build.tool calling convention, including raising on
    command failure. The caller owns compiler-version checks and retry policy.
    No generated context receives game/data/unit credit.
    """
    obj, output = Path(obj).resolve(), Path(output).resolve()
    _require(obj.name == "animobject-constructors.o", "selected object basename is not canonical")
    _require(placements == PLACEMENTS, "GOT production placements must be the fixed constructor pair")
    _require(output != obj, "context output must not replace selected input")
    compiled = ElfFile.load(str(obj))
    _require(compiled.e_machine == EM_ARM and compiled.e_type == ET_REL
             and compiled.e_flags == 0x05000000, "selected input must be ARM EABI5 ET_REL")
    definitions = [symbol.name for symbol in compiled.defined_symbols(".symtab") if symbol.st_bind > 0]
    _require(len(definitions) == 2 and set(definitions) == set(SELECTED),
             "selected object must define only the pinned constructor pair")
    _require(manifest.get("selected_objects") == [{"name": obj.name,
             "sha256": digest(compiled.data), "definitions": definitions}],
             "selected object bytes/definition order differ from manifest")
    _require(all(not section.is_alloc or not section.sh_size or section.name in PLACEMENTS
                 for section in compiled.sections), "selected object contains unrelated allocated payload")
    binaries = {name: _binary(name) for name in ("gcc", "as", "ld")}
    dsos = _dsos(binaries["gcc"])
    original_inputs = [obj, *dsos, *binaries.values()]
    if retail is not None and Path(retail.path).is_file():
        original_inputs.append(Path(retail.path))
    _require(output not in {path.resolve() for path in original_inputs},
             "context output must not replace a pinned input")
    initial = _hashes(original_inputs)
    directory = output.parent / (output.stem + ".context")
    directory.mkdir(parents=True, exist_ok=True)
    if retail is None:
        generated = retail_got.generate_recorded_context(manifest, [compiled], dsos, directory)
    else:
        generated = retail_got.generate_context(retail, [compiled], dsos, directory)
    _require(generated == manifest,
             "generated context differs from the versioned manifest")
    sources = {}
    for name, expected_filename in (("global_source", "global-seed.cpp"),
                                    ("import_source", "import-seed.cpp"),
                                    ("early_metadata", "early-context.s"),
                                    ("late_metadata", "late-context.s")):
        record = manifest["artifacts"][name]
        _require(record["path"] == expected_filename, "context artifact path differs from fixed profile")
        path = directory / expected_filename
        _require(path.is_file() and path.stat().st_size == record["size"]
                 and digest(path.read_bytes()) == record["sha256"], "generated context artifact bytes differ")
        sources[name] = path
    _require(manifest["context_symbol_fields"] == ["name", "address", "size", "binding", "type",
                                                 "visibility", "undefined"],
             "unsupported context symbol row schema")
    _require(manifest["build_hints"]["harness_flags"] == retail_got.HARNESS_FLAGS
             and manifest["build_hints"]["tool_prefix"] == "arm-eabi-"
             and manifest["build_hints"]["link_flags"] == ["-shared", "-Bsymbolic"]
             and manifest["build_hints"]["metadata_assembler_flags"] == ["-march=armv5te", "-meabi=5"],
             "context build hints disagree with fixed policy")
    initial.update(_hashes([*sources.values(), directory / "context-manifest.json"]))
    commands, versions = [], {}

    def run(name, *args, **kwargs):
        result = tool(name, *args, **kwargs)
        _require(result is not None and result.returncode == 0, f"{name}: context command failed")
        commands.append(list(map(str, result.args)) if isinstance(result.args, (list, tuple))
                        else [str(binaries[name]), *map(str, args)])
        return result

    for name in ("as", "ld"):
        version = run(name, "--version", capture_output=True, text=True).stdout
        _require(re.search(r"\b2\.19(?:\D|$)", version.splitlines()[0] if version else "") is not None,
                 f"{name}: expected binutils 2.19")
        versions[name] = version
    objects = {name: path.with_suffix(".o") for name, path in sources.items()}
    for name in ("global_source", "import_source"):
        run("gcc", *retail_got.HARNESS_FLAGS, "-c", sources[name], "-o", objects[name])
    global_names = {row["name"] for row in manifest["global_references"]}
    for name, late in (("early_metadata", False), ("late_metadata", True)):
        run("as", "-march=armv5te", "-meabi=5", "-o", objects[name], sources[name])
        _metadata_object(objects[name], [row for row in manifest["context_symbols"]
                                       if (row[0] in global_names) == late])
    script = directory / "context.ld"
    script.write_text("SECTIONS {\n .plt 0x27e3c8 : { *(.plt) }\n"
                      " .ctor1 0x363040 : { *(.text._ZN10AnimObjectC1Ev) }\n"
                      " .ctor2 0x36306c : { *(.text._ZN10AnimObjectC2Ev) }\n"
                      " .dynamic 0x673aa0 : { *(.dynamic) }\n"
                      " .got 0x673b88 : { *(.got.plt) *(.got) }\n"
                      " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }\n"
                      " .hash 0xc00000 : { *(.hash) }\n .dynsym : { *(.dynsym) }\n"
                      " .dynstr : { *(.dynstr) }\n .rel.dyn : { *(.rel.dyn) }\n"
                      " .rel.plt : { *(.rel.plt) }\n}\n", encoding="ascii", newline="\n")
    _unchanged(initial)
    inputs = _hashes([*original_inputs, *sources.values(), *objects.values(), script,
                      directory / "context-manifest.json"])
    run("ld", "-shared", "-Bsymbolic", "-L", dsos[0].parent, "-rpath-link", dsos[0].parent,
        "-T", script, "-Map", directory / "context.map", "-o", output,
        objects["early_metadata"], *dsos, objects["global_source"], objects["import_source"],
        obj, objects["late_metadata"])
    _unchanged(inputs)
    provenance = {"commands": commands, "binutils_versions": versions,
                  "input_sha256": inputs, "output_sha256": digest(output.read_bytes()),
                  "credit": {"code_bytes": 0, "data_bytes": 0, "complete_units": 0}}
    (directory / "provenance.json").write_text(json.dumps(provenance, indent=2) + "\n", encoding="utf-8")
    linked = ElfFile.load(str(output))
    _require(linked.e_type == ET_DYN and linked.e_machine == EM_ARM, "context linker did not produce ARM ET_DYN")
    validate_linked_context(linked, manifest, [select(linked, name, kind="code") for name in SELECTED])
    return linked
