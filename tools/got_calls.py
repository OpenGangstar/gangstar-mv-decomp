"""Strict object-side validation of the observed AnimObject constructor profile.

This validates compiler output, not retail context or linked output. The caller
must independently pin external data, generate/verify the complete GOT context,
and compare all linked symbol bytes. No game credit follows from this module.
"""

from dataclasses import replace
import re
import struct

from .elf import EM_ARM, ET_REL, SHT_REL
from .project import address, digest, relocations, symbol_bytes
from . import thumb_calls

PROFILE = "animobject_ctor_v1"
CONSTRUCTORS = {"_ZN10AnimObjectC1Ev", "_ZN10AnimObjectC2Ev"}
RESET = "_ZN10AnimObject5ResetEv"
VTABLE = "_ZTV10AnimObject"
GOT = "_GLOBAL_OFFSET_TABLE_"
# Actual GCC4.4 object: Thumb code, alignment nop, then two literal words.
# Including canonical call/addend bytes intentionally rejects other GOT forms.
OBJECT_BYTES = bytes.fromhex(
    "10b5084b084a041c7b449a580023836208320260fff7feff"
    "fc239b05201c636210bdc0461800000000000000"
)


def _fail(message):
    raise ValueError(message)


def _undefined(symbol, name):
    if (symbol.name != name or not symbol.is_undefined or symbol.st_value != 0
            or symbol.st_size != 0 or symbol.st_bind != 1
            or symbol.st_type != 0 or symbol.st_other != 0
            or symbol.table != ".symtab"):
        _fail(f"{name}: unsupported compiler undefined-symbol metadata")


def _globals(entries):
    if not isinstance(entries, dict) or set(entries) != {VTABLE}:
        _fail("constructor profile requires only the named vtable global")
    entry = entries[VTABLE]
    keys = {"address", "size", "sha256", "binding", "type", "visibility", "relocations"}
    if not isinstance(entry, dict) or set(entry) != keys:
        _fail("vtable requires complete external-global evidence")
    if not isinstance(entry["address"], str):
        _fail("vtable address must be an integer string")
    try:
        location = int(entry["address"], 0)
    except ValueError:
        _fail("invalid vtable address")
    if not 0 < location <= 0xfffffff4 or location % 4 or type(entry["size"]) is not int or entry["size"] != 12:
        _fail("constructor profile requires an aligned 12-byte vtable")
    if (not isinstance(entry["sha256"], str)
            or not re.fullmatch("[0-9a-f]{64}", entry["sha256"])):
        _fail("invalid vtable SHA-256")
    if (type(entry["binding"]) is not int or entry["binding"] not in (1, 2)
            or type(entry["type"]) is not int or entry["type"] != 1
            or type(entry["visibility"]) is not int or entry["visibility"] not in range(4)):
        _fail("invalid retail vtable binding, object type or visibility")
    # Normalized relocation identity is independently validated against retail
    # by the context layer. Never infer data identity from a GOT word alone.
    expected_role = {"offset": 8, "type": 23, "width": 4, "addend": None,
                     "section": ".rel.dyn", "symbol_table": ".dynsym",
                     "symbol": "", "symbol_value": "0x0",
                     "symbol_size": 0, "symbol_binding": 0, "symbol_type": 0,
                     "symbol_visibility": 0, "symbol_undefined": True}
    rs = entry["relocations"]
    if not isinstance(rs, list) or len(rs) != 1 or not isinstance(rs[0], dict):
        _fail("vtable requires its one normalized RELATIVE relocation")
    r = rs[0]
    if set(r) != set(expected_role) | {"raw_value"} or any(
            r[k] != v or type(r[k]) is not type(v) for k, v in expected_role.items()):
        _fail("vtable data relocation role differs from constructor profile")
    if not isinstance(r["raw_value"], str):
        _fail("vtable relocation raw value must be an integer string")
    try:
        raw = int(r["raw_value"], 0)
    except ValueError:
        _fail("invalid vtable relocation raw value")
    if not 0 <= raw <= 0xffffffff:
        _fail("vtable relocation raw value exceeds ARM32")


def validate_object(elf, symbols, external_functions, external_globals, *, profile=PROFILE):
    """Validate only the known 44-byte C1/C2 objects; never apply relocations.

    ``external_globals`` describes retail definitions. Compiler undefined
    symbols have their own fixed profile metadata; weak retail definitions
    need not be weak references in the compiler object. Retail hashes and
    normalized data relocations still require separate retail validation.
    """
    if (profile != PROFILE or elf.e_type != ET_REL or elf.e_machine != EM_ARM
            or elf.e_flags != 0x05000000):
        _fail("unsupported GOT caller profile or ELF type/machine/EABI flags")
    symbols = list(symbols)
    if (not symbols or len({s.name for s in symbols}) != len(symbols)
            or not {s.name for s in symbols} <= CONSTRUCTORS):
        _fail("select one or both distinct AnimObject constructors")
    if not isinstance(external_functions, dict) or set(external_functions) != {RESET}:
        _fail("constructor profile requires only the Reset function binding")
    entries = thumb_calls.binding_specs({
        "symbols": {s.name: {"kind": "code"} for s in symbols},
        "external_functions": external_functions,
    })
    if "plt_got" in entries[RESET]:
        _fail("constructor Reset binding must remain a direct Thumb call")
    _globals(external_globals)
    before = digest(elf.data)
    sections = set()
    definitions = elf.defined_symbols(".symtab")
    selected_names = {s.name for s in symbols}
    if any(s.st_bind and s.name not in selected_names | {RESET, GOT, VTABLE}
           for s in elf.symbols if s.table == ".symtab"):
        _fail("GOT caller contains an undeclared external symbol")
    # No fabricated code/data, metadata bodies or orphan allocated payloads.
    for section in elf.sections:
        if section.is_alloc and section.sh_size and section.name not in {
                ".text." + n for n in selected_names}:
            _fail("GOT caller object contains unselected allocated bytes")
    for name in (RESET, GOT, VTABLE):
        candidates = [s for s in elf.symbols if s.table == ".symtab" and s.name == name]
        if len(candidates) != 1:
            _fail(f"{name}: missing or ambiguous compiler import")
        _undefined(candidates[0], name)
    if any(s.name in {RESET, GOT, VTABLE} for s in definitions):
        _fail("GOT caller must not define a context dependency")
    original_relocations = list(relocations(elf))
    if len(original_relocations) != 3 * len(symbols):
        _fail("GOT caller contains extra or missing relocations")
    table = [s for s in elf.symbols if s.table == ".symtab"]
    role_manifest = []
    projection_sections = list(elf.sections)
    relocation_sections = set()
    for symbol in symbols:
        if (symbol.table != ".symtab" or symbol.st_bind != 1 or symbol.st_other != 0
                or not symbol.is_func or not symbol.is_thumb or address(symbol) != 0
                or symbol.st_size != 44 or not 0 < symbol.st_shndx < len(elf.sections)
                or symbol.st_shndx in sections):
            _fail("constructor must be a distinct complete global default Thumb symbol")
        sections.add(symbol.st_shndx)
        sec = elf.sections[symbol.st_shndx]
        if (sec.name != ".text." + symbol.name or sec.sh_size != 44
                or sec.sh_addr != 0 or sec.sh_addralign != 4
                or sec.sh_type != 1 or sec.sh_flags != 6
                or not sec.is_alloc or not sec.is_exec or sec.is_nobits):
            _fail("constructor section shape differs from observed profile")
        if (sec.sh_offset < 0 or sec.sh_offset + 44 > len(elf.data)
                or symbol_bytes(elf, symbol) != OBJECT_BYTES):
            _fail("constructor instructions or implicit addends differ from profile")
        mappings = [(s.name, s.st_value, s.st_bind, s.st_type, s.st_other)
                    for s in elf.symbols if s.table == ".symtab"
                    and s.st_shndx == symbol.st_shndx and s.name.startswith("$")]
        if sorted(mappings) != [("$d", 36, 0, 0, 0), ("$t", 0, 0, 0, 0)]:
            _fail("constructor requires exact Thumb/data literal mapping")
        if any(s.st_shndx == symbol.st_shndx and s.st_size and s is not symbol
               for s in definitions):
            _fail("constructor section contains another sized definition")
        rs = [r for r in original_relocations if r.target_section == symbol.st_shndx]
        roles = [(20, 10, RESET, -4), (36, 25, GOT, 24), (40, 26, VTABLE, 0)]
        if len(rs) != 3:
            _fail("constructor requires three complete relocation roles")
        role_rows = []
        for r, (offset, kind, name, addend) in zip(rs, roles):
            if (r.location != offset or r.type_id != kind or r.addend is not None
                    or r.overlap_width != 4 or r.symbol_table != ".symtab"
                    or not 0 <= r.symbol_index < len(table) or table[r.symbol_index].name != name):
                _fail("unsupported, overlapping or noncanonical constructor relocation role")
            candidates = [(i, s) for i, s in enumerate(elf.sections) if s.name == r.section]
            if len(candidates) != 1:
                _fail("ambiguous constructor relocation section")
            index, relsec = candidates[0]
            if (relsec.sh_type != SHT_REL or relsec.sh_info != symbol.st_shndx
                    or relsec.sh_entsize != 8 or relsec.sh_size != 24):
                _fail("constructor requires an exact three-entry REL table")
            relocation_sections.add(index)
            role_rows.append({"offset": offset, "type": kind, "symbol": name, "addend": addend})
        # Decode the particular LDR-literal / ADD-PC / indexed LDR consumers.
        # Their full bytes are also pinned above; this records the GOTPC proof.
        first_load, second_load, add_pc, indexed_load = struct.unpack_from("<HH2xHH", OBJECT_BYTES, 2)
        if (first_load, second_load, add_pc, indexed_load) != (0x4b08, 0x4a08, 0x447b, 0x589a):
            _fail("unsupported GOT literal consumer")
        pc = (8 + 4) & ~3
        if struct.unpack_from("<I", OBJECT_BYTES, 36)[0] != 36 - pc:
            _fail("GOTPC literal addend does not match ADD-PC consumer")
        role_manifest.append({"name": symbol.name, "size": 44, "section": sec.name,
                              "roles": role_rows, "gotpc_consumer_pc_offset": pc})
    # All original relocation records were checked exhaustively above. Expose
    # only each first canonical call record to the unchanged Thumb validator.
    # This is a read-only section-header projection over the SAME bytes.
    for index in relocation_sections:
        projection_sections[index] = replace(elf.sections[index], sh_size=8)
    projection = replace(elf, sections=projection_sections)
    thumb_calls.validate_object(projection, symbols, entries)
    if digest(elf.data) != before:
        _fail("GOT caller validation changed the input object")
    return {"profile": profile, "object_sha256": before, "symbols": role_manifest}
