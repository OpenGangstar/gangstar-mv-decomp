"""Closed original-object and profile contract for LevelObject::dropSceneNode."""
import json
import re
import struct

from .elf import EM_ARM, ET_REL
from .initialized_mutable_globals import GLOBAL, describe_global, validate_descriptor
from .nobits_globals import _same_typed
from .project import ROOT, assert_relocation_free, digest, relocations, select, symbol_bytes

MODE = "miami_levelobject_drop_scene_node_v1"
PROFILE = "miami-levelobject-drop-scene-node-v1"
UNIT = "level-object-drop-scene-node"
TARGET = "_ZN11LevelObject13dropSceneNodeEv"
SOURCE = "src/game/world/LevelObjectDropSceneNode.cpp"
CONTEXT = f"config/android-arm-{UNIT}-context.json"
SOURCE_SHA256 = "2b6c3358474a1f85f0a48967e81683829308366fa84dfba5605ab7cc2e41f942"
CONTEXT_SHA256 = "814de7db4e104f1c844c5fa632202f80ac1cd58210eca2d7d3f9c60067efc14f"
SEMANTIC_SHA256 = "4d6ddd1e5d24cf53dd85c51226c5ece55ec1599cc3e20fd7c9879f858c0f9696"
RETAIL_SHA256 = "ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21"
SELECTED_SHA256 = "a13687128b9aa9e461230e3cf905764ee4e8d5e01fa60a39da873ae462c686fa"
OBJECT_SHA256 = "d64618f05c84aceef863183a405966ca77b09eefe505dbadc7f31629d66de79e"
START, SIZE = 0x2a1df4, 100
INPUT = ".text." + TARGET
OUTPUT = ".level_object_drop"
OBJECT_NAME = UNIT + ".o"
GOT_NAME = "_GLOBAL_OFFSET_TABLE_"
SYMBOLS = {TARGET: {"kind": "code", "address": hex(START + 1)}}
CREDIT = {"code_bytes": 0, "data_bytes": 0, "complete_units": 0}
REQUIRED_FLAGS = ["-O2", "-march=armv5te", "-mthumb", "-fPIC", "-ffunction-sections",
                  "-fdata-sections", "-fno-exceptions", "-fno-unwind-tables",
                  "-fno-asynchronous-unwind-tables", "-mtune=xscale", "-fno-strict-aliasing"]
EXTERNAL_FUNCTIONS = {
    "_ZN11LevelObject13showHighlightEi": {
        "address": "0x2a1cd1", "size": 292,
        "sha256": "2578e794abe5802fe0d96ea06dca67392ae35ef98f4d60b04c215c192f88950c",
    },
    "_ZN16SceneNodeManager11getInstanceEv": {
        "address": "0x2b3929", "size": 84,
        "sha256": "69b92d406b5b858c094f931aa370f7c555774444b4917c1cf0ec6c287cdb4b6c",
    },
    "_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE": {
        "address": "0x2b3451", "size": 228,
        "sha256": "ffebcc9464606b8b95cb5ccfd64861fda6b39b1eba307d589b9a2abdc45422f1",
    },
}
CALLS = tuple(zip((48, 62, 76), EXTERNAL_FUNCTIONS))
ROLES = tuple((offset, 10, name, -4) for offset, name in CALLS) + (
    (92, 25, GOT_NAME, 80), (96, 26, GLOBAL, 0),
)
MAPPING = re.compile(r"\$([atd])(?:\..*)?\Z")


def require(condition, message):
    if not condition:
        raise ValueError(message)


def section_bytes(elf, section):
    start, size = section.sh_offset, section.sh_size
    require(not section.is_nobits and start >= 0 and 0 <= size <= len(elf.data) - start,
            f"{section.name}: invalid file-backed section")
    return elf.data[start:start + size]


def mappings(elf, section):
    rows = []
    for symbol in elf.symbols:
        match = MAPPING.fullmatch(symbol.name)
        if match and symbol.st_shndx == section.index:
            require((symbol.table, symbol.st_size, symbol.st_info, symbol.st_other) == (".symtab", 0, 0, 0),
                    "LevelObject mapping symbol metadata differs")
            rows.append((symbol.st_value - section.sh_addr, match[1]))
    return sorted(rows)


def thumb_bl(data, offset, start):
    high, low = struct.unpack_from("<HH", data, offset)
    require(high & 0xf800 == 0xf000 and low & 0xf800 == 0xf800, "LevelObject expected a Thumb BL pair")
    delta = ((high & 0x7ff) << 12) | ((low & 0x7ff) << 1)
    if delta & (1 << 22):
        delta -= 1 << 23
    return start + offset + 4 + delta


def validate_roles(data, sites, symbols, selected_section):
    require(len(sites) == len(ROLES), "LevelObject requires five and only five original relocations")
    for site, (offset, kind, name, addend) in zip(sites, ROLES, strict=True):
        require((site.section, site.symbol_table, site.target_section, site.location, site.type_id,
                 site.addend, site.overlap_width) ==
                (".rel" + INPUT, ".symtab", selected_section, offset, kind, None, 4)
                and 0 < site.symbol_index < len(symbols), "LevelObject original REL role differs")
        symbol = symbols[site.symbol_index]
        require((symbol.name, symbol.st_value, symbol.st_size, symbol.st_info,
                 symbol.st_other, symbol.st_shndx) == (name, 0, 0, 0x10, 0, 0)
                and sum(s.name == name for s in symbols) == 1,
                "LevelObject expected a unique undefined global relocation symbol")
        if kind == 10:
            require(thumb_bl(data, offset, 0) - offset - 4 == addend,
                    "LevelObject original Thumb call addend differs")
        else:
            require(struct.unpack_from("<i", data, offset)[0] == addend,
                    "LevelObject original GOT literal addend differs")


def validate_object(elf, functions, globals_):
    require(_same_typed(functions, EXTERNAL_FUNCTIONS), "LevelObject native helper bindings differ")
    require(type(globals_) is dict and set(globals_) == {GLOBAL}, "LevelObject mutable storage binding differs")
    validate_descriptor(GLOBAL, globals_[GLOBAL])
    require((elf.e_type, elf.e_machine, elf.e_flags) == (ET_REL, EM_ARM, 0x05000000),
            "LevelObject requires original ARM EABI5 compiler object")
    require(len(elf.sections) == 12 and [s.index for s in elf.sections] == list(range(12)),
            "LevelObject compiler section inventory differs")
    text = elf.sections[4]
    rel = elf.sections[5]
    symtab = elf.sections[10]
    require((text.name, text.sh_type, text.sh_flags, text.sh_addr, text.sh_size, text.sh_addralign) ==
            (INPUT, 1, 6, 0, SIZE, 4) and
            (rel.name, rel.sh_type, rel.sh_flags, rel.sh_size, rel.sh_link,
             rel.sh_info, rel.sh_entsize) == (".rel" + INPUT, 9, 0, 40, 10, 4, 8)
            and (symtab.name, symtab.sh_type, symtab.sh_size, symtab.sh_entsize) == (".symtab", 2, 288, 16),
            "LevelObject compiler section or original relocation table differs")
    require(all(s.index == 4 or not (s.is_alloc and s.sh_size) for s in elf.sections),
            "LevelObject compiler object contains unexpected allocated payload")
    table = [s for s in elf.symbols if s.table == ".symtab"]
    public = [s for s in table if s.st_bind and not s.is_undefined]
    require(len(table) == 18 and len(public) == 1 and
            (public[0].name, public[0].st_value, public[0].st_size, public[0].st_info,
             public[0].st_other, public[0].st_shndx) == (TARGET, 1, SIZE, 0x12, 0, 4),
            "LevelObject original selected symbol metadata differs")
    require(mappings(elf, text) == [(0, "t"), (92, "d")], "LevelObject original Thumb/literal mapping differs")
    data = section_bytes(elf, text)
    validate_roles(data, list(relocations(elf)), table, text.index)
    require(digest(elf.data) == OBJECT_SHA256, "LevelObject exact compiler object hash differs")


def read_manifest(spec):
    expected = {"source": SOURCE, "flags": REQUIRED_FLAGS, "symbols": SYMBOLS,
                "external_functions": EXTERNAL_FUNCTIONS, "verification_mode": MODE,
                "context": CONTEXT, "context_sha256": CONTEXT_SHA256}
    require(set(spec) == set(expected) | {"external_globals"} and
            all(_same_typed(spec.get(key), value) for key, value in expected.items()),
            "LevelObject verification configuration differs")
    raw = (ROOT / CONTEXT).read_bytes()
    require(digest(raw) == CONTEXT_SHA256 and digest((ROOT / SOURCE).read_bytes()) == SOURCE_SHA256,
            "LevelObject pinned context/source bytes differ")
    manifest = json.loads(raw)
    require(_same_typed(manifest["external_globals"], spec.get("external_globals")),
            "LevelObject manifest disagrees with configured mutable storage")
    return manifest


def check_record(spec, record, bindings):
    expected = {"verification": "got_linked_code", "external_functions": bindings,
                "external_globals": spec["external_globals"], "context_sha256": CONTEXT_SHA256,
                "context_profile": PROFILE, "origin": "game", "section": ".text",
                "size": SIZE, "sha256": SELECTED_SHA256}
    require(_same_typed(record, expected), "LevelObject verification evidence differs")


def validate_retail(retail, manifest):
    require(digest(retail.data) == RETAIL_SHA256, "LevelObject requires the pinned retail ELF")
    selected = select(retail, TARGET, START + 1, kind="code")
    assert_relocation_free(retail, selected)
    require(selected.st_size == SIZE and digest(symbol_bytes(retail, selected)) == SELECTED_SHA256,
            "LevelObject original retail code differs")
    require(_same_typed(manifest.get("external_globals"), {GLOBAL: describe_global(retail, GLOBAL)}),
            "LevelObject mutable retail storage descriptor differs")
    from .thumb_calls import retail_bindings
    retail_bindings(retail, {"symbols": SYMBOLS, "external_functions": EXTERNAL_FUNCTIONS})
    slot = 0x655d7c
    window = [r for r in relocations(retail) if r.type_id and r.location < slot + 4
              and slot < r.location + r.overlap_width]
    require(retail.read_at(slot, 4) == struct.pack("<I", 0x3e93f9) and len(window) == 1 and
            (window[0].location, window[0].type_id, window[0].symbol_index, window[0].overlap_width) ==
            (slot, 23, 0, 4), "LevelObject native visibility vtable slot differs")
