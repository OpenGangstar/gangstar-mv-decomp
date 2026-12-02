"""Closed original-object research proof; no linked/code/data credit.

The template is the captured GCC4.4 Manager update candidate1, not a reconstruction of
resolved output. All31 original roles precede the read-only call projection.
"""
import copy
from dataclasses import dataclass
import struct

from tools.elf import EM_ARM, ET_REL, SHN_ABS
from tools.project import address, digest, relocations, symbol_bytes
from tools.application_instance_calls import _require, _span
from tools.nobits_globals import _same_typed
from .nobits_globals import PLAYER_GLOBAL, PLAYER_PROFILE, validate_descriptor as _validate_descriptor

def validate_descriptor(name, descriptor):
    return _validate_descriptor(name, descriptor, profile=PLAYER_PROFILE)
from tools.thumb_calls import validate_object as validate_thumb_calls

PROFILE = "miami_camera_manager_update_v1"
SELECTED = "_ZN13CameraManager6updateEi"
GLOBAL = PLAYER_GLOBAL
GOT = "_GLOBAL_OFFSET_TABLE_"
TEMPLATE_HEX = 'f0b557464e464546e0b4914e85689cb07e44041c8846002d00d1a9e0081cfff7feff8c49fff7feff2b68071c391c9b68281c25259847635d002b00d0b1e0201c4146fff7feff2523e35c002b00d1e1e0201c391c2830fff7feff201c391c13ad5c30fff7feff4146281cfff7feffa768381cfff7feff036810a9109343684b608368381c0daf8b60fff7feff69688146606cfff7feffa9688046a06cfff7feff13998246206cfff7feff43467b6053460d90bb60a06803681b68984700285dd0654bb868191c9846fff7feff002855d04346bb602068a423391c0268d3589847276882235b003a686968a06fd3589946fff7feffa9688246e06ffff7feff13998046606ffff7feff0aad53466b604346ab60291c0a90381cc8472068b8230021026807add3589847206884235b000268d3589847071c2068a0230268d35898478046434659687868fff7feff4346196882463868fff7feff0027534607906b60af60281cfff7feff2623e35c002b39d11cb01cbc90469946a246f0bd6368012ba8d83649b868fff7feff011c4846fff7feff00289ed048463049fff7feffb86098e7236d012b00d049e7fe21e06c8905fff7feff002800d141e78423e358012b00d03ce78023fe21e0588905fff7feff002800d133e7a0680368db689847002363552ce7fff7feff1d4b04ac8046f358201c1b68191d5b68db6d9847fe2201ab92059a605f604046211c2a1c0197fff7feffade7a068fff7feff036819a9114a199343684b608368201c8b60fff7feffa068fff7feff036816a90a4a169343684b608368201c8b60fff7feff00e7c0463c0200006f12833a0000c8410000484200000000cdcccc3d'
TEMPLATE_SHA256 = "57fbbf10963610debc7cf2da8ec8d0d97ff73e727c0ba2cf87e22db15b05dcc3"
CALLS = ((30, '__aeabi_i2f'), (36, '__aeabi_fmul'), (66, '_ZN13CameraManager14updateFreeLookEi'), (86, '_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf'), (98, '_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf'), (106, '_ZN9Explosion13updateShakeFxEi'), (114, '_ZNK6Camera11getPositionEv'), (136, '_ZNK6Camera9getHeightEN6glitch4core8vector3dIfEE'), (146, '__aeabi_fadd'), (156, '__aeabi_fadd'), (166, '__aeabi_fadd'), (200, '__aeabi_fcmplt'), (240, '__aeabi_fadd'), (250, '__aeabi_fadd'), (260, '__aeabi_fadd'), (328, '__aeabi_fsub'), (340, '__aeabi_fsub'), (356, '_ZN6glitch4core8vector3dIfE9normalizeEv'), (390, '__aeabi_fsub'), (398, '__aeabi_fcmpgt'), (410, '__aeabi_fadd'), (432, '__aeabi_fcmpge'), (460, '__aeabi_fcmpge'), (484, '_ZN12SoundManager11getInstanceEv'), (526, '_ZN12SoundManager14setListenerPosERKN6glitch4core8vector3dIfEES5_S5_'), (534, '_ZNK6Camera11getPositionEv'), (556, '_ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf'), (562, '_ZNK6Camera9getLookAtEv'), (584, '_ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf'))
EXTERNAL_FUNCTIONS = {'__aeabi_i2f': {'address': '0x27ed90', 'size': 12, 'sha256': 'bc56a0bd5c90e58d50559c102482456a7cd2964f7df38c815523a31ecdf64929', 'plt_got': '0x673ed0'}, '__aeabi_fmul': {'address': '0x27f18c', 'size': 12, 'sha256': '73af85b893589f9029aba39479b1b5f19637ae1179f52c0fcc0164d5cb06a21b', 'plt_got': '0x674024'}, '_ZN13CameraManager14updateFreeLookEi': {'address': '0x351049', 'size': 668, 'sha256': '02374bad937597bc735a3a74deda11f9a8e27bc79def03292d2099ec892e8449'}, '_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf': {'address': '0x35050d', 'size': 418, 'sha256': 'c505abc2e0d65bd03210591f0fa2ca55ab0b4c19aa0d4e1c6f280cae2c458a65'}, '_ZN9Explosion13updateShakeFxEi': {'address': '0x2c3619', 'size': 228, 'sha256': '7fac005a29f94d25bb7ffd77436c4d3fbd610186777e1929baacee8ea599c994'}, '_ZNK6Camera11getPositionEv': {'address': '0x34ff99', 'size': 4, 'sha256': '3c127204637fa3c19a1c323b2f64d39dbaebc7788e187c7cf9f1b14b1af92d2d'}, '_ZNK6Camera9getHeightEN6glitch4core8vector3dIfEE': {'address': '0x35004d', 'size': 40, 'sha256': '048c69bad48ec24f94e5722371ac0e98200d5a27d5b3053ff7261001d838ea7f'}, '__aeabi_fadd': {'address': '0x27efdc', 'size': 12, 'sha256': '427d9b6a027fd22e0e350612da3b7b4aef28db2a5146f843d9ccf98d4b7421aa', 'plt_got': '0x673f94'}, '__aeabi_fcmplt': {'address': '0x27ebe0', 'size': 12, 'sha256': 'f816cca4731647a7307ff3add873dd302ce5c988cad3906ba0bf0c5a0feb3753', 'plt_got': '0x673e40'}, '__aeabi_fsub': {'address': '0x27e8a4', 'size': 12, 'sha256': '39c3c930b277e861705ee2e54b86a6f7e58c1c9f440247932f73d095f310eee4', 'plt_got': '0x673d2c'}, '_ZN6glitch4core8vector3dIfE9normalizeEv': {'address': '0x28fe79', 'size': 116, 'sha256': 'f4f64b6a8ee8aad002e83d344a01a943537c2e25a9cf4482d5b7c39d8c57b3f2'}, '__aeabi_fcmpgt': {'address': '0x27e838', 'size': 12, 'sha256': 'f7128957d2aeabd6bf43c14b8d3390aed94be523f5dce6da91ddf4f1ca114c55', 'plt_got': '0x673d08'}, '__aeabi_fcmpge': {'address': '0x27e97c', 'size': 12, 'sha256': '91b84075d5678095093b9396aa3d29a1db9133604032568f37762150bdd259b3', 'plt_got': '0x673d74'}, '_ZN12SoundManager11getInstanceEv': {'address': '0x284f9d', 'size': 60, 'sha256': 'e0683c1f2ca81f06aebb5dc8da518a5cee4c43a45e6668071df143b41f35ae25'}, '_ZN12SoundManager14setListenerPosERKN6glitch4core8vector3dIfEES5_S5_': {'address': '0x36f58d', 'size': 54, 'sha256': '07a9a30bd2525cf2be1daea6989543508d3e5be3418ce2d4cf047799f7cceb7b'}, '_ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf': {'address': '0x35031d', 'size': 244, 'sha256': '7a8abadd0a7008f51cf9fc35e5ca2d06b1ab6449934b707a6bf051e99ac65a23'}, '_ZNK6Camera9getLookAtEv': {'address': '0x34ff9d', 'size': 4, 'sha256': '3a174298492bc58b905c63ef2a525047bc3f66bd076e4a61c63c1e4315e04e9e'}, '_ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf': {'address': '0x350411', 'size': 252, 'sha256': 'e4a37b97a5851b69a33718543ecd5e7a2d968caacb24557585da5fb263fec96c'}}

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
    gotpc_pc_offset: int = 20
    proof_scope: str = "object_only_no_credit"

def validate_consumers(data):
    _require(type(data) is bytes and len(data)==616,"Manager update consumer extent differs")
    for offset,reg,pool in ((10,6,592),(34,1,596),(192,3,600),(386,1,604),(408,1,604),(488,3,608),(542,2,612),(570,2,612)):
        opcode=struct.unpack_from("<H",data,offset)[0]
        _require(opcode&0xf800==0x4800 and (opcode>>8)&7==reg
                 and ((offset+4)&~3)+4*(opcode&255)==pool,"Manager update literal consumer differs")
    _require(struct.unpack_from("<H",data,16)[0]==0x447e
             and struct.unpack_from("<7H",data,494)==(0x58f3,0x1c20,0x681b,0x1d19,0x685b,0x6ddb,0x4798)
             and data[590:592]==bytes.fromhex("c046")
             and struct.unpack_from("<6I",data,592)==(572,0x3a83126f,0x41c80000,0x42480000,0,0x3dcccccd),
             "Manager update ADD-PC20/Player secondary/GetPosition/literal consumers differ")


def _validate(elf, symbols, functions, globals_, profile):
    _require(type(profile) is str and profile == PROFILE, "unknown Manager update profile")
    _require(all(type(x) is int for x in (elf.e_type, elf.e_machine, elf.e_flags))
             and (elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000),
             "unsupported Manager update compiler ELF header")
    _require(_same_typed(functions, EXTERNAL_FUNCTIONS), "Manager update helper pins differ")
    _require(type(globals_) is dict and set(globals_) == {GLOBAL}, "Manager update requires only Player global")
    validate_descriptor(GLOBAL, globals_[GLOBAL])
    before = copy.deepcopy(elf)
    symbols = list(symbols)
    _require(len(symbols) == 1 and symbols[0].name == SELECTED, "select only Manager update")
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
    _require((text.sh_size, text.sh_addralign) == (616, 4)
             and digest(data) == TEMPLATE_SHA256, "complete Manager update template differs")
    validate_consumers(data)
    selected = symbols[0]
    _require((selected.st_value, selected.st_size, selected.st_info, selected.st_other,
              selected.st_shndx, selected.table) == (1, 616, 0x12, 0, text.index, ".symtab")
             and symbol_bytes(elf, selected) == data, "Manager update selected definition differs")
    table = list(elf.symbols)
    _require(all(s.table == ".symtab" and all(type(getattr(s, key)) is int for key in (
        "st_value", "st_size", "st_info", "st_other", "st_shndx")) for s in table),
        "invalid compiler symbol metadata/table")
    expected = [("", 0, 0, 0, 0, 0), ("CameraManagerUpdate.cpp", 0, 0, 4, 0, SHN_ABS),
                (SELECTED, 1, 616, 0x12, 0, text.index),
                ("$t", 0, 0, 0, 0, sections[".text"].index),
                ("$t", 0, 0, 0, 0, text.index), ("$d", 592, 0, 0, 0, text.index)]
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
        8, 248, text.index, symtab.index, 4), "Manager update requires exact 31-entry REL table")
    roles = tuple(Role(o, 10, n, -4) for o, n in CALLS) + (Role(592, 25, GOT, 572), Role(608, 26, GLOBAL, 0))
    actual = list(relocations(elf))
    _require(len(actual) == 31, "extra/missing Manager update relocations")
    for site, role in zip(actual, roles):
        _require((site.section, site.symbol_table, site.target_section, site.location,
                  site.type_id, site.addend, site.overlap_width) == (
            rel_name, ".symtab", text.index, role.offset, role.type, None, 4)
            and 0 <= site.symbol_index < len(table) and table[site.symbol_index].name == role.symbol,
            "Manager update original relocation identity/order/extent differs")
        original = data[role.offset:role.offset + 4]
        _require(original == (bytes.fromhex("fff7feff") if role.type == 10 else struct.pack("<I", role.addend)),
                 "Manager update original implicit addend differs")
    # Only after all31 original roles are proved: unchanged raw bytes with
    # a copied section-header view exposing exactly29 canonical calls.
    projection = copy.deepcopy(elf)
    projection.sections[rel.index].sh_size = 232
    validate_thumb_calls(projection, [select for select in projection.symbols if select.name == SELECTED], functions)
    _require(elf == before, "Manager update validation mutated original ELF")
    return ObjectProof(PROFILE, digest(elf.data), digest(data), SELECTED, 616, roles)

def validate_object(elf, symbols, external_functions, external_globals, *, profile=PROFILE):
    try:
        return _validate(elf, symbols, external_functions, external_globals, profile)
    except (AttributeError, IndexError, KeyError, TypeError, struct.error) as error:
        raise ValueError(f"malformed Manager update object: {error}") from error

SOURCE_PATH = "src/game/core/CameraManagerUpdate.cpp"
SOURCE_SHA256 = "016d3c0f8beb34a0183046352510a927d15b2b8f0224bec52c29ef14f23b6a11"
CONTEXT_PATH = "config/android-arm-camera-manager-update-context.json"
CONTEXT_FILE_SHA256 = "570311d55dffa7b9ff42e7ec52cc210d7f74b6656999b6fec744c7f1778b556a"
REQUIRED_FLAGS = ['-O2', '-march=armv5te', '-mthumb', '-fPIC', '-ffunction-sections', '-fdata-sections', '-fno-exceptions', '-fno-unwind-tables', '-fno-asynchronous-unwind-tables', '-mtune=xscale', '-fno-strict-aliasing']
