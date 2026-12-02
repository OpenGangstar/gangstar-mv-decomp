"""Closed retail NOBITS identity proof; no payload or runtime-value claim.

Only registered gApplication, Player and Camera profiles are supported. The caller separately
proves its GOT binding, original object and full linked context. Descriptors
grant no reconstructed data or game-code credit.
"""

from dataclasses import dataclass
import struct

from .elf import EM_ARM, ET_DYN, SHT_NOBITS
from .project import digest, relocations


PROFILE = "application_instance_nobits_v1"
GLOBAL = "gApplication"
RETAIL_SHA256 = "ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21"


@dataclass(frozen=True)
class _Registration:
    name: str = GLOBAL
    address: int = 0x6813bc
    size: int = 4
    section_address: int = 0x681050
    section_size: int = 4593584
    section_alignment: int = 8


_REGISTERED = _Registration()
PLAYER_PROFILE = "driving_hud_show_nobits_v1"
PLAYER_GLOBAL = "_ZN6Player8s_playerE"
_PLAYER_REGISTERED = _Registration(name=PLAYER_GLOBAL, address=0xaa6490)
_PLAYER_LOAD = {"index": 2, "type": 1, "offset": "0x63bbdc",
                "address": "0x63cbdc", "physical_address": "0x63cbdc",
                "file_size": "0x44474", "memory_size": "0x4a5c24",
                "flags": 6, "alignment": "0x1000",
                "header_sha256": "ddb9a2fc4f7bb2883a1c1274b0fa06932add1702b45cf9e206da95697ea60e81"}


CAMERA_PROFILE = "follow_camera_update_nobits_v1"
CAMERA_GLOBAL = "_ZN6Camera12s_physicAttrE"
_CAMERA_REGISTERED = _Registration(name=CAMERA_GLOBAL, address=0xaa7e98)
_CAMERA_LOAD = dict(_PLAYER_LOAD)


def _require(condition, message):
    if not condition:
        raise ValueError(message)


def _registration(name, profile):
    if type(profile) is str and profile == CAMERA_PROFILE:
        _require(type(name) is str and name == CAMERA_GLOBAL,
                 "unknown Camera NOBITS global identity")
        return _CAMERA_REGISTERED
    if type(profile) is str and profile == PLAYER_PROFILE:
        _require(type(name) is str and name == PLAYER_GLOBAL,
                 "unknown Player NOBITS global identity")
        return _PLAYER_REGISTERED
    _require(type(profile) is str and profile == PROFILE
             and type(name) is str and name == _REGISTERED.name,
             "unknown NOBITS profile or global identity")
    return _REGISTERED


def _descriptor(pin):
    result = {"address": hex(pin.address), "size": pin.size,
            "binding": 1, "type": 1, "visibility": 0, "relocations": [],
            "storage": {"kind": "elf_nobits", "section": ".bss",
                        "section_type": 8, "section_flags": 3,
                        "section_address": hex(pin.section_address),
                        "section_size": pin.section_size,
                        "section_alignment": pin.section_alignment,
                        "symbol_offset": hex(pin.address - pin.section_address)}}
    if pin.name == CAMERA_GLOBAL:
        result["storage"]["load_segment"] = dict(_CAMERA_LOAD)
    if pin.name == PLAYER_GLOBAL:
        result["storage"]["load_segment"] = dict(_PLAYER_LOAD)
    return result


def _player_load_segment(retail):
    """New Player-only loader proof; old gApplication schema is unchanged."""
    data = retail.data
    _require(type(data) is bytes and len(data) >= 52, "truncated Player ELF header")
    _require(data[:7] == b"\x7fELF\x01\x01\x01", "unsupported Player ELF encoding")
    phoff = struct.unpack_from("<I", data, 28)[0]
    entsize, count = struct.unpack_from("<HH", data, 42)
    _require((phoff, entsize, count) == (52, 32, 5)
             and phoff + entsize * count <= len(data), "Player program-header table differs")
    expected = (1, 0x63bbdc, 0x63cbdc, 0x63cbdc, 0x44474, 0x4a5c24, 6, 0x1000)
    matches = []
    for index in range(count):
        offset = phoff + index * entsize
        row = struct.unpack_from("<8I", data, offset)
        kind, file_offset, va, _, stored, memory, flags, alignment = row
        if kind != 1:
            continue
        _require(stored <= memory and file_offset + stored <= len(data)
                 and va + memory <= 0x100000000, "invalid Player PT_LOAD extent")
        start, end = _PLAYER_REGISTERED.address, _PLAYER_REGISTERED.address + 4
        if va < end and start < va + memory:
            _require(va <= start and end <= va + memory and va + stored <= start
                     and flags & 2, "Player global is not wholly writable zero-fill storage")
            matches.append(index)
            _require(index == 2 and row == expected
                     and digest(data[offset:offset + entsize]) == _PLAYER_LOAD["header_sha256"],
                     "registered Player load header differs")
    _require(matches == [2], "ambiguous or missing Player load segment")
    return dict(_PLAYER_LOAD)


def _camera_load_segment(retail):
    """Camera-only fixed writable loader-tail proof; no payload/value claim."""
    raw = retail.data
    _require(type(raw) is bytes and len(raw) >= 52 and raw[:7] == b"\x7fELF\x01\x01\x01",
             "unsupported Camera ELF header")
    phoff = struct.unpack_from("<I", raw, 28)[0]
    entsize, count = struct.unpack_from("<HH", raw, 42)
    _require((phoff, entsize, count) == (52, 32, 5) and phoff + entsize * count <= len(raw),
             "Camera program-header table differs")
    expected = (1, 0x63bbdc, 0x63cbdc, 0x63cbdc, 0x44474, 0x4a5c24, 6, 0x1000)
    matches = []
    for index in range(count):
        offset = phoff + index * entsize
        row = struct.unpack_from("<8I", raw, offset)
        kind, fileoff, va, physical, stored, memory, flags, alignment = row
        if kind != 1:
            continue
        _require(stored <= memory and fileoff + stored <= len(raw) and va + memory <= 0x100000000,
                 "invalid Camera PT_LOAD extent")
        start, end = _CAMERA_REGISTERED.address, _CAMERA_REGISTERED.address + 4
        if va < end and start < va + memory:
            _require(va <= start and end <= va + memory and va + stored <= start and flags & 2,
                     "Camera global is not wholly writable loader-tail storage")
            _require(index == 2 and row == expected
                     and digest(raw[offset:offset + entsize]) == _CAMERA_LOAD["header_sha256"],
                     "registered Camera load header differs")
            matches.append(index)
    _require(matches == [2], "ambiguous or missing Camera load segment")
    return dict(_CAMERA_LOAD)


def _same_typed(actual, expected):
    if type(actual) is not type(expected):
        return False
    if type(expected) is dict:
        return (all(type(key) is str for key in actual)
                and actual.keys() == expected.keys()
                and all(_same_typed(actual[key], value) for key, value in expected.items()))
    if type(expected) is list:
        return len(actual) == len(expected) and all(
            _same_typed(a, e) for a, e in zip(actual, expected))
    return actual == expected


def validate_descriptor(name, descriptor, *, profile=PROFILE):
    """Validate fixed metadata in retail-free replay; never synthesize bytes."""
    pin = _registration(name, profile)
    _require(_same_typed(descriptor, _descriptor(pin)),
             "NOBITS descriptor differs from registered identity/storage")


def _integer_fields(obj, fields):
    _require(all(type(getattr(obj, key)) is int for key in fields),
             "NOBITS ELF metadata requires exact integer fields")


def _overlaps(start, size, other_start, other_size):
    return start < other_start + other_size and other_start < start + size


def _describe_global(retail, pin):
    _integer_fields(retail, ("e_type", "e_machine", "e_flags"))
    _require(retail.e_type == ET_DYN and retail.e_machine == EM_ARM
             and retail.e_flags == 0x05000002 and type(retail.data) is bytes
             and digest(retail.data) == RETAIL_SHA256,
             "NOBITS evidence requires the pinned ARM EABI5 retail image")
    for index, section in enumerate(retail.sections):
        _integer_fields(section, ("index", "sh_type", "sh_flags", "sh_addr", "sh_size",
                                  "sh_addralign"))
        _require(section.index == index and section.sh_addr >= 0 and section.sh_size >= 0
                 and section.sh_addr + section.sh_size <= 0x100000000,
                 "invalid retail section identity/extent")
    sections = [section for section in retail.sections if section.name == ".bss"]
    _require(len(sections) == 1, "NOBITS evidence requires one actual .bss section")
    section, = sections
    _require((section.sh_type, section.sh_flags, section.sh_addr, section.sh_size,
              section.sh_addralign) == (SHT_NOBITS, 3, pin.section_address,
                                        pin.section_size, pin.section_alignment),
             "registered NOBITS section role/extent/alignment differs")
    _require(pin.address % 4 == 0 and pin.size == 4
             and section.sh_addr <= pin.address
             and pin.address + pin.size <= section.sh_addr + section.sh_size,
             "NOBITS symbol is not a complete aligned registered extent")
    for table, kind in ((".symtab", 2), (".dynsym", 11)):
        tables = [item for item in retail.sections if item.name == table]
        _require(len(tables) == 1 and tables[0].sh_type == kind,
                 "missing or ambiguous actual symbol-table section")
    # A symtab/dynsym pair represents one real object; duplicate same-name rows
    # or a substituted table are not collapsed by address/value deduplication.
    named = [symbol for symbol in retail.symbols if symbol.name == pin.name]
    _require(len(named) == 2 and {s.table for s in named} == {".symtab", ".dynsym"},
             "NOBITS global requires unique symtab and dynsym identities")
    for symbol in named:
        _integer_fields(symbol, ("st_value", "st_size", "st_info", "st_other", "st_shndx"))
        _require((symbol.st_value, symbol.st_size, symbol.st_info, symbol.st_other,
                  symbol.st_shndx) == (pin.address, pin.size, 0x11, 0, section.index),
                 "registered NOBITS symbol metadata differs")
    for other in retail.sections:
        if other.index != section.index and other.is_alloc and other.sh_size:
            _require(not _overlaps(section.sh_addr, section.sh_size,
                                  other.sh_addr, other.sh_size),
                     "another allocated section overlaps registered NOBITS section")
    for symbol in retail.symbols:
        if symbol in named or not symbol.name or symbol.is_undefined:
            continue
        _integer_fields(symbol, ("st_value", "st_size", "st_info", "st_other", "st_shndx"))
        _require(symbol.st_size >= 0, "invalid overlapping symbol extent")
        # Named NOTYPE/OBJECT/FUNC/TLS aliases include zero-sized aliases at
        # the same address. File/section/mapping metadata is not a second object.
        if symbol.st_type in (0, 1, 2, 6):
            _require(not _overlaps(pin.address, pin.size, symbol.st_value,
                                  max(1, symbol.st_size)),
                     "another named symbol overlaps registered NOBITS object")
    for site in relocations(retail):
        _require(type(site.type_id) is int and type(site.location) is int
                 and type(site.overlap_width) is int and site.overlap_width >= 0,
                 "invalid NOBITS relocation metadata")
        if site.type_id and site.overlap_width:
            _require(not _overlaps(pin.address, pin.size, site.location, site.overlap_width),
                     "effective relocation touches NOBITS object")
    if pin.name == CAMERA_GLOBAL:
        _camera_load_segment(retail)
    if pin.name == PLAYER_GLOBAL:
        _player_load_segment(retail)
    return _descriptor(pin)


def describe_global(retail, name, *, profile=PROFILE):
    """Prove the registered retail object's storage without reading NOBITS bytes.

    ELF zero-fill is storage semantics before runtime initialization; no
    singleton pointer value, synthetic zero payload or allocation is asserted.
    """
    pin = _registration(name, profile)
    try:
        return _describe_global(retail, pin)
    except (AttributeError, IndexError, KeyError, TypeError) as error:
        raise ValueError(f"malformed NOBITS retail metadata: {error}") from error
