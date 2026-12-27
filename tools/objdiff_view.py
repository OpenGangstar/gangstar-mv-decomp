"""Make a byte-preserving selected-symbol view for objdiff diagnostics.

Objdiff 3.8.1 cannot parse the complete GOT context image or its relocatable
GOTPC input. This view removes unrelated sections/symbols from a separate
copy. View section names (objcopy) and addresses (ELF metadata only, see
zero_section_addresses) are normalized for object comparison;
instruction and literal bytes are never relocated or rewritten.
Verification and game credit always use the original compiler/linker
images; this diagnostic is never an input to matching verification.
"""

from dataclasses import replace
import json
from pathlib import Path
import re
import struct

from .elf import ElfFile
from .project import address, digest, select, symbol_bytes


SHF_ALLOC = 0x2
SHT_SYMTAB = 2
# Windows limits a command line to 32,767 characters, which a unit of about 230 functions reaches.
INLINE_ARGUMENT_LIMIT = 8000
RESPONSE_OPTION = re.compile(r"--[A-Za-z0-9_.$=+-]+")


def objcopy(tool, options, source, output):
    """Run objcopy, passing a long option list through a response file (`@file`, one per line)."""
    if sum(len(option) + 1 for option in options) <= INLINE_ARGUMENT_LIMIT:
        return tool("objcopy", *options, source, output)
    # binutils unescapes, and Cygwin expands, anything beyond these characters.
    if not all(RESPONSE_OPTION.fullmatch(option) for option in options):
        raise ValueError("objcopy response file option needs quoting")
    response = output.with_name(output.name + ".args")
    try:
        response.write_text("\n".join(options) + "\n", encoding="ascii", newline="\n")
        return tool("objcopy", f"@{response.as_posix()}", source, output)
    finally:
        response.unlink(missing_ok=True)


def zero_section_addresses(path, names):
    """Zero the named sections' addresses in an objcopy view and drop its program headers.

    objcopy cannot move a section to address 0 when the section shares the first
    PT_LOAD with the file and program headers (for example a function just above
    the PLT): it reports "Not enough room for program headers". The view is
    therefore copied at its linked addresses and normalized here. Only ELF
    metadata changes: each named section's sh_addr becomes 0, symbols defined in
    it become section-relative, and the stale program header table is dropped.
    Section contents are not touched.
    """
    path = Path(path)
    data = bytearray(path.read_bytes())
    if data[:6] != b"\x7fELF\x01\x01":
        raise ValueError("objdiff view is not a little-endian ELF32 image")
    shoff, = struct.unpack_from("<I", data, 32)
    shentsize, shnum, shstrndx = struct.unpack_from("<HHH", data, 46)
    if shentsize != 40 or not shnum or shstrndx >= shnum:
        raise ValueError("objdiff view has an unexpected section header table")
    headers = [list(struct.unpack_from("<10I", data, shoff + 40 * index)) for index in range(shnum)]
    strings = headers[shstrndx][4]

    def name(header):
        start = strings + header[0]
        return bytes(data[start:data.index(0, start)]).decode("ascii")

    bases = {}
    for index, header in enumerate(headers):
        if name(header) in names:
            if not header[2] & SHF_ALLOC or index in bases:
                raise ValueError("objdiff view section is not a single allocated section")
            bases[index] = header[3]
            header[3] = 0
            struct.pack_into("<10I", data, shoff + 40 * index, *header)
    if len(bases) != len(set(names)):
        raise ValueError("objdiff view is missing a selected section")
    for header in headers:
        if header[1] != SHT_SYMTAB:
            continue
        if header[9] != 16 or header[5] % 16:
            raise ValueError("objdiff view has an unexpected symbol table")
        for offset in range(header[4], header[4] + header[5], 16):
            value, = struct.unpack_from("<I", data, offset + 4)
            shndx, = struct.unpack_from("<H", data, offset + 14)
            if shndx in bases:
                if value < bases[shndx]:
                    raise ValueError("objdiff view symbol lies before its section")
                struct.pack_into("<I", data, offset + 4, value - bases[shndx])
    struct.pack_into("<I", data, 28, 0)    # e_phoff
    struct.pack_into("<H", data, 44, 0)    # e_phnum
    path.write_bytes(bytes(data))


def linked_symbol_view(image, output, names, *, tool, kind="code", companions=(), linked_names=None):
    if type(kind) is not str or kind not in ("code", "data"):
        raise ValueError("objdiff view requires code or data symbols")
    source, output = Path(image.path).resolve(), Path(output).resolve()
    provenance_path = output.with_suffix(".json").resolve()
    paths = (source, output, provenance_path)
    if any(left == right or (left.exists() and right.exists() and left.samefile(right))
           for index, left in enumerate(paths) for right in paths[index + 1:]):
        raise ValueError("objdiff view, provenance and verified image paths must be distinct")
    names = tuple(names)
    if not names or len(set(names)) != len(names):
        raise ValueError("objdiff view requires distinct selected symbols")
    # got-tools-v3.7.11: a credited static initializer has our input path in its linked name; the
    # view, like its sections, carries the configured (retail) name so objdiff can pair it.
    renamed = {name: linked for name, linked in (linked_names or {}).items() if name != linked}
    symbols = [replace(select(image, renamed.get(name, name), kind=kind), name=name) for name in names]
    prefix = ".text." if kind == "code" else ".data."
    # One view section per input section, named after the symbol at its start. A COMDAT
    # section may hold several selected functions (inline virtual plus its ARM thunk).
    leaders = {}
    for symbol in symbols:
        section = image.sections[symbol.st_shndx]
        if address(symbol) == section.sh_addr:
            if section.name in leaders:
                raise ValueError("objdiff view requires one selected function per section")
            leaders[section.name] = symbol
    sections = {image.sections[symbol.st_shndx].name for symbol in symbols}
    if set(leaders) != sections:
        raise ValueError("objdiff view requires one selected function per section")
    original_hash = digest(source.read_bytes())
    if original_hash != digest(image.data):
        raise ValueError("linked image changed before preparing objdiff view")
    options = [*[f"--only-section={name}" for name in sorted(sections)], "--strip-all",
                 *[f"--rename-section={name}={prefix}{symbol.name}"
                   for name, symbol in sorted(leaders.items())],
                 *[f"--redefine-sym={linked}={name}" for name, linked in sorted(renamed.items())],
                 *[f"--keep-symbol={name}" for name in (*names, *sorted(renamed.values()))],
                 *[f"--keep-symbol={marker}" for marker in
                   (("$t", "$d") if kind == "code" else ("$d",))]]
    objcopy(tool, options, source, output)
    zero_section_addresses(output, {prefix + symbol.name for symbol in leaders.values()})
    if digest(source.read_bytes()) != original_hash:
        raise ValueError("objdiff preparation changed the original linked image")
    view = ElfFile.load(str(output))
    if (view.e_machine, view.e_type, view.e_flags) != (image.e_machine, image.e_type, image.e_flags):
        raise ValueError("objdiff view changed the linked ABI header")
    selected_sections = {}
    # got-tools-v3.6 section companions: uncredited retail functions sharing a selected section.
    # Their bytes stay in the view section (they tile it), but their symbols are stripped, so the
    # view never attributes them.
    for name in companions:
        original = select(image, name, kind="code")
        leader = leaders.get(image.sections[original.st_shndx].name)
        if leader is None:
            raise ValueError("objdiff view companion lies outside every selected section")
        index = [s.st_shndx for s in view.symbols if s.name == leader.name][0]
        offset = address(original) - address(leader)
        selected_sections.setdefault(index, []).append((offset, offset + original.st_size, original.is_thumb))
    for original in symbols:
        leader = leaders[image.sections[original.st_shndx].name]
        offset = address(original) - address(leader)
        copied = select(view, original.name, offset + int(original.is_thumb), kind=kind)
        if (view.sections[copied.st_shndx].name != prefix + leader.name
                or view.sections[copied.st_shndx].sh_addr != 0):
            raise ValueError("objdiff view section does not name its selected function")
        selected_sections.setdefault(copied.st_shndx, []).append(
            (address(copied), address(copied) + copied.st_size, copied.is_thumb))
        if (copied.st_size != original.st_size or copied.is_thumb != original.is_thumb
                or symbol_bytes(view, copied) != symbol_bytes(image, original)):
            raise ValueError(f"objdiff view changed selected linked {kind}")
    if any(section.is_alloc and section.sh_size and section.index not in selected_sections
           for section in view.sections):
        raise ValueError("objdiff view retains unrelated allocated payload")
    for index, spans in selected_sections.items():
        section = view.sections[index]
        cursor = section.sh_addr
        thumb = False
        for start, end, thumb in sorted(spans):
            gap = start - cursor
            fill = view.data[section.sh_offset + cursor - section.sh_addr:section.sh_offset + start - section.sh_addr]
            # Alignment padding between two selected symbols of one COMDAT section (for example a
            # weak D0 and its virtual thunk): under 4 bytes of zero or Thumb nop fill, uncredited.
            if start != cursor and not (cursor > section.sh_addr and 0 < gap < 4 and gap % 2 == 0
                                        and (start - section.sh_addr) % 4 == 0
                                        and (not any(fill) or fill == b"\xc0\x46" * (gap // 2))):
                raise ValueError("objdiff selected section contains a gap or overlap")
            cursor = end
        # GCC pads a Thumb function to its section alignment with Thumb NOPs (0x46c0): one for an
        # 18-byte function in a 4-aligned section, or up to sh_addralign - 2 bytes when the
        # literal pool holds a double (8-aligned). The tail is shown but never part of a symbol.
        tail = section.sh_addr + section.sh_size - cursor
        tail_offset = cursor - section.sh_addr
        fill = view.data[section.sh_offset + tail_offset:section.sh_offset + tail_offset + tail]
        if (thumb and tail > 0 and tail % 2 == 0 and (tail == 2 or tail < section.sh_addralign)
                and fill == b"\xc0\x46" * (tail // 2)):
            cursor += tail
        # A table whose size is no multiple of its alignment ends in zero padding.
        elif kind == "data" and 0 < tail < section.sh_addralign and not any(fill):
            cursor += tail
        if cursor != section.sh_addr + section.sh_size:
            raise ValueError("objdiff selected section contains unrelated bytes")
    provenance = {"purpose": "diagnostic_only_no_credit", "source": source.name,
                  "section_addresses": "zero_based_for_objdiff_only",
                  "source_sha256": original_hash, "view_sha256": digest(view.data),
                  "symbols": [{"name": symbol.name, "address": hex(symbol.st_value),
                               "size": symbol.st_size, "sha256": digest(symbol_bytes(image, symbol))}
                              for symbol in symbols]}
    if kind == "data":
        provenance["kind"] = "data"
    provenance_path.write_text(json.dumps(provenance, indent=2) + "\n", encoding="utf-8")
    if digest(source.read_bytes()) != original_hash or digest(output.read_bytes()) != digest(view.data):
        raise ValueError("objdiff provenance changed an image")
    return view
