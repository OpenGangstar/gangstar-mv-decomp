
"""Build configured ARM units and verify them against the selected retail ELF."""

import os
import re
import subprocess

from .attribution import attribute_symbols
from .elf import EM_ARM, ET_EXEC, ET_REL, SHN_ABS, ElfFile
from .got_generic import MODES as GENERIC_MODES
from .thumb_calls import (binding_assembly, binding_specs, retail_bindings, validate_object,
                          validate_record, validate_linked_arm_calls)
from .project import (
    BUILD, CONFIG, ROOT, address, assert_relocation_free, digest, relocation_sites,
    select, symbol_bytes, relocations,
)

SYMBOL_NAME = re.compile(r"[A-Za-z_.$][A-Za-z0-9_.$]*\Z")
MAPPING_NAME = re.compile(r"\$([adt])(?:\..*)?\Z")


def verification_mode(spec):
    mode = spec.get("verification_mode", "default")
    if mode not in ("default", *GENERIC_MODES):
        raise ValueError("unknown verification mode")
    if mode in GENERIC_MODES:
        from .got_generic import validate_spec as validate_generic_spec
        validate_generic_spec(spec)
    if mode == "default" and any(key in spec for key in
            ("context", "context_sha256", "external_globals", "local_strings")):
        raise ValueError("GOT context requires its explicit verification mode")
    return mode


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


def unit_record_validator(spec):
    """validate_unit_record bound to one unit, for callers with many records of it."""
    if verification_mode(spec) in GENERIC_MODES:
        from .got_generic import record_checker
        return record_checker(spec)
    return lambda record: validate_unit_record(spec, record)


def validate_unit_record(spec, record):
    mode = verification_mode(spec)
    if mode in GENERIC_MODES:
        from .got_generic import check_record as check_generic_record
        return check_generic_record(spec, record)
    return validate_record(spec, record)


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
        if mode in GENERIC_MODES:
            from .got_generic import external_bindings, record_fields, validate_retail
            validate_retail(elf, spec)  # proves every binding (Thumb, PLT and ARM-mode) live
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
        obj = out / "base" / f"{unit}.o"
        obj.parent.mkdir(parents=True, exist_ok=True)
        check_unit_source(spec, tool)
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
            if not bindings and mode not in GENERIC_MODES:
                assert_relocation_free(compiled, symbol, sites)
            expected_address = int(entry["address"], 0)
            if symbol.is_func and bool(expected_address & 1) != symbol.is_thumb:
                raise ValueError(f"{name}: compiled instruction mode differs from retail")
            if bindings or mode in GENERIC_MODES:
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

        if mode in GENERIC_MODES:
            from .got_generic import build_context as build_generic_context
            linked = build_generic_context(obj, out / "base" / f"{unit}.elf", placements, spec,
                                           records[unit], tool=tool, retail=retail)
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
            stage = ("GOT object/context validated; linked bytes exact" if mode in GENERIC_MODES else
                     "object relocations validated; linked bytes exact" if bindings else "compiled and linked")
            print(f"OK {name}: {symbol.st_size} bytes at {entry['address']} ({stage})")
        if mode in GENERIC_MODES:
            from .objdiff_view import linked_symbol_view
            linked_symbol_view(linked, out / "base" / f"{unit}.objdiff.elf",
                               spec["symbols"], tool=tool, companions=spec.get("section_companions", ()),
                               linked_names={name: object_symbol_name(linked, spec, name) for name in spec["symbols"]})
        elif all(entry["kind"] == "data" for entry in spec["symbols"].values()):
            from .objdiff_view import linked_symbol_view
            linked_symbol_view(linked, out / "base" / f"{unit}.objdiff.elf",
                               spec["symbols"], tool=tool, kind="data")
