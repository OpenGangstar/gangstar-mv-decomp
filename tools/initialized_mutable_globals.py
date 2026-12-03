"""Closed original-file storage proof for OnSpawn's mutable node-pool table.

This module registers one original storage identity, not a caller or a data
match. The initial-file digest describes file bytes only. No payload is
returned and no runtime contents, allocation, GOT binding or code credit is
asserted. Other caller/context validators must establish those boundaries.
"""

from pathlib import Path
import struct

from .elf import EM_ARM, ET_DYN
from .nobits_globals import _same_typed
from .project import digest, relocations, retail_blob


PROFILE = "character_onspawn_initialized_mutable_v1"
GLOBAL = "_ZN11LevelObject12s_nodePoolIDE"
RETAIL_SHA256 = "ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21"
_ADDRESS = 0x6773f8
_SIZE = 256
_INITIAL_SHA256 = "bf747ad2897664e3a11507c37a46cc0699c7c20f2e7369659d69234d0322b676"
_LOAD_ROW = (1, 0x63bbdc, 0x63cbdc, 0x63cbdc, 0x44474, 0x4a5c24, 6, 0x1000)
_LOAD_HEADER_SHA256 = "ddb9a2fc4f7bb2883a1c1274b0fa06932add1702b45cf9e206da95697ea60e81"


def _require(condition, message):
    if not condition:
        raise ValueError(message)


def _registered(name, profile):
    _require(type(name) is str and name == GLOBAL
             and type(profile) is str and profile == PROFILE,
             "unknown initialized-mutable profile or global identity")


def _descriptor():
    return {
        "address": hex(_ADDRESS), "size": _SIZE, "binding": 1, "type": 1,
        "visibility": 0, "relocations": [], "retail_sha256": RETAIL_SHA256,
        "storage": {
            "kind": "initialized_mutable", "runtime_values": "unasserted",
            "section": ".data", "section_index": 15, "section_type": 1,
            "section_flags": 3, "section_address": "0x677238",
            "section_file_offset": "0x676238", "section_size": 40472,
            "section_alignment": 4, "symbol_offset": "0x1c0",
            "initial_file_sha256": _INITIAL_SHA256,
            "load_segment": {
                "index": 2, "type": 1, "offset": "0x63bbdc",
                "address": "0x63cbdc", "physical_address": "0x63cbdc",
                "file_size": "0x44474", "memory_size": "0x4a5c24",
                "flags": 6, "alignment": "0x1000",
                "header_sha256": _LOAD_HEADER_SHA256,
            },
        },
    }


def validate_descriptor(name, descriptor, *, profile=PROFILE):
    """Validate the fixed typed replay record without requiring retail bytes."""
    _registered(name, profile)
    _require(_same_typed(descriptor, _descriptor()),
             "initialized-mutable descriptor differs from registered storage")


def _integers(obj, fields):
    _require(all(type(getattr(obj, field)) is int for field in fields),
             "initialized-mutable ELF metadata requires exact integers")


def _overlaps(start, size, other, width):
    return start < other + width and other < start + size


def _stored_load(raw, section):
    _require(len(raw) >= 52 and raw[:7] == b"\x7fELF\x01\x01\x01",
             "unsupported initialized-mutable ELF encoding")
    phoff = struct.unpack_from("<I", raw, 28)[0]
    stride, count = struct.unpack_from("<HH", raw, 42)
    _require((phoff, stride, count) == (52, 32, 5)
             and phoff + stride * count <= len(raw),
             "initialized-mutable program-header table differs")
    hits = []
    for index in range(count):
        offset = phoff + index * stride
        row = struct.unpack_from("<8I", raw, offset)
        kind, fileoff, va, physical, stored, memory, flags, alignment = row
        if kind != 1:
            continue
        _require(stored <= memory and fileoff + stored <= len(raw)
                 and va + memory <= 0x100000000,
                 "invalid initialized-mutable PT_LOAD extent")
        _require(alignment in (0, 1) or (alignment & (alignment - 1) == 0
                 and fileoff % alignment == va % alignment),
                 "invalid initialized-mutable PT_LOAD alignment")
        if _overlaps(_ADDRESS, _SIZE, va, memory):
            hits.append((index, offset, row))
    # Multiple partially covering loads cannot be combined into one owner.
    _require(len(hits) == 1, "ambiguous or missing stored PT_LOAD owner")
    index, offset, row = hits[0]
    kind, fileoff, va, physical, stored, memory, flags, alignment = row
    _require(va <= _ADDRESS and _ADDRESS + _SIZE <= va + stored and flags == 6,
             "table is not wholly stored in one readable writable PT_LOAD")
    _require(section.sh_offset + (_ADDRESS - section.sh_addr)
             == fileoff + (_ADDRESS - va),
             "section and PT_LOAD file offsets are incongruent")
    _require(index == 2 and row == _LOAD_ROW
             and digest(raw[offset:offset + stride]) == _LOAD_HEADER_SHA256,
             "registered initialized-mutable load header differs")
    return fileoff + (_ADDRESS - va)


def _describe_global(retail, raw):
    _integers(retail, ("e_type", "e_machine", "e_flags"))
    _require((retail.e_type, retail.e_machine, retail.e_flags)
             == (ET_DYN, EM_ARM, 0x05000002),
             "initialized-mutable evidence requires ARM EABI5 retail ELF")
    _require(len(raw) >= 52 and struct.unpack_from("<HH", raw, 16) == (ET_DYN, EM_ARM)
             and struct.unpack_from("<I", raw, 36)[0] == 0x05000002,
             "parsed and original ARM ELF headers differ")
    for index, section in enumerate(retail.sections):
        _integers(section, ("index", "sh_type", "sh_flags", "sh_addr", "sh_offset",
                            "sh_size", "sh_link", "sh_info", "sh_addralign", "sh_entsize"))
        _require(type(section.name) is str and section.index == index
                 and section.sh_addr >= 0 and section.sh_size >= 0
                 and section.sh_addr + section.sh_size <= 0x100000000,
                 "invalid initialized-mutable section identity/extent")
    matches = [s for s in retail.sections if s.name == ".data"]
    _require(len(matches) == 1, "initialized-mutable requires unique .data section")
    section, = matches
    _require((section.index, section.sh_type, section.sh_flags, section.sh_addr,
              section.sh_size, section.sh_addralign, section.sh_link,
              section.sh_info, section.sh_entsize)
             == (15, 1, 3, 0x677238, 40472, 4, 0, 0, 0),
             "registered writable PROGBITS section differs")
    _require(section.sh_offset >= 0 and section.sh_offset + section.sh_size <= len(raw)
             and section.sh_addr <= _ADDRESS
             and _ADDRESS + _SIZE <= section.sh_addr + section.sh_size,
             "table is outside complete file-backed section bounds")
    for table, kind in ((".symtab", 2), (".dynsym", 11)):
        tables = [s for s in retail.sections if s.name == table]
        _require(len(tables) == 1 and tables[0].sh_type == kind,
                 "missing or ambiguous actual symbol-table section")
    named = [s for s in retail.symbols if s.name == GLOBAL]
    _require(len(named) == 2 and {s.table for s in named} == {".symtab", ".dynsym"},
             "table requires unique symtab and dynsym identities")
    for symbol in named:
        _integers(symbol, ("st_value", "st_size", "st_info", "st_other", "st_shndx"))
        _require((symbol.st_value, symbol.st_size, symbol.st_info,
                  symbol.st_other, symbol.st_shndx) == (_ADDRESS, _SIZE, 0x11, 0, 15),
                 "registered initialized-mutable symbol metadata differs")
    for other in retail.sections:
        if other.index != section.index and other.is_alloc and other.sh_size:
            _require(not _overlaps(section.sh_addr, section.sh_size,
                                  other.sh_addr, other.sh_size),
                     "another allocated section overlaps registered .data")
    for symbol in retail.symbols:
        if symbol in named or not symbol.name or symbol.is_undefined:
            continue
        _integers(symbol, ("st_value", "st_size", "st_info", "st_other", "st_shndx"))
        _require(symbol.st_value >= 0 and symbol.st_size >= 0
                 and symbol.st_value + symbol.st_size <= 0x100000000,
                 "invalid symbol extent in initialized-mutable evidence")
        if symbol.st_type in (0, 1, 2, 6):
            _require(not _overlaps(_ADDRESS, _SIZE, symbol.st_value, max(1, symbol.st_size)),
                     "another named symbol overlaps initialized-mutable table")
    for site in relocations(retail):
        _require(type(site.type_id) is int and type(site.location) is int
                 and type(site.overlap_width) is int and site.overlap_width >= 0,
                 "invalid initialized-mutable relocation metadata")
        if site.type_id and site.overlap_width:
            _require(not _overlaps(_ADDRESS, _SIZE, site.location, site.overlap_width),
                     "effective relocation touches initialized-mutable table")
    fileoff = _stored_load(raw, section)
    _require(section.sh_offset == 0x676238 and fileoff == 0x6763f8,
             "registered initialized-mutable file offsets differ")
    _require(digest(raw[fileoff:fileoff + _SIZE]) == _INITIAL_SHA256,
             "initialized-mutable initial-file digest differs")
    return _descriptor()


def describe_global(retail, name, *, profile=PROFILE):
    """Prove fixed original storage and file initialization, never runtime values.

    A read-once original-file snapshot must equal the parsed bytes and the
    registered whole-image pin. Recheck both joins after metadata/relocation
    validation; an APK is handled by the existing retail extraction boundary.
    """
    _registered(name, profile)
    try:
        raw = retail.data
        _require(type(raw) is bytes and digest(raw) == RETAIL_SHA256,
                 "initialized-mutable evidence requires the pinned retail image")
        path = Path(retail.path)
        snapshot = retail_blob(path)
        _require(type(snapshot) is bytes and snapshot == raw,
                 "parsed retail bytes differ from original-file snapshot")
        descriptor = _describe_global(retail, raw)
        _require(type(retail.data) is bytes and retail.data == raw
                 and Path(retail.path) == path and retail_blob(path) == snapshot,
                 "initialized-mutable retail input changed during proof")
        return descriptor
    except (AttributeError, IndexError, KeyError, TypeError, struct.error, OSError) as error:
        raise ValueError(f"malformed initialized-mutable retail evidence: {error}") from error
