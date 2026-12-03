"""Closed original OnSpawn object proof; no linked/code/data credit.

All three original relocation roles and the complete measured compiler template
are validated before exposing one canonical call through a read-only projection.
"""
import copy
from dataclasses import dataclass
import struct

from tools.elf import EM_ARM, ET_REL, SHN_ABS
from tools.project import address, digest, relocations, symbol_bytes
from tools.application_instance_calls import _require, _span
from tools.nobits_globals import _same_typed
from .initialized_mutable_globals import GLOBAL, PROFILE as STORAGE_PROFILE, validate_descriptor as _validate_descriptor

def validate_descriptor(name, descriptor):
    return _validate_descriptor(name, descriptor, profile=STORAGE_PROFILE)
from tools.thumb_calls import validate_object as validate_thumb_calls

PROFILE = "miami_character_onspawn_v1"
SELECTED = "_ZN9Character7OnSpawnEv"
GOT = "_GLOBAL_OFFSET_TABLE_"
TEMPLATE_HEX = 'f0b5234b234a85b07b449a582423c35c041cd35cff2b02d00369002b32d0a2880223201c1343a380fff7feff2069012100250368c42676009b6c9847bc239b00e058012103689b6c98472268b023201cd35898472368009501950295fe229f59201c532192050023b8472368009501950295fe229d59201c5b2192050023a84705b0f0bd0368002100221b689847c6e78400000000000000'
TEMPLATE_SHA256 = 'df370f40b42a97925f22cbbf0fea9301ba0e6889df996017803d16cb4a393490'
CALLS = ((40, "_ZN11LevelObject7OnSpawnEv"),)
EXTERNAL_FUNCTIONS = {'_ZN11LevelObject7OnSpawnEv': {'address': '0x29f669', 'size': 10, 'sha256': 'd6fcaab1107643c215f745027d5f939fde50d5b73ff8534fc33679ca162c91b9'}}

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
    _require(type(data) is bytes and len(data) == 152, "OnSpawn consumer extent differs")
    for offset, register, pool in ((2, 3, 144), (4, 2, 148)):
        opcode = struct.unpack_from("<H", data, offset)[0]
        _require(opcode & 0xf800 == 0x4800 and (opcode >> 8) & 7 == register
                 and ((offset + 4) & ~3) + 4 * (opcode & 255) == pool,
                 "OnSpawn literal LDR register/aligned-PC/extent differs")
    # ADD-PC has architectural PC12; do not borrow the LDR alignment rule.
    # The following actual chain fetches the GOT pointer, unsigned index36,
    # table byte and FF predicate before the node16-null cold path.
    _require(data[8:30] == bytes.fromhex("7b449a582423c35c041cd35cff2b02d00369002b32d0"),
             "OnSpawn PC12/GOT/unsigned byte36/FF/null-node chain differs")
    for offset, expected in (
        (30, "a288"), (38, "a380"), (56, "9b6c"), (58, "9847"),
        (60, "bc23"), (62, "9b00"), (64, "e058"), (70, "9b6c"), (72, "9847"),
        (76, "b023"), (80, "d358"), (82, "9847"),
        (98, "5321"), (104, "b847"), (120, "5b21"), (126, "a847"),
        (132, "0368"), (134, "0021"), (136, "0022"), (138, "1b68"), (140, "9847")):
        _require(data[offset:offset + 2] == bytes.fromhex(expected),
                 "OnSpawn measured flag/node/dispatch/animation consumer differs")
    _require(struct.unpack_from("<2I", data, 144) == (132, 0),
             "OnSpawn unresolved GOT literal addends differ")


def _validate(elf, symbols, functions, globals_, profile):
    _require(type(profile) is str and profile == PROFILE, "unknown OnSpawn profile")
    _require(all(type(x) is int for x in (elf.e_type, elf.e_machine, elf.e_flags))
             and (elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000),
             "unsupported OnSpawn compiler ELF header")
    _require(_same_typed(functions, EXTERNAL_FUNCTIONS), "OnSpawn helper pins differ")
    _require(type(globals_) is dict and set(globals_) == {GLOBAL}, "OnSpawn requires only initialized-mutable node-pool global")
    validate_descriptor(GLOBAL, globals_[GLOBAL])
    before = copy.deepcopy(elf)
    symbols = list(symbols)
    _require(len(symbols) == 1 and symbols[0].name == SELECTED, "select only OnSpawn")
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
    _require((text.sh_size, text.sh_addralign) == (152, 4)
             and digest(data) == TEMPLATE_SHA256, "complete OnSpawn template differs")
    validate_consumers(data)
    selected = symbols[0]
    _require(all(type(getattr(selected, key)) is int for key in (
        "st_value", "st_size", "st_info", "st_other", "st_shndx")), "noninteger selected metadata")
    _require((selected.st_value, selected.st_size, selected.st_info, selected.st_other,
              selected.st_shndx, selected.table) == (1, 152, 0x12, 0, text.index, ".symtab")
             and symbol_bytes(elf, selected) == data, "OnSpawn selected definition differs")
    table = list(elf.symbols)
    _require(all(s.table == ".symtab" and all(type(getattr(s, key)) is int for key in (
        "st_value", "st_size", "st_info", "st_other", "st_shndx")) for s in table),
        "invalid compiler symbol metadata/table")
    expected = [("", 0, 0, 0, 0, 0), ("CharacterOnSpawn.cpp", 0, 0, 4, 0, SHN_ABS),
                (SELECTED, 1, 152, 0x12, 0, text.index),
                ("$t", 0, 0, 0, 0, sections[".text"].index),
                ("$t", 0, 0, 0, 0, text.index), ("$d", 144, 0, 0, 0, text.index)]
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
        8, 24, text.index, symtab.index, 4), "OnSpawn requires exact three-entry REL table")
    roles = tuple(Role(o, 10, n, -4) for o, n in CALLS) + (Role(144, 25, GOT, 132), Role(148, 26, GLOBAL, 0))
    actual = list(relocations(elf))
    _require(len(actual) == 3, "extra/missing OnSpawn relocations")
    for site, role in zip(actual, roles):
        _require((site.section, site.symbol_table, site.target_section, site.location,
                  site.type_id, site.addend, site.overlap_width) == (
            rel_name, ".symtab", text.index, role.offset, role.type, None, 4)
            and type(site.symbol_index) is int and 0 <= site.symbol_index < len(table) and table[site.symbol_index].name == role.symbol,
            "OnSpawn original relocation identity/order/extent differs")
        original = data[role.offset:role.offset + 4]
        _require(original == (bytes.fromhex("fff7feff") if role.type == 10 else struct.pack("<I", role.addend)),
                 "OnSpawn original implicit addend differs")
    # Only after all three original roles are proved: unchanged raw bytes with
    # a copied section-header view exposing exactly one canonical call.
    projection = copy.deepcopy(elf)
    projection.sections[rel.index].sh_size = 8
    validate_thumb_calls(projection, [select for select in projection.symbols if select.name == SELECTED], functions)
    _require(elf == before, "OnSpawn validation mutated original ELF")
    return ObjectProof(PROFILE, digest(elf.data), digest(data), SELECTED, 152, roles)

def validate_object(elf, symbols, external_functions, external_globals, *, profile=PROFILE):
    try:
        return _validate(elf, symbols, external_functions, external_globals, profile)
    except (AttributeError, IndexError, KeyError, TypeError, struct.error) as error:
        raise ValueError(f"malformed OnSpawn object: {error}") from error

SOURCE_PATH = "src/game/characters/CharacterOnSpawn.cpp"
SOURCE_SHA256 = "cc98c6d0e37c1791582b24f2522679abf30458935b67218f627d6c1e4e921952"
CONTEXT_PATH = "config/android-arm-character-onspawn-context.json"
CONTEXT_FILE_SHA256 = "31bbf2d8fd2b80534ce918aa5ad2168cfd92510c57e765fc797932d22db59cbe"
REQUIRED_FLAGS = ['-O2', '-march=armv5te', '-mthumb', '-fPIC', '-ffunction-sections', '-fdata-sections', '-fno-exceptions', '-fno-unwind-tables', '-fno-asynchronous-unwind-tables', '-mtune=xscale', '-fno-strict-aliasing']
