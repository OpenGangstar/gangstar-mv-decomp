"""Closed retail NOBITS identity proof; no payload or runtime-value claim.

Only the registered gApplication profile is supported. The caller separately
proves its GOT binding, original object and full linked context. Descriptors
grant no reconstructed data or game-code credit.
"""

from dataclasses import dataclass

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


def _require(condition, message):
    if not condition:
        raise ValueError(message)


def _registration(name, profile):
    _require(type(profile) is str and profile == PROFILE
             and type(name) is str and name == _REGISTERED.name,
             "unknown NOBITS profile or global identity")
    return _REGISTERED


def _descriptor(pin):
    return {"address": hex(pin.address), "size": pin.size,
            "binding": 1, "type": 1, "visibility": 0, "relocations": [],
            "storage": {"kind": "elf_nobits", "section": ".bss",
                        "section_type": 8, "section_flags": 3,
                        "section_address": hex(pin.section_address),
                        "section_size": pin.section_size,
                        "section_alignment": pin.section_alignment,
                        "symbol_offset": hex(pin.address - pin.section_address)}}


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
