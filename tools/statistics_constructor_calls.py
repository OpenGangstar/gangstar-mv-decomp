"""Proposed closed original-owned-section validator for the Statistics pair."""

from collections import Counter
from struct import unpack_from

from .elf import EM_ARM, ET_REL, SHT_PROGBITS, SHT_REL
from .project import digest, relocations, select, symbol_bytes

MODE = "miami_statistics_constructors_v1"
PROFILE = "miami-statistics-constructors-v1"
UNIT = "statistics-constructors"
SOURCE_PATH = "src/game/ui/StatisticsConstructor.cpp"
CONTEXT_PATH = "config/android-arm-statistics-constructors-context.json"
VTABLE = "_ZTVN7Widgets10StatisticsE"
SELECTED = {"_ZN7Widgets10StatisticsC1Ev": "0x360021", "_ZN7Widgets10StatisticsC2Ev": "0x360085"}
REQUIRED_FLAGS = ("-O2", "-fpic", "-fno-rtti", "-fno-exceptions", "-fno-unwind-tables",
                  "-fno-asynchronous-unwind-tables", "-mthumb", "-march=armv5te", "-mtune=xscale",
                  "-ffunction-sections", "-fdata-sections")
EXTERNAL_FUNCTIONS = {
    "_ZN10MenuWidgetC2EPKc": {"address": "0x35f4f5", "size": 76,
                             "sha256": "72ba625e2a87b2d3c054a13241664c4de8dcf07974303d459391cf169ba332e0"},
    "_ZN8RenderFX4FindEPKc": {"address": "0x3b1871", "size": 70,
                             "sha256": "4a409a21ef950f3f135805d26cd1e196674a37ea71cd35ae1e5bca52270a93be"},
    "_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib": {"address": "0x3b0a0d", "size": 60,
                    "sha256": "bf6a6214a9339d64c764bc049d8b25247d44476a62055550acdf9939f851b705"},
    "memset": {"address": "0x27e958", "size": 12, "plt_got": "0x673d68",
               "sha256": "83b87b0adab8b8c6d639a857244eeecd5d224a5327082b1c241ec071f8469eaa"},
}
STT_FILE = 4
BODY_SHA256 = "d315746894d2ca8f950b1d96f645658b73a393a7c8b46cfe93af24fbee7935ef"
ROLES = {
    0x0c: (10, "_ZN10MenuWidgetC2EPKc", -4),
    0x32: (10, "memset", -4),
    0x3c: (10, "_ZN8RenderFX4FindEPKc", -4),
    0x4a: (10, "_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib", -4),
    0x54: (25, "_GLOBAL_OFFSET_TABLE_", 0x48),
    0x58: (24, ".LANCHOR0", 0),
    0x5c: (26, VTABLE, 0),
    0x60: (24, ".LANCHOR1", 0),
}
STRINGS = {
    ".LANCHOR0": ("_ZL20widgetStatisticsName", "0x5c4164", 17, 20,
                  "23e4cce1c4366c3816100354cd3df2dd06bfd0fae03f917bafc0c264d03b5c35"),
    ".LANCHOR1": ("_ZL25widgetStatisticsAnimation", "0x5c4178", 22, 24,
                  "da5a5d2ce443aacc0bb6c4c3ebbb480f595bcf9c9368f89a1ce26185a31a189b"),
}


def _check(condition, message):
    if not condition:
        raise ValueError(message)


def _owned_shape(section, name, flags, size):
    return (section.name, section.sh_type, section.sh_flags, section.sh_addr, section.sh_size,
            section.sh_addralign, section.sh_entsize) == (name, SHT_PROGBITS, flags, 0, size, 4, 0)


def _validate_string(elf, symbols, anchor):
    declared, address, size, extent, span_sha = STRINGS[anchor.name]
    _check(0 < anchor.st_shndx < len(elf.sections)
           and (anchor.st_value, anchor.st_size, anchor.st_info, anchor.st_other) == (0, 0, 0, 0),
           f"{anchor.name}: expected one zero-offset local STT_NOTYPE anchor")
    local_anchors = [s for s in symbols if s.name == anchor.name]
    _check(local_anchors == [anchor], f"{anchor.name}: repeated anchor")
    storage = elf.sections[anchor.st_shndx]
    _check(_owned_shape(storage, ".rodata." + declared, 2, extent), f"{declared}: original readonly storage differs")
    owners = [s for s in symbols if s.st_shndx == storage.index and s.is_object]
    _check(len(owners) == 1, f"{anchor.name}: requires one local STT_OBJECT")
    owner, = owners
    _check(owner.name == declared
           and (owner.st_value, owner.st_size, owner.st_info, owner.st_other) == (0, size, 1, 0),
           f"{anchor.name}: sole named local STT_OBJECT owner differs")
    raw = elf.data[storage.sh_offset:storage.sh_offset + storage.sh_size]
    _check(len(raw) == extent and raw[size - 1:size] == b"\0" and raw[size:] == bytes(extent - size)
           and digest(raw) == span_sha, f"{declared}: complete array or padding differs")
    _check(not [s for s in symbols if s.st_shndx == storage.index and s.is_func], f"{declared}: code alias in data section")
    return storage.index, {"input_section": storage.name, "address": address, "owner": owner.name,
                           "anchor": anchor.name, "size": extent, "string_size": size, "sha256": span_sha}


def validate_object(elf, selected, external_functions):
    """Require the measured, genuine roles on both 100-byte compiler bodies."""
    _check((elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000), "Statistics object requires ARM EABI5 ET_REL")
    _check(len(selected) == 2 and set(s.name for s in selected) == set(SELECTED), "Statistics object requires the C1/C2 pair")
    _check(external_functions == EXTERNAL_FUNCTIONS,
           "Statistics expected real native and PLT calls differ")
    symbols = [s for s in elf.symbols if s.table == ".symtab"]
    definitions = [s for s in symbols if s.st_bind and not s.is_undefined]
    _check(Counter(s.name for s in definitions) == Counter(SELECTED.keys()), "Statistics unexpected public definitions")
    files = [s.name for s in symbols if s.st_type == STT_FILE]
    _check(files == ["StatisticsConstructor.cpp"], "Statistics source basename differs")
    all_rels = list(relocations(elf))
    sections = {s.st_shndx for s in selected}
    _check(len(sections) == 2 and len(all_rels) == len(ROLES) * 2 and {r.target_section for r in all_rels} == sections,
           "Statistics unexpected shared section or relocation span")
    expected_undefined = {target for type_, target, _ in ROLES.values() if type_ != 24}
    undefined = [s for s in symbols if s.st_bind and s.is_undefined]
    _check(Counter(s.name for s in undefined) == Counter(expected_undefined)
           and all((s.st_value, s.st_size, s.st_info, s.st_other) == (0, 0, 0x10, 0) for s in undefined),
           "Statistics unexpected undefined symbols")
    readonly = {}
    for fn in selected:
        _check(fn == select(elf, fn.name, 1, kind="code")
               and (fn.st_value, fn.st_size, fn.st_info, fn.st_other) == (1, 100, 0x12, 0), "Statistics constructor metadata differs")
        section = elf.sections[fn.st_shndx]
        _check(_owned_shape(section, ".text." + fn.name, 6, 100), "Statistics invalid Thumb input section")
        maps = [(s.name, s.st_value, s.st_size, s.st_info, s.st_other) for s in symbols
                if s.st_shndx == section.index and s.name.startswith(("$a", "$d", "$t"))]
        _check(maps == [("$t", 0, 0, 0, 0), ("$d", 84, 0, 0, 0)], "Statistics Thumb/literal maps differ")
        relsecs = [s for s in elf.sections if s.sh_type == SHT_REL and s.sh_info == section.index]
        _check(len(relsecs) == 1 and (relsecs[0].name, relsecs[0].sh_entsize, relsecs[0].sh_size) == (".rel" + section.name, 8, 64),
               "Statistics relocation-table shape differs")
        body = symbol_bytes(elf, fn)
        rels = [site for site in all_rels if site.target_section == section.index]
        _check(Counter(r.location for r in rels) == Counter(ROLES.keys()), "Statistics relocation sites differ")
        for r in rels:
            type_, name, expected_addend = ROLES[r.location]
            symbol = symbols[r.symbol_index]
            _check((r.type_id, r.addend, r.symbol_table, r.overlap_width, symbol.name) ==
                   (type_, None, ".symtab", 4, name), "Statistics unexpected relocation type/owner")
            if type_ == 10:
                addend = -4 if body[r.location:r.location + 4] == bytes.fromhex("fff7feff") else None
            else:
                addend, = unpack_from("<i", body, r.location)
            _check(addend == expected_addend, "Statistics relocation implicit addend differs")
            if type_ == 24:
                idx, description = _validate_string(elf, symbols, symbol)
                if idx in readonly:
                    _check(readonly[idx] == description, "Statistics GOTOFF section ownership differs")
                readonly[idx] = description
            else:
                _check(symbol in undefined, "Statistics code or GOT symbol is not canonical undefined")
        _check(digest(body) == BODY_SHA256, "Statistics unresolved body differs from measured compiler bytes")
    _check(len(readonly) == 2 and {s.index for s in elf.sections if s.is_alloc and s.sh_size} == sections | readonly.keys(),
           "Statistics extra or missing allocated input sections")
    return {"code_sections": sorted(sections), "readonly_sections": [readonly[i] for i in sorted(readonly)], "relocations": len(all_rels)}
