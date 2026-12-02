"""Closed original-object research proof; no linked/code/data credit.

The template is the captured GCC4.4 FollowUpdate candidate3, not a reconstruction of
resolved output. All forty-one original roles precede the read-only call projection.
"""
import copy
from dataclasses import dataclass
import struct

from tools.elf import EM_ARM, ET_REL, SHN_ABS
from tools.project import address, digest, relocations, symbol_bytes
from tools.application_instance_calls import _require, _span
from tools.nobits_globals import _same_typed
from . import nobits_globals as storage
from tools.thumb_calls import validate_object as validate_thumb_calls

PROFILE = "follow_camera_update_v1"
SELECTED = "_ZN12FollowCamera6updateEf"
GLOBAL = storage.CAMERA_GLOBAL
GOT = "_GLOBAL_OFFSET_TABLE_"
TEMPLATE_SHA256 = "30e9706f1a28a4375539322e0eba3c797f728837b76767f76e4efb7298cdd51d"
CALLS = ((46, '_ZN13CameraManager11getInstanceEv'), (56, '__aeabi_fcmpge'), (96, '__aeabi_fsub'), (118, '__aeabi_fsub'), (128, '__aeabi_fsub'), (138, '__aeabi_fsub'), (148, '__aeabi_fmul'), (158, '__aeabi_fmul'), (166, '__aeabi_fadd'), (176, '__aeabi_fmul'), (184, '__aeabi_fadd'), (188, '__aeabi_f2iz'), (260, '__aeabi_fsub'), (270, '__aeabi_fsub'), (280, '__aeabi_fsub'), (296, '_ZN6glitch4core8vector3dIfE9normalizeEv'), (368, '__aeabi_fmul'), (374, '__aeabi_fadd'), (384, '__aeabi_fmul'), (390, '__aeabi_fadd'), (400, '__aeabi_fmul'), (406, '__aeabi_fadd'), (424, '_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE'), (432, '__aeabi_fadd'), (442, '_ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE'), (450, '__aeabi_fadd'), (522, '__aeabi_fmul'), (532, '__aeabi_fadd'), (548, '__aeabi_fmul'), (554, '__aeabi_fadd'), (572, '__aeabi_fmul'), (582, '__aeabi_fmul'), (590, '__aeabi_fadd'), (622, '_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv'), (636, '__aeabi_fsub'), (642, '__aeabi_fsub'), (652, '__aeabi_fadd'), (662, '__aeabi_fadd'), (694, '_ZN12FollowCamera5_initEP11LevelObjecti'))
EXTERNAL_FUNCTIONS = {'_ZN13CameraManager11getInstanceEv': {'address': '0x350e6d', 'size': 84, 'sha256': 'de55585147b415c3e2586fb6fcddeb11d6c549d7de20ac04b2364c00235dc064'}, '__aeabi_fcmpge': {'address': '0x27e97c', 'size': 12, 'sha256': '91b84075d5678095093b9396aa3d29a1db9133604032568f37762150bdd259b3', 'plt_got': '0x673d74'}, '__aeabi_fsub': {'address': '0x27e8a4', 'size': 12, 'sha256': '39c3c930b277e861705ee2e54b86a6f7e58c1c9f440247932f73d095f310eee4', 'plt_got': '0x673d2c'}, '__aeabi_fmul': {'address': '0x27f18c', 'size': 12, 'sha256': '73af85b893589f9029aba39479b1b5f19637ae1179f52c0fcc0164d5cb06a21b', 'plt_got': '0x674024'}, '__aeabi_fadd': {'address': '0x27efdc', 'size': 12, 'sha256': '427d9b6a027fd22e0e350612da3b7b4aef28db2a5146f843d9ccf98d4b7421aa', 'plt_got': '0x673f94'}, '__aeabi_f2iz': {'address': '0x27e994', 'size': 12, 'sha256': 'b41e612fd6a7cf1d8c7942fe7e5c6a37861f5a4cd33c4dbd29e19acc5f4238f0', 'plt_got': '0x673d7c'}, '_ZN6glitch4core8vector3dIfE9normalizeEv': {'address': '0x28fe79', 'size': 116, 'sha256': 'f4f64b6a8ee8aad002e83d344a01a943537c2e25a9cf4482d5b7c39d8c57b3f2'}, '_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE': {'address': '0x34ff79', 'size': 14, 'sha256': 'ae0819d1594d90f8efcef1646d4e84fbb4bb385dba5e92b5b18beb6369c13e96'}, '_ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE': {'address': '0x34ff89', 'size': 14, 'sha256': 'c42f5a05e2f01e6c59115d6aef053c95b7f014d07f6d5e9bd0eadfb6f628276c'}, '_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv': {'address': '0x3e95a1', 'size': 14, 'sha256': '78da367cfce2e4966493815ebec6abe4c51021e1a9b15d9a619af67795e31c06'}, '_ZN12FollowCamera5_initEP11LevelObjecti': {'address': '0x3529d1', 'size': 680, 'sha256': 'fe63409f152ef86b2b0ab927eb6f47cf6b431fa2c3f23f2730ffe21fcca27698'}}

SOURCE_PATH = "src/game/core/FollowCameraUpdate.cpp"
SOURCE_SHA256 = "09cede2c78349c6b60062601ece91601dd25081dcbc27e3ae25b733ff7ccf9f4"
CONTEXT_PATH = "config/android-arm-follow-camera-update-context.json"
CONTEXT_FILE_SHA256 = "7b4c93db8a0c3e56085b31708067ebf7953962bcb11e1073d85bf274bd122495"
REQUIRED_FLAGS = ['-O2', '-march=armv5te', '-mthumb', '-fPIC', '-ffunction-sections', '-fdata-sections', '-fno-exceptions', '-fno-unwind-tables', '-fno-asynchronous-unwind-tables', '-mtune=xscale', '-fno-strict-aliasing']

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
    gotpc_pc_offset: int = 24
    proof_scope: str = "object_only_no_credit"

def validate_consumers(data):
    _require(type(data) is bytes and len(data)==756,'FollowUpdate consumer extent differs')
    for offset,reg,pool in ((14,5,716),(74,3,720)):
        opcode=struct.unpack_from('<H',data,offset)[0]
        _require(opcode&0xf800==0x4800 and (opcode>>8)&7==reg and ((offset+4)&~3)+4*(opcode&255)==pool,'FollowUpdate LDR consumer differs')
    _require(struct.unpack_from('<H',data,20)[0]==0x447d and struct.unpack_from('<H',data,76)[0]==0x58eb,'FollowUpdate PC24/GOT load differs')
    _require(struct.unpack_from('<2I',data,716)==(692,0),'FollowUpdate original GOT words differ')

def _validate(elf, symbols, functions, globals_, profile):
    _require(type(profile) is str and profile == PROFILE, "unknown FollowUpdate profile")
    _require(all(type(x) is int for x in (elf.e_type, elf.e_machine, elf.e_flags))
             and (elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000),
             "unsupported FollowUpdate compiler ELF header")
    _require(_same_typed(functions, EXTERNAL_FUNCTIONS), "FollowUpdate helper pins differ")
    _require(type(globals_) is dict and set(globals_) == {GLOBAL}, "FollowUpdate requires only Camera global")
    storage.validate_descriptor(GLOBAL, globals_[GLOBAL], profile=storage.CAMERA_PROFILE)
    before = copy.deepcopy(elf)
    symbols = list(symbols)
    _require(len(symbols) == 1 and symbols[0].name == SELECTED, "select only FollowCamera update")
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
    _require((text.sh_size, text.sh_addralign) == (756, 4)
             and digest(data) == TEMPLATE_SHA256, "complete FollowUpdate template differs")
    validate_consumers(data)
    selected = symbols[0]
    _require((selected.st_value, selected.st_size, selected.st_info, selected.st_other,
              selected.st_shndx, selected.table) == (1, 756, 0x12, 0, text.index, ".symtab")
             and symbol_bytes(elf, selected) == data, "FollowUpdate selected definition differs")
    table = list(elf.symbols)
    _require(all(s.table == ".symtab" and all(type(getattr(s, key)) is int for key in (
        "st_value", "st_size", "st_info", "st_other", "st_shndx")) for s in table),
        "invalid compiler symbol metadata/table")
    expected = [("", 0, 0, 0, 0, 0), ("FollowCameraUpdate.cpp", 0, 0, 4, 0, SHN_ABS),
                (SELECTED, 1, 756, 0x12, 0, text.index),
                ("$t", 0, 0, 0, 0, sections[".text"].index),
                ("$t", 0, 0, 0, 0, text.index), ("$d", 716, 0, 0, 0, text.index)]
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
        8, 328, text.index, symtab.index, 4), "FollowUpdate requires exact forty-one-entry REL table")
    roles = tuple(Role(o, 10, n, -4) for o, n in CALLS) + (Role(716, 25, GOT, 692), Role(720, 26, GLOBAL, 0))
    actual = list(relocations(elf))
    _require(len(actual) == 41, "extra/missing FollowUpdate relocations")
    for site, role in zip(actual, roles):
        _require((site.section, site.symbol_table, site.target_section, site.location,
                  site.type_id, site.addend, site.overlap_width) == (
            rel_name, ".symtab", text.index, role.offset, role.type, None, 4)
            and 0 <= site.symbol_index < len(table) and table[site.symbol_index].name == role.symbol,
            "FollowUpdate original relocation identity/order/extent differs")
        original = data[role.offset:role.offset + 4]
        _require(original == (bytes.fromhex("fff7feff") if role.type == 10 else struct.pack("<I", role.addend)),
                 "FollowUpdate original implicit addend differs")
    # Only after all forty-one original roles are proved: unchanged raw bytes with
    # a copied section-header view exposing exactly the thirty-nine canonical calls.
    projection = copy.deepcopy(elf)
    projection.sections[rel.index].sh_size = 312
    validate_thumb_calls(projection, [select for select in projection.symbols if select.name == SELECTED], functions)
    _require(elf == before, "FollowUpdate validation mutated original ELF")
    return ObjectProof(PROFILE, digest(elf.data), digest(data), SELECTED, 756, roles)

def validate_object(elf, symbols, external_functions, external_globals, *, profile=PROFILE):
    try:
        return _validate(elf, symbols, external_functions, external_globals, profile)
    except (AttributeError, IndexError, KeyError, TypeError, struct.error) as error:
        raise ValueError(f"malformed FollowUpdate object: {error}") from error
