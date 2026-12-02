"""Closed Camera initialization original-object proof; context receives no credit.

The template is the captured GCC4.4 Camera init candidate1, not a reconstruction of
resolved output. All five original roles precede the read-only call projection.
"""
import copy
from dataclasses import dataclass
import struct

from tools.elf import EM_ARM, ET_REL, SHN_ABS
from tools.project import address, digest, relocations, symbol_bytes
from tools.application_instance_calls import _require, _span
from tools.nobits_globals import _same_typed
from .nobits_globals import CAMERA_GLOBAL, CAMERA_PROFILE, validate_descriptor as _validate_descriptor

def validate_descriptor(name, descriptor):
    return _validate_descriptor(name, descriptor, profile=CAMERA_PROFILE)
from tools.thumb_calls import validate_object as validate_thumb_calls

PROFILE = "miami_camera_init_v1"
SELECTED = "_ZN6Camera4initEP11LevelObjecti"
GLOBAL = CAMERA_GLOBAL
GOT = "_GLOBAL_OFFSET_TABLE_"
TEMPLATE_SHA256 = "608974da9711212d8de2ef5248b4cc4a2759a8c9c5bafd80546f618edac23d14"
CALLS = ((28, '_ZN16PhysicAttributes13SetIsOnGroundEib'), (46, '_ZN16PhysicAttributes13SetPhysicInfoERKS_ii'), (74, '_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib'))
EXTERNAL_FUNCTIONS = {'_ZN16PhysicAttributes13SetIsOnGroundEib': {'address': '0x2a3841', 'size': 28, 'sha256': '627f8f5e17e5470ca28a01a9c7b67c47c4bdfb19edae035784d700eb8f83fc9b'}, '_ZN16PhysicAttributes13SetPhysicInfoERKS_ii': {'address': '0x2ad4c1', 'size': 196, 'sha256': '4c4c4349a12c04289f129e9f11ed253162fdf2bb01e6b0ee6d283a9bd17ed00d'}, '_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib': {'address': '0x2aea35', 'size': 732, 'sha256': 'b9695fbabc572fb6b2e392d8b8c796f64b1c64b85250130916d72e8dd61138be'}}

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
    _require(type(data) is bytes and len(data)==96, "Camera init consumer extent differs")
    for offset,reg,pool in ((2,3,84),(4,2,88),(70,2,92)):
        opcode=struct.unpack_from("<H",data,offset)[0]
        _require(opcode&0xf800==0x4800 and (opcode>>8)&7==reg
                 and ((offset+4)&~3)+4*(opcode&255)==pool,"Camera init literal LDR differs")
    _require(struct.unpack_from("<HH",data,8)==(0x447b,0x589d)
             and struct.unpack_from("<H",data,12)[0]==0x6071
             and struct.unpack_from("<H",data,16)[0]==0x6828
             and struct.unpack_from("<H",data,38)[0]==0x6828
             and struct.unpack_from("<H",data,52)[0]==0x682e
             and struct.unpack_from("<H",data,82)[0]==0x46c0
             and struct.unpack_from("<3I",data,84)==(72,0,0x41200000),
             "Camera init ADD-PC12/Camera storage/height10 consumers differ")


def _validate(elf, symbols, functions, globals_, profile):
    _require(type(profile) is str and profile == PROFILE, "unknown Camera init profile")
    _require(all(type(x) is int for x in (elf.e_type, elf.e_machine, elf.e_flags))
             and (elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000),
             "unsupported Camera init compiler ELF header")
    _require(_same_typed(functions, EXTERNAL_FUNCTIONS), "Camera init helper pins differ")
    _require(type(globals_) is dict and set(globals_) == {GLOBAL}, "Camera init requires only Camera global")
    validate_descriptor(GLOBAL, globals_[GLOBAL])
    before = copy.deepcopy(elf)
    symbols = list(symbols)
    _require(len(symbols) == 1 and symbols[0].name == SELECTED, "select only Camera init")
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
    _require((text.sh_size, text.sh_addralign) == (96, 4)
             and digest(data) == TEMPLATE_SHA256, "complete Camera init template differs")
    validate_consumers(data)
    selected = symbols[0]
    _require((selected.st_value, selected.st_size, selected.st_info, selected.st_other,
              selected.st_shndx, selected.table) == (1, 96, 0x12, 0, text.index, ".symtab")
             and symbol_bytes(elf, selected) == data, "Camera init selected definition differs")
    table = list(elf.symbols)
    _require(all(s.table == ".symtab" and all(type(getattr(s, key)) is int for key in (
        "st_value", "st_size", "st_info", "st_other", "st_shndx")) for s in table),
        "invalid compiler symbol metadata/table")
    expected = [("", 0, 0, 0, 0, 0), ("CameraInit.cpp", 0, 0, 4, 0, SHN_ABS),
                (SELECTED, 1, 96, 0x12, 0, text.index),
                ("$t", 0, 0, 0, 0, sections[".text"].index),
                ("$t", 0, 0, 0, 0, text.index), ("$d", 84, 0, 0, 0, text.index)]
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
        8, 40, text.index, symtab.index, 4), "Camera init requires exact five-entry REL table")
    roles = tuple(Role(o, 10, n, -4) for o, n in CALLS) + (Role(84, 25, GOT, 72), Role(88, 26, GLOBAL, 0))
    actual = list(relocations(elf))
    _require(len(actual) == 5, "extra/missing Camera init relocations")
    for site, role in zip(actual, roles):
        _require((site.section, site.symbol_table, site.target_section, site.location,
                  site.type_id, site.addend, site.overlap_width) == (
            rel_name, ".symtab", text.index, role.offset, role.type, None, 4)
            and 0 <= site.symbol_index < len(table) and table[site.symbol_index].name == role.symbol,
            "Camera init original relocation identity/order/extent differs")
        original = data[role.offset:role.offset + 4]
        _require(original == (bytes.fromhex("fff7feff") if role.type == 10 else struct.pack("<I", role.addend)),
                 "Camera init original implicit addend differs")
    # Only after all five original roles are proved: unchanged raw bytes with
    # a copied section-header view exposing exactly the three canonical calls.
    projection = copy.deepcopy(elf)
    projection.sections[rel.index].sh_size = 24
    validate_thumb_calls(projection, [select for select in projection.symbols if select.name == SELECTED], functions)
    _require(elf == before, "Camera init validation mutated original ELF")
    return ObjectProof(PROFILE, digest(elf.data), digest(data), SELECTED, 96, roles)

def validate_object(elf, symbols, external_functions, external_globals, *, profile=PROFILE):
    try:
        return _validate(elf, symbols, external_functions, external_globals, profile)
    except (AttributeError, IndexError, KeyError, TypeError, struct.error) as error:
        raise ValueError(f"malformed Camera init object: {error}") from error

SOURCE_PATH = "src/game/core/CameraInit.cpp"
SOURCE_SHA256 = "25b94ec7c87535fb61da7bde75d5fadf68a32410b145335d85fc68218f848e40"
CONTEXT_PATH = "config/android-arm-camera-init-context.json"
CONTEXT_FILE_SHA256 = "0279ce13785646c9094bdf5554998c5e6f152b43629c0f598e62c2368e67141e"
REQUIRED_FLAGS = ['-O2', '-march=armv5te', '-mthumb', '-fPIC', '-ffunction-sections', '-fdata-sections', '-fno-exceptions', '-fno-unwind-tables', '-fno-asynchronous-unwind-tables', '-mtune=xscale', '-fno-strict-aliasing']
