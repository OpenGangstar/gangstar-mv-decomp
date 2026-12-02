"""Fingerprint branch encodings using unambiguous named code destinations."""

import json
import re
from bisect import bisect_right
from collections import Counter, defaultdict
from dataclasses import dataclass

from .project import digest


def signed(value, bits):
    sign = 1 << (bits - 1)
    return (value ^ sign) - sign


def direct_branch(data, offset, pc, isa):
    """Return (width, preserved opcode bits, destination), or no destination."""
    first = int.from_bytes(data[offset:offset + 2], "little")
    width = 4 if isa == "arm" or first >> 11 >= 0b11101 else 2
    if offset + width > len(data):
        return width, None, None
    if isa == "arm":
        word = int.from_bytes(data[offset:offset + width], "little")
        if word & 0x0e000000 == 0x0a000000 and word >> 28 != 0xf:
            return width, word & 0xff000000, pc + 8 + (signed(word & 0xffffff, 24) << 2)
    elif width == 4 and first & 0xf800 == 0xf000:
        second = int.from_bytes(data[offset + 2:offset + 4], "little")
        if second & 0xd000 == 0xd000:  # BL, excluding BLX and B.W
            sign = (first >> 10) & 1
            i1 = 1 ^ (((second >> 13) & 1) ^ sign)
            i2 = 1 ^ (((second >> 11) & 1) ^ sign)
            displacement = ((sign << 24) | (i1 << 23) | (i2 << 22)
                            | ((first & 0x3ff) << 12) | ((second & 0x7ff) << 1))
            return width, 0xf000d000, pc + 4 + signed(displacement, 25)
    return width, None, None


@dataclass(frozen=True)
class BranchEdge:
    offset: int
    width: int
    opcode: int
    destination: int
    aliases: list[str]


def resolved_edges(data, start, isa, regions, destinations):
    """Find supported edges to unambiguous named external function starts."""
    alignment = 4 if isa == "arm" else 2
    for (begin, mode), (end, _) in zip(regions, regions[1:]):
        if mode != isa or (start + begin) % alignment:
            continue
        offset = begin
        while offset + 2 <= end:
            width, opcode, dest = direct_branch(data, offset, start + offset, isa)
            if offset + width > end:
                break
            target = destinations.get((dest, isa))
            if target is not None and not start <= dest < start + len(data):
                yield BranchEdge(offset, width, opcode, dest, target)
            offset += width


def fingerprint(data, edges):
    """Keep untouched bytes and replace supported displacements with named edges."""
    if not edges:
        return None
    pieces = []
    cursor = 0
    for edge in edges:
        pieces.append([data[cursor:edge.offset].hex(), edge.opcode, edge.aliases])
        cursor = edge.offset + edge.width
    pieces.append(data[cursor:].hex())
    return digest(json.dumps(pieces, separators=(",", ":")).encode("utf-8"))


def populate(elf, functions, names):
    normalized = [set(names[symbol][1] for symbol in function.symbols)
                  for function in functions]
    name_counts = Counter(name for aliases in normalized for name in aliases)
    address_counts = Counter((fn.address & ~1, fn.isa) for fn in functions)
    destinations = {}
    for fn, aliases in zip(functions, normalized):
        key = fn.address & ~1, fn.isa
        if aliases and address_counts[key] == 1 and all(name_counts[name] == 1 for name in aliases):
            destinations[key] = sorted(aliases)

    for fn, start, data, regions in mapped_functions(elf, functions):
        edges = list(resolved_edges(data, start, fn.isa, regions, destinations))
        fn.branch_sha256 = fingerprint(data, edges)
        if edges:
            fn.branch_edges = [vars(edge) for edge in edges]


def mapped_functions(elf, functions):
    markers = defaultdict(lambda: defaultdict(set))
    modes = {"a": "arm", "t": "thumb", "d": "data"}
    for symbol in elf.defined_symbols(".symtab"):
        match = re.fullmatch(r"\$([atd])(?:\..*)?", symbol.name)
        if match:
            markers[symbol.st_shndx][symbol.st_value].add(modes[match[1]])
    addresses = {section: sorted(values) for section, values in markers.items()}
    for fn in functions:
        start = fn.address & ~1
        end = start + fn.size
        positions = addresses.get(fn.section, ())
        first = bisect_right(positions, start) - 1
        if first < 0:
            continue
        limit = bisect_right(positions, end - 1)
        regions = [(max(address - start, 0), next(iter(tags)) if len(tags) == 1 else None)
                   for address in positions[first:limit]
                   for tags in [markers[fn.section][address]]]
        regions.append((fn.size, None))
        section = elf.sections[fn.section]
        file_offset = section.sh_offset + start - section.sh_addr
        data = elf.data[file_offset:file_offset + fn.size]
        yield fn, start, data, regions
