"""Closed original-object research proof; no linked/code/data credit.

The template is the captured GCC4.4 candidate3, not a reconstruction of
resolved output. All six original roles precede the read-only call projection.
"""
import copy
from dataclasses import dataclass
import struct

from .elf import EM_ARM, ET_REL, SHN_ABS
from .project import address, digest, relocations, symbol_bytes
from .application_instance_calls import _require, _span
from .nobits_globals import PLAYER_PROFILE, PLAYER_GLOBAL, validate_descriptor, _same_typed
from .thumb_calls import validate_object as validate_thumb_calls

PROFILE = PLAYER_PROFILE
SELECTED = "_ZN11CDrivingHud4showEv"
GLOBAL = PLAYER_GLOBAL
GOT = "_GLOBAL_OFFSET_TABLE_"
TEMPLATE_SHA256 = "e18f5956934a37006a113709505896a79c1f6325e2f8093075ad8abd35841438"
CALLS = ((152, "_Z21activateAccelerometerb"),
         (156, "_ZN11Application11GetInstanceEv"),
         (166, "_ZN21DrivingControlHandler19enableAccelerometerEv"),
         (196, "_ZN11LevelObject11GetMetatypeEv"))
EXTERNAL_FUNCTIONS = {
    "_Z21activateAccelerometerb": {"address": "0x2b4f19", "size": 28,
        "sha256": "816455d737f8c6c1e7b1f4b723029a7165878b25802a772aa164c9c3e24998b8"},
    "_ZN11Application11GetInstanceEv": {"address": "0x282409", "size": 20,
        "sha256": "ce8beb9c409e9967378c597eda06a4e83436022ebaa39d73bcd8fb07b1610da7"},
    "_ZN21DrivingControlHandler19enableAccelerometerEv": {"address": "0x2c16f1", "size": 6,
        "sha256": "1568047f8c1deb4a2c183798981f38d27dda7c7f9d5153c776482251fc2f12dd"},
    "_ZN11LevelObject11GetMetatypeEv": {"address": "0x2a1ca1", "size": 48,
        "sha256": "630ecb3490935aee40268e71e9c36eea8e8d1bbf91c64c5603962a8def643bb7"},
}

@dataclass(frozen=True)
class Role:
    offset: int
    type: int
    symbol: str
    addend: int

@dataclass(frozen=True)
class ObjectProof:
    profile: str
    object_sha256: str
    template_sha256: str
    selected_symbol: str
    selected_size: int
    roles: tuple[Role, ...]
    gotpc_pc_offset: int = 12
    proof_scope: str = "object_only_no_credit"

def validate_consumers(data):
    _require(type(data) is bytes and len(data) == 664, "invalid driving consumer extent")
    for offset, reg, pool in ((2, 5, 652), (172, 3, 660)):
        opcode = struct.unpack_from("<H", data, offset)[0]
        _require(opcode & 0xf800 == 0x4800 and (opcode >> 8) & 7 == reg
                 and ((offset + 4) & ~3) + 4 * (opcode & 255) == pool,
                 "driving literal LDR consumer differs")
    _require(struct.unpack_from("<H", data, 8)[0] == 0x447d
             and struct.unpack_from("<H", data, 174)[0] == 0x58ed
             and struct.unpack_from("<10H", data, 176) == (
                 0x6828, 0x6803, 0x6c5b, 0x4798, 0x2800,
                 0xd00e, 0x6828, 0x6803, 0x6c5b, 0x4798)
             and struct.unpack_from("<3I", data, 652) == (640, 0x179e4, 0),
             "driving GOT/Player/virtual getter consumers differ")

def _validate(elf, symbols, functions, globals_, profile):
    _require(type(profile) is str and profile == PROFILE, "unknown driving profile")
    _require(all(type(x) is int for x in (elf.e_type, elf.e_machine, elf.e_flags))
             and (elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000),
             "unsupported driving compiler ELF header")
    _require(_same_typed(functions, EXTERNAL_FUNCTIONS), "driving helper pins differ")
    _require(type(globals_) is dict and set(globals_) == {GLOBAL}, "driving requires only Player global")
    validate_descriptor(GLOBAL, globals_[GLOBAL], profile=PROFILE)
    before = copy.deepcopy(elf)
    symbols = list(symbols)
    _require(len(symbols) == 1 and symbols[0].name == SELECTED, "select only driving show")
    text_name, rel_name = ".text." + SELECTED, ".rel.text." + SELECTED
    shapes = {"": (0, 0), ".text": (1, 6), ".data": (1, 3), ".bss": (8, 3),
              text_name: (1, 6), rel_name: (9, 0), ".comment": (1, 0),
              ".note.GNU-stack": (1, 0), ".ARM.attributes": (0x70000003, 0),
              ".shstrtab": (3, 0), ".symtab": (2, 0), ".strtab": (3, 0)}
    _require(len(elf.sections) == len(shapes)
             and {s.name for s in elf.sections} == set(shapes), "unexpected compiler section set")
    sections = {s.name: s for s in elf.sections}
    spans = []
    for index, section in enumerate(elf.sections):
        _require(all(type(getattr(section, key)) is int for key in (
            "index", "sh_type", "sh_flags", "sh_addr", "sh_offset", "sh_size",
            "sh_link", "sh_info", "sh_addralign", "sh_entsize")), "noninteger compiler section")
        _require(section.index == index and (section.sh_type, section.sh_flags) == shapes[section.name]
                 and section.sh_addr == 0, "compiler section metadata differs")
        if section.is_alloc and section.name != text_name:
            _require(section.sh_size == 0, "extra allocated payload")
        if section.name not in (rel_name, ".symtab"):
            _require(section.sh_link == section.sh_info == section.sh_entsize == 0, "unexpected section links")
        if not section.is_nobits:
            _span(elf, section)
            if section.sh_size:
                spans.append((section.sh_offset, section.sh_offset + section.sh_size))
    spans.sort()
    _require(all(a[1] <= b[0] for a, b in zip(spans, spans[1:])), "overlapping compiler payloads")
    text = sections[text_name]
    data = _span(elf, text)
    _require((text.sh_size, text.sh_addralign) == (664, 4)
             and digest(data) == TEMPLATE_SHA256, "complete driving template differs")
    validate_consumers(data)
    selected = symbols[0]
    _require((selected.st_value, selected.st_size, selected.st_info, selected.st_other,
              selected.st_shndx, selected.table) == (1, 664, 0x12, 0, text.index, ".symtab")
             and symbol_bytes(elf, selected) == data, "driving selected definition differs")
    table = list(elf.symbols)
    _require(all(s.table == ".symtab" and all(type(getattr(s, key)) is int for key in (
        "st_value", "st_size", "st_info", "st_other", "st_shndx")) for s in table),
        "invalid compiler symbol metadata/table")
    expected = [("", 0, 0, 0, 0, 0), ("CDrivingHudShow.cpp", 0, 0, 4, 0, SHN_ABS),
                (SELECTED, 1, 664, 0x12, 0, text.index),
                ("$t", 0, 0, 0, 0, sections[".text"].index),
                ("$t", 0, 0, 0, 0, text.index), ("$d", 652, 0, 0, 0, text.index)]
    expected.extend((name, 0, 0, 0x10, 0, 0) for name in (*functions, GOT, GLOBAL))
    expected.extend(("", 0, 0, 3, 0, sections[name].index) for name in (
        ".text", ".data", ".bss", text_name, ".note.GNU-stack", ".comment", ".ARM.attributes"))
    metadata = [(s.name, s.st_value, s.st_size, s.st_info, s.st_other, s.st_shndx) for s in table]
    _require(sorted(metadata) == sorted(expected), "compiler aliases/definitions/import roles differ")
    _require(table[0].name == "" and table[0].st_info == table[0].st_shndx == 0,
             "missing canonical null compiler symbol")
    symtab = sections[".symtab"]
    _require((symtab.sh_entsize, symtab.sh_addralign, symtab.sh_size, symtab.sh_link) == (
        16, 4, len(table) * 16, sections[".strtab"].index)
        and symtab.sh_info == sum(s.st_bind == 0 for s in table)
        and all(s.st_bind == 0 for s in table[:symtab.sh_info])
        and all(s.st_bind != 0 for s in table[symtab.sh_info:]), "invalid symbol partition/links")
    rel = sections[rel_name]
    _require((rel.sh_entsize, rel.sh_size, rel.sh_info, rel.sh_link, rel.sh_addralign) == (
        8, 48, text.index, symtab.index, 4), "driving requires exact six-entry REL table")
    roles = tuple(Role(o, 10, n, -4) for o, n in CALLS) + (Role(652, 25, GOT, 640), Role(660, 26, GLOBAL, 0))
    actual = list(relocations(elf))
    _require(len(actual) == 6, "extra/missing driving relocations")
    for site, role in zip(actual, roles):
        _require((site.section, site.symbol_table, site.target_section, site.location,
                  site.type_id, site.addend, site.overlap_width) == (
            rel_name, ".symtab", text.index, role.offset, role.type, None, 4)
            and 0 <= site.symbol_index < len(table) and table[site.symbol_index].name == role.symbol,
            "driving original relocation identity/order/extent differs")
        original = data[role.offset:role.offset + 4]
        _require(original == (bytes.fromhex("fff7feff") if role.type == 10 else struct.pack("<I", role.addend)),
                 "driving original implicit addend differs")
    # Only after all six original roles are proved: unchanged raw bytes with
    # a copied section-header view exposing exactly the four canonical calls.
    projection = copy.deepcopy(elf)
    projection.sections[rel.index].sh_size = 32
    validate_thumb_calls(projection, [select for select in projection.symbols if select.name == SELECTED], functions)
    _require(elf == before, "driving validation mutated original ELF")
    return ObjectProof(PROFILE, digest(elf.data), digest(data), SELECTED, 664, roles)

def validate_object(elf, symbols, external_functions, external_globals, *, profile=PROFILE):
    try:
        return _validate(elf, symbols, external_functions, external_globals, profile)
    except (AttributeError, IndexError, KeyError, TypeError, struct.error) as error:
        raise ValueError(f"malformed driving object: {error}") from error
