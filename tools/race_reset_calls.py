"""Closed original-object Race Player proof; no linked/code/data credit.

The template is the captured GCC4.4 Race candidate1, not a reconstruction of
resolved output. All thirteen original roles precede the read-only call projection.
"""
import copy
from dataclasses import dataclass
import struct

from tools.elf import EM_ARM, ET_REL, SHN_ABS
from tools.project import address, digest, relocations, symbol_bytes
from tools.application_instance_calls import _require, _span
from tools.nobits_globals import PLAYER_PROFILE, PLAYER_GLOBAL, validate_descriptor, _same_typed
from tools.thumb_calls import validate_object as validate_thumb_calls

PROFILE = "race_reset_player_v1"
SELECTED = "_ZN4Race5resetEv"
GLOBAL = PLAYER_GLOBAL
GOT = "_GLOBAL_OFFSET_TABLE_"
TEMPLATE_SHA256 = "748f8528c15d5c9e74e0afb24a5b67b4b3932de6a171ea2cced1a05f7f24953d"
CALLS = ((30, '_ZN9Character15clearFollowPathEv'), (98, '_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb'), (108, '_ZN11LevelObject13showHighlightEi'), (114, '_ZN9Character15clearFollowPathEv'), (138, '_ZN9Character18setDriveRecklesslyEb'), (178, '_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb'), (202, '_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb'), (216, '_ZN11MenuManager11getInstanceEv'), (228, '_ZN11MenuManager7setTextENS_5eTextEiPi'), (232, '_ZN11MenuManager11getInstanceEv'), (244, '_ZN11MenuManager7setTextENS_5eTextEiPi'))
EXTERNAL_FUNCTIONS = {'_ZN9Character15clearFollowPathEv': {'address': '0x30c1c5', 'size': 14, 'sha256': 'e22ba07c776aa1d315200c9edb7e9a961165c403a6820de967fb7ac9a49ef41b'}, '_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb': {'address': '0x2b693d', 'size': 84, 'sha256': '587f97f3f719076c45a7af667946dc9727bd8c5d48ccd1fe5d4f25464d557e46'}, '_ZN11LevelObject13showHighlightEi': {'address': '0x2a1cd1', 'size': 292, 'sha256': '2578e794abe5802fe0d96ea06dca67392ae35ef98f4d60b04c215c192f88950c'}, '_ZN9Character18setDriveRecklesslyEb': {'address': '0x30f955', 'size': 96, 'sha256': 'e585343e9c2d444463543952e7cd0ee2cd06d4b824d0a4e71534902a13fb7fff'}, '_ZN11MenuManager11getInstanceEv': {'address': '0x355edd', 'size': 84, 'sha256': 'd853537d0a422821f2b2c9bfa69b425adbe21c083cfbb2eda7ae770ed906299a'}, '_ZN11MenuManager7setTextENS_5eTextEiPi': {'address': '0x355275', 'size': 96, 'sha256': 'b167d074af83352d3fae7b5bdd25cf88bed191c0326675bbd67665abb145ecc7'}}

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
    gotpc_pc_offset: int = 22
    proof_scope: str = "object_only_no_credit"

def validate_consumers(data):
    _require(type(data) is bytes and len(data)==276, "Race consumer extent differs")
    for offset,reg,pool in ((12,3,260),(14,2,264)):
        opcode=struct.unpack_from("<H",data,offset)[0]
        _require(opcode&0xf800==0x4800 and (opcode>>8)&7==reg
                 and ((offset+4)&~3)+4*(opcode&255)==pool,"Race literal LDR differs")
    _require(struct.unpack_from("<H",data,18)[0]==0x447b
             and struct.unpack_from("<H",data,20)[0]==0x589e
             and struct.unpack_from("<HH",data,26)==(0x6830,0x3004)
             and struct.unpack_from("<4I",data,260)==(238,0,0x5a4,0x59c),
             "Race ADD-PC22/Playersecondary/word consumers differ")

def _validate(elf, symbols, functions, globals_, profile):
    _require(type(profile) is str and profile == PROFILE, "unknown Race profile")
    _require(all(type(x) is int for x in (elf.e_type, elf.e_machine, elf.e_flags))
             and (elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000),
             "unsupported Race compiler ELF header")
    _require(_same_typed(functions, EXTERNAL_FUNCTIONS), "Race helper pins differ")
    _require(type(globals_) is dict and set(globals_) == {GLOBAL}, "Race requires only Player global")
    validate_descriptor(GLOBAL, globals_[GLOBAL], profile=PLAYER_PROFILE)
    before = copy.deepcopy(elf)
    symbols = list(symbols)
    _require(len(symbols) == 1 and symbols[0].name == SELECTED, "select only Race reset")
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
    _require((text.sh_size, text.sh_addralign) == (276, 4)
             and digest(data) == TEMPLATE_SHA256, "complete Race template differs")
    validate_consumers(data)
    selected = symbols[0]
    _require((selected.st_value, selected.st_size, selected.st_info, selected.st_other,
              selected.st_shndx, selected.table) == (1, 276, 0x12, 0, text.index, ".symtab")
             and symbol_bytes(elf, selected) == data, "Race selected definition differs")
    table = list(elf.symbols)
    _require(all(s.table == ".symtab" and all(type(getattr(s, key)) is int for key in (
        "st_value", "st_size", "st_info", "st_other", "st_shndx")) for s in table),
        "invalid compiler symbol metadata/table")
    expected = [("", 0, 0, 0, 0, 0), ("RaceReset.cpp", 0, 0, 4, 0, SHN_ABS),
                (SELECTED, 1, 276, 0x12, 0, text.index),
                ("$t", 0, 0, 0, 0, sections[".text"].index),
                ("$t", 0, 0, 0, 0, text.index), ("$d", 260, 0, 0, 0, text.index)]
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
        8, 104, text.index, symtab.index, 4), "Race requires exact thirteen-entry REL table")
    roles = tuple(Role(o, 10, n, -4) for o, n in CALLS) + (Role(260, 25, GOT, 238), Role(264, 26, GLOBAL, 0))
    actual = list(relocations(elf))
    _require(len(actual) == 13, "extra/missing Race relocations")
    for site, role in zip(actual, roles):
        _require((site.section, site.symbol_table, site.target_section, site.location,
                  site.type_id, site.addend, site.overlap_width) == (
            rel_name, ".symtab", text.index, role.offset, role.type, None, 4)
            and 0 <= site.symbol_index < len(table) and table[site.symbol_index].name == role.symbol,
            "Race original relocation identity/order/extent differs")
        original = data[role.offset:role.offset + 4]
        _require(original == (bytes.fromhex("fff7feff") if role.type == 10 else struct.pack("<I", role.addend)),
                 "Race original implicit addend differs")
    # Only after all thirteen original roles are proved: unchanged raw bytes with
    # a copied section-header view exposing exactly the eleven canonical calls.
    projection = copy.deepcopy(elf)
    projection.sections[rel.index].sh_size = 88
    validate_thumb_calls(projection, [select for select in projection.symbols if select.name == SELECTED], functions)
    _require(elf == before, "Race validation mutated original ELF")
    return ObjectProof(PROFILE, digest(elf.data), digest(data), SELECTED, 276, roles)

def validate_object(elf, symbols, external_functions, external_globals, *, profile=PROFILE):
    try:
        return _validate(elf, symbols, external_functions, external_globals, profile)
    except (AttributeError, IndexError, KeyError, TypeError, struct.error) as error:
        raise ValueError(f"malformed Race object: {error}") from error
