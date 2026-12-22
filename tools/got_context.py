"""Validate the complete pinned Miami linked context; context earns no credit.

The versioned manifest is trusted retail evidence, never derived from the
candidate being checked. Closed profiles permit the independently researched
AnimObject constructors, Spawn, or Vehicle with their pinned local strings.
"""

from collections import Counter
import json
import struct

from .elf import EM_ARM, ET_DYN, SHN_ABS, SHT_PROGBITS
from .project import address, digest, relocations, symbol_bytes


PROFILE = {
    "name": "miami-got-v1",
    "e_flags": 0x05000002,
    "retail_sha256": "ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21",
    "got": {"address": "0x673b88", "size": 14000,
            "sha256": "b68aebebfe3e5dc915cc6a914273606dddb9e6632b8cd465e59077dff27fc44a",
            "global_offset": 1224, "origin": "0x673b88"},
    "plt": {"address": "0x27e3c8", "size": 3656,
            "sha256": "ca5d74670217f37bc5cd76485fd6da2d380b3eaeca64ffeb2b98f80798b34604",
            "resolver_size": 20, "entry_size": 12},
    "relocations": 3497,
    "roles": {23: 3187, 22: 303, 21: 7},
    "imports": 310,
    "global_references": 3194,
    "selected": {
        "_ZN10AnimObjectC1Ev": {"address": 0x363041, "size": 44,
                               "sha256": "5116d88311100b0d94c488b058c605939f46cfc7922f0e0791066fbe21e726fb"},
        "_ZN10AnimObjectC2Ev": {"address": 0x36306d, "size": 44,
                               "sha256": "61b5cbdc53eb98fc62f4ee6dc84c50cf32184c8fab14407e18e08e8555b752cb"},
    },
}



LOCAL_STRING_DESCRIPTOR = {
    "input_section": ".rodata.str1.4", "input_offset": 0,
    "output_section": ".spawn_filename", "address": "0x5b91cc", "size": 76,
    "sha256": "c8b53f739d89228141b9959554b31443e9b516f2437b609df48c0fd9af06fa48",
    "flags": 50, "alignment": 4, "entry_size": 1, "relocations": [],
}
LOCAL_STRING_PROFILE = {
    **PROFILE, "name": "miami-local-string-v1",
    "selected": {"_ZN7Structs10SpawnPoint4ReadER10DataStream": {
        "address": 0x29dd95, "size": 108, "binding": 2,
        "sha256": "9231923def4ad4e00ffa58f5d82a1d8b5cb244b8e9a94e5f2aaddac88f9fd711"}},
    "local_strings": {".LC0": LOCAL_STRING_DESCRIPTOR},
}


VEHICLE_LOCAL_STRING_DESCRIPTOR = {
    "input_section": ".rodata.str1.4", "input_offset": 0,
    "output_section": ".vehicle_filename", "address": "0x5b9218", "size": 68,
    "sha256": "f2719aaeab02e2aeee2dd645b0a5bd7482879d8763a373acdcaa37a7a499fa5c",
    "flags": 50, "alignment": 4, "entry_size": 1, "relocations": [],
    "string_size": 66,
    "string_sha256": "233e86efdd3ed06b194f37d10c2290f99db9ee2d9401f7b57ef47404b5cb1632",
    "padding_size": 2, "padding_hex": "0000",
}
VEHICLE_LOCAL_STRING_PROFILE = {
    **PROFILE, "name": "miami-vehicle-local-string-v1",
    "selected": {"_ZN7Structs7Vehicle4ReadER10DataStream": {
        "address": 0x29df79, "size": 464, "binding": 2,
        "sha256": "66fb726e94ff66e87ef700c93e6c59b743182517ab098f8ff28ffe03bccacf1d"}},
    "local_strings": {".LC0": VEHICLE_LOCAL_STRING_DESCRIPTOR},
}


APPLICATION_INSTANCE_PROFILE = {
    **PROFILE, "name": "miami-application-instance-v1",
    "selected": {"_ZN11Application11GetInstanceEv": {
        "address": 0x282409, "size": 20, "binding": 1,
        "sha256": "ce8beb9c409e9967378c597eda06a4e83436022ebaa39d73bcd8fb07b1610da7"}},
}
DRIVING_HUD_SHOW_PROFILE = {
    **PROFILE, "name": "miami-driving-hud-show-v1",
    "selected": {"_ZN11CDrivingHud4showEv": {
        "address": 0x2b4f35, "size": 664, "binding": 1,
        "sha256": "3707672b9660f9e73b740ff2ce91631630a7a3cfa9d73262378700afe03df3d8"}},
}

RACE_RESET_PROFILE = {
    **PROFILE, "name": "miami-race-reset-v1",
    "selected": {"_ZN4Race5resetEv": {
        "address": 0x2e715d, "size": 276, "binding": 1,
        "sha256": "0c44b3897db25303f3ab59fa2429dd18ff04c083b348fce3a97e4cb448bdb3c9"}},
}


FOLLOW_CAMERA_UPDATE_PROFILE = {
    **PROFILE, "name": "miami-follow-camera-update-v1",
    "selected": {"_ZN12FollowCamera6updateEf": {
        "address": 0x352c79, "size": 756, "binding": 1,
        "sha256": "41b91cbbf78801695961905338eb5aa46a2aa12b604692a2bcec3f0b8d04aee5"}},
}

CAMERA_INIT_PROFILE = {
    **PROFILE, "name": "miami-camera-init-v1",
    "selected": {"_ZN6Camera4initEP11LevelObjecti": {
        "address": 0x350075, "size": 96, "binding": 1,
        "sha256": "1ac89114c0bc401e8a2f2f0f1bb74ad1e3079172fdc17eded292787e62fa6df1"}},
}

CAMERA_MANAGER_UPDATE_PROFILE = {
    **PROFILE, "name": "miami-camera-manager-update-v1",
    "selected": {"_ZN13CameraManager6updateEi": {
        "address": 0x3512e5, "size": 616, "binding": 1,
        "sha256": "2eaf34a1204bb791d05ba3b4382f949692143c35f0eab71be98f1e0a86084f59"}},
}

CHARACTER_ONSPAWN_PROFILE = {
    **PROFILE, "name": "miami-character-onspawn-v1",
    "selected": {"_ZN9Character7OnSpawnEv": {
        "address": 0x31067d, "size": 152, "binding": 1,
        "sha256": "2118687c3686b7502c2104b542c5cb44ee043edb58d81192515e9e3deca3d6b0"}},
}


def _registered_profile(name):
    _require(type(name) is str, "profile must be a registered name")
    if name == "miami-character-onspawn-v1":
        return CHARACTER_ONSPAWN_PROFILE
    if name == "miami-follow-camera-update-v1":
        return FOLLOW_CAMERA_UPDATE_PROFILE
    if name == "miami-camera-init-v1":
        return CAMERA_INIT_PROFILE
    if name == "miami-camera-manager-update-v1":
        return CAMERA_MANAGER_UPDATE_PROFILE
    if name == "miami-got-v1":
        return PROFILE
    if name == "miami-local-string-v1":
        return LOCAL_STRING_PROFILE
    if name == "miami-vehicle-local-string-v1":
        return VEHICLE_LOCAL_STRING_PROFILE
    if name == "miami-application-instance-v1":
        return APPLICATION_INSTANCE_PROFILE
    if name == "miami-race-reset-v1":
        return RACE_RESET_PROFILE
    if name == "miami-driving-hud-show-v1":
        return DRIVING_HUD_SHOW_PROFILE
    raise ValueError("unknown linked-context profile")


def _require(condition, message):
    if not condition:
        raise ValueError(message)


def _multiset(rows):
    return Counter(json.dumps(row, sort_keys=True, separators=(",", ":")) for row in rows)


def _metadata(symbol):
    _require(0 <= symbol.st_other <= 3, f"{symbol.name}: unsupported symbol visibility bits")
    return {"name": symbol.name, "address": hex(symbol.st_value), "size": symbol.st_size,
            "binding": symbol.st_bind, "type": symbol.st_type,
            "visibility": symbol.st_other, "undefined": symbol.is_undefined}


def _extent(section):
    return section.sh_addr, section.sh_addr + section.sh_size


def _overlaps(start, end, location, width):
    return location < end and start < location + max(width, 1)


def _section(elf, name, expected):
    matches = [section for section in elf.sections if section.name == name]
    _require(len(matches) == 1, f"{name}: expected one section")
    section, = matches
    start, end = _extent(section)
    _require(section.sh_type == SHT_PROGBITS and section.is_alloc
             and section.sh_addr == int(expected["address"], 0)
             and section.sh_size == expected["size"] and 0 < start < end <= 0x100000000,
             f"{name}: section extent/type differs from pinned context")
    _require(section.sh_flags == (6 if name == ".plt" else 3),
             f"{name}: incorrect allocation/write/execution flags")
    _require(section.sh_offset >= 0 and section.sh_offset + section.sh_size <= len(elf.data),
             f"{name}: truncated file-backed context")
    data = elf.data[section.sh_offset:section.sh_offset + section.sh_size]
    _require(digest(data) == expected["sha256"], f"{name}: complete bytes differ from pinned context")
    for other in elf.sections:
        if other is not section and other.is_alloc and other.sh_size:
            _require(not _overlaps(start, end, other.sh_addr, other.sh_size),
                     f"{name}: another allocated section overlaps context")
    return section, data


def _selected(elf, symbols, *, profile=None):
    profile = PROFILE if profile is None else profile
    symbols = list(symbols)
    _require(bool(symbols), "selected code must not be empty")
    names = [symbol.name for symbol in symbols]
    _require(len(set(names)) == len(names), "duplicated selected code symbol")
    definitions = elf.defined_symbols(".symtab")
    for symbol in symbols:
        expected = profile["selected"].get(symbol.name)
        _require(expected is not None, f"{symbol.name}: outside pinned selected-code profile")
        matches = [entry for entry in definitions if entry.name == symbol.name]
        _require(len(matches) == 1 and matches[0] == symbol and symbol.table == ".symtab",
                 f"{symbol.name}: selected symbol is not the unique actual definition")
        _require(0 < symbol.st_shndx < len(elf.sections) and symbol.is_func
                 and symbol.st_bind == expected.get("binding", 1) and symbol.st_other == 0
                 and symbol.st_value == expected["address"] and symbol.st_size == expected["size"],
                 f"{symbol.name}: selected code extent/type differs from pinned profile")
        section = elf.sections[symbol.st_shndx]
        _require(section.is_alloc and section.is_exec and not section.is_nobits,
                 f"{symbol.name}: selected code is not allocated executable storage")
        _require(digest(symbol_bytes(elf, symbol)) == expected["sha256"],
                 f"{symbol.name}: complete selected code bytes differ")
    spans = sorted((address(symbol), address(symbol) + symbol.st_size) for symbol in symbols)
    _require(all(left[1] <= right[0] for left, right in zip(spans, spans[1:])),
             "selected code extents overlap")
    return set(names), spans


def _got_relocations(elf, sites, got, data, *, profile=None):
    profile = PROFILE if profile is None else profile
    start, end = _extent(got)
    tables = {}
    for symbol in elf.symbols:
        tables.setdefault(symbol.table, []).append(symbol)
    rows, occupied, roles = [], set(), Counter()
    for site in sites:
        if not _overlaps(start, end, site.location, site.overlap_width):
            continue
        _require(start <= site.location and site.location + site.overlap_width <= end
                 and site.location % 4 == 0 and site.overlap_width == 4
                 and site.target_section is None and site.addend is None
                 and site.symbol_table == ".dynsym" and site.type_id in (21, 22, 23),
                 "GOT relocation has unsupported extent/type/REL form")
        _require(site.location not in occupied, "overlapping or duplicate GOT relocation")
        occupied.add(site.location)
        table = tables.get(site.symbol_table, [])
        _require(0 <= site.symbol_index < len(table), "GOT relocation symbol index out of bounds")
        symbol = table[site.symbol_index]
        offset = site.location - start
        if site.type_id == 23:
            _require(site.section == ".rel.dyn" and site.symbol_index == 0
                     and _metadata(symbol) == {"name": "", "address": "0x0", "size": 0,
                                              "binding": 0, "type": 0, "visibility": 0,
                                              "undefined": True},
                     "RELATIVE GOT relocation does not reference canonical symbol zero")
        else:
            _require(symbol.name and symbol.is_undefined and symbol.st_bind == 1
                     and symbol.st_value == 0 and symbol.st_size == 0 and symbol.st_other == 0
                     and symbol.st_type == (2 if site.type_id == 22 else 1)
                     and site.section == (".rel.plt" if site.type_id == 22 else ".rel.dyn"),
                     "GOT import relocation has incorrect named import identity/role")
        global_offset = profile["got"]["global_offset"]
        _require(offset >= 12 and (offset < global_offset) == (site.type_id == 22),
                 "GOT relocation appears in the wrong header/PLT/global role")
        roles[site.type_id] += 1
        metadata = _metadata(symbol)
        rows.append({"offset": offset, "type": site.type_id, "width": site.overlap_width,
                     "addend": site.addend, "section": site.section,
                     "symbol_table": site.symbol_table, "symbol": symbol.name,
                     "symbol_value": metadata["address"], "symbol_size": metadata["size"],
                     "symbol_binding": metadata["binding"], "symbol_type": metadata["type"],
                     "symbol_visibility": metadata["visibility"],
                     "symbol_undefined": metadata["undefined"],
                     "raw_value": hex(struct.unpack_from("<I", data, offset)[0])})
    _require(len(rows) == profile["relocations"] and roles == profile["roles"],
             "GOT relocation count or role multiplicity differs")
    _require(occupied == set(range(start + 12, end, 4)), "GOT relocation coverage is incomplete")
    return rows


def _global_bindings(elf, expected, got, data, rows, selected_names, *, profile=None, extra_definitions=frozenset()):
    profile = PROFILE if profile is None else profile
    references = expected["global_references"]
    _require(len(references) == profile["global_references"], "global reference count differs")
    names, slots = set(), set()
    reloc_by_slot = {got.sh_addr + row["offset"]: row for row in rows}
    definitions = elf.defined_symbols(".symtab")
    imports = [symbol for symbol in elf.symbols if symbol.table == ".dynsym" and symbol.is_undefined]
    for reference in references:
        name, slot = reference["name"], int(reference["slot"], 0)
        _require(name and name not in names and slot not in slots, "duplicate global binding name/slot")
        names.add(name)
        slots.add(slot)
        offset = slot - got.sh_addr
        _require(reference["offset"] == offset
                 and profile["got"]["global_offset"] <= offset < len(data) and offset % 4 == 0,
                 "global binding slot/offset differs")
        _require(reference["symbol"]["name"] == name, "global binding name disagrees with symbol identity")
        row = reloc_by_slot[slot]
        _require(reference["relocation_type"] == row["type"]
                 and reference["value"] == row["raw_value"], "global binding value/relocation role differs")
        source = imports if reference["symbol"]["undefined"] else definitions
        matches = [symbol for symbol in source if symbol.name == name]
        _require(len(matches) == 1 and _metadata(matches[0]) == reference["symbol"],
                 f"{name}: named global binding metadata differs")
        symbol = matches[0]
        if symbol.is_undefined:
            _require(row["type"] == 21 and row["symbol"] == name,
                     f"{name}: global import lacks its named GLOB_DAT relocation")
        else:
            _require(row["type"] == 23 and symbol.st_value == int(reference["value"], 0)
                     and symbol.st_bind in (1, 2), f"{name}: defined global binding role differs")
            if name not in selected_names and name not in extra_definitions:
                _require(symbol.st_shndx == SHN_ABS,
                         f"{name}: context definition must be an unallocated absolute symbol")
    _require(slots == set(range(got.sh_addr + profile["got"]["global_offset"],
                               got.sh_addr + got.sh_size, 4)), "global binding coverage differs")


def _validate_linked_context(linked, expected_manifest, selected_symbols, *, profile=None,
                             extra_definitions=frozenset()):
    """Prove the complete fixed context and selected constructor extents.

    Raise ValueError on mismatch. A return value of None grants no game/data
    credit; the caller independently records and checks selected game bytes.
    Registered local-string profiles also prove their owned literal contexts.
    """
    profile = PROFILE if profile is None else profile
    expected = expected_manifest
    if profile["name"] in ("miami-local-string-v1", "miami-vehicle-local-string-v1",
                           "miami-application-instance-v1", "miami-driving-hud-show-v1", "miami-race-reset-v1", "miami-follow-camera-update-v1", "miami-camera-init-v1", "miami-camera-manager-update-v1", "miami-character-onspawn-v1"):
        _require(json.dumps(expected.get("credit"), sort_keys=True) ==
                 json.dumps({"code_bytes": 0, "data_bytes": 0, "complete_units": 0}, sort_keys=True),
                 "Spawn context credit must contain integer zero values")
    _require(type(expected.get("schema_version")) is int and expected["schema_version"] == 1
             and expected.get("profile") == profile["name"]
             and expected.get("retail", {}).get("sha256") == profile["retail_sha256"],
             "manifest is not the pinned Miami GOT profile")
    _require(expected.get("credit") == {"code_bytes": 0, "data_bytes": 0, "complete_units": 0},
             "GOT context manifest must grant zero game/data/unit credit")
    for name in ("got", "plt"):
        _require(all(expected.get(name, {}).get(key) == value
                     for key, value in profile[name].items()), f"manifest {name} profile differs")
    _require(linked.e_type == ET_DYN and linked.e_machine == EM_ARM
             and linked.e_flags == profile["e_flags"],
             "linked context must be ARM EABI5 ET_DYN")
    got, got_data = _section(linked, ".got", expected["got"])
    plt, _ = _section(linked, ".plt", expected["plt"])
    origins = [symbol for symbol in linked.symbols if symbol.name == "_GLOBAL_OFFSET_TABLE_"]
    _require(len(origins) == 1 and origins[0].table == ".symtab"
             and origins[0].st_shndx == SHN_ABS and origins[0].st_value == got.sh_addr
             and origins[0].st_bind == 0 and origins[0].st_type == 1
             and origins[0].st_size == 0 and origins[0].st_other == 2,
             "_GLOBAL_OFFSET_TABLE_ origin/metadata differs")
    selected_names, spans = _selected(linked, selected_symbols, profile=profile)
    sites = list(relocations(linked))
    for site in sites:
        _require(not _overlaps(*_extent(plt), site.location, site.overlap_width),
                 "dynamic relocation touches PLT code")
        for start, end in spans:
            _require(not _overlaps(start, end, site.location, site.overlap_width),
                     "dynamic relocation touches selected code")
    rows = _got_relocations(linked, sites, got, got_data, profile=profile)
    _require(_multiset(rows) == _multiset(expected["got"]["relocations"]),
             "complete normalized GOT relocation multiset differs")
    imported = [_metadata(symbol) for symbol in linked.symbols
                if symbol.table == ".dynsym" and symbol.is_undefined and symbol.name]
    _require(len(imported) == profile["imports"]
             and len({item["name"] for item in imported}) == len(imported)
             and _multiset(imported) == _multiset(expected["imports"]),
             "complete dynamic import identities differ")
    _global_bindings(linked, expected, got, got_data, rows, selected_names, profile=profile,
                     extra_definitions=extra_definitions)
    if profile["name"] == "miami-character-onspawn-v1":
        _character_onspawn_context(linked, expected, selected_names)
    if profile["name"] == "miami-application-instance-v1":
        _application_instance_context(linked, expected, selected_names, sites, got, got_data)
    if profile["name"] == "miami-follow-camera-update-v1":
        _follow_camera_update_context(linked, expected, selected_names, sites, got, got_data)
    if profile["name"] == "miami-camera-init-v1":
        _camera_init_context(linked, expected, selected_names, sites, got, got_data)
    if profile["name"] == "miami-camera-manager-update-v1":
        _camera_manager_update_context(linked, expected, selected_names, sites, got, got_data)
    if profile["name"] == "miami-race-reset-v1":
        _race_reset_context(linked, expected, selected_names, sites, got, got_data)
    if profile["name"] == "miami-driving-hud-show-v1":
        _driving_hud_show_context(linked, expected, selected_names, sites, got, got_data)
    if profile["name"] in ("miami-local-string-v1", "miami-vehicle-local-string-v1"):
        _local_string_context(linked, expected, selected_names, sites, profile)

def _race_reset_context(elf, expected, selected_names, sites, got, got_data):
    from .nobits_globals import validate_descriptor, PLAYER_GLOBAL, PLAYER_PROFILE
    from .race_reset_context import validate_linked_allocations
    _require(selected_names == {"_ZN4Race5resetEv"}
             and set(expected.get("external_globals", {})) == {PLAYER_GLOBAL},
             "Race selected/global identities differ")
    validate_descriptor(PLAYER_GLOBAL, expected["external_globals"][PLAYER_GLOBAL], profile=PLAYER_PROFILE)
    validate_linked_allocations(elf)
    raw = elf.read_at(0x2e715c, 276)
    for offset, register, pool in ((12, 3, 260), (14, 2, 264)):
        instruction = struct.unpack_from("<H", raw, offset)[0]
        _require(instruction & 0xf800 == 0x4800 and (instruction >> 8) & 7 == register
                 and ((0x2e715c + offset + 4) & ~3) + (instruction & 255) * 4 == 0x2e715c + pool,
                 "Race aligned literal-LDR consumer differs")
    _require(struct.unpack_from("<HH", raw, 18) == (0x447b, 0x589e)
             and struct.unpack_from("<HH", raw, 26) == (0x6830, 0x3004),
             "Race ADD-PC/Player/Character consumers differ")
    gotpc, index, player_word, character_word = struct.unpack_from("<4I", raw, 260)
    # ADD-PC uses the raw halfword-aligned architectural PC, NEVER LDR alignment.
    _require(0x2e715c + 22 + gotpc == got.sh_addr == 0x673b88
             and got.sh_addr + index == 0x6763cc
             and (player_word, character_word) == (0x5a4, 0x59c)
             and struct.unpack_from("<I", got_data, index)[0] == 0xaa6490,
             "Race resolved GOT/Player/field consumers differ")
    targets = [s for s in elf.symbols if s.name == PLAYER_GLOBAL]
    _require(len(targets) == 2 and {s.table for s in targets} == {".symtab", ".dynsym"}
             and all((s.st_value, s.st_size, s.st_info, s.st_other, s.st_shndx) == (
                 0xaa6490, 4, 0x11, 0, SHN_ABS) for s in targets),
             "Race Player context must preserve exact typed absolute identity")


def _driving_hud_show_context(elf, expected, selected_names, sites, got, got_data):
    from .nobits_globals import validate_descriptor, PLAYER_GLOBAL, PLAYER_PROFILE
    from .driving_hud_show_context import validate_linked_allocations
    _require(selected_names == {"_ZN11CDrivingHud4showEv"}
             and set(expected.get("external_globals", {})) == {PLAYER_GLOBAL},
             "Driving selected/global identities differ")
    validate_descriptor(PLAYER_GLOBAL, expected["external_globals"][PLAYER_GLOBAL], profile=PLAYER_PROFILE)
    validate_linked_allocations(elf)
    raw = elf.read_at(0x2b4f34, 664)
    gotpc, field_offset, got_index = struct.unpack_from("<3I", raw, 652)
    _require(0x2b4f34 + 12 + gotpc == got.sh_addr == 0x673b88
             and field_offset == 0x179e4 and got.sh_addr + got_index == 0x6763cc
             and struct.unpack_from("<I", got_data, got_index)[0] == 0xaa6490,
             "Driving resolved GOT/Player/field consumers differ")
    targets = [s for s in elf.symbols if s.name == PLAYER_GLOBAL]
    _require(len(targets) == 2 and {s.table for s in targets} == {".symtab", ".dynsym"}
             and all((s.st_value, s.st_size, s.st_info, s.st_other, s.st_shndx) == (
                 0xaa6490, 4, 0x11, 0, SHN_ABS) for s in targets),
             "Driving Player context must preserve exact typed absolute identity")



def _application_instance_context(elf, expected, selected_names, sites, got, got_data):
    """Prove the measured singleton consumers without allocating its BSS object."""
    from .nobits_globals import validate_descriptor
    name = "_ZN11Application11GetInstanceEv"
    _require(selected_names == {name} and set(expected.get("external_globals", {})) == {"gApplication"},
             "singleton selected/global names differ")
    validate_descriptor("gApplication", expected["external_globals"]["gApplication"])
    symbols = [symbol for symbol in elf.defined_symbols(".symtab") if symbol.name == name]
    _require(len(symbols) == 1, "singleton selected definition is not unique")
    symbol, = symbols
    code = symbol_bytes(elf, symbol)
    _require(len(code) == 20 and code[:12] == bytes.fromhex("024b034a7b449b5818687047"),
             "singleton load/register/return consumers differ")
    base = address(symbol)
    first, second = struct.unpack_from("<HH", code)
    _require(((base + 4) & ~3) + (first & 255) * 4 == base + 12
             and ((base + 6) & ~3) + (second & 255) * 4 == base + 16,
             "singleton literal-load PC arithmetic differs")
    gotpc, slot_offset = struct.unpack_from("<II", code, 12)
    _require((base + 8 + gotpc) & 0xffffffff == got.sh_addr
             and slot_offset == 0x14f4 and got.sh_addr + slot_offset == 0x67507c,
             "singleton GOTPC/slot consumers differ")
    _require(struct.unpack_from("<I", got_data, slot_offset)[0] == 0x6813bc,
             "singleton GOT word does not identify its named BSS object")
    references = [row for row in expected["global_references"] if row["name"] == "gApplication"]
    _require(len(references) == 1 and references[0]["slot"] == "0x67507c"
             and references[0]["offset"] == 0x14f4 and references[0]["relocation_type"] == 23
             and references[0]["value"] == "0x6813bc",
             "singleton named GOT relocation identity differs")
    _require(not any(section.is_alloc and section.sh_size
                     and _overlaps(0x6813bc, 0x6813c0, section.sh_addr, section.sh_size)
                     for section in elf.sections),
             "singleton context must not allocate the retail BSS object")
    _require(not any(section.is_alloc and section.is_nobits and section.sh_size
                     for section in elf.sections),
             "singleton context must not allocate substitute BSS storage")
    _require(not any(_overlaps(0x6813bc, 0x6813c0, site.location, site.overlap_width)
                     for site in sites), "context relocation touches singleton BSS storage")


def _local_string_context(elf, expected, selected_names, sites, profile):
    """Closed local-string profiles: prove storage and actual Thumb consumers."""
    label = "Vehicle" if profile["name"] == "miami-vehicle-local-string-v1" else "Spawn"
    _require(selected_names == set(profile["selected"]), f"{label} selected-code set differs")
    _require(json.dumps(expected.get("local_strings"), sort_keys=True)
             == json.dumps(profile["local_strings"], sort_keys=True),
             "local string descriptor differs from pinned profile")
    descriptor = profile["local_strings"][".LC0"]
    matches = [section for section in elf.sections
               if section.name == descriptor["output_section"]]
    _require(len(matches) == 1, f"{label} filename requires exactly one output section")
    section, = matches
    start, end = _extent(section)
    _require(section.sh_type == SHT_PROGBITS and section.sh_flags == descriptor["flags"]
             and section.sh_addr == int(descriptor["address"], 0)
             and section.sh_size == descriptor["size"]
             and section.sh_addralign == descriptor["alignment"]
             and section.sh_entsize == descriptor["entry_size"]
             and 0 < start < end <= 0x100000000,
             f"{label} filename section identity/extent/flags differs")
    _require(0 <= section.sh_offset and section.sh_offset + section.sh_size <= len(elf.data),
             f"{label} filename is not complete file-backed storage")
    data = elf.data[section.sh_offset:section.sh_offset + section.sh_size]
    _require(digest(data) == descriptor["sha256"], f"{label} filename bytes differ")
    for other in elf.sections:
        if other is not section and other.is_alloc and other.sh_size:
            _require(not _overlaps(start, end, other.sh_addr, other.sh_size),
                     f"{label} filename overlaps another allocated section")
    for site in sites:
        _require(not _overlaps(start, end, site.location, site.overlap_width),
                 f"dynamic relocation touches {label} filename")
    section_symbols = [symbol for symbol in elf.symbols
                       if symbol.st_type == 3 and symbol.st_shndx == section.index]
    _require(len(section_symbols) == 1, f"{label} filename requires one surviving section symbol")
    section_symbol, = section_symbols
    _require(section_symbol.table == ".symtab" and section_symbol.name == ""
             and section_symbol.st_bind == 0 and section_symbol.st_other == 0
             and section_symbol.st_value == start and section_symbol.st_size == 0,
             f"{label} filename section-symbol identity differs")
    labels = [symbol for symbol in elf.symbols if symbol.name == ".LC0"]
    _require(len(labels) <= 1, "duplicate output local string labels")
    if labels:
        label, = labels
        _require(label.table == ".symtab" and label.st_bind == 0 and label.st_type == 0
                 and label.st_other == 0 and label.st_size == 0
                 and label.st_value == start and label.st_shndx == section.index,
                 "output local string label metadata differs")
    symbol, = [symbol for symbol in elf.defined_symbols(".symtab")
               if symbol.name in selected_names]
    code = symbol_bytes(elf, symbol)
    if profile["name"] == "miami-vehicle-local-string-v1":
        _vehicle_local_string_consumers(code, address(symbol), start, data, descriptor, profile)
        return
    _require(len(code) == 108, "Spawn consumer profile requires complete 108 bytes")
    base = address(symbol)
    half = lambda offset: struct.unpack_from("<H", code, offset)[0]
    # Decode both literal loads, the architectural unaligned ADD-PC anchor,
    # and the combining ADDS; these are not arbitrary GOT/GOTOFF forms.
    for offset, register, literal in ((24, 4, 100), (26, 1, 104)):
        instruction = half(offset)
        _require(instruction & 0xF800 == 0x4800
                 and (instruction >> 8) & 7 == register
                 and ((base + offset + 4) & ~3) + (instruction & 255) * 4 == base + literal,
                 "Spawn literal-load consumer differs")
    _require(half(30) == 0x447c and half(38) == 0x1861,
             "Spawn GOTPC/GOTOFF register consumers differ")
    _require(half(28) == 0x229b and half(34) == 0x2302
             and half(36) == 0x0080 and half(40) == 0x0052,
             "Spawn allocation argument consumers differ")
    got_origin = int(profile["got"]["origin"], 0)
    gotpc, gotoff = struct.unpack_from("<II", code, 100)
    _require((base + 34 + gotpc) & 0xFFFFFFFF == got_origin
             and (got_origin + gotoff) & 0xFFFFFFFF == start,
             "Spawn GOTPC/GOTOFF literal relationship differs")
    first, second = half(42), half(44)
    _require(first & 0xF800 == 0xF000 and second & 0xF800 == 0xF800,
             "Spawn allocator consumer is not a Thumb BL")
    displacement = ((first & 0x7FF) << 12) | ((second & 0x7FF) << 1)
    if displacement & 0x400000:
        displacement -= 0x800000
    _require(base + 46 + displacement == 0x281520,
             "Spawn allocator consumer target differs")


def _vehicle_local_string_consumers(code, base, start, data, descriptor, profile):
    """Only the measured Vehicle 464-byte caller and 66+2 pool partition."""
    string_size = descriptor["string_size"]
    _require(len(data) == string_size + descriptor["padding_size"]
             and data[string_size:] == bytes.fromhex(descriptor["padding_hex"])
             and data[string_size - 1:string_size] == b"\0"
             and b"\0" not in data[:string_size - 1]
             and digest(data[:string_size]) == descriptor["string_sha256"],
             "Vehicle filename string/padding partition differs")
    _require(len(code) == 464, "Vehicle consumer profile requires complete 464 bytes")
    half = lambda offset: struct.unpack_from("<H", code, offset)[0]
    for offset, register, literal in ((88, 6, 456), (90, 1, 460)):
        instruction = half(offset)
        _require(instruction & 0xF800 == 0x4800
                 and (instruction >> 8) & 7 == register
                 and ((base + offset + 4) & ~3) + (instruction & 255) * 4 == base + literal,
                 "Vehicle literal-load consumer differs")
    _require(half(94) == 0x447e and half(100) == 0x1871,
             "Vehicle GOTPC/GOTOFF register consumers differ")
    _require(half(96) == 0x2302 and half(98) == 0x0080 and half(102) == 0x22c2,
             "Vehicle allocation argument consumers differ")
    got_origin = int(profile["got"]["origin"], 0)
    gotpc, gotoff = struct.unpack_from("<II", code, 456)
    # ADD-PC at94 uses architectural PC98, unlike aligned LDR bases92.
    _require((base + 98 + gotpc) & 0xFFFFFFFF == got_origin
             and (got_origin + gotoff) & 0xFFFFFFFF == start,
             "Vehicle GOTPC/GOTOFF literal relationship differs")
    first, second = half(104), half(106)
    _require(first & 0xF800 == 0xF000 and second & 0xF800 == 0xF800,
             "Vehicle allocator consumer is not a Thumb BL")
    displacement = ((first & 0x7FF) << 12) | ((second & 0x7FF) << 1)
    if displacement & 0x400000:
        displacement -= 0x800000
    _require(base + 108 + displacement == 0x281520,
             "Vehicle allocator consumer target differs")


def validate_linked_context(linked, expected_manifest, selected_symbols, *, profile="miami-got-v1"):
    """Validate the pinned ET_DYN context, raising ValueError on any mismatch.

    Success allocates no game/data credit. The caller must independently pin
    object inputs and retain the selected-function build verification.
    """
    try:
        if type(profile) is str and profile == "miami-character-onspawn-v1":
            from .nobits_globals import _same_typed
            selected_symbols = list(selected_symbols)
            actual = [s for s in linked.symbols if s.name == "_ZN9Character7OnSpawnEv"
                      and s.table == ".symtab"]
            _require(len(selected_symbols) == len(actual) == 1
                     and _same_typed(vars(selected_symbols[0]), vars(actual[0])),
                     "OnSpawn selected symbol is not its exact actual definition")
        _validate_linked_context(linked, expected_manifest, selected_symbols,
                                 profile=_registered_profile(profile))
    except (KeyError, TypeError, IndexError, AttributeError, struct.error) as error:
        raise ValueError(f"malformed linked context or manifest: {error}") from error


def _character_onspawn_context(elf, expected, selected_names):
    from . import retail_got
    from .initialized_mutable_globals import GLOBAL
    from .character_onspawn_context import SELECTED, validate_consumers
    from .nobits_globals import _same_typed
    _require(selected_names == {SELECTED}
             and _same_typed(expected.get("credit"), {"code_bytes": 0, "data_bytes": 0, "complete_units": 0})
             and expected.get("context_sha256") == retail_got.CHARACTER_ONSPAWN_CONTEXT_SHA256
             and retail_got.context_digest(expected, profile=retail_got.CHARACTER_ONSPAWN_PROFILE)
                 == retail_got.CHARACTER_ONSPAWN_CONTEXT_SHA256,
             "OnSpawn selected/credit/reviewed full context record differs")
    validate_consumers(elf, expected.get("external_globals"))
    references = [row for row in expected["global_references"] if row["name"] == GLOBAL]
    _require(len(references) == 1 and references[0]["slot"] == "0x6759fc"
             and type(references[0]["offset"]) is int and references[0]["offset"] == 0x1e74
             and references[0]["relocation_type"] == 23 and references[0]["value"] == "0x6773f8",
             "OnSpawn complete named table GOT binding differs")


def inspect_character_onspawn_research(linked, manifest, selected_symbols, *, retail,
                                      original_object, ordered_dsos, source_directory,
                                      global_seed, import_seed, early_metadata,
                                      late_metadata, map_path):
    """Inspect ONE unregistered OnSpawn experiment against fresh retail proof.

    No caller-supplied expected hash registers this profile. The actual retail,
    original object and seven DSOs regenerate the entire expected manifest and
    all four source artifacts. All input bytes are joined to parsed snapshots
    and rechecked after inspection. Registered production validation/replay
    separately enforce the reviewed fixed pins; this result grants no credit.
    """
    from dataclasses import asdict
    from pathlib import Path
    from . import retail_got
    from .elf import ElfFile
    from .project import retail_blob
    from .nobits_globals import _same_typed
    from .character_onspawn_context import (SELECTED, measure_seed_objects,
                                            validate_research_consumers)
    from .character_onspawn_map import validate_map
    from .got_build import _metadata_object

    def coerce(value):
        return value if isinstance(value, ElfFile) else ElfFile.load(str(value))

    def parsed_fields(elf):
        return {"e_type": elf.e_type, "e_machine": elf.e_machine,
                "e_flags": elf.e_flags, "e_entry": elf.e_entry,
                "sections": [dict(vars(section)) for section in elf.sections],
                "symbols": [dict(vars(symbol)) for symbol in elf.symbols]}

    linked, retail, original_object = map(coerce, (linked, retail, original_object))
    ordered_dsos = [coerce(value) for value in ordered_dsos]
    global_seed, import_seed = map(coerce, (global_seed, import_seed))
    selected_symbols = list(selected_symbols)
    actual_selected = [s for s in linked.symbols if s.name == SELECTED and s.table == ".symtab"]
    _require(len(selected_symbols) == len(actual_selected) == 1
             and _same_typed(vars(selected_symbols[0]), vars(actual_selected[0])),
             "OnSpawn research selected symbol is not its exact actual definition")
    selected_snapshot = dict(vars(selected_symbols[0]))
    snapshots = {}
    parsed_snapshots = []
    for elf in (linked, original_object, *ordered_dsos, global_seed, import_seed):
        path = Path(elf.path)
        raw = path.read_bytes()
        _require(type(elf.data) is bytes and raw == elf.data,
                 "OnSpawn research parsed/file snapshots differ")
        fields = parsed_fields(ElfFile.parse(str(path), raw))
        _require(_same_typed(parsed_fields(elf), fields),
                 "OnSpawn research parsed fields differ from original ELF reload")
        snapshots[path] = raw
        parsed_snapshots.append((elf, path, raw, fields))
    retail_path = Path(retail.path)
    retail_snapshot = retail_blob(retail_path)
    _require(retail_snapshot == retail.data, "OnSpawn research parsed retail snapshot differs")
    retail_fields = parsed_fields(ElfFile.parse(str(retail_path), retail_snapshot))
    _require(_same_typed(parsed_fields(retail), retail_fields),
             "OnSpawn research parsed retail fields differ from original ELF reload")
    source_directory = Path(source_directory)
    paths = [Path(early_metadata), Path(late_metadata), Path(map_path)]
    paths += [source_directory / filename for filename in
              ("global-seed.cpp", "import-seed.cpp", "early-context.s", "late-context.s")]
    for path in paths:
        snapshots[path] = path.read_bytes()
    # A JSON roundtrip takes a private evidence snapshot. Typed equality below
    # rejects booleans/floats and extra fields rather than blessing coercions.
    supplied = json.loads(json.dumps(manifest))
    expected = retail_got.inventory_character_onspawn_research(
        retail, [original_object], ordered_dsos)
    rendered = retail_got._render_sources(expected)
    expected["artifacts"] = {}
    for key, (filename, content) in rendered.items():
        raw = content.encode("ascii")
        _require(snapshots[source_directory / filename] == raw,
                 "OnSpawn research source differs from fresh retail rendering")
        expected["artifacts"][key] = {"path": filename, "size": len(raw), "sha256": digest(raw)}
    expected["build_hints"] = retail_got._build_hints("arm-eabi-")
    _require(_same_typed(supplied, expected),
             "OnSpawn research manifest differs from fresh full retail inventory")
    research_profile = {
        **PROFILE, "name": retail_got.CHARACTER_ONSPAWN_RESEARCH_PROFILE,
        "selected": {SELECTED: {"address": 0x31067d, "size": 152, "binding": 1,
                                "sha256": "2118687c3686b7502c2104b542c5cb44ee043edb58d81192515e9e3deca3d6b0"}},
    }
    _validate_linked_context(linked, supplied, selected_symbols, profile=research_profile)
    result = validate_research_consumers(linked, supplied["external_globals"])
    reference = [row for row in supplied["global_references"]
                 if row["name"] == "_ZN11LevelObject12s_nodePoolIDE"]
    _require(len(reference) == 1 and reference[0]["slot"] == "0x6759fc"
             and type(reference[0]["offset"]) is int and reference[0]["offset"] == 0x1e74
             and reference[0]["relocation_type"] == 23 and reference[0]["value"] == "0x6773f8",
             "OnSpawn research named table GOT binding differs")
    global_names = {row["name"] for row in supplied["global_references"]}
    for path, late in ((Path(early_metadata), False), (Path(late_metadata), True)):
        _metadata_object(path, [row for row in supplied["context_symbols"]
                                if (row[0] in global_names) == late])
    result["seeds"] = measure_seed_objects(global_seed, import_seed)
    result["map"] = asdict(validate_map(snapshots[Path(map_path)]))
    result["context_sha256"] = supplied["context_sha256"]
    result["source_sha256"] = {key: entry["sha256"] for key, entry in supplied["artifacts"].items()}
    _require(all(path.read_bytes() == raw for path, raw in snapshots.items())
             and all(type(elf.data) is bytes and elf.data == raw and Path(elf.path) == path
                     and _same_typed(parsed_fields(elf), fields)
                     for elf, path, raw, fields in parsed_snapshots)
             and Path(retail.path) == retail_path and type(retail.data) is bytes
             and retail_blob(retail_path) == retail_snapshot and retail.data == retail_snapshot
             and _same_typed(parsed_fields(retail), retail_fields)
             and _same_typed(vars(selected_symbols[0]), selected_snapshot)
             and _same_typed(manifest, supplied),
             "OnSpawn research input/manifest changed during inspection")
    return result


def _follow_camera_update_context(elf, expected, selected_names, sites, got, got_data):
    from .nobits_globals import validate_descriptor, CAMERA_GLOBAL, CAMERA_PROFILE
    from .follow_camera_update_context import validate_linked_allocations
    name = "_ZN12FollowCamera6updateEf"
    _require(selected_names == {name} and set(expected.get("external_globals", {})) == {CAMERA_GLOBAL},
             "FollowCamera update selected/global identities differ")
    validate_descriptor(CAMERA_GLOBAL, expected["external_globals"][CAMERA_GLOBAL], profile=CAMERA_PROFILE)
    validate_linked_allocations(elf)
    raw = elf.read_at(0x352c78, 756)
    for offset, register, pool in ((14, 5, 716), (74, 3, 720)):
        opcode = struct.unpack_from("<H", raw, offset)[0]
        _require(opcode & 0xf800 == 0x4800 and (opcode >> 8) & 7 == register
                 and ((0x352c78 + offset + 4) & ~3) + 4 * (opcode & 255) == 0x352c78 + pool,
                 "FollowCamera update aligned literal consumer differs")
    _require(struct.unpack_from("<H", raw, 20)[0] == 0x447d
             and struct.unpack_from("<H", raw, 76)[0] == 0x58eb,
             "FollowCamera update PC24/GOT consumer differs")
    gotpc, index = struct.unpack_from("<2I", raw, 716)
    _require(0x352c78 + 24 + gotpc == got.sh_addr == 0x673b88
             and got.sh_addr + index == 0x6745ac and struct.unpack_from("<I", got_data, index)[0] == 0xaa7e98,
             "FollowCamera update resolved GOT/Camera identity differs")
    targets = [s for s in elf.symbols if s.name == CAMERA_GLOBAL]
    _require(len(targets) == 2 and {s.table for s in targets} == {".symtab", ".dynsym"}
             and all((s.st_value, s.st_size, s.st_info, s.st_other, s.st_shndx) == (0xaa7e98, 4, 0x11, 0, SHN_ABS) for s in targets),
             "FollowCamera Camera context must be typed ABS, without allocated BSS")
    definitions = [s for s in elf.symbols if s.name == name]
    _require(len(definitions) == 2 and {s.table for s in definitions} == {".symtab", ".dynsym"}
             and all((s.st_value, s.st_size, s.st_info, s.st_other) == (0x352c79, 756, 0x12, 0)
                     and elf.sections[s.st_shndx].name == ".follow_update" for s in definitions),
             "FollowCamera selected symtab/dynsym identities differ")
    section = next(s for s in elf.sections if s.name == ".follow_update")
    mappings = [(s.name, s.st_value, s.st_size, s.st_info, s.st_other) for s in elf.symbols
                if s.st_shndx == section.index and s.name in ("$t", "$d")]
    _require(sorted(mappings) == [("$d", 0x352f44, 0, 0, 0), ("$t", 0x352c78, 0, 0, 0)],
             "FollowCamera complete instruction/pool mapping differs")


def _camera_init_context(elf, expected, selected_names, sites, got, got_data):
    from .nobits_globals import validate_descriptor, CAMERA_GLOBAL, CAMERA_PROFILE
    from .camera_init_context import validate_linked_allocations
    name = "_ZN6Camera4initEP11LevelObjecti"
    _require(selected_names == {name} and set(expected.get("external_globals", {})) == {CAMERA_GLOBAL},
             "Camera init selected/global identities differ")
    validate_descriptor(CAMERA_GLOBAL, expected["external_globals"][CAMERA_GLOBAL], profile=CAMERA_PROFILE)
    validate_linked_allocations(elf)
    raw = elf.read_at(0x350074, 96)
    for offset, register, pool in ((2, 3, 84), (4, 2, 88), (70, 2, 92)):
        opcode = struct.unpack_from("<H", raw, offset)[0]
        _require(opcode & 0xf800 == 0x4800 and (opcode >> 8) & 7 == register
                 and ((0x350074 + offset + 4) & ~3) + 4 * (opcode & 255) == 0x350074 + pool,
                 "Camera init aligned literal consumer differs")
    _require(struct.unpack_from("<HH", raw, 8) == (0x447b, 0x589d)
             and raw[82:84] == bytes.fromhex("c046") and raw[92:] == bytes.fromhex("00002041"),
             "Camera init PC12/Camera load/height10 consumers differ")
    gotpc, index = struct.unpack_from("<2I", raw, 84)
    _require(0x350074 + 12 + gotpc == got.sh_addr == 0x673b88 and got.sh_addr + index == 0x6745ac
             and struct.unpack_from("<I", got_data, index)[0] == 0xaa7e98,
             "Camera init resolved GOT/Camera identity differs")
    targets = [s for s in elf.symbols if s.name == CAMERA_GLOBAL]
    _require(len(targets) == 2 and {s.table for s in targets} == {".symtab", ".dynsym"}
             and all((s.st_value, s.st_size, s.st_info, s.st_other, s.st_shndx) == (0xaa7e98, 4, 0x11, 0, SHN_ABS) for s in targets),
             "Camera init storage must be typed ABS without allocated BSS")
    definitions = [s for s in elf.symbols if s.name == name]
    _require(len(definitions) == 2 and {s.table for s in definitions} == {".symtab", ".dynsym"}
             and all((s.st_value, s.st_size, s.st_info, s.st_other) == (0x350075, 96, 0x12, 0)
                     and elf.sections[s.st_shndx].name == ".camera_init" for s in definitions),
             "Camera init selected symtab/dynsym identities differ")
    section = next(s for s in elf.sections if s.name == ".camera_init")
    mappings = [(s.name, s.st_value, s.st_size, s.st_info, s.st_other) for s in elf.symbols
                if s.st_shndx == section.index and s.name in ("$t", "$d")]
    _require(sorted(mappings) == [("$d", 0x3500c8, 0, 0, 0), ("$t", 0x350074, 0, 0, 0)],
             "Camera init complete instruction/pool mapping differs")


def _camera_manager_update_context(elf, expected, selected_names, sites, got, got_data):
    from .nobits_globals import validate_descriptor, PLAYER_GLOBAL, PLAYER_PROFILE
    from .camera_manager_update_context import validate_linked_allocations
    name = "_ZN13CameraManager6updateEi"
    _require(selected_names == {name} and set(expected.get("external_globals", {})) == {PLAYER_GLOBAL},
             "CameraManager update selected/global identities differ")
    validate_descriptor(PLAYER_GLOBAL, expected["external_globals"][PLAYER_GLOBAL], profile=PLAYER_PROFILE)
    validate_linked_allocations(elf)
    raw = elf.read_at(0x3512e4, 616)
    for offset, register, pool in ((10,6,592),(34,1,596),(192,3,600),(386,1,604),(408,1,604),(488,3,608),(542,2,612),(570,2,612)):
        opcode = struct.unpack_from("<H", raw, offset)[0]
        _require(opcode & 0xf800 == 0x4800 and (opcode >> 8) & 7 == register
                 and ((0x3512e4 + offset + 4) & ~3) + 4 * (opcode & 255) == 0x3512e4 + pool,
                 "CameraManager update aligned literal consumer differs")
    _require(struct.unpack_from("<H", raw,16)[0]==0x447e
             and struct.unpack_from("<7H",raw,494)==(0x58f3,0x1c20,0x681b,0x1d19,0x685b,0x6ddb,0x4798)
             and raw[590:592]==bytes.fromhex("c046")
             and struct.unpack_from("<3I",raw,596)==(0x3a83126f,0x41c80000,0x42480000)
             and struct.unpack_from("<I",raw,612)[0]==0x3dcccccd,
             "CameraManager update PC20/Player secondary/vector/literal consumers differ")
    gotpc=struct.unpack_from("<I",raw,592)[0];index=struct.unpack_from("<I",raw,608)[0]
    _require(0x3512e4+20+gotpc==got.sh_addr==0x673b88 and got.sh_addr+index==0x6763cc
             and struct.unpack_from("<I",got_data,index)[0]==0xaa6490,
             "CameraManager update resolved GOT/Player identity differs")
    targets=[s for s in elf.symbols if s.name==PLAYER_GLOBAL]
    _require(len(targets)==2 and {s.table for s in targets}=={".symtab",".dynsym"}
             and all((s.st_value,s.st_size,s.st_info,s.st_other,s.st_shndx)==(0xaa6490,4,0x11,0,SHN_ABS) for s in targets),
             "CameraManager update Player storage must be typed ABS without allocated BSS")
    definitions=[s for s in elf.symbols if s.name==name]
    _require(len(definitions)==2 and {s.table for s in definitions}=={".symtab",".dynsym"}
             and all((s.st_value,s.st_size,s.st_info,s.st_other)==(0x3512e5,616,0x12,0)
                     and elf.sections[s.st_shndx].name==".manager_update" for s in definitions),
             "CameraManager update selected symtab/dynsym identities differ")
    section=next(s for s in elf.sections if s.name==".manager_update")
    mappings=[(s.name,s.st_value,s.st_size,s.st_info,s.st_other) for s in elf.symbols
              if s.st_shndx==section.index and s.name in ("$t","$d")]
    _require(sorted(mappings)==[("$d",0x351534,0,0,0),("$t",0x3512e4,0,0,0)],
             "CameraManager update complete instruction/pool mapping differs")
