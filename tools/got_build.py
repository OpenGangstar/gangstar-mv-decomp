"""Fixed, uncredited Miami context build; no caller-selected linker policy."""

import json
import os
from pathlib import Path
import re
import shutil

from . import retail_got
from .elf import ElfFile, EM_ARM, ET_DYN, ET_REL, SHN_ABS
from .got_context import validate_linked_context
from .project import digest, select, retail_blob


SELECTED = ("_ZN10AnimObjectC1Ev", "_ZN10AnimObjectC2Ev")
PLACEMENTS = {".text." + SELECTED[0]: 0x363040, ".text." + SELECTED[1]: 0x36306c}


FOLLOW_RECORD_ROOT = Path(__file__).resolve().parents[1]

def _follow_records(manifest):
    from .follow_camera_update_calls import (SOURCE_PATH, SOURCE_SHA256, CONTEXT_PATH, CONTEXT_FILE_SHA256)
    from .nobits_globals import _same_typed
    record_path = FOLLOW_RECORD_ROOT / CONTEXT_PATH
    source_path = FOLLOW_RECORD_ROOT / SOURCE_PATH
    record_bytes, source_bytes = record_path.read_bytes(), source_path.read_bytes()
    _require(digest(record_bytes) == CONTEXT_FILE_SHA256 and b"\r" not in record_bytes,
             "FollowCamera versioned record bytes differ")
    _require(_same_typed(json.loads(record_bytes), manifest), "FollowCamera parsed/disk record differs")
    _require(digest(source_bytes) == SOURCE_SHA256, "FollowCamera source bytes differ")
    return {str(record_path.resolve()): digest(record_bytes), str(source_path.resolve()): digest(source_bytes)}

def _camera_records(manifest):
    from .camera_init_calls import (SOURCE_PATH, SOURCE_SHA256, CONTEXT_PATH, CONTEXT_FILE_SHA256)
    from .nobits_globals import _same_typed
    record_path = FOLLOW_RECORD_ROOT / CONTEXT_PATH
    source_path = FOLLOW_RECORD_ROOT / SOURCE_PATH
    record_bytes, source_bytes = record_path.read_bytes(), source_path.read_bytes()
    _require(digest(record_bytes) == CONTEXT_FILE_SHA256 and b"\r" not in record_bytes,
             "Camera init versioned record bytes differ")
    _require(_same_typed(json.loads(record_bytes), manifest), "Camera init parsed/disk record differs")
    _require(digest(source_bytes) == SOURCE_SHA256, "Camera init source bytes differ")
    return {str(record_path.resolve()): digest(record_bytes), str(source_path.resolve()): digest(source_bytes)}

def _manager_records(manifest):
    from .camera_manager_update_calls import (SOURCE_PATH, SOURCE_SHA256, CONTEXT_PATH, CONTEXT_FILE_SHA256)
    from .nobits_globals import _same_typed
    record_path = FOLLOW_RECORD_ROOT / CONTEXT_PATH
    source_path = FOLLOW_RECORD_ROOT / SOURCE_PATH
    record_bytes, source_bytes = record_path.read_bytes(), source_path.read_bytes()
    _require(digest(record_bytes) == CONTEXT_FILE_SHA256 and b"\r" not in record_bytes,
             "CameraManager update versioned record bytes differ")
    _require(_same_typed(json.loads(record_bytes), manifest), "CameraManager update parsed/disk record differs")
    _require(digest(source_bytes) == SOURCE_SHA256, "CameraManager update source bytes differ")
    return {str(record_path.resolve()): digest(record_bytes), str(source_path.resolve()): digest(source_bytes)}


def _onspawn_records(manifest):
    from .character_onspawn_calls import (SOURCE_PATH, SOURCE_SHA256, CONTEXT_PATH, CONTEXT_FILE_SHA256)
    from .nobits_globals import _same_typed
    record_path = FOLLOW_RECORD_ROOT / CONTEXT_PATH
    source_path = FOLLOW_RECORD_ROOT / SOURCE_PATH
    record_bytes, source_bytes = record_path.read_bytes(), source_path.read_bytes()
    _require(digest(record_bytes) == CONTEXT_FILE_SHA256 and b"\r" not in record_bytes,
             "OnSpawn versioned record bytes differ")
    _require(_same_typed(json.loads(record_bytes), manifest), "OnSpawn parsed/disk record differs")
    _require(digest(source_bytes) == SOURCE_SHA256, "OnSpawn source bytes differ")
    return {str(record_path.resolve()): digest(record_bytes), str(source_path.resolve()): digest(source_bytes)}

def _follow_join(snapshot, parsed_hashes, binaries):
    _require(all(snapshot.get(path) == pin for path, pin in parsed_hashes.items()),
             "FollowCamera parsed record/source changed before snapshot")
    _require(all(snapshot.get(path) == pin for path, pin in binaries.items()),
             "FollowCamera compiler/tool changed before snapshot")

def _follow_plan(sources, obj, output, dsos):
    directory = sources["global_source"].parent
    objects = {name: path.with_suffix(".o") for name, path in sources.items()}
    plan = [("as", ("--version",), {"capture_output": True, "text": True}),
            ("ld", ("--version",), {"capture_output": True, "text": True})]
    plan += [("gcc", tuple([*retail_got.HARNESS_FLAGS, "-c", sources[name], "-o", objects[name]]), {})
             for name in ("global_source", "import_source")]
    plan += [("as", ("-march=armv5te", "-meabi=5", "-o", objects[name], sources[name]), {})
             for name in ("early_metadata", "late_metadata")]
    plan += [("ld", tuple(["-shared", "-Bsymbolic", "-L", dsos[0].parent, "-rpath-link", dsos[0].parent,
             "-T", directory / "context.ld", "-Map", directory / "context.map", "-o", output,
             objects["early_metadata"], *dsos, objects["global_source"], objects["import_source"],
             obj.name, objects["late_metadata"]]), {"cwd": obj.parent})]
    return tuple((name, tuple(map(str, args)), tuple(sorted((k, str(v) if isinstance(v, Path) else v)
                 for k, v in kwargs.items()))) for name, args, kwargs in plan)

def _follow_request(plan, index, name, args, kwargs):
    normalized = (name, tuple(map(str, args)), tuple(sorted((k, str(v) if isinstance(v, Path) else v)
                  for k, v in kwargs.items())))
    _require(index < len(plan) and normalized == plan[index], "FollowCamera fixed command recipe drift")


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


def build_context(obj, output, placements, manifest, *, tool, retail=None, profile="miami-got-v1"):
    """Build the fixed ET_DYN profile from pinned inputs and prove all context.

    tool has the existing build.tool calling convention, including raising on
    command failure. The caller owns compiler-version checks and retry policy.
    No generated context receives game/data/unit credit.
    """
    obj, output = Path(obj).resolve(), Path(output).resolve()
    _require(profile in (retail_got.PROFILE, *retail_got.LOCAL_STRING_PROFILES,
                        retail_got.APPLICATION_INSTANCE_PROFILE, retail_got.DRIVING_HUD_SHOW_PROFILE, retail_got.RACE_RESET_PROFILE, retail_got.FOLLOW_CAMERA_UPDATE_PROFILE, retail_got.CAMERA_INIT_PROFILE, retail_got.CAMERA_MANAGER_UPDATE_PROFILE, retail_got.CHARACTER_ONSPAWN_PROFILE),
             "unknown context build profile")
    local_string = profile in retail_got.LOCAL_STRING_PROFILES
    vehicle = profile == retail_got.VEHICLE_LOCAL_STRING_PROFILE
    singleton = profile == retail_got.APPLICATION_INSTANCE_PROFILE
    follow = profile == retail_got.FOLLOW_CAMERA_UPDATE_PROFILE
    camera = profile == retail_got.CAMERA_INIT_PROFILE
    manager = profile == retail_got.CAMERA_MANAGER_UPDATE_PROFILE
    onspawn = profile == retail_got.CHARACTER_ONSPAWN_PROFILE
    portable = follow or camera or manager or onspawn
    race = profile == retail_got.RACE_RESET_PROFILE
    driving = profile == retail_got.DRIVING_HUD_SHOW_PROFILE
    strict_inputs = local_string or singleton or driving or race or portable
    selected = (("_ZN9Character7OnSpawnEv",) if onspawn else
                ("_ZN13CameraManager6updateEi",) if manager else
                ("_ZN6Camera4initEP11LevelObjecti",) if camera else
                ("_ZN12FollowCamera6updateEf",) if follow else
                ("_ZN4Race5resetEv",) if race else
                ("_ZN11CDrivingHud4showEv",) if driving else
                ("_ZN11Application11GetInstanceEv",) if singleton else
                ("_ZN7Structs7Vehicle4ReadER10DataStream",) if vehicle else
                ("_ZN7Structs10SpawnPoint4ReadER10DataStream",) if local_string else SELECTED)
    expected_placements = ({".text." + selected[0]: 0x31067c} if onspawn else
                           {".text." + selected[0]: 0x3512e4} if manager else
                           {".text." + selected[0]: 0x350074} if camera else
                           {".text." + selected[0]: 0x352c78} if follow else
                           {".text." + selected[0]: 0x2e715c} if race else
                           {".text." + selected[0]: 0x2b4f34} if driving else
                           {".text." + selected[0]: 0x282408} if singleton else
                           {".text." + selected[0]: 0x29df78 if vehicle else 0x29dd94}
                           if local_string else PLACEMENTS)
    basename = ("character-onspawn.o" if onspawn else "camera-manager-update.o" if manager else "camera-init.o" if camera else "follow-camera-update.o" if follow else "race-reset.o" if race else "driving-hud-show.o" if driving else "application-instance.o" if singleton else "structs-vehicle-read.o" if vehicle else
                "structs-spawnpoint-read.o" if local_string else "animobject-constructors.o")
    _require(obj.name == basename, "selected object basename is not canonical")
    _require(placements == expected_placements, "GOT production placements must match the fixed profile")
    if onspawn:
        from .nobits_globals import _same_typed
        _require(_same_typed(placements, expected_placements),
                 "OnSpawn placements require exact typed addresses")
    _require(output != obj, "context output must not replace selected input")
    compiled = ElfFile.load(str(obj))
    _require(compiled.e_machine == EM_ARM and compiled.e_type == ET_REL
             and compiled.e_flags == 0x05000000, "selected input must be ARM EABI5 ET_REL")
    definitions = [symbol.name for symbol in compiled.defined_symbols(".symtab") if symbol.st_bind > 0]
    _require(len(definitions) == len(selected) and set(definitions) == set(selected),
             "selected object must define only the pinned constructor pair")
    _require(manifest.get("selected_objects") == [{"name": obj.name,
             "sha256": digest(compiled.data), "definitions": definitions}],
             "selected object bytes/definition order differ from manifest")
    permitted_sections = set(expected_placements) | ({".rodata.str1.4"} if local_string else set())
    _require(all(not section.is_alloc or not section.sh_size or section.name in permitted_sections
                 for section in compiled.sections), "selected object contains unrelated allocated payload")
    if local_string:
        from .local_string_calls import validate_object, FUNCTION_PINS, VEHICLE_FUNCTION_PINS, VEHICLE_PROFILE
        validate_object(compiled, [select(compiled, name, kind="code") for name in selected],
                        VEHICLE_FUNCTION_PINS if vehicle else FUNCTION_PINS,
                        **({"profile": VEHICLE_PROFILE} if vehicle else {}))
    if singleton:
        from .application_instance_calls import validate_object
        validate_object(compiled, [select(compiled, name, kind="code") for name in selected],
                        {}, manifest["external_globals"])
    if portable:
        if onspawn:
            from .character_onspawn_calls import validate_object, EXTERNAL_FUNCTIONS
        elif manager:
            from .camera_manager_update_calls import validate_object, EXTERNAL_FUNCTIONS
        elif camera:
            from .camera_init_calls import validate_object, EXTERNAL_FUNCTIONS
        else:
            from .follow_camera_update_calls import validate_object, EXTERNAL_FUNCTIONS
        from .nobits_globals import _same_typed
        _require(_same_typed(manifest.get("selected_objects"), [{"name": basename,
            "sha256": digest(compiled.data), "definitions": list(selected)}]),
            "FollowCamera selected object typed record differs")
        validate_object(compiled, [select(compiled, name, kind="code") for name in selected],
                        EXTERNAL_FUNCTIONS, manifest["external_globals"])
        parsed_follow_records = (_onspawn_records(manifest) if onspawn else
                                 _manager_records(manifest) if manager else
                                 _camera_records(manifest) if camera else _follow_records(manifest))
    if race:
        from .race_reset_calls import validate_object, EXTERNAL_FUNCTIONS
        from .nobits_globals import _same_typed
        _require(_same_typed(manifest.get("selected_objects"), [{"name": basename,
            "sha256": digest(compiled.data), "definitions": list(selected)}]),
            "Race selected object typed record differs")
        validate_object(compiled, [select(compiled, name, kind="code") for name in selected],
                        EXTERNAL_FUNCTIONS, manifest["external_globals"])
    if driving:
        from .driving_hud_show_calls import validate_object, EXTERNAL_FUNCTIONS
        validate_object(compiled, [select(compiled, name, kind="code") for name in selected],
                        EXTERNAL_FUNCTIONS, manifest["external_globals"])
    binaries = {name: _binary(name) for name in ("gcc", "as", "ld")}
    discovered_follow_binaries = _hashes(binaries.values()) if portable else {}
    dsos = _dsos(binaries["gcc"])
    original_inputs = [obj, *dsos, *binaries.values()]
    if portable:
        original_inputs += [Path(path) for path in parsed_follow_records]
    if retail is not None and Path(retail.path).is_file():
        original_inputs.append(Path(retail.path))
    _require(output not in {path.resolve() for path in original_inputs},
             "context output must not replace a pinned input")
    initial = _hashes(original_inputs)
    if portable:
        _follow_join(initial, parsed_follow_records, discovered_follow_binaries)
    if strict_inputs:
        _require(initial[str(obj)] == digest(compiled.data), "selected object changed before input snapshot")
        _require(not output.exists() or all(not output.samefile(path) for path in original_inputs),
                 "context output aliases a pinned input")
        if retail is not None:
            _require(digest(retail.data) == retail_got.RETAIL_SHA256,
                     "parsed retail bytes differ from pinned image")
            if Path(retail.path).is_file():
                _require(retail_blob(Path(retail.path)) == retail.data,
                         "disk retail differs from parsed pinned image")
                _unchanged(initial)
    directory = output.parent / (output.stem + ".context")
    directory.mkdir(parents=True, exist_ok=True)
    profile_options = {"profile": profile} if strict_inputs else {}
    if retail is None:
        generated = retail_got.generate_recorded_context(manifest, [compiled], dsos, directory, **profile_options)
    else:
        generated = retail_got.generate_context(retail, [compiled], dsos, directory, **profile_options)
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
    generated_snapshots = {}
    follow_plan = _follow_plan(sources, obj, output, dsos) if portable else ()

    def run(name, *args, **kwargs):
        if portable:
            _unchanged(initial)
            _unchanged(generated_snapshots)
            _follow_request(follow_plan, len(commands), name, args, kwargs)
        result = tool(name, *args, **kwargs)
        _require(result is not None and result.returncode == 0, f"{name}: context command failed")
        if portable:
            _unchanged(initial)
            _unchanged(generated_snapshots)
            _require(isinstance(result.args, (tuple, list)) and len(result.args) == len(args) + 1
                     and list(map(str, result.args[1:])) == list(map(str, args)),
                     "FollowCamera executed arguments differ from fixed command")
            actual = shutil.which(str(result.args[0])) or str(result.args[0])
            _require(Path(actual).resolve() == binaries[name], "FollowCamera executed tool identity differs")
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
        if portable:
            generated_snapshots.update(_hashes([objects[name]]))
    if not portable:
        generated_snapshots = {}
    global_names = {row["name"] for row in manifest["global_references"]}
    if portable:
        if onspawn:
            from .character_onspawn_context import validate_seed_objects
        elif manager:
            from .camera_manager_update_context import validate_seed_objects
        elif camera:
            from .camera_init_context import validate_seed_objects
        else:
            from .follow_camera_update_context import validate_seed_objects
        validate_seed_objects(objects["global_source"], objects["import_source"])
        _unchanged(generated_snapshots)
    if race:
        generated_snapshots.update(_hashes([objects["global_source"], objects["import_source"]]))
        from .race_reset_context import validate_seed_objects
        validate_seed_objects(objects["global_source"], objects["import_source"])
        _unchanged(generated_snapshots)
    for name, late in (("early_metadata", False), ("late_metadata", True)):
        run("as", "-march=armv5te", "-meabi=5", "-o", objects[name], sources[name])
        if race or portable:
            generated_snapshots.update(_hashes([objects[name]]))
        _metadata_object(objects[name], [row for row in manifest["context_symbols"]
                                       if (row[0] in global_names) == late])
    if driving:
        from .driving_hud_show_context import validate_seed_objects
        validate_seed_objects(objects["global_source"], objects["import_source"])
    if race or portable:
        _unchanged(generated_snapshots)
    script = directory / "context.ld"
    if onspawn:
        script.write_text("SECTIONS {\n .plt 0x27e3c8 : { *(.plt) }\n"
                          ' .character_onspawn 0x31067c : { "character-onspawn.o"(.text._ZN9Character7OnSpawnEv) }\n'
                          " .dynamic 0x673aa0 : { *(.dynamic) }\n"
                          " .got 0x673b88 : { *(.got.plt) *(.got) }\n"
                          " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }\n"
                          " .hash 0xc00000 : { *(.hash) }\n .dynsym : { *(.dynsym) }\n"
                          " .dynstr : { *(.dynstr) }\n .rel.dyn : { *(.rel.dyn) }\n"
                          " .rel.plt : { *(.rel.plt) }\n}\n", encoding="ascii", newline="\n")
    elif manager:
        script.write_text("SECTIONS {\n .plt 0x27e3c8 : { *(.plt) }\n"
                          ' .manager_update 0x3512e4 : { "camera-manager-update.o"(.text._ZN13CameraManager6updateEi) }\n'
                          " .dynamic 0x673aa0 : { *(.dynamic) }\n"
                          " .got 0x673b88 : { *(.got.plt) *(.got) }\n"
                          " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }\n"
                          " .hash 0xc00000 : { *(.hash) }\n .dynsym : { *(.dynsym) }\n"
                          " .dynstr : { *(.dynstr) }\n .rel.dyn : { *(.rel.dyn) }\n"
                          " .rel.plt : { *(.rel.plt) }\n}\n", encoding="ascii", newline="\n")
    elif camera:
        script.write_text("SECTIONS {\n .plt 0x27e3c8 : { *(.plt) }\n"
                          ' .camera_init 0x350074 : { "camera-init.o"(.text._ZN6Camera4initEP11LevelObjecti) }\n'
                          " .dynamic 0x673aa0 : { *(.dynamic) }\n"
                          " .got 0x673b88 : { *(.got.plt) *(.got) }\n"
                          " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }\n"
                          " .hash 0xc00000 : { *(.hash) }\n .dynsym : { *(.dynsym) }\n"
                          " .dynstr : { *(.dynstr) }\n .rel.dyn : { *(.rel.dyn) }\n"
                          " .rel.plt : { *(.rel.plt) }\n}\n", encoding="ascii", newline="\n")
    elif follow:
        script.write_text("SECTIONS {\n .plt 0x27e3c8 : { *(.plt) }\n"
                          ' .follow_update 0x352c78 : { "follow-camera-update.o"(.text._ZN12FollowCamera6updateEf) }\n'
                          " .dynamic 0x673aa0 : { *(.dynamic) }\n"
                          " .got 0x673b88 : { *(.got.plt) *(.got) }\n"
                          " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }\n"
                          " .hash 0xc00000 : { *(.hash) }\n .dynsym : { *(.dynsym) }\n"
                          " .dynstr : { *(.dynstr) }\n .rel.dyn : { *(.rel.dyn) }\n"
                          " .rel.plt : { *(.rel.plt) }\n}\n", encoding="ascii", newline="\n")
    elif race:
        script.write_text("SECTIONS {\n .plt 0x27e3c8 : { *(.plt) }\n"
                          ' .race_reset 0x2e715c : { "race-reset.o"(.text._ZN4Race5resetEv) }\n'
                          " .dynamic 0x673aa0 : { *(.dynamic) }\n"
                          " .got 0x673b88 : { *(.got.plt) *(.got) }\n"
                          " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }\n"
                          " .hash 0xc00000 : { *(.hash) }\n .dynsym : { *(.dynsym) }\n"
                          " .dynstr : { *(.dynstr) }\n .rel.dyn : { *(.rel.dyn) }\n"
                          " .rel.plt : { *(.rel.plt) }\n}\n", encoding="ascii", newline="\n")
    elif driving:
        script.write_text("SECTIONS {\n .plt 0x27e3c8 : { *(.plt) }\n"
                          ' .driving_show 0x2b4f34 : { "driving-hud-show.o"(.text._ZN11CDrivingHud4showEv) }\n'
                          " .dynamic 0x673aa0 : { *(.dynamic) }\n"
                          " .got 0x673b88 : { *(.got.plt) *(.got) }\n"
                          " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }\n"
                          " .hash 0xc00000 : { *(.hash) }\n .dynsym : { *(.dynsym) }\n"
                          " .dynstr : { *(.dynstr) }\n .rel.dyn : { *(.rel.dyn) }\n"
                          " .rel.plt : { *(.rel.plt) }\n}\n", encoding="ascii", newline="\n")
    elif singleton:
        script.write_text("SECTIONS {\n .plt 0x27e3c8 : { *(.plt) }\n"
                          ' .application_instance 0x282408 : { "application-instance.o"(.text._ZN11Application11GetInstanceEv) }\n'
                          " .dynamic 0x673aa0 : { *(.dynamic) }\n"
                          " .got 0x673b88 : { *(.got.plt) *(.got) }\n"
                          " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }\n"
                          " .hash 0xc00000 : { *(.hash) }\n .dynsym : { *(.dynsym) }\n"
                          " .dynstr : { *(.dynstr) }\n .rel.dyn : { *(.rel.dyn) }\n"
                          " .rel.plt : { *(.rel.plt) }\n}\n", encoding="ascii", newline="\n")
    elif local_string:
        prefix = "vehicle" if vehicle else "spawn"
        text_address, = expected_placements.values()
        filename_address = 0x5b9218 if vehicle else 0x5b91cc
        selected_sections = (
            f' .{prefix}_read {text_address:#x} : {{ "{basename}"(.text.{selected[0]}) }}\n'
            f' .{prefix}_filename {filename_address:#x} : {{ "{basename}"(.rodata.str1.4) }}\n')
        script.write_text("SECTIONS {\n .plt 0x27e3c8 : { *(.plt) }\n" + selected_sections +
                          " .dynamic 0x673aa0 : { *(.dynamic) }\n"
                          " .got 0x673b88 : { *(.got.plt) *(.got) }\n"
                          " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }\n"
                          " .hash 0xc00000 : { *(.hash) }\n .dynsym : { *(.dynsym) }\n"
                          " .dynstr : { *(.dynstr) }\n .rel.dyn : { *(.rel.dyn) }\n"
                          " .rel.plt : { *(.rel.plt) }\n}\n", encoding="ascii", newline="\n")
    else:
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
    if race or portable:
        _unchanged(generated_snapshots)
    inputs = _hashes([*original_inputs, *sources.values(), *objects.values(), script,
                      directory / "context-manifest.json"])
    if portable:
        _follow_join(inputs, parsed_follow_records, discovered_follow_binaries)
    if race or portable:
        _require(all(inputs[path] == pin for path, pin in generated_snapshots.items()),
                 "Race generated objects changed before linker input snapshot")
    run("ld", "-shared", "-Bsymbolic", "-L", dsos[0].parent, "-rpath-link", dsos[0].parent,
        "-T", script, "-Map", directory / "context.map", "-o", output,
        objects["early_metadata"], *dsos, objects["global_source"], objects["import_source"],
        obj.name if strict_inputs else obj, objects["late_metadata"],
        **({"cwd": obj.parent} if strict_inputs else {}))
    _unchanged(inputs)
    map_evidence = None
    if local_string:
        from .local_string_map import validate_map
        map_evidence = validate_map((directory / "context.map").read_bytes(), profile=profile)
    elif singleton:
        from .application_instance_map import validate_map
        map_evidence = validate_map((directory / "context.map").read_bytes())
    elif onspawn:
        from .character_onspawn_map import validate_map
        map_evidence = validate_map((directory / "context.map").read_bytes())
    elif manager:
        from .camera_manager_update_map import validate_map
        map_evidence = validate_map((directory / "context.map").read_bytes())
    elif camera:
        from .camera_init_map import validate_map
        map_evidence = validate_map((directory / "context.map").read_bytes())
    elif follow:
        from .follow_camera_update_map import validate_map
        map_evidence = validate_map((directory / "context.map").read_bytes())
    elif race:
        from .race_reset_map import validate_map
        map_evidence = validate_map((directory / "context.map").read_bytes())
    elif driving:
        from .driving_hud_show_map import validate_map
        map_evidence = validate_map((directory / "context.map").read_bytes())
    provenance = {"commands": commands, "binutils_versions": versions,
                  "input_sha256": inputs, "output_sha256": digest(output.read_bytes()),
                  "credit": {"code_bytes": 0, "data_bytes": 0, "complete_units": 0}}
    if portable:
        _require(len(commands) == len(follow_plan), "FollowCamera missing fixed context commands")
        provenance.update(parsed_input_sha256=parsed_follow_records,
                          discovered_tool_sha256=discovered_follow_binaries,
                          fixed_commands=[{"tool": name, "args": list(args), "kwargs": dict(kwargs)}
                                          for name, args, kwargs in follow_plan])
    if strict_inputs:
        from dataclasses import asdict
        provenance.update(profile=profile, working_directory=str(obj.parent),
                          **{"character_onspawn_map" if onspawn else "camera_manager_update_map" if manager else "camera_init_map" if camera else "follow_camera_update_map" if follow else "race_reset_map" if race else "driving_hud_show_map" if driving else "application_instance_map" if singleton else "local_string_map": asdict(map_evidence)})
        if retail is not None:
            provenance["parsed_retail_sha256"] = digest(retail.data)
    (directory / "provenance.json").write_text(json.dumps(provenance, indent=2) + "\n", encoding="utf-8")
    linked = ElfFile.load(str(output))
    _require(linked.e_type == ET_DYN and linked.e_machine == EM_ARM, "context linker did not produce ARM ET_DYN")
    validate_linked_context(linked, manifest, [select(linked, name, kind="code") for name in selected],
                            **profile_options)
    if strict_inputs:
        _require(digest(linked.data) == provenance["output_sha256"],
                 "linked output changed between snapshot and validation")
        _unchanged(inputs)
        _unchanged({str(output): provenance["output_sha256"],
                    str(directory / "context.map"): map_evidence.map_sha256})
    return linked
