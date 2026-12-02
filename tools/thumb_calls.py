"""Validate external Thumb call context without emitting dependency code.

The absolute Thumb declarations follow WCH tools/thumb_bindings.py at
69988911f45f44aa0abe5305ed57be7161e1d984. Its license is retained in
src/game/rendering/WCH-LICENSE.txt. Only GNU ld resolves relocations.
"""

import re
import struct

from .project import address, assert_relocation_free, digest, relocations, select, symbol_bytes

NAME = re.compile(r"[A-Za-z_.$][A-Za-z0-9_.$]*\Z")


def binding_specs(spec):
    if "external_functions" not in spec:
        return {}
    entries = spec["external_functions"]
    if not isinstance(entries, dict) or not entries:
        raise ValueError("external_functions must be a nonempty mapping")
    if any(entry["kind"] != "code" for entry in spec["symbols"].values()):
        raise ValueError("external Thumb calls support code units only")
    for name, entry in entries.items():
        if (not isinstance(name, str) or not NAME.fullmatch(name) or not isinstance(entry, dict)
                or set(entry) != {"address", "size", "sha256"}):
            raise ValueError("external Thumb binding requires name, address, size and SHA-256")
        if not isinstance(entry["address"], str):
            raise ValueError(f"{name}: external address must be an integer string")
        value = int(entry["address"], 0)
        if not 0 < value <= 0xffffffff or not value & 1:
            raise ValueError(f"{name}: external function must have a Thumb symbol address")
        if type(entry["size"]) is not int or entry["size"] <= 0:
            raise ValueError(f"{name}: invalid external function size")
        if not isinstance(entry["sha256"], str) or not re.fullmatch(r"[0-9a-f]{64}", entry["sha256"]):
            raise ValueError(f"{name}: invalid external function SHA-256")
    return entries


def retail_bindings(elf, spec):
    entries = binding_specs(spec)
    for name, entry in entries.items():
        symbol = select(elf, name, int(entry["address"], 0), kind="code")
        assert_relocation_free(elf, symbol)
        if (not symbol.is_thumb or elf.sections[symbol.st_shndx].name != ".text"
                or symbol.st_size != entry["size"] or digest(symbol_bytes(elf, symbol)) != entry["sha256"]):
            raise ValueError(f"{name}: external Thumb binding differs from pinned retail evidence")
    return entries


def validate_record(spec, record):
    entries = binding_specs(spec)
    if entries:
        if record.get("verification") != "linked_code" or record.get("external_functions") != entries:
            raise ValueError("external Thumb binding evidence disagrees with configuration")
    elif "external_functions" in record or "verification" in record:
        raise ValueError("unexpected linked-code verification evidence")
    return entries


def validate_object(elf, symbols, entries):
    """Allow only complete, non-overlapping REL Thumb calls to declared imports."""
    definitions = elf.defined_symbols(".symtab")
    defined = {symbol.name for symbol in definitions}
    if defined & entries.keys():
        raise ValueError("external Thumb binding would replace a compiled definition")
    used = set()
    occupied = set()
    for symbol in symbols:
        if (not symbol.is_thumb or address(symbol) != 0 or symbol.st_size <= 0
                or elf.sections[symbol.st_shndx].sh_size < symbol.st_size):
            raise ValueError(f"{symbol.name}: linked-code mode requires an in-bounds Thumb function")
        if any(other.st_shndx == symbol.st_shndx and other.st_size
               and (other.is_func or other.is_object)
               and (address(other), other.st_size) != (0, symbol.st_size)
               for other in definitions):
            raise ValueError(f"{symbol.name}: selected section contains another sized definition")
        start, end = address(symbol), address(symbol) + symbol.st_size
        for relocation in relocations(elf):
            if relocation.target_section != symbol.st_shndx or not relocation.type_id:
                continue
            if not (start <= relocation.location and relocation.location + 4 <= end):
                raise ValueError(f"{symbol.name}: relocation extends outside selected code")
            if (relocation.type_id != 10 or relocation.addend is not None
                    or relocation.location % 2 or relocation.symbol_table != ".symtab"):
                raise ValueError(f"{symbol.name}: unsupported external Thumb call relocation")
            table = [s for s in elf.symbols if s.table == relocation.symbol_table]
            target = table[relocation.symbol_index]
            if (not target.is_undefined
                    or target.st_bind != 1 or target.st_type not in (0, 2)
                    or target.name not in entries):
                raise ValueError(f"{symbol.name}: unsupported external Thumb call relocation")
            data = symbol_bytes(elf, symbol)
            first, second = struct.unpack_from("<HH", data, relocation.location - start)
            if first & 0xf800 != 0xf000 or second & 0xf800 != 0xf800:
                raise ValueError(f"{symbol.name}: relocation does not address a Thumb BL instruction")
            if (first, second) != (0xf7ff, 0xfffe):
                raise ValueError(f"{symbol.name}: external Thumb call requires the canonical -4 addend")
            extent = {(symbol.st_shndx, offset) for offset in range(relocation.location, relocation.location + 4)}
            if occupied & extent:
                raise ValueError(f"{symbol.name}: overlapping Thumb call relocations")
            occupied.update(extent)
            used.add(target.name)
    if used != entries.keys():
        raise ValueError("external Thumb binding is not referenced by selected code")


def binding_assembly(entries):
    lines = [".syntax unified", ".thumb"]
    for name, entry in sorted(entries.items()):
        lines.extend((f".global {name}", f".thumb_set {name}, 0x{int(entry['address'], 0) & ~1:08x}"))
    return "\n".join(lines) + "\n"
