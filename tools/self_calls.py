"""Authenticate self-calls to the selected compiler definition, without bindings."""
import re
import struct

from .elf import EM_ARM, ET_REL, ET_EXEC, ET_DYN, SHT_PROGBITS, SHT_SYMTAB, SHT_STRTAB, SHT_REL, SHT_RELA
from .project import address, relocations, symbol_bytes

_MAPPING_NAME = re.compile(r"\$([adt])(?:\..*)?\Z")


def _table(elf):
    named = [s for s in elf.sections if s.name == ".symtab"]
    tables = [s for s in elf.sections if s.sh_type == SHT_SYMTAB]
    if (len(named) != 1 or len(tables) != 1 or named[0] != tables[0]
            or tables[0].sh_entsize != 16 or tables[0].sh_size % 16
            or not 0 < tables[0].sh_link < len(elf.sections)
            or elf.sections[tables[0].sh_link].sh_type != SHT_STRTAB):
        raise ValueError("self-call requires one unambiguous ELF32 .symtab")
    rows = [s for s in elf.symbols if s.table == ".symtab"]
    if len(rows) != tables[0].sh_size // 16:
        raise ValueError("self-call symbol table row count differs")
    return tables[0], rows


def _definition(elf, symbol):
    _, rows = _table(elf)
    matches = [s for s in rows if s.name == symbol.name]
    if (len(matches) != 1 or matches[0] != symbol
            or (symbol.st_bind, symbol.st_type, symbol.st_other) != (1, 2, 0)
            or not symbol.is_thumb or symbol.st_size <= 0
            or not 0 < symbol.st_shndx < len(elf.sections)):
        raise ValueError("self-call requires the unique global default Thumb FUNC definition")
    section = elf.sections[symbol.st_shndx]
    if (section.sh_type != SHT_PROGBITS or not section.is_alloc or not section.is_exec
            or address(symbol) != section.sh_addr or symbol.st_size > section.sh_size
            or any(s != symbol and s.st_shndx == symbol.st_shndx
                   and (s.is_func or s.st_bind > 0 and s.name)
                   and s.st_value & ~1 == address(symbol) for s in rows)):
        raise ValueError("self-call definition has ambiguous entry or code storage")
    _thumb_site(elf, symbol, address(symbol), width=2)
    return rows


def _thumb_site(elf, symbol, location, *, width=4):
    markers = {}
    for row in elf.symbols:
        match = _MAPPING_NAME.fullmatch(row.name) if row.table == ".symtab" else None
        if match and row.st_shndx == symbol.st_shndx:
            section = elf.sections[symbol.st_shndx]
            if ((row.st_size, row.st_bind, row.st_type, row.st_other) != (0, 0, 0, 0)
                    or not section.sh_addr <= row.st_value < section.sh_addr + section.sh_size
                    or match[1] == "t" and row.st_value % 2
                    or match[1] == "a" and row.st_value % 4
                    or row.st_value in markers and markers[row.st_value] != match[1]):
                raise ValueError("self-call has ambiguous mapping symbols")
            markers[row.st_value] = match[1]
    preceding = [p for p in markers if p <= location]
    if (not preceding or markers[max(preceding)] != "t"
            or any(location < p < location + width for p in markers)):
        raise ValueError("self-call instruction must lie wholly in a Thumb mapping range")


def validate_target(elf, symbol, target, site):
    """Called only after the shared canonical REL10/span checks identify a self target."""
    if elf.e_machine != EM_ARM or elf.e_type != ET_REL or elf.e_flags != 0x05000000:
        raise ValueError("self-call requires an ARM EABI5 compiler relocatable object")
    symtab, rows = _table(elf)
    _definition(elf, symbol)
    sections = [s for s in elf.sections if s.name == site.section]
    if (len(sections) != 1 or sections[0].sh_type != SHT_REL
            or sections[0].sh_link != symtab.index or sections[0].sh_info != symbol.st_shndx
            or site.symbol_table != ".symtab" or not 0 <= site.symbol_index < len(rows)
            or rows[site.symbol_index] != target or target != symbol):
        raise ValueError("self-call relocation does not reference its exact selected definition")
    _thumb_site(elf, symbol, site.location)


def _owned_section(elf, symbol):
    section = elf.sections[symbol.st_shndx]
    start = section.sh_offset
    data = elf.data[start:start + section.sh_size]
    tail = data[symbol.st_size:]
    if (len(data) != section.sh_size or tail and not (
            symbol.st_size % 4 == 2 and section.sh_addralign == 4 and tail == bytes.fromhex("c046"))):
        raise ValueError("linked self-call section contains extra storage or a veneer")


def validate_linked(original, symbols, entries, linked):
    """Prove normal linker resolution to the real selected entry, without edits."""
    from .thumb_calls import validate_object

    original_bytes, linked_bytes = original.data, linked.data
    symbols = list(symbols)
    validate_object(original, symbols, entries, allow_self_calls=True)
    rows = [s for s in original.symbols if s.table == ".symtab"]
    sites = list(relocations(original))
    calls = [(symbol, site) for symbol in symbols for site in sites
             if site.type_id and site.target_section == symbol.st_shndx
             and not rows[site.symbol_index].is_undefined
             and rows[site.symbol_index].name == symbol.name]
    proof = []
    if calls:
        if (linked.e_machine != EM_ARM or linked.e_type not in (ET_EXEC, ET_DYN)
                or linked.e_flags not in (0x05000000, 0x05000002)
                or any(s.sh_type in (SHT_REL, SHT_RELA) for s in linked.sections)):
            raise ValueError("linked self-call image requires ARM EABI5 and no relocation tables")
        selected = {}
        for symbol in symbols:
            matches = [s for s in linked.symbols if s.table == ".symtab" and s.name == symbol.name]
            if len(matches) != 1:
                raise ValueError("linked self-call definition is ambiguous")
            result = matches[0]
            _definition(linked, result)
            if result.st_size != symbol.st_size:
                raise ValueError("linked self-call extent differs from the compiler definition")
            _owned_section(linked, result)
            selected[symbol.name] = result
        owned = {s.st_shndx for s in selected.values()}
        if (len(owned) != len(symbols)
                or any(s.is_alloc and s.sh_size and s.index not in owned for s in linked.sections)):
            raise ValueError("linked self-call image contains unexpected allocated storage")
        for symbol, site in calls:
            result = selected[symbol.name]
            offset = site.location - address(symbol)
            pc = address(result) + offset + 4
            _thumb_site(linked, result, pc - 4)
            first, second = struct.unpack_from("<HH", symbol_bytes(linked, result), offset)
            if first & 0xf800 != 0xf000 or second & 0xf800 != 0xf800:
                raise ValueError("linked self-call must be a direct Thumb BL")
            displacement = ((first & 0x7ff) << 12) | ((second & 0x7ff) << 1)
            if displacement & 0x400000:
                displacement -= 0x800000
            destination = (pc + displacement) & 0xffffffff
            if destination != address(result):
                raise ValueError("linked self-call does not target its selected entry")
            proof.append(dict(caller=symbol.name, object_offset=offset,
                              call_address=pc - 4, target_address=destination))
    if original.data != original_bytes or linked.data != linked_bytes:
        raise ValueError("self-call validation changed input bytes")
    return proof
