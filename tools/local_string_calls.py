"""Object-only proof for observed SpawnPoint/Vehicle GOTPC/GOTOFF callers.

This applies no relocations and grants no code, data or complete-unit credit.
Retail dependency pins, full GOT context, linked input/pool provenance and
complete linked bytes require independent later verification. Compiler .L
labels need not survive that separate normal link.
"""

from dataclasses import dataclass, replace
import struct

from .elf import EM_ARM, ET_REL, SHT_REL
from .project import address, digest, relocations, symbol_bytes
from . import thumb_calls

PROFILE = "spawnpoint_read_local_string_v1"
SELECTED = "_ZN7Structs10SpawnPoint4ReadER10DataStream"
BASIC = "_ZN7Structs15GameObjectBasic4ReadER10DataStream"
READ_INT = "_ZN10DataStream7ReadIntEv"
ALLOC = "_Z11CustomAllocjPKcii"
GOT = "_GLOBAL_OFFSET_TABLE_"
POOL = ".rodata.str1.4"
POOL_SHA256 = "c8b53f739d89228141b9959554b31443e9b516f2437b609df48c0fd9af06fa48"
OBJECT_BYTES = bytes.fromhex(
    "f8b50f1c051cfff7feff381cfff7feff2864381cfff7feff124c13499b227c446864"
    "0223800061185200fff7feff6b6c061ca864002b0bdd002400e0ae6c381cfff7feff"
    "a30098516b6c0134a342f5dc381cfff7feffe864381cfff7feff2865f8bdc046"
    "4200000000000000"
)
FUNCTION_PINS = {
    BASIC: {"address": "0x29db55", "size": 108,
            "sha256": "a8649fb5b8cb26fc4658ba58cd9be7e7fe56b3f1c522fba4b80f8ba53c9bc267"},
    READ_INT: {"address": "0x369665", "size": 62,
               "sha256": "f8f89ac30a827f652a271bb4ffbf49c023bf9193fcc5156956efc796f577d809"},
    ALLOC: {"address": "0x281521", "size": 72,
            "sha256": "93c341945f8d5299c85dfa9a5f7a7b09516b81955bf1ae2f19ea8a19d7d7bdbd"},
}
ROLES = ((6, 10, BASIC, -4), (12, 10, READ_INT, -4), (20, 10, READ_INT, -4),
         (42, 10, ALLOC, -4), (64, 10, READ_INT, -4), (82, 10, READ_INT, -4),
         (90, 10, READ_INT, -4), (100, 25, GOT, 66), (104, 24, ".LC0", 0))

VEHICLE_PROFILE = "vehicle_read_local_string_v1"
VEHICLE_SELECTED = "_ZN7Structs7Vehicle4ReadER10DataStream"
VEHICLE_POOL_SHA256 = "f2719aaeab02e2aeee2dd645b0a5bd7482879d8763a373acdcaa37a7a499fa5c"
VEHICLE_STRING_SHA256 = "233e86efdd3ed06b194f37d10c2290f99db9ee2d9401f7b57ef47404b5cb1632"
VEHICLE_OBJECT_BYTES = bytes.fromhex(
    "f8b50d1c041cfff7feff281cfff7feff2064281cfff7feff6064281cfff7feff"
    "a064281cfff7feffe064281cfff7feff2065281cfff7feff6065281cfff7feff"
    "a065281cfff7feffe065281cfff7feff2066281cfff7feff5b4e5c4960667e44"
    "022380007118c222fff7feff636e071ca066002b0bdd002600e0a76e281cfff7"
    "feffb300d851636e0136b342f5dc281cfff7feffe066281cfff7feff2067281c"
    "fff7feff6067281cfff7feffa067281cfff7feffe067281cfff7feff8023e050"
    "281cfff7feff8423e050281cfff7feff8823e050281cfff7feff8c23e050281c"
    "fff7feff9023e050281cfff7feff9423e050281cfff7feff9823e054281cfff7"
    "feff9c23e050281cfff7feffa023e050281cfff7feffa423e050281cfff7feff"
    "a823e050281cfff7feffac23e050281cfff7feffb023e050281cfff7feffb423"
    "e050281cfff7feffb823e050281cfff7feffbc23e050281cfff7feffc023e050"
    "281cfff7feffc423e050281cfff7feffc823e050281cfff7feffcc23e050281c"
    "fff7feffd023e050281cfff7feffd423e050281cfff7feffd823e050281cfff7"
    "feffdc23e050281cfff7feffe023e050281cfff7feffe423e050281cfff7feff"
    "e823e050f8bdc0466601000000000000"
)
VEHICLE_FUNCTION_PINS = {
    "_ZN7Structs15GameObjectBasic4ReadER10DataStream": {
        "address": "0x29db55",
        "size": 108,
        "sha256": "a8649fb5b8cb26fc4658ba58cd9be7e7fe56b3f1c522fba4b80f8ba53c9bc267"
    },
    "_ZN10DataStream7ReadIntEv": {
        "address": "0x369665",
        "size": 62,
        "sha256": "f8f89ac30a827f652a271bb4ffbf49c023bf9193fcc5156956efc796f577d809"
    },
    "_ZN10DataStream9ReadFloatEv": {
        "address": "0x3696a5",
        "size": 58,
        "sha256": "b7763af7fa366624737897674fe0554125623697976ca3aea8cbd4cd72b37d72"
    },
    "_ZN10DataStream11ReadBooleanEv": {
        "address": "0x36993d",
        "size": 16,
        "sha256": "97c922b19bc5be70879bbbb13acc5f70173c2f79d9b148b6c0c4aec6df19bd0a"
    },
    "_ZN10DataStream21ReadAndAllocateStringEv": {
        "address": "0x3698d5",
        "size": 72,
        "sha256": "273e2d21c9c0cfc68d103119a448d1632362677add2483443c77642b7b6709c8"
    },
    "_Z11CustomAllocjPKcii": {
        "address": "0x281521",
        "size": 72,
        "sha256": "93c341945f8d5299c85dfa9a5f7a7b09516b81955bf1ae2f19ea8a19d7d7bdbd"
    }
}
VEHICLE_ROLES = (
    (6, 10, '_ZN7Structs15GameObjectBasic4ReadER10DataStream', -4),
    (12, 10, '_ZN10DataStream7ReadIntEv', -4),
    (20, 10, '_ZN10DataStream7ReadIntEv', -4),
    (28, 10, '_ZN10DataStream7ReadIntEv', -4),
    (36, 10, '_ZN10DataStream9ReadFloatEv', -4),
    (44, 10, '_ZN10DataStream7ReadIntEv', -4),
    (52, 10, '_ZN10DataStream7ReadIntEv', -4),
    (60, 10, '_ZN10DataStream7ReadIntEv', -4),
    (68, 10, '_ZN10DataStream7ReadIntEv', -4),
    (76, 10, '_ZN10DataStream7ReadIntEv', -4),
    (84, 10, '_ZN10DataStream7ReadIntEv', -4),
    (104, 10, '_Z11CustomAllocjPKcii', -4),
    (126, 10, '_ZN10DataStream7ReadIntEv', -4),
    (144, 10, '_ZN10DataStream7ReadIntEv', -4),
    (152, 10, '_ZN10DataStream7ReadIntEv', -4),
    (160, 10, '_ZN10DataStream9ReadFloatEv', -4),
    (168, 10, '_ZN10DataStream9ReadFloatEv', -4),
    (176, 10, '_ZN10DataStream7ReadIntEv', -4),
    (184, 10, '_ZN10DataStream9ReadFloatEv', -4),
    (194, 10, '_ZN10DataStream7ReadIntEv', -4),
    (204, 10, '_ZN10DataStream7ReadIntEv', -4),
    (214, 10, '_ZN10DataStream21ReadAndAllocateStringEv', -4),
    (224, 10, '_ZN10DataStream7ReadIntEv', -4),
    (234, 10, '_ZN10DataStream7ReadIntEv', -4),
    (244, 10, '_ZN10DataStream11ReadBooleanEv', -4),
    (254, 10, '_ZN10DataStream7ReadIntEv', -4),
    (264, 10, '_ZN10DataStream7ReadIntEv', -4),
    (274, 10, '_ZN10DataStream7ReadIntEv', -4),
    (284, 10, '_ZN10DataStream7ReadIntEv', -4),
    (294, 10, '_ZN10DataStream7ReadIntEv', -4),
    (304, 10, '_ZN10DataStream7ReadIntEv', -4),
    (314, 10, '_ZN10DataStream7ReadIntEv', -4),
    (324, 10, '_ZN10DataStream21ReadAndAllocateStringEv', -4),
    (334, 10, '_ZN10DataStream7ReadIntEv', -4),
    (344, 10, '_ZN10DataStream9ReadFloatEv', -4),
    (354, 10, '_ZN10DataStream9ReadFloatEv', -4),
    (364, 10, '_ZN10DataStream9ReadFloatEv', -4),
    (374, 10, '_ZN10DataStream9ReadFloatEv', -4),
    (384, 10, '_ZN10DataStream9ReadFloatEv', -4),
    (394, 10, '_ZN10DataStream9ReadFloatEv', -4),
    (404, 10, '_ZN10DataStream9ReadFloatEv', -4),
    (414, 10, '_ZN10DataStream9ReadFloatEv', -4),
    (424, 10, '_ZN10DataStream7ReadIntEv', -4),
    (434, 10, '_ZN10DataStream7ReadIntEv', -4),
    (444, 10, '_ZN10DataStream7ReadIntEv', -4),
    (456, 25, '_GLOBAL_OFFSET_TABLE_', 358),
    (460, 24, '.LC0', 0),
)

@dataclass(frozen=True)
class _ObjectProfile:
    name: str
    code: bytes
    roles: tuple
    function_records: tuple
    pool_size: int
    pool_sha256: str
    string_size: int
    string_sha256: str
    padding: bytes
    load_offsets: tuple
    load_registers: tuple
    add_pc_offset: int
    add_pc_opcode: int
    combine_offset: int
    combine_opcode: int

    def function_pins(self):
        return {name: {"address": address_, "size": size, "sha256": hash_}
                for name, address_, size, hash_ in self.function_records}

    @property
    def literal_offsets(self):
        return tuple(role[0] for role in self.roles[-2:])

    @property
    def call_count(self):
        return len(self.roles) - 2


def _function_records(pins):
    return tuple((name, p["address"], p["size"], p["sha256"]) for name, p in pins.items())


_SPAWN = _ObjectProfile(SELECTED, OBJECT_BYTES, ROLES, _function_records(FUNCTION_PINS),
    76, POOL_SHA256, 76, POOL_SHA256, b"", (24, 26), (4, 1), 30, 0x447c, 38, 0x1861)
_VEHICLE = _ObjectProfile(VEHICLE_SELECTED, VEHICLE_OBJECT_BYTES, VEHICLE_ROLES,
    _function_records(VEHICLE_FUNCTION_PINS), 68, VEHICLE_POOL_SHA256, 66,
    VEHICLE_STRING_SHA256, b"\0\0", (88, 90), (6, 1), 94, 0x447e, 100, 0x1871)


def _registered_profile(profile):
    if profile == PROFILE:
        return _SPAWN
    if profile == VEHICLE_PROFILE:
        return _VEHICLE
    raise ValueError("unsupported local-string object profile")


def _consumers(shape):
    code = shape.code
    pcs = []
    for offset, register, literal in zip(shape.load_offsets, shape.load_registers,
                                         shape.literal_offsets):
        instruction = struct.unpack_from("<H", code, offset)[0]
        pc = (offset + 4) & ~3
        _require(instruction & 0xf800 == 0x4800 and (instruction >> 8) & 7 == register
                 and pc + (instruction & 255) * 4 == literal, "literal-load consumer differs")
        pcs.append(pc)
    pc = shape.add_pc_offset + 4  # ADD-PC is unaligned; only LDR PCs align.
    _require(struct.unpack_from("<H", code, shape.add_pc_offset)[0] == shape.add_pc_opcode
             and struct.unpack_from("<H", code, shape.combine_offset)[0] == shape.combine_opcode
             and struct.unpack_from("<II", code, shape.literal_offsets[0]) ==
                 (shape.literal_offsets[0] - pc, 0), "literal addends/register consumers differ")
    return pc, pcs


def _require(condition, message):
    if not condition:
        raise ValueError(message)


def _one(items, message):
    items = list(items)
    _require(len(items) == 1, message)
    return items[0]


def _span(elf, section):
    _require(0 <= section.sh_offset <= section.sh_offset + section.sh_size <= len(elf.data),
             "truncated object section")
    return elf.data[section.sh_offset:section.sh_offset + section.sh_size]


def _validate_object(elf, symbols, external_functions, profile):
    shape = _registered_profile(profile)
    size = len(shape.code)
    literal_offset = shape.literal_offsets[0]
    pins = shape.function_pins()
    _require(elf.e_type == ET_REL and elf.e_machine == EM_ARM
             and elf.e_flags == 0x05000000, "unsupported local-string profile or ELF header")
    _require(all(s.index == i for i, s in enumerate(elf.sections)),
             "section indices are not canonical")
    symbols = list(symbols)
    _require(len(symbols) == 1 and symbols[0].name == shape.name,
             "local-string profile selects only its registered reader")
    symbol = symbols[0]
    table = [s for s in elf.symbols if s.table == ".symtab"]
    _require(len(table) == len(elf.symbols), "unexpected object symbol table")
    _require(sum(s.sh_type == 2 for s in elf.sections) == 1
             and not any(s.sh_type == 11 for s in elf.sections), "extra ELF symbol tables")
    actual = _one((s for s in table if s.name == shape.name), "ambiguous selected definition")
    _require(symbol == actual and symbol.table == ".symtab" and symbol.is_func
             and symbol.is_thumb and address(symbol) == 0 and symbol.st_size == size
             and symbol.st_bind == 2 and symbol.st_other == 0
             and 0 < symbol.st_shndx < len(elf.sections), "selected weak Thumb identity differs")
    text = elf.sections[symbol.st_shndx]
    _require(_one((s for s in elf.sections if s.name == text.name), "ambiguous text section") == text
             and text.name == ".text." + shape.name and text.index == symbol.st_shndx
             and (text.sh_type, text.sh_flags, text.sh_addr, text.sh_size,
                  text.sh_addralign, text.sh_entsize) == (1, 6, 0, size, 4, 0),
             "selected text section differs")
    _require(_span(elf, text) == shape.code and symbol_bytes(elf, symbol) == shape.code,
             "selected unresolved instructions or addends differ")
    pool = _one((s for s in elf.sections if s.name == POOL), "ambiguous filename section")
    _require(0 < pool.index < len(elf.sections) and elf.sections[pool.index] == pool
             and (pool.sh_type, pool.sh_flags, pool.sh_addr, pool.sh_size,
                  pool.sh_addralign, pool.sh_entsize) == (1, 0x32, 0, shape.pool_size, 4, 1),
             "filename section type, flags or extent differs")
    raw_pool = _span(elf, pool)
    _require(digest(raw_pool) == shape.pool_sha256
             and len(raw_pool) == shape.string_size + len(shape.padding)
             and raw_pool[shape.string_size:] == shape.padding
             and digest(raw_pool[:shape.string_size]) == shape.string_sha256
             and raw_pool[shape.string_size-1:shape.string_size] == b"\0"
             and b"\0" not in raw_pool[:shape.string_size-1], "complete compiler filename bytes differ")
    for section in elf.sections:
        _require(not section.is_alloc or not section.sh_size or section.index in (text.index, pool.index),
                 "object contains extra allocated payload")
        if section.sh_size and section.sh_type != 8:
            for owned in (text, pool):
                _require(section == owned or not (section.sh_offset < owned.sh_offset + owned.sh_size
                         and owned.sh_offset < section.sh_offset + section.sh_size),
                         "another file section aliases selected code or filename")
    local = _one((s for s in table if s.name == ".LC0"), "ambiguous local filename target")
    _require((local.st_value, local.st_size, local.st_bind, local.st_type, local.st_other,
              local.st_shndx) == (0, 0, 0, 0, 0, pool.index), "filename target is not actual local start")
    # Reject alias definitions, even zero-sized function/object aliases. Other
    # ordinary local metadata consists only of file, section and mapping symbols.
    expected_names = {shape.name, GOT, *pins}
    for item in table:
        if item.st_bind:
            _require(item.name in expected_names, "undeclared global or weak symbol")
        elif item.name not in (".LC0", "$t", "$d", ""):
            _require(item.st_type == 4 and item.st_shndx == 0xfff1,
                     "unexpected local definition")
        elif item.name == "":
            _require((item.st_value, item.st_size, item.st_other) == (0, 0, 0)
                     and ((item.st_type == 0 and item.st_shndx == 0)
                          or (item.st_type == 3 and 0 < item.st_shndx < len(elf.sections))),
                     "unexpected anonymous local definition")
        _require(not (item.is_func or item.is_object) or item == symbol,
                 "extra function or object definition")
        if item.st_shndx == pool.index and item != local:
            _require(item.name == "" and item.st_type == 3 and item.st_bind == 0
                     and item.st_value == 0 and item.st_size == 0 and item.st_other == 0,
                     "filename section contains alias or extra definition")
    mappings = [(s.name, s.st_value, s.st_size, s.st_bind, s.st_type, s.st_other)
                for s in table if s.st_shndx == text.index and s.name.startswith("$")]
    _require(sorted(mappings) == [("$d", literal_offset, 0, 0, 0, 0), ("$t", 0, 0, 0, 0, 0)],
             "Thumb/data mapping differs")
    for name in (*pins, GOT):
        imported = _one((s for s in table if s.name == name), "ambiguous compiler import")
        _require(imported.is_undefined and (imported.st_value, imported.st_size, imported.st_bind,
                 imported.st_type, imported.st_other) == (0, 0, 1, 0, 0),
                 "compiler import identity differs")
    _require(external_functions == pins and isinstance(external_functions, dict),
             "external function pins differ from registered profile")
    entries = thumb_calls.binding_specs({"symbols": {shape.name: {"kind": "code"}},
                                        "external_functions": external_functions})
    relsec = _one((s for s in elf.sections if s.sh_type in (4, SHT_REL)),
                  "exactly one REL table required")
    symsec = _one((s for s in elf.sections if s.name == ".symtab"), "ambiguous symbol table")
    _require(symsec.sh_type == 2 and symsec.sh_entsize == 16
             and symsec.sh_size == 16 * len(table), "symbol table extent differs")
    _span(elf, symsec)
    _require((relsec.name, relsec.sh_type, relsec.sh_addr, relsec.sh_flags, relsec.sh_size,
              relsec.sh_entsize, relsec.sh_info, relsec.sh_link, relsec.sh_addralign) ==
             (".rel" + text.name, SHT_REL, 0, 0, len(shape.roles) * 8, 8, text.index, symsec.index, 4),
             "relocation table shape differs")
    _span(elf, relsec)
    sites = list(relocations(elf))
    _require(len(sites) == len(shape.roles), "extra or missing relocation records")
    rows = []
    for site, (offset, kind, name, addend) in zip(sites, shape.roles):
        _require(site.location == offset and site.type_id == kind and site.addend is None
                 and site.overlap_width == 4 and site.target_section == text.index
                 and site.section == relsec.name and site.symbol_table == ".symtab"
                 and 0 <= site.symbol_index < len(table) and table[site.symbol_index].name == name,
                 "noncanonical relocation role, order, target or extent")
        rows.append({"offset": offset, "type": kind, "symbol": name, "addend": addend})
    pc, ldr_pcs = _consumers(shape)
    # All original roles were proved before projecting just the leading calls.
    # The same bytes, symbols and original section headers remain untouched.
    projection_sections = list(elf.sections)
    projection_sections[relsec.index] = replace(relsec, sh_size=shape.call_count * 8)
    projection = replace(elf, sections=projection_sections)
    thumb_calls.validate_object(projection, symbols, entries)
    evidence = {"profile": profile, "object_sha256": digest(elf.data), "symbols": [{
        "name": shape.name, "size": size, "section": text.name, "roles": rows,
        "gotpc_consumer_pc_offset": pc, "ldr_literal_pc_offsets": ldr_pcs,
        "literal": {"section": pool.name, "offset": 0, "size": shape.pool_size,
                    "sha256": shape.pool_sha256, "local_symbol": local.name,
                    "local_symbol_type": 0, "local_symbol_binding": 0}}]}

    if shape.padding:
        evidence["symbols"][0]["literal"].update(string_size=shape.string_size,
            string_sha256=shape.string_sha256, padding_size=len(shape.padding),
            padding_hex=shape.padding.hex())
    return evidence

def validate_object(elf, symbols, external_functions, *, profile=PROFILE):
    """Check a closed registered object shape; never prove linked/retail code.

    Supplied dependency records must equal the registered pins, but their
    current retail bytes are deliberately verified separately by record/build.
    The returned JSON evidence grants no match or reconstructed data credit.
    """
    original_data = elf.data
    original_sections = [replace(s) for s in elf.sections]
    original_symbols = [replace(s) for s in elf.symbols]
    try:
        result = _validate_object(elf, symbols, external_functions, profile)
    except (KeyError, TypeError, IndexError, AttributeError, struct.error) as error:
        raise ValueError(f"malformed local-string object: {error}") from error
    _require(elf.data == original_data and elf.sections == original_sections
             and elf.symbols == original_symbols, "validation changed original ELF input")
    return result
