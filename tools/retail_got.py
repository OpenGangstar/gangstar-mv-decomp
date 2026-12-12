"""Generate uncredited Miami GOT context from independently pinned ELF inputs.

The ordinary reference harness follows WCH tools/retail_got.py at
69988911f45f44aa0abe5305ed57be7161e1d984 (MIT notice retained in
src/game/rendering/WCH-LICENSE.txt). No compiler/linker is invoked here.
"""

import argparse
import json
import re
import struct
from pathlib import Path

from .elf import EM_ARM, ET_DYN, ET_REL, SHN_ABS, SHT_PROGBITS, ElfFile, Symbol
from .project import digest, relocations, symbol_bytes

PROFILE = "miami-got-v1"
RETAIL_SHA256 = "ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21"
DSO_PINS = (
    ("libc.so", "af68d9441cd84216e3866a0787cd1fb0466c4694d2c1b1cc6f5da0974328aaf2"),
    ("libGLESv2.so", "36a25d3fa8af20a68826f3d199fbf49162b83d469e633be9b6779a1d2787f1fc"),
    ("libGLESv1_CM.so", "e18a20fad171ee207236138564b256db6ba449f3930e487a74b8521328efa99d"),
    ("libstdc++.so", "1d53e27a8737d2e791306478c2d4e871bed3336170254d28a410a415ec5a957a"),
    ("libm.so", "2360ba906c9f51d877f450df1069189ca7574569145d1ece5e26d927ee8fc228"),
    ("libdl.so", "09c34e9de8f4d3be3b76287f7472cc942a94ee575e72fa6e72ce4a3802b80d04"),
    ("liblog.so", "0e795b6699fe42594f6c1e9101f6d5ba5faf10a84953f37f8bc3e764680d8ad0"),
)
NAME = re.compile(r"[A-Za-z_.$][A-Za-z0-9_.$]*\Z")
HARNESS_FLAGS = ["-O0", "-fpic", "-fno-rtti", "-fno-exceptions",
                 "-fno-unwind-tables", "-fno-asynchronous-unwind-tables",
                 "-mthumb", "-march=armv5te"]
SYMBOL_FIELDS = ["name", "address", "size", "binding", "type", "visibility", "undefined"]
SOURCE_PINS = {
    "global_source": "9667d934d6df067dd22c97ce40a5883f7528c97e8fd37316e3c1a87864a3bb12",
    "import_source": "f909ab2d3cceb467166ece6f739b3772bc8275f8232c876cd4ea596fc0bc2a1d",
    "early_metadata": "846d448b9528ed0ea0c1c1e56296088730bd8c8cfabc6178d34f86e68a6c71e2",
    "late_metadata": "e9653f659da10ed712bcb93bf52bc6fe87111a28dc096a1ab1a4b3310c556f47",
}
TABLE_PINS = {
    "got": {"address": "0x673b88", "size": 14000, "global_offset": 1224,
            "origin": "0x673b88", "sha256": "b68aebebfe3e5dc915cc6a914273606dddb9e6632b8cd465e59077dff27fc44a"},
    "plt": {"address": "0x27e3c8", "size": 3656, "resolver_size": 20, "entry_size": 12,
            "sha256": "ca5d74670217f37bc5cd76485fd6da2d380b3eaeca64ffeb2b98f80798b34604"},
}
CONTEXT_KEYS = ["got", "plt", "global_references", "plt_imports", "imports", "external_globals",
                "context_symbol_fields", "context_symbols"]
CONTEXT_SHA256 = "e7f2668a3c779c07b65a3d15d18abd47a671cb0f4bbc7bb18261732ae8e85e62"
LOCAL_STRING_PROFILE = "miami-local-string-v1"
LOCAL_STRING_KEYS = CONTEXT_KEYS + ["local_strings"]
LOCAL_STRING_CONTEXT_SHA256 = "572bf75b58297f056e56a731da6a3b252d6459dcc5c3734c3385c1868286ddd1"
LOCAL_STRING_SOURCE_PINS = {**SOURCE_PINS,
    "early_metadata": "fdb99c693783edd53a8bb2c96c98fe89656b61cc346f26cf69578f50358148df"}
LOCAL_STRINGS = {".LC0": {"input_section": ".rodata.str1.4", "input_offset": 0,
    "output_section": ".spawn_filename", "address": "0x5b91cc", "size": 76,
    "sha256": "c8b53f739d89228141b9959554b31443e9b516f2437b609df48c0fd9af06fa48",
    "flags": 50, "alignment": 4, "entry_size": 1, "relocations": []}}
VEHICLE_LOCAL_STRING_PROFILE = "miami-vehicle-local-string-v1"
VEHICLE_LOCAL_STRING_KEYS = LOCAL_STRING_KEYS.copy()
VEHICLE_LOCAL_STRING_CONTEXT_SHA256 = "55e80275ea23787230898d59c371b5305d0aef63eaa3575634fdb8161695eb64"
VEHICLE_LOCAL_STRING_SOURCE_PINS = {**SOURCE_PINS,
    "early_metadata": "8d6d69982c81aafe0baaae6b0a3246f29c462da644787431ef0d32560e7f4cc7"}
VEHICLE_LOCAL_STRINGS = {".LC0": {"input_section": ".rodata.str1.4", "input_offset": 0,
    "output_section": ".vehicle_filename", "address": "0x5b9218", "size": 68,
    "sha256": "f2719aaeab02e2aeee2dd645b0a5bd7482879d8763a373acdcaa37a7a499fa5c",
    "flags": 50, "alignment": 4, "entry_size": 1, "relocations": [],
    "string_size": 66,
    "string_sha256": "233e86efdd3ed06b194f37d10c2290f99db9ee2d9401f7b57ef47404b5cb1632",
    "padding_size": 2, "padding_hex": "0000"}}
LOCAL_STRING_PROFILES = (LOCAL_STRING_PROFILE, VEHICLE_LOCAL_STRING_PROFILE)
APPLICATION_INSTANCE_PROFILE = "miami-application-instance-v1"
# Derived from the independently reviewed singleton object/retail inventory.
# These pins are populated from that inventory before enabling production replay.
APPLICATION_INSTANCE_CONTEXT_SHA256 = "fac35fa5ad018878f601b3e5e8c2faafaf552d4aae594fa1e83a5e3d5ef3eced"
APPLICATION_INSTANCE_SOURCE_PINS = {**SOURCE_PINS, "early_metadata": "ad131590ce7ffad58d60011dfefe8b1846fa65a3a5337022b14aab913aaf6b92"}
DRIVING_HUD_SHOW_PROFILE = "miami-driving-hud-show-v1"
DRIVING_HUD_SHOW_CONTEXT_SHA256 = "1c994ee73eb4376e0cbad89aef4e620f925a9db28a03a081c156b49d6ec4d37a"
DRIVING_HUD_SHOW_SOURCE_PINS = {**SOURCE_PINS,
    "early_metadata": "8b9978e7cf171f97d7058329851bf2afc5afa130df17b256f939e9ec6251b4be"}

RACE_RESET_PROFILE = "miami-race-reset-v1"
RACE_RESET_CONTEXT_SHA256 = "1c01310e95a72ac923e8da7c9ae6b9b897194c2502cbe479b9cc9783b25f6579"
RACE_RESET_SOURCE_PINS = {**SOURCE_PINS,
    "early_metadata": "bfd713bd05b343b0951764ba96abbceaca800def0339a820c231d5c912981367"}


FOLLOW_CAMERA_UPDATE_PROFILE = "miami-follow-camera-update-v1"
FOLLOW_CAMERA_UPDATE_CONTEXT_SHA256 = "32927e722d4ade0adf5f3bfc20093005298589e502e17cb9c4c92650731e4799"
FOLLOW_CAMERA_UPDATE_SOURCE_PINS = {**SOURCE_PINS,
    "early_metadata": "52852c933907c67df16337c338d4005cc84fee53f47996ad84f81b921adba8a8"}


from .nobits_globals import _same_typed as _same_camera_typed

CAMERA_INIT_PROFILE = "miami-camera-init-v1"
CAMERA_INIT_CONTEXT_SHA256 = "bbba4f5b18644e2ae00701739f0cbe750c30d409ad3b71ba5f6f5f5cc1c8fc48"
CAMERA_INIT_SOURCE_PINS = {**SOURCE_PINS, "early_metadata": "e3c0ab7e8f4f0dc851f3f5a2876b8c2384f38b733fe6e22902c8560577128965"}

CAMERA_MANAGER_UPDATE_PROFILE = "miami-camera-manager-update-v1"
CAMERA_MANAGER_UPDATE_CONTEXT_SHA256 = "5e591c8467789344259a1646e68ec5ab07102d527b1558826b307932f6195cb2"
CAMERA_MANAGER_UPDATE_SOURCE_PINS = {**SOURCE_PINS, "early_metadata": "90a4a4d1280bb10b5bdd56c322115f315ef1efc9f54f41b2d246759e26d42fc5"}

# Measured original normal/source inventory, independently reviewed before
# production registration. The separate research APIs still grant no credit.
CHARACTER_ONSPAWN_PROFILE = "miami-character-onspawn-v1"
CHARACTER_ONSPAWN_RESEARCH_PROFILE = CHARACTER_ONSPAWN_PROFILE
CHARACTER_ONSPAWN_CONTEXT_SHA256 = "66ee569f445a9ceb4d0b586206f67ca33b098a674819c00da3ddd4900f9fb5fe"
CHARACTER_ONSPAWN_SOURCE_PINS = {
    **SOURCE_PINS,
    "early_metadata": "612c277e97c2fbaf4b47a547a30fa0d51142472d9106aedc839b9a7fd1266ada",
}

def _profile_policy(profile):
    if type(profile) is str and profile == CHARACTER_ONSPAWN_PROFILE:
        return CONTEXT_KEYS, CHARACTER_ONSPAWN_CONTEXT_SHA256, CHARACTER_ONSPAWN_SOURCE_PINS
    if profile == FOLLOW_CAMERA_UPDATE_PROFILE:
        return CONTEXT_KEYS, FOLLOW_CAMERA_UPDATE_CONTEXT_SHA256, FOLLOW_CAMERA_UPDATE_SOURCE_PINS
    if profile == CAMERA_INIT_PROFILE:
        return CONTEXT_KEYS, CAMERA_INIT_CONTEXT_SHA256, CAMERA_INIT_SOURCE_PINS
    if profile == CAMERA_MANAGER_UPDATE_PROFILE:
        return CONTEXT_KEYS, CAMERA_MANAGER_UPDATE_CONTEXT_SHA256, CAMERA_MANAGER_UPDATE_SOURCE_PINS
    if profile == RACE_RESET_PROFILE:
        return CONTEXT_KEYS, RACE_RESET_CONTEXT_SHA256, RACE_RESET_SOURCE_PINS
    if profile == DRIVING_HUD_SHOW_PROFILE:
        return CONTEXT_KEYS, DRIVING_HUD_SHOW_CONTEXT_SHA256, DRIVING_HUD_SHOW_SOURCE_PINS
    if profile == APPLICATION_INSTANCE_PROFILE:
        return CONTEXT_KEYS, APPLICATION_INSTANCE_CONTEXT_SHA256, APPLICATION_INSTANCE_SOURCE_PINS
    if profile == PROFILE:
        return CONTEXT_KEYS, CONTEXT_SHA256, SOURCE_PINS
    if profile == LOCAL_STRING_PROFILE:
        return LOCAL_STRING_KEYS, LOCAL_STRING_CONTEXT_SHA256, LOCAL_STRING_SOURCE_PINS
    if profile == VEHICLE_LOCAL_STRING_PROFILE:
        return VEHICLE_LOCAL_STRING_KEYS, VEHICLE_LOCAL_STRING_CONTEXT_SHA256, VEHICLE_LOCAL_STRING_SOURCE_PINS
    raise ValueError("unknown context generation/replay profile")


def context_digest(manifest, *, profile=PROFILE):
    keys, _, _ = _profile_policy(profile)
    return digest(json.dumps({key: manifest[key] for key in keys},
                             sort_keys=True, separators=(",", ":")).encode("ascii"))


def _coerce_elf(value):
    return value if isinstance(value, ElfFile) else ElfFile.load(str(value))


def _build_hints(tool_prefix):
    if not isinstance(tool_prefix, str):
        raise ValueError("tool prefix must be a recorded string hint")
    return {"tool_prefix": tool_prefix, "harness_flags": list(HARNESS_FLAGS),
            "metadata_assembler_flags": ["-march=armv5te", "-meabi=5"],
            "link_flags": ["-shared", "-Bsymbolic"],
            "input_order": ["early_metadata", "dsos", "global_source", "import_source",
                            "selected_objects", "late_metadata"]}


def _section(elf, name):
    found = [s for s in elf.sections if s.name == name]
    if len(found) != 1:
        raise ValueError(f"{name}: expected exactly one section")
    return found[0]


def _read(elf, start, size):
    spans = [s for s in elf.sections if s.is_alloc and s.sh_addr < start + size
             and start < s.sh_addr + s.sh_size]
    if (size <= 0 or start < 0 or start + size > 0x100000000 or len(spans) != 1
            or spans[0].is_nobits or not spans[0].sh_addr <= start
            or start + size > spans[0].sh_addr + spans[0].sh_size):
        raise ValueError("context span is not one complete file-backed section")
    section = spans[0]
    offset = section.sh_offset + start - section.sh_addr
    if offset < 0 or offset + size > len(elf.data):
        raise ValueError("truncated context bytes")
    return elf.data[offset:offset + size]


def symbol_metadata(symbol):
    if symbol.st_other & ~3:
        raise ValueError(f"{symbol.name}: unsupported processor-specific symbol visibility")
    return {"name": symbol.name, "address": hex(symbol.st_value), "size": symbol.st_size,
            "binding": symbol.st_bind, "type": symbol.st_type,
            "visibility": symbol.st_other, "undefined": symbol.is_undefined}


def normalize_relocations(elf, start, size):
    """Describe every effective overlapping relocation, rejecting partial spans."""
    records = []
    occupied = set()
    tables = {}
    for site in relocations(elf):
        if not site.type_id or site.overlap_width <= 0:
            continue
        if site.location >= start + size or start >= site.location + site.overlap_width:
            continue
        if (site.target_section is not None or site.location < start
                or site.location + site.overlap_width > start + size):
            raise ValueError("context relocation crosses its span")
        extent = set(range(site.location, site.location + site.overlap_width))
        if occupied & extent:
            raise ValueError("overlapping context relocations")
        occupied.update(extent)
        if site.symbol_table not in tables:
            tables[site.symbol_table] = [s for s in elf.symbols if s.table == site.symbol_table]
        table = tables[site.symbol_table]
        if site.symbol_index >= len(table):
            raise ValueError("invalid context relocation symbol index")
        if site.type_id == 23 and site.symbol_index != 0:
            raise ValueError("RELATIVE context relocation must use symbol zero")
        sym = symbol_metadata(table[site.symbol_index])
        records.append({"offset": site.location - start, "type": site.type_id,
                        "width": site.overlap_width, "addend": site.addend,
                        "section": site.section, "symbol_table": site.symbol_table,
                        "symbol": sym["name"], "symbol_value": sym["address"],
                        "symbol_size": sym["size"], "symbol_binding": sym["binding"],
                        "symbol_type": sym["type"], "symbol_visibility": sym["visibility"],
                        "symbol_undefined": sym["undefined"],
                        "raw_value": hex(int.from_bytes(_read(elf, site.location, site.overlap_width), "little"))})
    return sorted(records, key=lambda x: x["offset"])


def _named_globals(elf):
    symbols = [s for s in elf.symbols if s.table == ".symtab" and s.st_bind > 0]
    names = {}
    for index, symbol in enumerate(symbols):
        if (not NAME.fullmatch(symbol.name) or symbol.st_bind not in (1, 2)
                or symbol.st_type not in (0, 1, 2) or symbol.name in names):
            raise ValueError("ambiguous or unsupported retail global symbol")
        symbol_metadata(symbol)
        names[symbol.name] = (index, symbol)
    return symbols, names


def _anonymous_relative(record):
    return (record["type"] == 23 and record["width"] == 4
            and record["addend"] is None and record["section"] == ".rel.dyn"
            and record["symbol_table"] == ".dynsym" and record["symbol"] == ""
            and record["symbol_value"] == "0x0" and record["symbol_size"] == 0
            and record["symbol_binding"] == 0 and record["symbol_type"] == 0
            and record["symbol_visibility"] == 0 and record["symbol_undefined"])


def _inventory_tables(retail):
    got, plt = _section(retail, ".got"), _section(retail, ".plt")
    got_bytes, plt_bytes = _read(retail, got.sh_addr, got.sh_size), _read(retail, plt.sh_addr, plt.sh_size)
    if (not got.is_alloc or got.sh_addr % 4 or got.sh_size % 4 or not plt.is_exec
            or plt.sh_addr % 4 or plt.sh_size < 20 or (plt.sh_size - 20) % 12):
        raise ValueError("unsupported retail GOT/PLT layout")
    records = normalize_relocations(retail, got.sh_addr, got.sh_size)
    if normalize_relocations(retail, plt.sh_addr, plt.sh_size):
        raise ValueError("relocation touches PLT instructions")
    by_offset = {r["offset"]: r for r in records}
    count = (plt.sh_size - 20) // 12
    global_offset = (3 + count) * 4
    if (global_offset > got.sh_size or any(offset in by_offset for offset in range(0, 12, 4))
            or struct.unpack_from("<III", got_bytes) != (_section(retail, ".dynamic").sh_addr, 0, 0)):
        raise ValueError("invalid reserved GOT header")
    imports = {}
    plt_imports = []
    for i in range(count):
        location = plt.sh_addr + 20 + i * 12
        raw = plt_bytes[20 + i * 12:32 + i * 12]
        a, b, c = struct.unpack("<III", raw)
        if a & 0xfffff000 != 0xe28fc000 or b & 0xfffff000 != 0xe28cc000 or c & 0xfffff000 != 0xe5bcf000:
            raise ValueError("unsupported ARM PLT instructions")
        def immediate(word):
            value, rotation = word & 255, ((word >> 8) & 15) * 2
            return ((value >> rotation) | (value << (32 - rotation))) & 0xffffffff
        slot = (location + 8 + immediate(a) + immediate(b) + (c & 4095)) & 0xffffffff
        offset = 12 + i * 4
        record = by_offset.get(offset)
        if slot != got.sh_addr + offset or record is None:
            raise ValueError("PLT/GOT slot framing disagrees")
        _import_record(record, 22)
        if int(record["raw_value"], 0) != plt.sh_addr or record["symbol"] in imports:
            raise ValueError("ambiguous PLT import or resolver pointer")
        imports[record["symbol"]] = _import_symbol(record)
        plt_imports.append({"name": record["symbol"], "address": hex(location), "size": 12,
                            "sha256": digest(raw), "got_address": hex(slot)})
    symbols, named = _named_globals(retail)
    by_value = {}
    for index, symbol in enumerate(symbols):
        if not symbol.is_undefined:
            by_value.setdefault(symbol.st_value, []).append((index, symbol))
    references = []
    previous = -1
    for offset in range(global_offset, got.sh_size, 4):
        record = by_offset.get(offset)
        if record is None:
            raise ValueError("global GOT contains a relocation hole")
        value = struct.unpack_from("<I", got_bytes, offset)[0]
        if record["type"] == 21:
            _import_record(record, 21)
            name = record["symbol"]
            if value or name in imports or name not in named:
                raise ValueError("ambiguous GLOB_DAT identity/value")
            index, symbol = named[name]
            if symbol_metadata(symbol) != _import_symbol(record):
                raise ValueError("static/dynamic import metadata differs")
            imports[name] = _import_symbol(record)
        else:
            if not _anonymous_relative(record):
                raise ValueError("unsupported global GOT relocation")
            candidates = [(i, s) for i, s in by_value.get(value, ()) if i > previous]
            if len(candidates) != 1:
                raise ValueError("ambiguous global GOT value/traversal")
            index, symbol = candidates[0]
        if index <= previous:
            raise ValueError("retail GOT symbol traversal changed")
        previous = index
        references.append({"name": symbol.name, "slot": hex(got.sh_addr + offset),
                           "offset": offset, "value": hex(value),
                           "symbol": symbol_metadata(symbol), "relocation_type": record["type"]})
    expected_offsets = set(range(12, got.sh_size, 4))
    if set(by_offset) != expected_offsets:
        raise ValueError("unexpected GOT relocation extent or multiplicity")
    return ({"address": hex(got.sh_addr), "size": got.sh_size, "sha256": digest(got_bytes),
             "global_offset": global_offset, "origin": hex(got.sh_addr), "relocations": records},
            {"address": hex(plt.sh_addr), "size": plt.sh_size, "sha256": digest(plt_bytes),
             "resolver_size": 20, "entry_size": 12}, references, plt_imports, list(imports.values()))


def _import_record(record, kind):
    if (record["type"] != kind or record["width"] != 4 or record["addend"] is not None
            or record["section"] != (".rel.plt" if kind == 22 else ".rel.dyn")
            or record["symbol_table"] != ".dynsym" or not NAME.fullmatch(record["symbol"])
            or record["symbol_value"] != "0x0" or record["symbol_size"] != 0
            or record["symbol_binding"] != 1 or record["symbol_type"] != (2 if kind == 22 else 1)
            or record["symbol_visibility"] != 0 or not record["symbol_undefined"]):
        raise ValueError("invalid runtime import metadata")


def _import_symbol(record):
    return {"name": record["symbol"], "address": record["symbol_value"],
            "size": record["symbol_size"], "binding": record["symbol_binding"],
            "type": record["symbol_type"], "visibility": record["symbol_visibility"],
            "undefined": record["symbol_undefined"]}


def _elf_identity(elf, kind, expected_hash=None, *, eabi_versions=(5,)):
    if (elf.e_type != kind or elf.e_machine != EM_ARM or elf.e_flags >> 24 not in eabi_versions
            or (expected_hash is not None and digest(elf.data) != expected_hash)):
        raise ValueError("ELF identity differs from pinned supported input")


def _local_string_specs(profile):
    from . import local_string_calls
    if profile == LOCAL_STRING_PROFILE:
        return (local_string_calls.SELECTED, local_string_calls.FUNCTION_PINS,
                local_string_calls.PROFILE, LOCAL_STRINGS)
    if profile == VEHICLE_LOCAL_STRING_PROFILE:
        return (local_string_calls.VEHICLE_SELECTED, local_string_calls.VEHICLE_FUNCTION_PINS,
                local_string_calls.VEHICLE_PROFILE, VEHICLE_LOCAL_STRINGS)
    raise ValueError("unknown registered local-string profile")


def _validate_local_string_object(selected_objects, *, profile=LOCAL_STRING_PROFILE):
    from . import local_string_calls
    name, pins, object_profile, _ = _local_string_specs(profile)
    if len(selected_objects) != 1:
        raise ValueError("local-string profile requires its sole registered reader object")
    elf = selected_objects[0]
    selected = [s for s in elf.symbols if s.table == ".symtab"
                and s.name == name]
    local_string_calls.validate_object(elf, selected, pins, profile=object_profile)


def _local_string_context(retail, selected_objects, *, profile=LOCAL_STRING_PROFILE):
    from . import thumb_calls
    name, pins, _, descriptors = _local_string_specs(profile)
    _validate_local_string_object(selected_objects, profile=profile)
    descriptor = descriptors[".LC0"]
    start, size = int(descriptor["address"], 0), descriptor["size"]
    raw = _read(retail, start, size)
    string_size = descriptor.get("string_size", size)
    string_hash = descriptor.get("string_sha256", descriptor["sha256"])
    padding = bytes.fromhex(descriptor.get("padding_hex", ""))
    section = retail.section_for_address(start)
    if (section is None or section.name != ".rodata" or section.sh_type != SHT_PROGBITS
            or not section.is_alloc or section.sh_flags & 5
            or digest(raw) != descriptor["sha256"] or retail.data.count(raw) != 1
            or string_size + descriptor.get("padding_size", 0) != size
            or len(padding) != descriptor.get("padding_size", 0)
            or raw[string_size:] != padding
            or digest(raw[:string_size]) != string_hash
            or retail.data.count(raw[:string_size]) != 1
            or raw[string_size-1:string_size] != b"\0" or b"\0" in raw[:string_size-1]
            or normalize_relocations(retail, start, size)):
        raise ValueError("retail filename span, ownership, bytes or relocations differ")
    thumb_calls.retail_bindings(retail, {
        "symbols": {name: {"kind": "code"}}, "external_functions": pins})
    return json.loads(json.dumps(descriptors))


def inventory(retail, selected_objects, ordered_dsos, *, profile=PROFILE):
    """Derive a registered production manifest; unknown profiles reject."""
    return _inventory(retail, selected_objects, ordered_dsos, profile=profile)


def _validate_onspawn_research_inputs(retail, selected_objects):
    from .character_onspawn_calls import validate_object, SELECTED, EXTERNAL_FUNCTIONS
    from .initialized_mutable_globals import describe_global, GLOBAL
    from .project import select
    from .thumb_calls import retail_bindings
    if len(selected_objects) != 1 or Path(selected_objects[0].path).name != "character-onspawn.o":
        raise ValueError("OnSpawn research requires its canonical sole original object")
    checked = retail_bindings(retail, {"symbols": {SELECTED: {"kind": "code"}},
                                      "external_functions": EXTERNAL_FUNCTIONS})
    if len(checked) != 1 or not _same_camera_typed(checked, EXTERNAL_FUNCTIONS):
        raise ValueError("OnSpawn research requires its one complete verified retail helper")
    validate_object(selected_objects[0], [select(selected_objects[0], SELECTED, kind="code")],
                    EXTERNAL_FUNCTIONS, {GLOBAL: describe_global(retail, GLOBAL)})


def _inventory(retail, selected_objects, ordered_dsos, *, profile=PROFILE,
               onspawn_research=False):
    """Derive a versioned context manifest; caller-supplied hashes are not trusted."""
    if onspawn_research:
        if type(profile) is not str or profile != CHARACTER_ONSPAWN_RESEARCH_PROFILE:
            raise ValueError("unknown OnSpawn research inventory profile")
    else:
        _profile_policy(profile)
    retail = _coerce_elf(retail)
    selected_objects = [_coerce_elf(obj) for obj in selected_objects]
    ordered_dsos = [_coerce_elf(dso) for dso in ordered_dsos]
    _elf_identity(retail, ET_DYN, RETAIL_SHA256)
    if onspawn_research or profile == CHARACTER_ONSPAWN_PROFILE:
        _validate_onspawn_research_inputs(retail, selected_objects)
    if profile == FOLLOW_CAMERA_UPDATE_PROFILE:
        from .follow_camera_update_calls import validate_object, SELECTED, EXTERNAL_FUNCTIONS
        from .nobits_globals import describe_global, CAMERA_GLOBAL, CAMERA_PROFILE
        from .project import select
        if len(selected_objects) != 1 or Path(selected_objects[0].path).name != "follow-camera-update.o":
            raise ValueError("FollowCamera update context requires its canonical sole selected object")
        from .thumb_calls import retail_bindings
        checked = retail_bindings(retail, {"symbols": {SELECTED: {"kind": "code"}}, "external_functions": EXTERNAL_FUNCTIONS})
        if len(checked) != 11 or checked != EXTERNAL_FUNCTIONS:
            raise ValueError("FollowCamera update requires every one of its eleven verified retail helpers")
        validate_object(selected_objects[0], [select(selected_objects[0], SELECTED, kind="code")],
                        EXTERNAL_FUNCTIONS, {CAMERA_GLOBAL: describe_global(retail, CAMERA_GLOBAL, profile=CAMERA_PROFILE)})
    if profile == CAMERA_INIT_PROFILE:
        from .camera_init_calls import validate_object, SELECTED, EXTERNAL_FUNCTIONS
        from .nobits_globals import describe_global, CAMERA_GLOBAL, CAMERA_PROFILE
        from .project import select
        if len(selected_objects) != 1 or Path(selected_objects[0].path).name != "camera-init.o":
            raise ValueError("Camera initialization context requires its canonical sole selected object")
        from .thumb_calls import retail_bindings
        checked = retail_bindings(retail, {"symbols": {SELECTED: {"kind": "code"}}, "external_functions": EXTERNAL_FUNCTIONS})
        if len(checked) != 3 or not _same_camera_typed(checked, EXTERNAL_FUNCTIONS):
            raise ValueError("Camera initialization requires all three verified retail helpers")
        validate_object(selected_objects[0], [select(selected_objects[0], SELECTED, kind="code")],
                        EXTERNAL_FUNCTIONS, {CAMERA_GLOBAL: describe_global(retail, CAMERA_GLOBAL, profile=CAMERA_PROFILE)})
    if profile == CAMERA_MANAGER_UPDATE_PROFILE:
        from .camera_manager_update_calls import validate_object, SELECTED, EXTERNAL_FUNCTIONS
        from .nobits_globals import describe_global, PLAYER_GLOBAL, PLAYER_PROFILE
        from .project import select
        if len(selected_objects) != 1 or Path(selected_objects[0].path).name != "camera-manager-update.o":
            raise ValueError("CameraManager update context requires its canonical sole selected object")
        from .thumb_calls import retail_bindings
        checked = retail_bindings(retail, {"symbols": {SELECTED: {"kind": "code"}}, "external_functions": EXTERNAL_FUNCTIONS})
        if len(checked) != 18 or not _same_camera_typed(checked, EXTERNAL_FUNCTIONS):
            raise ValueError("CameraManager update requires all eighteen verified retail helpers")
        validate_object(selected_objects[0], [select(selected_objects[0], SELECTED, kind="code")],
                        EXTERNAL_FUNCTIONS, {PLAYER_GLOBAL: describe_global(retail, PLAYER_GLOBAL, profile=PLAYER_PROFILE)})
    if profile == RACE_RESET_PROFILE:
        from .race_reset_calls import validate_object, SELECTED, EXTERNAL_FUNCTIONS
        from .nobits_globals import describe_global, PLAYER_GLOBAL, PLAYER_PROFILE
        from .project import select
        if len(selected_objects) != 1 or Path(selected_objects[0].path).name != "race-reset.o":
            raise ValueError("Race context requires its canonical sole selected object")
        from .thumb_calls import retail_bindings
        checked = retail_bindings(retail, {"symbols": {SELECTED: {"kind": "code"}}, "external_functions": EXTERNAL_FUNCTIONS})
        if len(checked) != 6 or checked != EXTERNAL_FUNCTIONS:
            raise ValueError("Race requires every one of its six verified retail helpers")
        validate_object(selected_objects[0], [select(selected_objects[0], SELECTED, kind="code")],
                        EXTERNAL_FUNCTIONS, {PLAYER_GLOBAL: describe_global(retail, PLAYER_GLOBAL, profile=PLAYER_PROFILE)})
    if profile == DRIVING_HUD_SHOW_PROFILE:
        from .driving_hud_show_calls import validate_object, SELECTED, EXTERNAL_FUNCTIONS
        from .nobits_globals import describe_global, PLAYER_GLOBAL, PLAYER_PROFILE
        from .project import select
        if len(selected_objects) != 1 or Path(selected_objects[0].path).name != "driving-hud-show.o":
            raise ValueError("Driving context requires its canonical sole selected object")
        validate_object(selected_objects[0], [select(selected_objects[0], SELECTED, kind="code")],
                        EXTERNAL_FUNCTIONS, {PLAYER_GLOBAL: describe_global(retail, PLAYER_GLOBAL, profile=PLAYER_PROFILE)})
    if profile == APPLICATION_INSTANCE_PROFILE:
        from .application_instance_calls import validate_object
        from .nobits_globals import describe_global
        from .project import select
        if len(selected_objects) != 1:
            raise ValueError("singleton context requires exactly one selected object")
        validate_object(selected_objects[0], [select(selected_objects[0],
            "_ZN11Application11GetInstanceEv", kind="code")], {},
            {"gApplication": describe_global(retail, "gApplication")})
    local_strings = (_local_string_context(retail, selected_objects, profile=profile)
                     if profile in LOCAL_STRING_PROFILES else None)
    if not selected_objects or len(ordered_dsos) != len(DSO_PINS):
        raise ValueError("selected objects and every pinned ordered DSO are required")
    if retail.needed_libraries() != [name for name, _ in DSO_PINS]:
        raise ValueError("retail DT_NEEDED order differs from pinned profile")
    dsos = []
    for elf, (name, expected) in zip(ordered_dsos, DSO_PINS):
        # These exact NDK files mix EABI4 and EABI5; their complete hashes pin flags too.
        _elf_identity(elf, ET_DYN, expected, eabi_versions=(4, 5))
        if elf.soname() != name:
            raise ValueError("DSO identity/order differs from pinned profile")
        dsos.append({"name": name, "sha256": expected, "size": len(elf.data)})
    selected = []
    definitions = set()
    object_hashes = set()
    global_names = set()
    for elf in selected_objects:
        _elf_identity(elf, ET_REL)
        if digest(elf.data) in object_hashes:
            raise ValueError("duplicate selected object")
        object_hashes.add(digest(elf.data))
        public = [s for s in elf.defined_symbols(".symtab") if s.st_bind > 0]
        names = [s.name for s in public]
        if len(set(names)) != len(names) or definitions.intersection(names):
            raise ValueError("duplicate selected definition")
        for symbol in public:
            if not NAME.fullmatch(symbol.name):
                raise ValueError("unsupported selected symbol name")
            symbol_metadata(symbol)
        definitions.update(names)
        selected.append({"name": Path(elf.path).name, "sha256": digest(elf.data), "definitions": names})
        for site in relocations(elf):
            if site.type_id == 26:
                table = [s for s in elf.symbols if s.table == site.symbol_table]
                global_names.add(table[site.symbol_index].name)
    got, plt, references, plt_imports, imports = _inventory_tables(retail)
    origin = [s for s in retail.symbols if s.table == ".symtab" and s.name == "_GLOBAL_OFFSET_TABLE_"]
    if len(origin) != 1 or origin[0].st_value != int(got["origin"], 0):
        raise ValueError("retail GOT origin symbol disagrees")
    if definitions.intersection(s["name"] for s in imports):
        raise ValueError("selected definition would replace a runtime import")
    external_globals = {}
    _, named = _named_globals(retail)
    for name in sorted(global_names):
        if name in definitions or name not in named:
            raise ValueError("selected GOT target conflicts with external retail context")
        _, symbol = named[name]
        if not symbol.is_object or symbol.is_undefined:
            raise ValueError("selected GOT target is not a defined retail object")
        if onspawn_research or profile == CHARACTER_ONSPAWN_PROFILE:
            from .initialized_mutable_globals import describe_global
            external_globals[name] = describe_global(retail, name)
            continue
        if profile == APPLICATION_INSTANCE_PROFILE:
            from .nobits_globals import describe_global
            external_globals[name] = describe_global(retail, name)
            continue
        if profile == FOLLOW_CAMERA_UPDATE_PROFILE:
            from .nobits_globals import describe_global, CAMERA_PROFILE
            external_globals[name] = describe_global(retail, name, profile=CAMERA_PROFILE)
            continue
        if profile == CAMERA_INIT_PROFILE:
            from .nobits_globals import describe_global, CAMERA_PROFILE
            external_globals[name] = describe_global(retail, name, profile=CAMERA_PROFILE)
            continue
        if profile == CAMERA_MANAGER_UPDATE_PROFILE:
            from .nobits_globals import describe_global, PLAYER_PROFILE
            external_globals[name] = describe_global(retail, name, profile=PLAYER_PROFILE)
            continue
        if profile in (DRIVING_HUD_SHOW_PROFILE, RACE_RESET_PROFILE):
            from .nobits_globals import describe_global, PLAYER_PROFILE
            external_globals[name] = describe_global(retail, name, profile=PLAYER_PROFILE)
            continue
        raw = symbol_bytes(retail, symbol)
        rels = normalize_relocations(retail, symbol.st_value, symbol.st_size)
        if any(not _anonymous_relative(r) for r in rels):
            raise ValueError("unsupported external data relocation")
        external_globals[name] = {"address": hex(symbol.st_value), "size": symbol.st_size,
                                  "sha256": digest(raw), "binding": symbol.st_bind,
                                  "type": symbol.st_type, "visibility": symbol.st_other,
                                  "relocations": rels}
    declarations = [s for s in reversed(retail.symbols) if s.table == ".symtab" and s.st_bind > 0
                    and not s.is_undefined and s.name not in definitions and s.name != "_GLOBAL_OFFSET_TABLE_"]
    for kind in (1, 2):
        declarations += [named[row["name"]][1] for row in sorted(imports, key=lambda r: r["name"])
                         if row["type"] == kind]
    rows = [[symbol_metadata(symbol)[key] for key in SYMBOL_FIELDS] for symbol in declarations]
    manifest = {"schema_version": 1, "profile": profile, "retail": {"name": "libGangster2.so",
            "sha256": RETAIL_SHA256}, "selected_objects": selected, "dsos": dsos,
            "got": got, "plt": plt, "global_references": references,
            "plt_imports": plt_imports, "imports": imports, "external_globals": external_globals,
            "context_symbol_fields": list(SYMBOL_FIELDS), "context_symbols": rows,
            "credit": {"code_bytes": 0, "data_bytes": 0, "complete_units": 0}}
    if local_strings is not None:
        manifest["local_strings"] = local_strings
    manifest["context_sha256"] = (_onspawn_research_digest(manifest) if onspawn_research
                                  else context_digest(manifest, profile=profile))
    return manifest


def _onspawn_research_digest(manifest):
    """Measured semantic digest, never a registered expected hash."""
    return digest(json.dumps({key: manifest[key] for key in CONTEXT_KEYS},
                             sort_keys=True, separators=(",", ":")).encode("ascii"))


def inventory_character_onspawn_research(retail, selected_objects, ordered_dsos):
    """Derive actual pinned-retail evidence for ONE unregistered experiment.

    No production policy is registered and no supplied expected hash is used.
    The manifest's integer-zero credit is inherited from the full inventory.
    """
    return _inventory(retail, selected_objects, ordered_dsos,
                      profile=CHARACTER_ONSPAWN_RESEARCH_PROFILE, onspawn_research=True)


def generate_character_onspawn_research(retail, selected_objects, ordered_dsos, directory):
    """Write four ordinary, canonical-LF research sources without native tools.

    The measurement result grants no production acceptance or match credit.
    Registered live/replay entry points separately enforce reviewed fixed pins.
    """
    manifest = inventory_character_onspawn_research(retail, selected_objects, ordered_dsos)
    return _write_follow_camera_sources(manifest, _render_sources(manifest), directory, "arm-eabi-")


def metadata_assembly(symbols):
    lines = [".syntax unified", ".thumb"]
    for s in symbols:
        name = s.name
        if not NAME.fullmatch(name) or s.st_bind not in (1, 2) or s.st_type not in (0, 1, 2):
            raise ValueError("unsupported metadata declaration")
        symbol_metadata(s)
        lines.append((".weak " if s.st_bind == 2 else ".global ") + name)
        if s.is_func:
            lines.append(f".type {name}, %function")
        elif s.is_object:
            lines.append(f".type {name}, %object")
        if s.st_other == 1:
            raise ValueError("internal visibility is unsupported by this context profile")
        if s.st_other:
            lines.append((".hidden " if s.st_other == 2 else ".protected ") + name)
        if s.is_undefined:
            if s.st_value or s.st_size:
                raise ValueError("undefined import has an absolute value/size")
            continue
        lines.append(f".thumb_set {name}, 0x{s.st_value & ~1:x}" if s.is_func and s.is_thumb
                     else f".set {name}, 0x{s.st_value:x}")
        if s.st_size:
            lines.append(f".size {name}, {s.st_size}")
    return "\n".join(lines) + "\n"


def _decode_context_rows(manifest):
    if manifest.get("context_symbol_fields") != SYMBOL_FIELDS:
        raise ValueError("unknown recorded context symbol columns")
    symbols = []
    names = set()
    for row in manifest.get("context_symbols", []):
        if not isinstance(row, list) or len(row) != len(SYMBOL_FIELDS):
            raise ValueError("invalid recorded context row")
        name, value, size, binding, kind, visibility, undefined = row
        if (not isinstance(name, str) or not NAME.fullmatch(name) or name in names
                or not isinstance(value, str) or type(size) is not int or not 0 <= size <= 0xffffffff
                or type(binding) is not int or binding not in (1, 2)
                or type(kind) is not int or kind not in (0, 1, 2)
                or type(visibility) is not int or visibility not in (0, 2, 3)
                or type(undefined) is not bool):
            raise ValueError("invalid recorded context symbol metadata")
        number = int(value, 0)
        if not 0 <= number <= 0xffffffff or hex(number) != value or (undefined and (number or size)):
            raise ValueError("invalid recorded context symbol value")
        names.add(name)
        symbols.append(Symbol(name, number, size, binding << 4 | kind, visibility,
                              0 if undefined else SHN_ABS))
    if not symbols:
        raise ValueError("recorded context is empty")
    return symbols


def _render_sources(manifest):
    refs = manifest["global_references"]
    global_source = [f'extern "C" char ref_{i}[] __asm__({json.dumps(row["name"])})'
                     + (" __attribute__((weak))" if row["symbol"]["binding"] == 2 else "") + ";"
                     for i, row in enumerate(refs)]
    global_source += ['extern "C" void seed_globals() { char* volatile sink;']
    global_source += [f"sink = ref_{i};" for i in reversed(range(len(refs)))] + ["}"]
    plt_imports = manifest["plt_imports"]
    import_source = [f'extern "C" void import_{i}() __asm__({json.dumps(row["name"])});'
                     for i, row in enumerate(plt_imports)]
    import_source += ['extern "C" void seed_imports() {']
    import_source += [f"import_{i}();" for i in range(len(plt_imports))] + ["}"]
    declarations = _decode_context_rows(manifest)
    got_names = {r["name"] for r in refs}
    sources = {"global_source": ("global-seed.cpp", "\n".join(global_source) + "\n"),
               "import_source": ("import-seed.cpp", "\n".join(import_source) + "\n"),
               "early_metadata": ("early-context.s", metadata_assembly(s for s in declarations if s.name not in got_names)),
               "late_metadata": ("late-context.s", metadata_assembly(s for s in declarations if s.name in got_names))}
    return sources


def _write_sources(manifest, sources, directory, tool_prefix):
    directory = Path(directory)
    directory.mkdir(parents=True, exist_ok=True)
    manifest["artifacts"] = {}
    for key, (filename, content) in sources.items():
        raw = content.encode("ascii")
        (directory / filename).write_bytes(raw)
        manifest["artifacts"][key] = {"path": filename, "size": len(raw), "sha256": digest(raw)}
    manifest["build_hints"] = _build_hints(tool_prefix)
    # Dense rows are metadata, not retail byte payloads; avoid expanding millions of names/fields.
    (directory / "context-manifest.json").write_text(json.dumps(manifest, separators=(",", ":")) + "\n", encoding="utf-8")
    return manifest


def _write_follow_camera_sources(manifest, sources, directory, tool_prefix):
    directory = Path(directory)
    directory.mkdir(parents=True, exist_ok=True)
    manifest["artifacts"] = {}
    for key, (filename, content) in sources.items():
        raw = content.encode("ascii")
        (directory / filename).write_bytes(raw)
        manifest["artifacts"][key] = {"path": filename, "size": len(raw), "sha256": digest(raw)}
    manifest["build_hints"] = _build_hints(tool_prefix)
    # Dense rows are metadata, not retail byte payloads; avoid expanding millions of names/fields.
    (directory / "context-manifest.json").write_bytes((json.dumps(manifest, separators=(",", ":")) + "\n").encode("utf-8"))
    return manifest


def generate_context(retail, selected_objects, ordered_dsos, directory, *, tool_prefix="arm-eabi-",
                     profile=PROFILE):
    """Write source/metadata artifacts derived from the pinned retail image."""
    if profile == FOLLOW_CAMERA_UPDATE_PROFILE and tool_prefix != "arm-eabi-":
        raise ValueError("FollowCamera requires the fixed recorded tool prefix")
    if profile == CAMERA_INIT_PROFILE and tool_prefix != "arm-eabi-":
        raise ValueError("Camera initialization requires the fixed recorded tool prefix")
    if profile == CAMERA_MANAGER_UPDATE_PROFILE and tool_prefix != "arm-eabi-":
        raise ValueError("CameraManager update requires the fixed recorded tool prefix")
    if profile == CHARACTER_ONSPAWN_PROFILE and tool_prefix != "arm-eabi-":
        raise ValueError("OnSpawn requires the fixed recorded tool prefix")
    manifest = inventory(retail, selected_objects, ordered_dsos, profile=profile)
    sources = _render_sources(manifest)
    if profile in (*LOCAL_STRING_PROFILES, APPLICATION_INSTANCE_PROFILE, DRIVING_HUD_SHOW_PROFILE, RACE_RESET_PROFILE, FOLLOW_CAMERA_UPDATE_PROFILE, CAMERA_INIT_PROFILE, CAMERA_MANAGER_UPDATE_PROFILE, CHARACTER_ONSPAWN_PROFILE):
        _, context_pin, source_pins = _profile_policy(profile)
        if manifest["context_sha256"] != context_pin or any(
                digest(content.encode("ascii")) != source_pins[key]
                for key, (_, content) in sources.items()):
            raise ValueError("live local-string context/source recipe differs from fixed pins")
    if profile == FOLLOW_CAMERA_UPDATE_PROFILE:
        return _write_follow_camera_sources(manifest, sources, directory, tool_prefix)
    if profile == CAMERA_INIT_PROFILE:
        return _write_follow_camera_sources(manifest, sources, directory, tool_prefix)
    if profile == CAMERA_MANAGER_UPDATE_PROFILE:
        return _write_follow_camera_sources(manifest, sources, directory, tool_prefix)
    if profile == CHARACTER_ONSPAWN_PROFILE:
        return _write_follow_camera_sources(manifest, sources, directory, tool_prefix)
    return _write_sources(manifest, sources, directory, tool_prefix)


def generate_recorded_context(manifest, selected_objects, ordered_dsos, directory, *, tool_prefix="arm-eabi-",
                              profile=PROFILE):
    """Replay reviewed metadata in retail-free CI, with fixed profile/source pins."""
    if profile == FOLLOW_CAMERA_UPDATE_PROFILE and tool_prefix != "arm-eabi-":
        raise ValueError("FollowCamera requires the fixed recorded tool prefix")
    if profile == CAMERA_INIT_PROFILE and tool_prefix != "arm-eabi-":
        raise ValueError("Camera initialization requires the fixed recorded tool prefix")
    if profile == CAMERA_MANAGER_UPDATE_PROFILE and tool_prefix != "arm-eabi-":
        raise ValueError("CameraManager update requires the fixed recorded tool prefix")
    if profile == CHARACTER_ONSPAWN_PROFILE and tool_prefix != "arm-eabi-":
        raise ValueError("OnSpawn requires the fixed recorded tool prefix")
    # Copy the JSON record so replay cannot mutate the caller's evidence.
    context_keys, context_pin, source_pins = _profile_policy(profile)
    manifest = json.loads(json.dumps(manifest))
    if profile == CHARACTER_ONSPAWN_PROFILE:
        from .initialized_mutable_globals import validate_descriptor, GLOBAL
        from .nobits_globals import _same_typed
        keys = set(context_keys) | {"schema_version", "profile", "retail", "selected_objects",
            "dsos", "credit", "context_sha256", "artifacts", "build_hints"}
        if (set(manifest) != keys or type(manifest.get("schema_version")) is not int
                or not _same_typed(manifest.get("credit"), {"code_bytes": 0, "data_bytes": 0, "complete_units": 0})
                or not _same_typed(manifest.get("retail"), {"name": "libGangster2.so", "sha256": RETAIL_SHA256})
                or type(manifest.get("external_globals")) is not dict
                or set(manifest["external_globals"]) != {GLOBAL}
                or not _same_typed(manifest.get("build_hints"), _build_hints("arm-eabi-"))):
            raise ValueError("recorded OnSpawn context schema differs")
        validate_descriptor(GLOBAL, manifest["external_globals"][GLOBAL])
    if profile == FOLLOW_CAMERA_UPDATE_PROFILE:
        from .nobits_globals import validate_descriptor, CAMERA_GLOBAL, CAMERA_PROFILE, _same_typed
        keys = set(context_keys) | {"schema_version", "profile", "retail", "selected_objects",
            "dsos", "credit", "context_sha256", "artifacts", "build_hints"}
        if (set(manifest) != keys or type(manifest.get("schema_version")) is not int
                or not _same_typed(manifest.get("credit"), {"code_bytes": 0, "data_bytes": 0, "complete_units": 0})
                or not _same_typed(manifest.get("retail"), {"name": "libGangster2.so", "sha256": RETAIL_SHA256})
                or set(manifest.get("external_globals", {})) != {CAMERA_GLOBAL}):
            raise ValueError("recorded FollowCamera update context schema differs")
        validate_descriptor(CAMERA_GLOBAL, manifest["external_globals"][CAMERA_GLOBAL], profile=CAMERA_PROFILE)
    if profile == CAMERA_INIT_PROFILE:
        from .nobits_globals import validate_descriptor, CAMERA_GLOBAL, CAMERA_PROFILE, _same_typed
        keys = set(context_keys) | {"schema_version", "profile", "retail", "selected_objects",
            "dsos", "credit", "context_sha256", "artifacts", "build_hints"}
        if (set(manifest) != keys or type(manifest.get("schema_version")) is not int
                or not _same_typed(manifest.get("credit"), {"code_bytes": 0, "data_bytes": 0, "complete_units": 0})
                or not _same_typed(manifest.get("retail"), {"name": "libGangster2.so", "sha256": RETAIL_SHA256})
                or set(manifest.get("external_globals", {})) != {CAMERA_GLOBAL}):
            raise ValueError("recorded Camera initialization context schema differs")
        validate_descriptor(CAMERA_GLOBAL, manifest["external_globals"][CAMERA_GLOBAL], profile=CAMERA_PROFILE)
    if profile == CAMERA_MANAGER_UPDATE_PROFILE:
        from .nobits_globals import validate_descriptor, PLAYER_GLOBAL, PLAYER_PROFILE, _same_typed
        keys = set(context_keys) | {"schema_version", "profile", "retail", "selected_objects",
            "dsos", "credit", "context_sha256", "artifacts", "build_hints"}
        if (set(manifest) != keys or type(manifest.get("schema_version")) is not int
                or not _same_typed(manifest.get("credit"), {"code_bytes": 0, "data_bytes": 0, "complete_units": 0})
                or not _same_typed(manifest.get("retail"), {"name": "libGangster2.so", "sha256": RETAIL_SHA256})
                or set(manifest.get("external_globals", {})) != {PLAYER_GLOBAL}):
            raise ValueError("recorded CameraManager update context schema differs")
        validate_descriptor(PLAYER_GLOBAL, manifest["external_globals"][PLAYER_GLOBAL], profile=PLAYER_PROFILE)
    if profile == RACE_RESET_PROFILE:
        from .nobits_globals import validate_descriptor, PLAYER_GLOBAL, PLAYER_PROFILE, _same_typed
        keys = set(context_keys) | {"schema_version", "profile", "retail", "selected_objects",
            "dsos", "credit", "context_sha256", "artifacts", "build_hints"}
        if (set(manifest) != keys or type(manifest.get("schema_version")) is not int
                or not _same_typed(manifest.get("credit"), {"code_bytes": 0, "data_bytes": 0, "complete_units": 0})
                or not _same_typed(manifest.get("retail"), {"name": "libGangster2.so", "sha256": RETAIL_SHA256})
                or set(manifest.get("external_globals", {})) != {PLAYER_GLOBAL}):
            raise ValueError("recorded Race context schema differs")
        validate_descriptor(PLAYER_GLOBAL, manifest["external_globals"][PLAYER_GLOBAL], profile=PLAYER_PROFILE)
    if profile == DRIVING_HUD_SHOW_PROFILE:
        from .nobits_globals import validate_descriptor, PLAYER_GLOBAL, PLAYER_PROFILE, _same_typed
        keys = set(context_keys) | {"schema_version", "profile", "retail", "selected_objects",
            "dsos", "credit", "context_sha256", "artifacts", "build_hints"}
        if (set(manifest) != keys or type(manifest.get("schema_version")) is not int
                or not _same_typed(manifest.get("credit"), {"code_bytes": 0, "data_bytes": 0, "complete_units": 0})
                or not _same_typed(manifest.get("retail"), {"name": "libGangster2.so", "sha256": RETAIL_SHA256})
                or set(manifest.get("external_globals", {})) != {PLAYER_GLOBAL}):
            raise ValueError("recorded Driving context schema differs")
        validate_descriptor(PLAYER_GLOBAL, manifest["external_globals"][PLAYER_GLOBAL], profile=PLAYER_PROFILE)
    if (manifest.get("schema_version") != 1 or manifest.get("profile") != profile
            or manifest.get("retail", {}).get("sha256") != RETAIL_SHA256
            or manifest.get("credit") != {"code_bytes": 0, "data_bytes": 0, "complete_units": 0}):
        raise ValueError("unknown or unpinned recorded context profile")
    if profile in LOCAL_STRING_PROFILES:
        _, _, _, descriptors = _local_string_specs(profile)
        keys = set(context_keys) | {"schema_version", "profile", "retail", "selected_objects",
            "dsos", "credit", "context_sha256", "artifacts", "build_hints"}
        if (set(manifest) != keys or manifest.get("local_strings") != descriptors
                or json.dumps(manifest.get("credit"), sort_keys=True) !=
                   json.dumps({"code_bytes": 0, "data_bytes": 0, "complete_units": 0}, sort_keys=True)):
            raise ValueError("recorded local-string schema/descriptor differs")
    if profile == APPLICATION_INSTANCE_PROFILE:
        from .nobits_globals import validate_descriptor
        keys = set(context_keys) | {"schema_version", "profile", "retail", "selected_objects",
            "dsos", "credit", "context_sha256", "artifacts", "build_hints"}
        if (set(manifest) != keys or set(manifest.get("external_globals", {})) != {"gApplication"}
                or json.dumps(manifest.get("credit"), sort_keys=True) !=
                   json.dumps({"code_bytes": 0, "data_bytes": 0, "complete_units": 0}, sort_keys=True)):
            raise ValueError("recorded singleton context schema differs")
        validate_descriptor("gApplication", manifest["external_globals"]["gApplication"])
    for table, fields in TABLE_PINS.items():
        if any(manifest.get(table, {}).get(key) != value for key, value in fields.items()):
            raise ValueError("recorded GOT/PLT profile differs from fixed evidence")
    if (manifest.get("context_sha256") != context_pin
            or context_digest(manifest, profile=profile) != context_pin):
        raise ValueError("recorded context metadata differs from fixed profile digest")
    hints = manifest.get("build_hints")
    if not isinstance(hints, dict) or hints != _build_hints(hints.get("tool_prefix")):
        raise ValueError("recorded build hints contain unsupported flags/options")
    selected_objects = [_coerce_elf(obj) for obj in selected_objects]
    if profile == CHARACTER_ONSPAWN_PROFILE:
        from .character_onspawn_calls import validate_object, SELECTED, EXTERNAL_FUNCTIONS
        from .project import select
        if (len(selected_objects) != 1 or Path(selected_objects[0].path).name != "character-onspawn.o"
                or not _same_typed(manifest.get("selected_objects"), [{
                    "name": "character-onspawn.o", "sha256": digest(selected_objects[0].data),
                    "definitions": [SELECTED]}])):
            raise ValueError("OnSpawn replay selected object/basename differs")
        validate_object(selected_objects[0], [select(selected_objects[0], SELECTED, kind="code")],
                        EXTERNAL_FUNCTIONS, manifest["external_globals"])
    if profile == FOLLOW_CAMERA_UPDATE_PROFILE:
        from .follow_camera_update_calls import validate_object, SELECTED, EXTERNAL_FUNCTIONS
        from .project import select
        if (len(selected_objects) != 1 or Path(selected_objects[0].path).name != "follow-camera-update.o"
                or not _same_typed(manifest.get("selected_objects"), [{
                    "name": "follow-camera-update.o", "sha256": digest(selected_objects[0].data),
                    "definitions": [SELECTED]}])):
            raise ValueError("FollowCamera update replay selected object/basename differs")
        validate_object(selected_objects[0], [select(selected_objects[0], SELECTED, kind="code")],
                        EXTERNAL_FUNCTIONS, manifest["external_globals"])
    if profile == CAMERA_INIT_PROFILE:
        from .camera_init_calls import validate_object, SELECTED, EXTERNAL_FUNCTIONS
        from .project import select
        if (len(selected_objects) != 1 or Path(selected_objects[0].path).name != "camera-init.o"
                or not _same_typed(manifest.get("selected_objects"), [{
                    "name": "camera-init.o", "sha256": digest(selected_objects[0].data),
                    "definitions": [SELECTED]}])):
            raise ValueError("Camera initialization replay selected object/basename differs")
        validate_object(selected_objects[0], [select(selected_objects[0], SELECTED, kind="code")],
                        EXTERNAL_FUNCTIONS, manifest["external_globals"])
    if profile == CAMERA_MANAGER_UPDATE_PROFILE:
        from .camera_manager_update_calls import validate_object, SELECTED, EXTERNAL_FUNCTIONS
        from .project import select
        if (len(selected_objects) != 1 or Path(selected_objects[0].path).name != "camera-manager-update.o"
                or not _same_typed(manifest.get("selected_objects"), [{
                    "name": "camera-manager-update.o", "sha256": digest(selected_objects[0].data),
                    "definitions": [SELECTED]}])):
            raise ValueError("CameraManager update replay selected object/basename differs")
        validate_object(selected_objects[0], [select(selected_objects[0], SELECTED, kind="code")],
                        EXTERNAL_FUNCTIONS, manifest["external_globals"])
    if profile == RACE_RESET_PROFILE:
        from .race_reset_calls import validate_object, SELECTED, EXTERNAL_FUNCTIONS
        from .project import select
        if (len(selected_objects) != 1 or Path(selected_objects[0].path).name != "race-reset.o"
                or not _same_typed(manifest.get("selected_objects"), [{
                    "name": "race-reset.o", "sha256": digest(selected_objects[0].data),
                    "definitions": [SELECTED]}])):
            raise ValueError("Race replay selected object/basename differs")
        validate_object(selected_objects[0], [select(selected_objects[0], SELECTED, kind="code")],
                        EXTERNAL_FUNCTIONS, manifest["external_globals"])
    if profile == DRIVING_HUD_SHOW_PROFILE:
        from .driving_hud_show_calls import validate_object, SELECTED, EXTERNAL_FUNCTIONS
        from .project import select
        if (len(selected_objects) != 1 or Path(selected_objects[0].path).name != "driving-hud-show.o"
                or not _same_typed(manifest.get("selected_objects"), [{
                    "name": "driving-hud-show.o", "sha256": digest(selected_objects[0].data),
                    "definitions": [SELECTED]}])):
            raise ValueError("Driving replay selected object/basename differs")
        validate_object(selected_objects[0], [select(selected_objects[0], SELECTED, kind="code")],
                        EXTERNAL_FUNCTIONS, manifest["external_globals"])
    if profile == APPLICATION_INSTANCE_PROFILE:
        from .application_instance_calls import validate_object
        from .project import select
        if len(selected_objects) != 1:
            raise ValueError("singleton replay requires exactly one selected object")
        validate_object(selected_objects[0], [select(selected_objects[0],
            "_ZN11Application11GetInstanceEv", kind="code")], {}, manifest["external_globals"])
    if profile in LOCAL_STRING_PROFILES:
        _validate_local_string_object(selected_objects, profile=profile)
    if not selected_objects or len(selected_objects) != len(manifest.get("selected_objects", [])):
        raise ValueError("recorded selected object list differs")
    definitions = set()
    for elf, record in zip(selected_objects, manifest["selected_objects"]):
        _elf_identity(elf, ET_REL)
        names = [s.name for s in elf.defined_symbols(".symtab") if s.st_bind > 0]
        if (digest(elf.data) != record["sha256"] or names != record["definitions"]
                or len(set(names)) != len(names) or definitions.intersection(names)):
            raise ValueError("recorded selected object hash/definitions differ")
        definitions.update(names)
    ordered_dsos = [_coerce_elf(dso) for dso in ordered_dsos]
    if len(ordered_dsos) != len(DSO_PINS) or len(manifest.get("dsos", [])) != len(DSO_PINS):
        raise ValueError("recorded DSO list differs")
    for elf, record, (name, expected) in zip(ordered_dsos, manifest["dsos"], DSO_PINS):
        _elf_identity(elf, ET_DYN, expected, eabi_versions=(4, 5))
        if elf.soname() != name or record != {"name": name, "sha256": expected, "size": len(elf.data)}:
            raise ValueError("recorded DSO identity/order differs")
        if profile == CHARACTER_ONSPAWN_PROFILE and not _same_typed(
                record, {"name": name, "sha256": expected, "size": len(elf.data)}):
            raise ValueError("recorded OnSpawn DSO metadata types differ")
    declarations = _decode_context_rows(manifest)
    if definitions.intersection(s.name for s in declarations):
        raise ValueError("recorded context would replace a compiled definition")
    sources = _render_sources(manifest)
    if set(manifest.get("artifacts", {})) != set(source_pins):
        raise ValueError("recorded source artifact set differs")
    for key, (filename, text) in sources.items():
        raw = text.encode("ascii")
        expected = {"path": filename, "size": len(raw), "sha256": source_pins[key]}
        if digest(raw) != source_pins[key] or manifest["artifacts"][key] != expected:
            raise ValueError("recorded source differs from pinned context recipe")
        if profile == CHARACTER_ONSPAWN_PROFILE and not _same_typed(manifest["artifacts"][key], expected):
            raise ValueError("recorded OnSpawn source artifact types differ")
    if profile == FOLLOW_CAMERA_UPDATE_PROFILE:
        return _write_follow_camera_sources(manifest, sources, directory, tool_prefix)
    if profile == CAMERA_INIT_PROFILE:
        return _write_follow_camera_sources(manifest, sources, directory, tool_prefix)
    if profile == CAMERA_MANAGER_UPDATE_PROFILE:
        return _write_follow_camera_sources(manifest, sources, directory, tool_prefix)
    if profile == CHARACTER_ONSPAWN_PROFILE:
        return _write_follow_camera_sources(manifest, sources, directory, tool_prefix)
    return _write_sources(manifest, sources, directory, tool_prefix)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    inputs = parser.add_mutually_exclusive_group(required=True)
    inputs.add_argument("--retail", type=Path)
    inputs.add_argument("--recorded-manifest", type=Path)
    parser.add_argument("--selected", action="append", required=True, type=Path)
    parser.add_argument("--dso", action="append", required=True, type=Path)
    parser.add_argument("--output", required=True, type=Path)
    parser.add_argument("--tool-prefix", default="arm-eabi-", help="recorded hint only; never executed here")
    args = parser.parse_args(argv)
    if args.retail:
        manifest = generate_context(args.retail, args.selected, args.dso, args.output, tool_prefix=args.tool_prefix)
    else:
        record = json.loads(args.recorded_manifest.read_text(encoding="utf-8"))
        manifest = generate_recorded_context(record, args.selected, args.dso, args.output, tool_prefix=args.tool_prefix)
    print(f"Generated {manifest['profile']} context: {len(manifest['global_references'])} global slots, "
          f"{len(manifest['plt_imports'])} PLT imports; zero match credit")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
