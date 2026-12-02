"""Object-only proof for SpawnPoint's observed GOTPC/GOTOFF filename caller.

This applies no relocations and grants no code, data or complete-unit credit.
Retail dependency pins, full GOT context, linked input/pool provenance and
complete linked bytes require independent later verification. Compiler .L
labels need not survive that separate normal link.
"""

from dataclasses import replace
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
    _require(profile == PROFILE and elf.e_type == ET_REL and elf.e_machine == EM_ARM
             and elf.e_flags == 0x05000000, "unsupported local-string profile or ELF header")
    _require(all(s.index == i for i, s in enumerate(elf.sections)),
             "section indices are not canonical")
    symbols = list(symbols)
    _require(len(symbols) == 1 and symbols[0].name == SELECTED,
             "local-string profile selects only SpawnPoint::Read")
    symbol = symbols[0]
    table = [s for s in elf.symbols if s.table == ".symtab"]
    _require(len(table) == len(elf.symbols), "unexpected object symbol table")
    _require(sum(s.sh_type == 2 for s in elf.sections) == 1
             and not any(s.sh_type == 11 for s in elf.sections), "extra ELF symbol tables")
    actual = _one((s for s in table if s.name == SELECTED), "ambiguous selected definition")
    _require(symbol == actual and symbol.table == ".symtab" and symbol.is_func
             and symbol.is_thumb and address(symbol) == 0 and symbol.st_size == 108
             and symbol.st_bind == 2 and symbol.st_other == 0
             and 0 < symbol.st_shndx < len(elf.sections), "selected weak Thumb identity differs")
    text = elf.sections[symbol.st_shndx]
    _require(_one((s for s in elf.sections if s.name == text.name), "ambiguous text section") == text
             and text.name == ".text." + SELECTED and text.index == symbol.st_shndx
             and (text.sh_type, text.sh_flags, text.sh_addr, text.sh_size,
                  text.sh_addralign, text.sh_entsize) == (1, 6, 0, 108, 4, 0),
             "selected text section differs")
    _require(_span(elf, text) == OBJECT_BYTES and symbol_bytes(elf, symbol) == OBJECT_BYTES,
             "selected unresolved instructions or addends differ")
    pool = _one((s for s in elf.sections if s.name == POOL), "ambiguous filename section")
    _require(0 < pool.index < len(elf.sections) and elf.sections[pool.index] == pool
             and (pool.sh_type, pool.sh_flags, pool.sh_addr, pool.sh_size,
                  pool.sh_addralign, pool.sh_entsize) == (1, 0x32, 0, 76, 4, 1),
             "filename section type, flags or extent differs")
    raw_pool = _span(elf, pool)
    _require(digest(raw_pool) == POOL_SHA256 and raw_pool[-1:] == b"\0"
             and b"\0" not in raw_pool[:-1], "complete compiler filename bytes differ")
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
    expected_names = {SELECTED, BASIC, READ_INT, ALLOC, GOT}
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
    _require(sorted(mappings) == [("$d", 100, 0, 0, 0, 0), ("$t", 0, 0, 0, 0, 0)],
             "Thumb/data mapping differs")
    for name in (BASIC, READ_INT, ALLOC, GOT):
        imported = _one((s for s in table if s.name == name), "ambiguous compiler import")
        _require(imported.is_undefined and (imported.st_value, imported.st_size, imported.st_bind,
                 imported.st_type, imported.st_other) == (0, 0, 1, 0, 0),
                 "compiler import identity differs")
    _require(external_functions == FUNCTION_PINS and isinstance(external_functions, dict),
             "external function pins differ from registered profile")
    entries = thumb_calls.binding_specs({"symbols": {SELECTED: {"kind": "code"}},
                                        "external_functions": external_functions})
    relsec = _one((s for s in elf.sections if s.sh_type in (4, SHT_REL)),
                  "exactly one REL table required")
    symsec = _one((s for s in elf.sections if s.name == ".symtab"), "ambiguous symbol table")
    _require(symsec.sh_type == 2 and symsec.sh_entsize == 16
             and symsec.sh_size == 16 * len(table), "symbol table extent differs")
    _span(elf, symsec)
    _require((relsec.name, relsec.sh_type, relsec.sh_addr, relsec.sh_flags, relsec.sh_size,
              relsec.sh_entsize, relsec.sh_info, relsec.sh_link, relsec.sh_addralign) ==
             (".rel" + text.name, SHT_REL, 0, 0, 72, 8, text.index, symsec.index, 4),
             "relocation table shape differs")
    _span(elf, relsec)
    sites = list(relocations(elf))
    _require(len(sites) == len(ROLES), "extra or missing relocation records")
    rows = []
    for site, (offset, kind, name, addend) in zip(sites, ROLES):
        _require(site.location == offset and site.type_id == kind and site.addend is None
                 and site.overlap_width == 4 and site.target_section == text.index
                 and site.section == relsec.name and site.symbol_table == ".symtab"
                 and 0 <= site.symbol_index < len(table) and table[site.symbol_index].name == name,
                 "noncanonical relocation role, order, target or extent")
        rows.append({"offset": offset, "type": kind, "symbol": name, "addend": addend})
    first, second = struct.unpack_from("<HH", OBJECT_BYTES, 24)
    add_pc = struct.unpack_from("<H", OBJECT_BYTES, 30)[0]
    add_string = struct.unpack_from("<H", OBJECT_BYTES, 38)[0]
    _require((first, second, add_pc, add_string) == (0x4c12, 0x4913, 0x447c, 0x1861),
             "unsupported literal consumers")
    first_target = ((24 + 4) & ~3) + (first & 255) * 4
    second_target = ((26 + 4) & ~3) + (second & 255) * 4
    pc = 30 + 4  # ADD-PC uses unaligned PC; LDR literal bases above are aligned.
    _require((first_target, second_target) == (100, 104)
             and struct.unpack_from("<II", OBJECT_BYTES, 100) == (100 - pc, 0),
             "literal targets or ADD-PC addend proof differs")
    # Exhaustive original nine-record proof precedes this read-only projection.
    # Both data relocation records follow all seven canonical calls in the
    # original REL table. No bytes, symbols or original headers are modified.
    projection_sections = list(elf.sections)
    projection_sections[relsec.index] = replace(relsec, sh_size=7 * 8)
    projection = replace(elf, sections=projection_sections)
    thumb_calls.validate_object(projection, symbols, entries)
    return {"profile": profile, "object_sha256": digest(elf.data), "symbols": [{
        "name": SELECTED, "size": 108, "section": text.name, "roles": rows,
        "gotpc_consumer_pc_offset": pc, "ldr_literal_pc_offsets": [28, 28],
        "literal": {"section": pool.name, "offset": 0, "size": 76,
                    "sha256": POOL_SHA256, "local_symbol": local.name,
                    "local_symbol_type": 0, "local_symbol_binding": 0}}]}


def validate_object(elf, symbols, external_functions, *, profile=PROFILE):
    """Check the sole registered object shape; never prove linked/retail code.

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
