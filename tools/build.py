
"""Build configured ARM units and verify them against the selected retail ELF."""

import os
import json
import re
import subprocess

from .attribution import attribute_symbols
from .elf import EM_ARM, ET_EXEC, ET_REL, SHN_ABS, ElfFile
from .objective_localization_pins import MODE as OBJECTIVE_LOCALIZATION_MODE
from .file_manager_constructors import MODE as FILE_MANAGER_CTORS_MODE, SELECTED as FILE_MANAGER_CONSTRUCTORS
from .achievements_localization import MODE as ACHIEVEMENTS_LOCALIZATION_MODE, SELECTED as ACHIEVEMENTS_LOCALIZATION
from .got_generic import MODE as GENERIC_GOT_MODE, MODES as GENERIC_MODES, TU_MODE
from .thumb_calls import (binding_assembly, binding_specs, retail_bindings, validate_object,
                          validate_record, validate_linked_arm_calls)
from .project import (
    BUILD, CONFIG, ROOT, address, assert_relocation_free, digest, relocation_sites,
    select, symbol_bytes, relocations,
)

SYMBOL_NAME = re.compile(r"[A-Za-z_.$][A-Za-z0-9_.$]*\Z")
MAPPING_NAME = re.compile(r"\$([adt])(?:\..*)?\Z")
APPLICATION_INSTANCE_MODE = "miami_application_instance_v1"
STATISTICS_CONSTRUCTORS_MODE = "miami_statistics_constructors_v1"
CONTEXT_MODES = (APPLICATION_INSTANCE_MODE, OBJECTIVE_LOCALIZATION_MODE, STATISTICS_CONSTRUCTORS_MODE,
                 FILE_MANAGER_CTORS_MODE, ACHIEVEMENTS_LOCALIZATION_MODE, GENERIC_GOT_MODE, TU_MODE)


def verification_mode(spec):
    mode = spec.get("verification_mode", "default")
    from .statistics_constructor_calls import SELECTED as STATISTICS_SYMBOLS
    owned = set(spec.get("symbols", ())) & set(STATISTICS_SYMBOLS)
    if (owned and mode not in (STATISTICS_CONSTRUCTORS_MODE, TU_MODE)) or (mode == STATISTICS_CONSTRUCTORS_MODE and owned != set(STATISTICS_SYMBOLS)):
        raise ValueError("Statistics constructors require their complete dedicated verification profile")
    selected_symbols = set(spec.get("symbols", ()))
    # got-tools-v3.7.7: a guarded bespoke profile retires into a miami_tu_v1 unit. The guards yield
    # to TU mode only when the TU unit selects the whole family (check_absorbed_families); the
    # repository rules refuse the TU unit while the profile unit still exists (duplicate selections,
    # and tu_rules' coexist check), so the profile unit and its coexist line go in the same change.
    check_absorbed_families(selected_symbols, mode)
    owns_file_manager_ctors = selected_symbols & set(FILE_MANAGER_CONSTRUCTORS)
    if ((owns_file_manager_ctors and mode not in (FILE_MANAGER_CTORS_MODE, TU_MODE))
            or (mode == FILE_MANAGER_CTORS_MODE and selected_symbols != set(FILE_MANAGER_CONSTRUCTORS))):
        raise ValueError("FileManager constructors require their complete dedicated verification profile")
    owns_achievements_localization = ACHIEVEMENTS_LOCALIZATION in selected_symbols
    if ((owns_achievements_localization and mode not in (ACHIEVEMENTS_LOCALIZATION_MODE, TU_MODE))
            or (mode == ACHIEVEMENTS_LOCALIZATION_MODE and selected_symbols != {ACHIEVEMENTS_LOCALIZATION})):
        raise ValueError("Achievements UpdateLocalization requires its dedicated verification profile")
    if mode not in ("default", *CONTEXT_MODES):
        raise ValueError("unknown verification mode")
    if mode in GENERIC_MODES:
        from .got_generic import validate_spec as validate_generic_spec
        validate_generic_spec(spec)
    if mode == "default" and any(key in spec for key in
            ("context", "context_sha256", "external_globals", "local_strings")):
        raise ValueError("GOT context requires its explicit verification mode")
    return mode


def guarded_families():
    """got-tools-v3.7.7: every guarded bespoke profile family, (label, symbols, dedicated mode)."""
    from .statistics_constructor_calls import SELECTED as STATISTICS_SYMBOLS
    families = [("Statistics constructors", STATISTICS_SYMBOLS, STATISTICS_CONSTRUCTORS_MODE),
                ("FileManager constructors", FILE_MANAGER_CONSTRUCTORS, FILE_MANAGER_CTORS_MODE),
                ("Achievements UpdateLocalization", (ACHIEVEMENTS_LOCALIZATION,), ACHIEVEMENTS_LOCALIZATION_MODE)]
    return [(label, frozenset(symbols), dedicated) for label, symbols, dedicated in families]


def check_absorbed_families(selected_symbols, mode):
    """A miami_tu_v1 unit that selects any symbol of a guarded family selects all of it."""
    if mode != TU_MODE:
        return
    for label, symbols, _ in guarded_families():
        if selected_symbols & symbols and not symbols <= selected_symbols:
            raise ValueError(f"{label}: a miami_tu_v1 unit absorbing a guarded profile must select all of it; "
                             f"missing {', '.join(sorted(symbols - selected_symbols)[:5])}")


PARAM_VALUE = re.compile(r"[a-z][a-z0-9-]*=[0-9]+")


def check_unit_source(spec, tool):
    """Every mode: compiler flags pass the generic profile, and the unit's own preprocessed
    source holds no inline assembly and no precompiled-header input."""
    from .check_repository import check_inline_assembly
    from .got_generic import check_flags
    flags, plain, index = spec["flags"], [], 0
    while index < len(flags):
        flag = flags[index]
        if flag == "--param" and index + 1 < len(flags) and PARAM_VALUE.fullmatch(flags[index + 1]):
            index += 2
            continue
        if flag == "-x" and index + 1 < len(flags) and flags[index + 1] in ("c", "c++"):
            index += 2
            continue
        plain.append(flag)
        index += 1
    check_flags(plain)
    source = ROOT / spec["source"]
    expanded = tool("gcc", *flags, "-E", "-P", source, capture_output=True, text=True).stdout
    check_inline_assembly(spec["source"], expanded)
    deps = tool("gcc", *flags, "-M", source, capture_output=True, text=True).stdout
    if ".gch" in deps.lower():
        raise ValueError(f"{spec['source']}: precompiled headers are not allowed as unit inputs")


def got_manifest(spec):
    if verification_mode(spec) in GENERIC_MODES:
        from .got_generic import record_fields
        return record_fields(spec)
    if verification_mode(spec) == ACHIEVEMENTS_LOCALIZATION_MODE:
        from .achievements_localization import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == FILE_MANAGER_CTORS_MODE:
        from .file_manager_constructors import validate_spec
        return validate_spec(spec)
    if verification_mode(spec) == OBJECTIVE_LOCALIZATION_MODE:
        from .objective_localization import read_manifest
        return read_manifest(spec)
    if verification_mode(spec) == STATISTICS_CONSTRUCTORS_MODE:
        from .statistics_constructor_context import validate_spec
        return validate_spec(spec)
    from .got_context import APPLICATION_INSTANCE_PROFILE as profile
    if (verification_mode(spec) != APPLICATION_INSTANCE_MODE
            or spec.get("context") != "config/android-arm-application-instance-context.json"
            or not isinstance(spec.get("context_sha256"), str)
            or not re.fullmatch("[0-9a-f]{64}", spec["context_sha256"])):
        raise ValueError("GOT mode requires the versioned pinned context record")
    raw = (ROOT / spec["context"]).read_bytes()
    if digest(raw) != spec["context_sha256"]:
        raise ValueError("GOT context record SHA-256 differs from configuration")
    manifest = json.loads(raw)
    if (not isinstance(manifest, dict) or manifest.get("profile") != profile["name"]
            or manifest.get("retail", {}).get("sha256") != CONFIG["retail_sha256"]
            or manifest.get("credit") != {"code_bytes": 0, "data_bytes": 0, "complete_units": 0}
            or spec.get("external_globals") != manifest.get("external_globals")
            or set(spec["symbols"]) != set(profile["selected"])):
        raise ValueError("GOT configuration and context evidence disagree")
    for name, entry in spec["symbols"].items():
        if entry["kind"] != "code" or int(entry["address"], 0) != profile["selected"][name]["address"]:
            raise ValueError("GOT selected code differs from the researched profile")
    from .nobits_globals import validate_descriptor
    if (set(spec.get("external_globals", {})) != {"gApplication"}
            or "external_functions" in spec or "local_strings" in spec
            or json.dumps(manifest.get("credit"), sort_keys=True) !=
               json.dumps({"code_bytes": 0, "data_bytes": 0, "complete_units": 0}, sort_keys=True)):
        raise ValueError("singleton configuration differs from its closed no-call profile")
    validate_descriptor("gApplication", spec["external_globals"]["gApplication"])
    return manifest


def validate_got_retail(retail, spec):
    if verification_mode(spec) in GENERIC_MODES:
        from .got_generic import validate_retail as validate_generic_retail
        return validate_generic_retail(retail, spec)
    manifest = got_manifest(spec)
    if verification_mode(spec) == ACHIEVEMENTS_LOCALIZATION_MODE:
        from .achievements_localization import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == FILE_MANAGER_CTORS_MODE:
        from .file_manager_constructors import validate_retail
        return validate_retail(retail, spec, manifest)
    if verification_mode(spec) == OBJECTIVE_LOCALIZATION_MODE:
        from .objective_localization import validate_retail
        validate_retail(retail, manifest)
        return manifest
    if verification_mode(spec) == STATISTICS_CONSTRUCTORS_MODE:
        from .statistics_constructor_context import validate_retail
        return validate_retail(retail, spec, manifest)
    for name, entry in spec["external_globals"].items():
        from .nobits_globals import describe_global
        if describe_global(retail, name) != entry:
            raise ValueError(f"{name}: singleton NOBITS retail identity differs")
    return manifest


def unit_record_validator(spec):
    """validate_unit_record bound to one unit, for callers with many records of it."""
    if verification_mode(spec) in GENERIC_MODES:
        from .got_generic import record_checker
        return record_checker(spec)
    return lambda record: validate_unit_record(spec, record)


def validate_unit_record(spec, record):
    mode = verification_mode(spec)
    if mode not in CONTEXT_MODES:
        return validate_record(spec, record)
    if mode in GENERIC_MODES:
        from .got_generic import check_record as check_generic_record
        return check_generic_record(spec, record)
    manifest = got_manifest(spec)
    if mode == ACHIEVEMENTS_LOCALIZATION_MODE:
        from .achievements_localization import validate_unit_record as validate_achievements_localization_record
        return validate_achievements_localization_record(spec, record, manifest)
    if mode == FILE_MANAGER_CTORS_MODE:
        from .file_manager_constructors import validate_unit_record as validate_file_manager_record
        return validate_file_manager_record(spec, record, manifest)
    if mode == STATISTICS_CONSTRUCTORS_MODE:
        from .statistics_constructor_context import validate_unit_record as validate_statistics_record
        return validate_statistics_record(spec, record, manifest)
    entries = binding_specs(spec)
    if mode == OBJECTIVE_LOCALIZATION_MODE:
        from .objective_localization import check_record
        return check_record(spec, manifest, record, entries)
    if (record.get("verification") != "got_linked_code"
            or record.get("external_functions") != entries
            or record.get("external_globals") != spec["external_globals"]
            or record.get("context_sha256") != spec["context_sha256"]
            or record.get("context_profile") != manifest["profile"]):
        raise ValueError("GOT verification record disagrees with configuration/context")
    return entries


def tool(name, *args, **kwargs):
    command = os.environ.get("ARM_PREFIX", "arm-eabi-") + name
    return subprocess.run([command, *map(str, args)], check=True, **kwargs)


def check_compiler():
    version = tool("gcc", "-dumpversion", capture_output=True, text=True).stdout.strip()
    if version != "4.4.0":
        raise ValueError(f"expected GCC 4.4.0, found {version!r}")


def checked_elf(path, file_type):
    elf = ElfFile.load(str(path))
    if elf.e_machine != EM_ARM or elf.e_type != file_type:
        raise ValueError(f"{path}: unexpected ELF machine or type")
    return elf


def asm_symbol(elf, symbol):
    """Emit a local reference slice with ARM/Thumb/data mapping symbols."""
    name = symbol.name
    if not SYMBOL_NAME.fullmatch(name):
        raise ValueError(f"{name}: unsupported assembler symbol name")
    data = symbol_bytes(elf, symbol)
    section = elf.sections[symbol.st_shndx]
    flags = "ax" if symbol.is_func else "aw" if section.sh_flags & 1 else "a"
    mode = "t" if symbol.is_thumb else "a" if symbol.is_func else "d"
    start = address(symbol)
    mappings = {0: mode}
    if symbol.is_func:
        for marker in elf.symbols:
            match = MAPPING_NAME.fullmatch(marker.name) if marker.table == ".symtab" else None
            if match and marker.st_shndx == symbol.st_shndx and start < marker.st_value < start + len(data):
                mappings[marker.st_value - start] = match[1]
    lines = [
        f'.section {section.name}.{name},"{flags}",%progbits',
        f".balign {4 if not symbol.is_thumb or start % 4 == 0 else 2}",
        f".global {name}",
        f".type {name},%{'function' if symbol.is_func else 'object'}",
    ]
    if symbol.is_thumb:
        lines.extend((".thumb", ".thumb_func"))
    elif symbol.is_func:
        # Slices are concatenated into one source; reset the state a previous Thumb slice set,
        # or GNU as marks this ARM function (e.g. a _ZThn ARM thunk) as Thumb.
        lines.append(".arm")
    lines.append(f"{name}:")
    edges = sorted(mappings) + [len(data)]
    for begin, end in zip(edges, edges[1:]):
        lines.append(f"${mappings[begin]}.{name}.{begin}:")
        for offset in range(begin, end, 16):
            lines.append(".byte " + ",".join(hex(b) for b in data[offset:min(end, offset + 16)]))
    lines.append(f".size {name}, .-{name}")
    return "\n".join(lines) + "\n"


def assemble_reference(asm, output, architecture):
    # GNU as 2.19 marks raw byte directives as data. Replace its mapping
    # symbols with the original modes recorded by asm_symbol().
    raw = output.with_suffix(".raw.o")
    tool("as", architecture, "-o", raw, asm)
    tool("objcopy", "--strip-symbol=$a", "--strip-symbol=$t", "--strip-symbol=$d", raw, output)
    elf = checked_elf(output, ET_REL)
    for symbol in elf.defined_symbols(".symtab"):
        if (0 < symbol.st_shndx < len(elf.sections) and elf.sections[symbol.st_shndx].is_exec
                and (match := MAPPING_NAME.fullmatch(symbol.name))):
            tool("objcopy", "--redefine-sym", f"{symbol.name}=${match[1]}", output)


def link_object(obj, output, placements, *, bindings=None):
    script = output.with_suffix(".ld")
    script.write_text(
        "SECTIONS {\n" + "".join(
            f"  {section} 0x{location:x} : {{ KEEP(*({section})) }}\n"
            for section, location in sorted(placements.items(), key=lambda item: item[1])
        ) + "}\n",
        encoding="ascii",
    )
    arguments = []
    if bindings:
        asm = output.with_suffix(".bindings.s")
        binding_obj = output.with_suffix(".bindings.o")
        asm.write_text(binding_assembly(bindings), encoding="ascii")
        arm_code = any("arm_code" in entry for entry in bindings.values())
        tool("as", "-march=armv5te", *(["-meabi=5"] if arm_code else []), "-o", binding_obj, asm)
        declarations = checked_elf(binding_obj, ET_REL)
        if any(section.is_alloc and section.sh_size for section in declarations.sections):
            raise ValueError("external Thumb bindings must contain no allocated bytes")
        if arm_code:
            public = [s for s in declarations.defined_symbols(".symtab") if s.st_bind > 0]
            if (declarations.e_flags != 0x05000000 or list(relocations(declarations))
                    or len(public) != len(bindings) or {s.name for s in public} != set(bindings)
                    or any((s.st_size, s.st_bind, s.st_type, s.st_other) != (0, 1, 2, 0)
                           for s in public)):
                raise ValueError("defined ARM binding metadata must be exact zero-byte EABI5 declarations")
        for name, entry in bindings.items():
            symbol, = (s for s in declarations.defined_symbols(".symtab") if s.name == name)
            if (symbol.st_shndx != SHN_ABS or not symbol.is_func
                    or symbol.is_thumb != bool(int(entry["address"], 0) & 1)
                    or symbol.st_value != int(entry["address"], 0)):
                raise ValueError(f"{name}: invalid absolute function declaration")
        arguments = [binding_obj, "--gc-sections"]
    tool("ld", "-T", script, "-o", output, obj, *arguments)
    return checked_elf(output, ET_EXEC)


def retail_records(elf):
    records = {}
    attribution = attribute_symbols(elf)
    indices = {id(symbol): index for index, symbol in enumerate(
        s for s in elf.symbols if s.table == ".symtab")}
    sites = relocation_sites(elf)
    for unit, spec in CONFIG["units"].items():
        records[unit] = {}
        mode = verification_mode(spec)
        manifest = validate_got_retail(elf, spec) if mode in CONTEXT_MODES else None
        if mode in GENERIC_MODES:
            # validate_got_retail has proven every binding (Thumb, PLT and ARM-mode) live.
            from .got_generic import external_bindings, record_fields
            dependencies = external_bindings(spec)
            fields = record_fields(spec)  # derived from the unit alone, so once per unit
        else:
            dependencies = retail_bindings(elf, spec)
        for name, entry in spec["symbols"].items():
            symbol = select(elf, name, int(entry["address"], 0), kind=entry["kind"])
            assert_relocation_free(elf, symbol, sites)
            data = symbol_bytes(elf, symbol)
            section_name = elf.sections[symbol.st_shndx].name
            allowed = [".text"] if entry["kind"] == "code" else CONFIG["stored_data_sections"]
            if section_name not in allowed:
                raise ValueError(f"{name}: unexpected retail section {section_name}")
            assigned = attribution[indices[id(symbol)]]
            origin = "game" if assigned.area not in ("libraries", "unassigned") else assigned.area
            records[unit][name] = {
                "origin": origin,
                "section": section_name, "size": len(data), "sha256": digest(data),
            }
            if mode in GENERIC_MODES:
                records[unit][name].update(fields)
            elif mode in CONTEXT_MODES:
                records[unit][name].update(
                    verification="got_linked_code", external_functions=dependencies,
                    external_globals=spec["external_globals"], context_sha256=spec["context_sha256"],
                    context_profile=manifest["profile"])
            elif dependencies:
                records[unit][name].update(verification="linked_code", external_functions=dependencies)
    return records


def prepare_targets(elf, out=BUILD):
    for unit, spec in CONFIG["units"].items():
        target = out / "target" / f"{unit}.o"
        target.parent.mkdir(parents=True, exist_ok=True)
        asm = target.with_suffix(".s")
        asm.write_text(
            "".join(asm_symbol(elf, select(elf, name, int(entry["address"], 0), kind=entry["kind"]))
                    for name, entry in spec["symbols"].items()),
            encoding="ascii",
        )
        architecture, = (flag for flag in spec["flags"] if flag.startswith("-march="))
        assemble_reference(asm, target, architecture)
        reference = checked_elf(target, ET_REL)
        for name, entry in spec["symbols"].items():
            original = select(elf, name, int(entry["address"], 0), kind=entry["kind"])
            copied = select(reference, name, kind=entry["kind"])
            if original.is_thumb != copied.is_thumb or symbol_bytes(elf, original) != symbol_bytes(reference, copied):
                raise ValueError(f"{name}: generated reference object differs")


def check_bytes(name, stage, actual, record, expected=None):
    actual_hash = digest(actual)
    if len(actual) == record["size"] and actual_hash == record["sha256"]:
        return
    prefix = f"{name}: {stage} bytes differ from retail"
    if expected is None:
        raise ValueError(
            f"{prefix}; expected {record['size']} bytes (SHA-256 {record['sha256']}), "
            f"got {len(actual)} bytes (SHA-256 {actual_hash})"
        )
    reference = expected()
    for offset, (want, got) in enumerate(zip(reference, actual)):
        if want != got:
            raise ValueError(
                f"{prefix} at +0x{offset:x}: expected 0x{want:02x}, got 0x{got:02x} "
                f"(expected size {len(reference)}, actual size {len(actual)})"
            )
    raise ValueError(f"{prefix}; expected size {len(reference)}, actual size {len(actual)}")


def verify(records, out=BUILD, *, retail=None):
    check_compiler()

    def check(name, entry, image, symbol, record, stage):
        def reference():
            original = select(retail, name, int(entry["address"], 0), kind=entry["kind"])
            return symbol_bytes(retail, original)

        check_bytes(name, stage, symbol_bytes(image, symbol), record,
                    reference if retail is not None else None)

    for unit, spec in CONFIG["units"].items():
        mode = verification_mode(spec)
        if mode in (OBJECTIVE_LOCALIZATION_MODE, FILE_MANAGER_CTORS_MODE, ACHIEVEMENTS_LOCALIZATION_MODE):
            got_manifest(spec)
        obj = out / "base" / f"{unit}.o"
        obj.parent.mkdir(parents=True, exist_ok=True)
        check_unit_source(spec, tool)
        if mode == STATISTICS_CONSTRUCTORS_MODE:
            from .statistics_constructor_context import compile_original
            compile_original(obj, spec, tool=tool)
        else:
            tool("gcc", *spec["flags"], "-c", ROOT / spec["source"], "-o", obj)
        compiled = checked_elf(obj, ET_REL)
        sites = relocation_sites(compiled)
        placements = {}
        if mode in GENERIC_MODES:
            from .got_generic import external_bindings
            from .got_generic import object_symbol_name
            bindings = external_bindings(spec)
        else:
            object_symbol_name = lambda image, spec, name: name
            bindings = binding_specs(spec)
        arm_code = any("arm_code" in entry for entry in bindings.values())
        if arm_code and mode != "default":
            raise ValueError("defined ARM callees require a separately registered GOT caller profile")
        selected = []
        validate = unit_record_validator(spec)
        for name, entry in spec["symbols"].items():
            symbol = select(compiled, object_symbol_name(compiled, spec, name), kind=entry["kind"])
            record = records[unit][name]
            validate(record)
            if not bindings and mode not in CONTEXT_MODES:
                assert_relocation_free(compiled, symbol, sites)
            expected_address = int(entry["address"], 0)
            if symbol.is_func and bool(expected_address & 1) != symbol.is_thumb:
                raise ValueError(f"{name}: compiled instruction mode differs from retail")
            if bindings or mode in CONTEXT_MODES:
                if symbol.st_size != record["size"]:
                    raise ValueError(f"{name}: compiled size differs from retail")
                selected.append(symbol)
            else:
                check(name, entry, compiled, symbol, record, "compiled")
            if mode in GENERIC_MODES:
                continue  # placements come from got_generic.selected_layout below
            section = compiled.sections[symbol.st_shndx].name
            if not SYMBOL_NAME.fullmatch(section) or section in placements or address(symbol) != 0:
                raise ValueError(f"{name}: expected a distinct input section starting at its symbol")
            placements[section] = expected_address - int(symbol.is_thumb)
        if mode in GENERIC_MODES:
            from .got_generic import selected_layout
            layout = selected_layout(compiled, spec)[0].values()
            if not all(SYMBOL_NAME.fullmatch(row[0]) for row in layout):
                raise ValueError("generic GOT: unsupported selected section name")
            placements = {row[0]: row[1] for row in layout}

        if mode == OBJECTIVE_LOCALIZATION_MODE:
            from .objective_localization_context import build_context as build_objective_context
            manifest = validate_got_retail(retail, spec) if retail is not None else got_manifest(spec)
            linked = build_objective_context(obj, out / "base" / f"{unit}.elf", placements,
                                             manifest, tool=tool, retail=retail)
        elif mode == STATISTICS_CONSTRUCTORS_MODE:
            from .statistics_constructor_context import build_context as build_statistics_context
            linked = build_statistics_context(obj, out / "base" / f"{unit}.elf", spec, got_manifest(spec), tool=tool, retail=retail)
        elif mode == ACHIEVEMENTS_LOCALIZATION_MODE:
            from .achievements_localization import build_context as build_achievements_localization_context
            linked = build_achievements_localization_context(obj, out / "base" / f"{unit}.elf",
                                                            spec, tool=tool, retail=retail)
        elif mode == FILE_MANAGER_CTORS_MODE:
            from .file_manager_constructors import build_context as build_file_manager_context
            linked = build_file_manager_context(obj, out / "base" / f"{unit}.elf",
                                               spec, tool=tool, retail=retail)
        elif mode in GENERIC_MODES:
            from .got_generic import build_context as build_generic_context
            linked = build_generic_context(obj, out / "base" / f"{unit}.elf", placements, spec,
                                           records[unit], tool=tool, retail=retail)
        elif mode == APPLICATION_INSTANCE_MODE:
            from .application_instance_calls import validate_object as validate_instance_object
            from .got_build import build_context
            manifest = got_manifest(spec)
            validate_instance_object(compiled, selected, bindings, spec["external_globals"])
            if retail is not None:
                retail_bindings(retail, spec)
                validate_got_retail(retail, spec)
            linked = build_context(obj, out / "base" / f"{unit}.elf", placements,
                                   manifest, tool=tool, retail=retail)
        else:
            if bindings:
                validate_object(compiled, selected, bindings, allow_self_calls=True)
                if retail is not None:
                    retail_bindings(retail, spec)
            linked = link_object(obj, out / "base" / f"{unit}.elf", placements, bindings=bindings)
            if bindings:
                from .self_calls import validate_linked as validate_linked_self_calls
                validate_linked_self_calls(compiled, selected, bindings, linked)
        if arm_code:
            validate_linked_arm_calls(compiled, selected, bindings, linked)
        linked_sites = relocation_sites(linked)
        for name, entry in spec["symbols"].items():
            symbol = select(linked, object_symbol_name(linked, spec, name), int(entry["address"], 0), kind=entry["kind"])
            assert_relocation_free(linked, symbol, linked_sites)
            check(name, entry, linked, symbol, records[unit][name], "linked")
            stage = ("GOT object/context validated; linked bytes exact" if mode in CONTEXT_MODES else
                     "object relocations validated; linked bytes exact" if bindings else "compiled and linked")
            print(f"OK {name}: {symbol.st_size} bytes at {entry['address']} ({stage})")
        if mode in CONTEXT_MODES:
            from .objdiff_view import linked_symbol_view
            linked_symbol_view(linked, out / "base" / f"{unit}.objdiff.elf",
                               spec["symbols"], tool=tool, companions=spec.get("section_companions", ()),
                               linked_names={name: object_symbol_name(linked, spec, name) for name in spec["symbols"]})
        elif all(entry["kind"] == "data" for entry in spec["symbols"].values()):
            from .objdiff_view import linked_symbol_view
            linked_symbol_view(linked, out / "base" / f"{unit}.objdiff.elf",
                               spec["symbols"], tool=tool, kind="data")
