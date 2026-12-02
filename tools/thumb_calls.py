"""Validate external Thumb call context without emitting dependency code.

The absolute Thumb declarations follow WCH tools/thumb_bindings.py at
69988911f45f44aa0abe5305ed57be7161e1d984. Its license is retained in
src/game/rendering/WCH-LICENSE.txt. Only GNU ld resolves relocations.
ARM PLT context is independently decoded and tied to its dynamic import;
the absolute declaration contains no implementation of that import.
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
                or set(entry) not in ({"address", "size", "sha256"},
                                     {"address", "size", "sha256", "plt_got"})):
            raise ValueError("external Thumb binding requires name, address, size and SHA-256")
        if not isinstance(entry["address"], str):
            raise ValueError(f"{name}: external address must be an integer string")
        value = int(entry["address"], 0)
        if "plt_got" in entry:
            if (not 0 < value <= 0xffffffff or value % 4 or entry["size"] != 12
                    or not isinstance(entry["plt_got"], str)):
                raise ValueError(f"{name}: ARM PLT binding requires an aligned 12-byte entry")
            got = int(entry["plt_got"], 0)
            if not 0 < got <= 0xfffffffc or got % 4:
                raise ValueError(f"{name}: invalid ARM PLT GOT slot")
        elif not 0 < value <= 0xffffffff or not value & 1:
            raise ValueError(f"{name}: external function must have a Thumb symbol address")
        if (type(entry["size"]) is not int or entry["size"] <= 0
                or (value & ~1) + entry["size"] > 0x100000000):
            raise ValueError(f"{name}: invalid external function size")
        if not isinstance(entry["sha256"], str) or not re.fullmatch(r"[0-9a-f]{64}", entry["sha256"]):
            raise ValueError(f"{name}: invalid external function SHA-256")
    return entries


def validate_plt(elf, name, entry):
    """Prove an ARM PLT entry's bytes, decoded GOT slot and loader import identity."""
    location = int(entry["address"], 0)
    section = elf.section(".plt")
    if (section is None or not section.is_exec or not section.is_alloc or section.sh_size < 20
            or (section.sh_size - 20) % 12
            or location < section.sh_addr + 20
            or (location - section.sh_addr - 20) % 12
            or location + 12 > section.sh_addr + section.sh_size):
        raise ValueError(f"{name}: address is not a complete ARM PLT entry")
    data = elf.read_at(location, 12)
    if digest(data) != entry["sha256"]:
        raise ValueError(f"{name}: ARM PLT entry hash differs from pinned evidence")
    first, second, third = struct.unpack("<III", data)
    if (first & 0xfffff000 != 0xe28fc000 or second & 0xfffff000 != 0xe28cc000
            or third & 0xfffff000 != 0xe5bcf000):
        raise ValueError(f"{name}: unsupported ARM PLT instructions")

    def immediate(word):
        value, rotation = word & 0xff, ((word >> 8) & 15) * 2
        return ((value >> rotation) | (value << (32 - rotation))) & 0xffffffff

    got = (location + 8 + immediate(first) + immediate(second) + (third & 0xfff)) & 0xffffffff
    got_section = elf.section(".got")
    if (got != int(entry["plt_got"], 0) or got % 4 or got_section is None
            or not got_section.is_alloc or got_section.is_nobits
            or not got_section.sh_addr <= got < got + 4 <= got_section.sh_addr + got_section.sh_size):
        raise ValueError(f"{name}: ARM PLT decoded GOT slot disagrees with evidence")
    effective = [site for site in relocations(elf) if site.type_id and site.overlap_width > 0]
    if any(site.location < location + 12 and location < site.location + site.overlap_width
           for site in effective):
        raise ValueError(f"{name}: relocation touches ARM PLT instructions")
    sites = [site for site in effective
             if site.location < got + 4 and got < site.location + site.overlap_width]
    if (len(sites) != 1 or sites[0].location != got or sites[0].type_id != 22
            or sites[0].section != ".rel.plt"
            or sites[0].symbol_table != ".dynsym" or sites[0].target_section is not None
            or sites[0].addend is not None):
        raise ValueError(f"{name}: ARM PLT slot lacks a unique REL JUMP_SLOT import")
    imports = [symbol for symbol in elf.symbols if symbol.table == ".dynsym"]
    imported = imports[sites[0].symbol_index]
    if (imported.name != name or not imported.is_undefined
            or imported.st_bind != 1 or not imported.is_func):
        raise ValueError(f"{name}: ARM PLT import identity disagrees with evidence")


def retail_bindings(elf, spec):
    entries = binding_specs(spec)
    for name, entry in entries.items():
        if "plt_got" in entry:
            validate_plt(elf, name, entry)
            continue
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
        if "plt_got" in entry:
            lines.extend((f".global {name}", f".type {name}, %function",
                          f".set {name}, 0x{int(entry['address'], 0):08x}"))
        else:
            lines.extend((f".global {name}", f".thumb_set {name}, 0x{int(entry['address'], 0) & ~1:08x}"))
    return "\n".join(lines) + "\n"
