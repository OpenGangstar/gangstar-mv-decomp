"""Measured closed OnSpawn allocation/seed pins and independent consumer facts.

Pins come from the reviewed original normal experiment, never the candidate
being accepted. Research measurement APIs still grant no match credit. The
caller also proves its original object, complete GOT/PLT context and provenance.
"""

import json
import struct

from .elf import EM_ARM, ET_DYN, ET_REL, SHN_ABS, ElfFile
from .initialized_mutable_globals import GLOBAL, validate_descriptor
from .project import digest, relocations
from .nobits_globals import _same_typed


PROFILE = "miami-character-onspawn-v1"
SELECTED = "_ZN9Character7OnSpawnEv"
INPUT_OBJECT = "character-onspawn.o"
OUTPUT = ".character_onspawn"
_SELECTED_SHA256 = "2118687c3686b7502c2104b542c5cb44ee043edb58d81192515e9e3deca3d6b0"
_KNOWN = {
    OUTPUT: (1, 6, 0x31067c, 152, 4, 0, _SELECTED_SHA256),
    ".got": (1, 3, 0x673b88, 14000, 4, 4,
             "b68aebebfe3e5dc915cc6a914273606dddb9e6632b8cd465e59077dff27fc44a"),
    ".plt": (1, 6, 0x27e3c8, 3656, 4, 4,
             "ca5d74670217f37bc5cd76485fd6da2d380b3eaeca64ffeb2b98f80798b34604"),
}
_METADATA_ROLES = {
    ".dynamic": (6, 3, 0x673aa0), ".seeds": (1, 6, 0xb00000),
    ".hash": (5, 2, 0xc00000), ".dynsym": (11, 2, None),
    ".dynstr": (3, 2, None), ".rel.dyn": (9, 2, None),
    ".rel.plt": (9, 2, None),
}


# Exact measurements independently reviewed from original normal ELF5f0fe23a.
ALLOCATED = {'.plt': {'sh_type': 1,
          'sh_flags': 6,
          'sh_addr': 2614216,
          'sh_size': 3656,
          'sh_addralign': 4,
          'sh_entsize': 4,
          'sha256': 'ca5d74670217f37bc5cd76485fd6da2d380b3eaeca64ffeb2b98f80798b34604'},
 '.character_onspawn': {'sh_type': 1,
                        'sh_flags': 6,
                        'sh_addr': 3212924,
                        'sh_size': 152,
                        'sh_addralign': 4,
                        'sh_entsize': 0,
                        'sha256': '2118687c3686b7502c2104b542c5cb44ee043edb58d81192515e9e3deca3d6b0'},
 '.dynamic': {'sh_type': 6,
              'sh_flags': 3,
              'sh_addr': 6765216,
              'sh_size': 208,
              'sh_addralign': 4,
              'sh_entsize': 8,
              'sha256': '9a50775d5ff5ce3d86a06779179125ee8cf328fee8eefb7a4f3b4bfae7857ae9'},
 '.got': {'sh_type': 1,
          'sh_flags': 3,
          'sh_addr': 6765448,
          'sh_size': 14000,
          'sh_addralign': 4,
          'sh_entsize': 4,
          'sha256': 'b68aebebfe3e5dc915cc6a914273606dddb9e6632b8cd465e59077dff27fc44a'},
 '.seeds': {'sh_type': 1,
            'sh_flags': 6,
            'sh_addr': 11534336,
            'sh_size': 38080,
            'sh_addralign': 8,
            'sh_entsize': 0,
            'sha256': '8a3863fe583a2ed3932038ed7118d43a50ffb8d52d867d7416a847428331900c'},
 '.hash': {'sh_type': 5,
           'sh_flags': 2,
           'sh_addr': 12582912,
           'sh_size': 172188,
           'sh_addralign': 4,
           'sh_entsize': 4,
           'sha256': '2f7d59c524d0d4e3811495973da21cbe81378063299bc6e27eb52211f58d4623'},
 '.dynsym': {'sh_type': 11,
             'sh_flags': 2,
             'sh_addr': 12755100,
             'sh_size': 426144,
             'sh_addralign': 4,
             'sh_entsize': 16,
             'sha256': '727588b5879bb1d61a58ad901baa10b09204f61f1595b6c4ce7a89f5e9a1ad91'},
 '.dynstr': {'sh_type': 3,
             'sh_flags': 2,
             'sh_addr': 13181244,
             'sh_size': 1636477,
             'sh_addralign': 1,
             'sh_entsize': 0,
             'sha256': '1384ee3dfab1068793ca7cc4da6b24aa13ab57f024fc8c1f519bc929c802fef2'},
 '.rel.plt': {'sh_type': 9,
              'sh_flags': 2,
              'sh_addr': 14843276,
              'sh_size': 2424,
              'sh_addralign': 4,
              'sh_entsize': 8,
              'sha256': '916ad4989006acb9699b789fca311538c326bc135c6c89ade78459cd015cefe1'},
 '.rel.dyn': {'sh_type': 9,
              'sh_flags': 2,
              'sh_addr': 14817724,
              'sh_size': 25552,
              'sh_addralign': 4,
              'sh_entsize': 8,
              'sha256': 'ebee0b9bb11574068bcfbfba27e2cf267365b0efbf7cf2c8f4a3cef14c92b849'}}
SEEDS = {'global-seed': {'size': 32012,
                 'sha256': 'be9e9cb26702c5503e7e720e680cd7e1219356b4a34b556877393063bd6e113f',
                 'roles': 3195,
                 'role_sha256': 'c3c12607b5b4b525d330f941120f2dd6dd8b2317ffa63c98dd79e813ff37605e',
                 'public': {'name': 'seed_globals',
                            'st_value': 1,
                            'st_size': 32012,
                            'st_info': 18,
                            'st_other': 0,
                            'st_shndx': 1,
                            'table': '.symtab'}},
 'import-seed': {'size': 1220,
                 'sha256': '6ab5b13b28b830d988da4c7ecde0937d3f92756c199d57047aab9a4c35300f60',
                 'roles': 303,
                 'role_sha256': '205ebec728880c3cd4b718b7f0a3cccd41d92d843e74834afbbe1b2d538369af',
                 'public': {'name': 'seed_imports',
                            'st_value': 1,
                            'st_size': 1220,
                            'st_info': 18,
                            'st_other': 0,
                            'st_shndx': 1,
                            'table': '.symtab'}}}

def _require(condition, message):
    if not condition:
        raise ValueError(message)


def _integer_fields(obj, names):
    _require(all(type(getattr(obj, name)) is int for name in names),
             "OnSpawn context requires exact integer metadata")


def _overlap(start, size, other, width):
    return start < other + width and other < start + size


def _section_bytes(elf, section):
    _integer_fields(section, ("index", "sh_type", "sh_flags", "sh_addr", "sh_offset",
                              "sh_size", "sh_link", "sh_info", "sh_addralign", "sh_entsize"))
    _require(section.sh_type != 8 and section.sh_size > 0
             and 0 <= section.sh_addr < section.sh_addr + section.sh_size <= 0x100000000
             and 0 <= section.sh_offset <= section.sh_offset + section.sh_size <= len(elf.data)
             and section.sh_addralign > 0
             and section.sh_addralign & (section.sh_addralign - 1) == 0,
             "OnSpawn context section bounds/storage/alignment differ")
    return elf.data[section.sh_offset:section.sh_offset + section.sh_size]


def measure_linked_allocations(elf):
    """Return actual ten-section measurements, NOT registered expected pins.

    Only the selected retail extent, GOT and PLT already have independent byte
    pins. Sizes/hashes of new dynamic/seed metadata are measured here; none is
    silently borrowed from another caller profile.
    """
    _integer_fields(elf, ("e_type", "e_machine", "e_flags"))
    _require(type(elf.data) is bytes
             and (elf.e_type, elf.e_machine, elf.e_flags) == (ET_DYN, EM_ARM, 0x05000002),
             "OnSpawn experiment requires ARM EABI5 ET_DYN")
    allocated = [s for s in elf.sections if s.is_alloc and s.sh_size]
    _require(all(type(s.index) is int and s.index == index
                 for index, s in enumerate(elf.sections)),
             "OnSpawn context section indices differ")
    names = set(_KNOWN) | set(_METADATA_ROLES)
    _require(len(allocated) == 10 and {s.name for s in allocated} == names,
             "OnSpawn experiment allocated inventory differs; table payload is forbidden")
    measurements = {}
    for section in allocated:
        raw = _section_bytes(elf, section)
        if section.name in _KNOWN:
            expected = _KNOWN[section.name]
            actual = (section.sh_type, section.sh_flags, section.sh_addr, section.sh_size,
                      section.sh_addralign, section.sh_entsize, digest(raw))
            _require(actual == expected, "OnSpawn independently pinned section differs")
        else:
            kind, flags, address = _METADATA_ROLES[section.name]
            _require(section.sh_type == kind and section.sh_flags == flags
                     and (address is None or section.sh_addr == address),
                     "OnSpawn experimental section role differs")
        measurements[section.name] = {
            key: getattr(section, key) for key in
            ("sh_type", "sh_flags", "sh_addr", "sh_size", "sh_addralign", "sh_entsize")}
        measurements[section.name]["sha256"] = digest(raw)
    for index, first in enumerate(allocated):
        for second in allocated[index + 1:]:
            _require(not _overlap(first.sh_addr, first.sh_size, second.sh_addr, second.sh_size),
                     "OnSpawn allocated sections overlap")
    return measurements


def validate_research_consumers(elf, external_globals):
    """Check original OnSpawn PC/index/typed-ABS facts after a research link.

    This is intentionally NOT a complete linked-context validator. All 3497
    relocation roles, 310 imports, 3194 named joins and whole source/seed/map
    provenance still require the separately coordinated normal experiment.
    """
    _require(type(external_globals) is dict and set(external_globals) == {GLOBAL},
             "OnSpawn experiment requires its sole named mutable table")
    validate_descriptor(GLOBAL, external_globals[GLOBAL])
    measurements = measure_linked_allocations(elf)
    sections = {s.name: s for s in elf.sections if s.is_alloc and s.sh_size}
    selected = sections[OUTPUT]
    raw = _section_bytes(elf, selected)
    for offset, register, pool in ((2, 3, 144), (4, 2, 148)):
        opcode = struct.unpack_from("<H", raw, offset)[0]
        _require(opcode & 0xf800 == 0x4800 and (opcode >> 8) & 7 == register
                 and ((0x31067c + offset + 4) & ~3) + (opcode & 255) * 4 == 0x31067c + pool,
                 "OnSpawn aligned literal LDR consumer differs")
    _require(struct.unpack_from("<HH", raw, 8) == (0x447b, 0x589a)
             and struct.unpack_from("<HHH", raw, 12) == (0x2324, 0x5cc3, 0x1c04)
             and struct.unpack_from("<HH", raw, 18) == (0x5cd3, 0x2bff),
             "OnSpawn architectural PC/unsigned table-index consumers differ")
    gotpc, index = struct.unpack_from("<II", raw, 144)
    _require(0x31067c + 12 + gotpc == 0x673b88
             and index == 0x1e74 and 0x673b88 + index == 0x6759fc,
             "OnSpawn GOT origin/slot arithmetic differs")
    got = _section_bytes(elf, sections[".got"])
    _require(struct.unpack_from("<I", got, index)[0] == 0x6773f8,
             "OnSpawn GOT word does not identify its named original table")
    for name, value, size, info, other, shndx in (
            (GLOBAL, 0x6773f8, 256, 0x11, 0, SHN_ABS),
            (SELECTED, 0x31067d, 152, 0x12, 0, selected.index)):
        symbols = [s for s in elf.symbols if s.name == name]
        _require(len(symbols) == 2 and {s.table for s in symbols} == {".symtab", ".dynsym"},
                 "OnSpawn selected/table symbol-table identities differ")
        for symbol in symbols:
            _integer_fields(symbol, ("st_value", "st_size", "st_info", "st_other", "st_shndx"))
            _require((symbol.st_value, symbol.st_size, symbol.st_info, symbol.st_other,
                      symbol.st_shndx) == (value, size, info, other, shndx),
                     "OnSpawn selected/table metadata differs; table must be typed ABS")
    mappings = [s for s in elf.symbols if s.st_shndx == selected.index
                and (s.name == "$t" or s.name.startswith("$t.")
                     or s.name == "$d" or s.name.startswith("$d."))]
    for symbol in mappings:
        _integer_fields(symbol, ("st_value", "st_size", "st_info", "st_other", "st_shndx"))
    _require(len(mappings) == 2 and sorted((s.name, s.st_value, s.st_size, s.st_info,
                                          s.st_other, s.table) for s in mappings)
             == [("$d", 0x31070c, 0, 0, 0, ".symtab"),
                 ("$t", 0x31067c, 0, 0, 0, ".symtab")],
             "OnSpawn complete instruction/pool mappings differ")
    for site in relocations(elf):
        _integer_fields(site, ("type_id", "location", "overlap_width"))
        _require(site.overlap_width >= 0, "OnSpawn relocation width differs")
        if site.type_id and site.overlap_width:
            _require(not _overlap(0x31067c, 152, site.location, site.overlap_width)
                     and not _overlap(0x6773f8, 256, site.location, site.overlap_width),
                     "OnSpawn dynamic relocation touches selected code or table storage")
    return {"status": "research measurements only; no match credit",
            "allocated": measurements, "elf_sha256": digest(elf.data),
            "credit": {"code_bytes": 0, "data_bytes": 0, "complete_units": 0}}


def measure_seed_objects(global_object, import_object):
    """Record real seed objects for later review; do not accept guessed pins."""
    measurements = {}
    for stem, value, public_name in (("global-seed", global_object, "seed_globals"),
                                     ("import-seed", import_object, "seed_imports")):
        elf = value if isinstance(value, ElfFile) else ElfFile.load(str(value))
        _integer_fields(elf, ("e_type", "e_machine", "e_flags"))
        _require(type(elf.data) is bytes
                 and (elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000),
                 "OnSpawn experimental seed ARM header differs")
        allocated = [s for s in elf.sections if s.is_alloc and s.sh_size]
        _require(len(allocated) == 1 and allocated[0].name == ".text",
                 "OnSpawn experimental seed contains extra allocated payload")
        text, = allocated
        raw = _section_bytes(elf, text)
        _require((text.sh_type, text.sh_flags, text.sh_addr, text.sh_link,
                  text.sh_info, text.sh_entsize) == (1, 6, 0, 0, 0, 0),
                 "OnSpawn experimental seed text role differs")
        public = [s for s in elf.defined_symbols(".symtab") if s.st_bind > 0]
        for symbol in public:
            _integer_fields(symbol, ("st_value", "st_size", "st_info", "st_other", "st_shndx"))
        _require(len(public) == 1 and public[0].name == public_name
                 and (public[0].st_value, public[0].st_size, public[0].st_info,
                      public[0].st_other, public[0].st_shndx) == (1, text.sh_size, 0x12, 0, text.index),
                 "OnSpawn experimental seed public definition differs")
        _require(not any(s.st_size and s.name != public_name and s.st_type in (1, 2)
                         for s in elf.defined_symbols(".symtab")),
                 "OnSpawn experimental seed has hidden definitions")
        rows = []
        for site in relocations(elf):
            table = [s for s in elf.symbols if s.table == site.symbol_table]
            _integer_fields(site, ("location", "type_id", "symbol_index", "overlap_width"))
            _require(site.symbol_table == ".symtab" and site.target_section == text.index
                     and site.addend is None and site.overlap_width == 4
                     and 0 <= site.location <= text.sh_size - 4
                     and 0 <= site.symbol_index < len(table),
                     "OnSpawn experimental seed relocation framing differs")
            symbol = table[site.symbol_index]
            _integer_fields(symbol, ("st_value", "st_size", "st_info", "st_other", "st_shndx"))
            rows.append([site.location, site.type_id, symbol.name, symbol.st_value, symbol.st_size,
                         symbol.st_info, symbol.st_other, symbol.st_shndx, text.name,
                         raw[site.location:site.location + 4].hex()])
        measurements[stem] = {"size": text.sh_size, "sha256": digest(raw),
                              "roles": len(rows), "role_sha256": digest(json.dumps(
                                  rows, separators=(",", ":")).encode()),
                              "public": dict(vars(public[0]))}
    return measurements


def validate_linked_allocations(elf):
    """Require all ten measured identities/extents/full byte digests."""
    _require(_same_typed(measure_linked_allocations(elf), ALLOCATED),
             "OnSpawn complete measured allocation pins differ")


def validate_seed_objects(global_object, import_object):
    """Require both original seed bodies/public metadata/all relocation roles."""
    _require(_same_typed(measure_seed_objects(global_object, import_object), SEEDS),
             "OnSpawn complete measured seed pins differ")


def validate_consumers(elf, external_globals):
    """Validate the fixed production body/PC/table facts and all allocations."""
    validate_research_consumers(elf, external_globals)
    validate_linked_allocations(elf)
