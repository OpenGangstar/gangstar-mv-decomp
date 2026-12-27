"""Generic, config-only Miami GOT verification profile (miami_got_generic_v1).

A unit opting into this mode is compiled normally and linked by GNU ld 2.19
into the same complete, pinned Miami context that the reviewed closed GOT
profiles use (config/android-arm-got-context.json): the genuine Android-8
DSOs in DT_NEEDED order, the ordinary reference/import seed harnesses and
zero-allocation absolute declarations of every other retail global. GNU ld
resolves every relocation of the unchanged compiler object; nothing is
patched, masked or rewritten.

The linked image must reproduce the complete retail GOT (14,000 bytes), PLT
(3,656 bytes), all 3,497 GOT relocation identities, all 310 dynamic imports
and every one of the 3,194 named global GOT slots. Each object relocation
is then proven against its declared retail identity:

* R_ARM_THM_CALL      -> pinned retail Thumb function (BL) or pinned retail
                         PLT entry whose JUMP_SLOT names the import (BLX),
                         or another selected function of the same unit;
* R_ARM_BASE_PREL     -> _GLOBAL_OFFSET_TABLE_ at the retail GOT origin;
* R_ARM_GOT_BREL      -> the declared retail GOT slot, whose retail
                         .rel.dyn identity names exactly that symbol;
* R_ARM_GOTOFF32      -> a compiled read-only local section placed at its
                         declared retail address with identical bytes.

Finally build.verify compares every selected function at its original
retail address with the recorded retail bytes. Generated context, seeds,
declarations, GOT/PLT and local read-only bytes earn zero credit.
"""

from collections import Counter
import json
import os
from pathlib import Path
import re
import shutil
import struct
import sys

from . import got_context, retail_got
from .elf import (ElfFile, EM_ARM, ET_DYN, ET_REL, SHN_ABS, SHT_FINI_ARRAY, SHT_GROUP, SHT_INIT_ARRAY, SHT_NOBITS,
                  SHT_PROGBITS, SHT_REL, SHT_RELA)
from .project import ROOT, address, assert_relocation_free, digest, relocations, select, symbol_bytes

MODE = "miami_got_generic_v1"
# got-tools-v3.7: one unit per retail translation unit. The same verifier, with the TU rules of
# tools/tu_rules.py and these extra object rules (COMDAT emission, no legacy-only features).
TU_MODE = "miami_tu_v1"
MODES = (MODE, TU_MODE)
PROFILE = "miami-got-generic-v1"
BASE = "config/android-arm-got-context.json"
BASE_SHA256 = "baab7b462d46aa05c8fc2a81a9ea1c1a290045db199c8d177d6d806ac5672a80"
# The base manifest omits the AnimObject constructors it selects. Restoring
# them at their retail positions yields the complete retail declaration
# order (reversed .symtab globals, then imports), checked live against retail.
BASE_SELECTED_ROWS = (
    (12197, ["_ZN10AnimObjectC2Ev", "0x36306d", 44, 1, 2, 0, False]),
    (17046, ["_ZN10AnimObjectC1Ev", "0x363041", 44, 1, 2, 0, False]),
)
FULL_ROWS_SHA256 = "55a8d13b683022a2a476a9640bdf55f7a1824341745c3c5823bc5d854030d82c"
ZERO = {"code_bytes": 0, "data_bytes": 0, "complete_units": 0}
GOT_ORIGIN = 0x673B88
PLT_ADDRESS = 0x27E3C8
KEYS = {"source", "flags", "symbols", "verification_mode", "external_functions",
        "external_globals", "local_rodata", "extra_definitions", "discarded_definitions",
        "local_data", "static_initializer", "jump_tables", "local_extras",
        "oversize_bounds", "section_companions", "tu", "comdat_referrers", "foreign_comdats",
        "kept_weak", "library_comdats", "weak_statics", "open_extras"}
# Compiler-generated switch-conversion tables (GCC tree-switch-conversion) are the only named
# objects a local_rodata span may contain; they are matched by (offset, size), never by name.
CSWTCH = re.compile(r"CSWTCH\.\d+\Z")
# A function-local constant GCC emits as `_ZZ<function>E<name>.<n>`; the numeric suffix is not
# deterministic, the `_ZZ...E<name>` prefix is.
LOCAL_CONSTANT = re.compile(r"(_ZZ\w+E\w+)\.\d+\Z")
LOCAL_CONSTANT_PREFIX = re.compile(r"_ZZ\w+E\w+\Z")


# GCC's compound-literal constant `C.<n>` mangled as `_ZZ<function>E<len>C.<n>`: <len> counts
# "C.<n>" itself, so it carries no source information (retail E6C.2098 vs our E3C.3).
COMPOUND_CONSTANT = re.compile(r"_ZZ(.+E)(\d+)C\.([1-9]\d*|0)\Z")
COMPOUND_PREFIX = re.compile(r"_ZZ\w+E\Z")


def generated_name_key(name):
    """The deterministic part of a GCC-generated local object name, or None.

    ("CSWTCH",) for CSWTCH.N; (prefix, "C.N") for _ZZ<f>E<len>C.<n> when <len> == 2 + digits(n)
    exactly; (prefix,) for any other _ZZ...E<name>.<n>; (name, "exact") for a suffix-less _ZZ name.
    """
    if CSWTCH.fullmatch(name):
        return ("CSWTCH",)
    compound = COMPOUND_CONSTANT.fullmatch(name)
    if compound and int(compound.group(2)) == 2 + len(compound.group(3)):
        return ("_ZZ" + compound.group(1), "C.N")
    match = LOCAL_CONSTANT.fullmatch(name)
    if match:
        return (match.group(1),)
    if LOCAL_CONSTANT_PREFIX.fullmatch(name):
        return (name, "exact")
    return None


def local_object_key(symbol, start=0):
    """Row key of a generated local object: [offset, size] for CSWTCH.N, [offset, size, prefix] for
    _ZZ...E<name>.<n>, [offset, size, "_ZZ<f>E", "C.N"] for a compound literal, [offset, size, name,
    "exact"] for a suffix-less _ZZ name (never pairs with a suffixed one); None otherwise.
    Callers require STB_LOCAL STT_OBJECT."""
    key = generated_name_key(symbol.name)
    if key is None:
        return None
    head = (symbol.st_value - start, symbol.st_size)
    return head if key == ("CSWTCH",) else head + key


def is_generated_name(name):
    return (generated_name_key(name) is not None or GENERATED_IDENTIFIER.search(name) is not None
            or name.startswith("_ZZ") or name.startswith("_ZGVZ"))
# An asm label may only rename an extern function declaration to the name it is bound to.
ASM_LABEL_NAME = re.compile(r"_Z\w+\.clone\.\d+\Z")
DISCARDED_DESTRUCTOR = re.compile(r"_Z\w*D2Ev\Z")
MAPPING_SYMBOL = re.compile(r"\$[atd](?:\.\w*)?\Z")
NAME = re.compile(r"[A-Za-z_.$][A-Za-z0-9_.$]*\Z")
HEX = re.compile(r"0x[0-9a-f]+\Z")
SHA = re.compile(r"[0-9a-f]{64}\Z")
R_ARM_REL32, R_ARM_THM_CALL, R_ARM_GOTOFF32, R_ARM_BASE_PREL, R_ARM_GOT_BREL = 3, 10, 24, 25, 26
R_ARM_ABS32, R_ARM_RELATIVE, R_ARM_TARGET1 = 2, 23, 38
# The translation unit's static initializer (GCC `_GLOBAL__I_<input path>`, named after the build
# path, so never matched by name). Relocation rows and starts use this key, never the GCC name.
STATIC_INIT_KEY = "<static_initializer>"
STATIC_INIT_PREFIX = "_GLOBAL__I_"
# Compiler-generated names the source must never spell (outside strings and comments): atexit
# cleanups, TU initializers, IPA clones and switch tables. A local `__tcf_N` is selectable only
# because GCC emitted it.
GENERATED_IDENTIFIER = re.compile(r"(?<![A-Za-z0-9_$])(?:__tcf_\d+|_GLOBAL__\w*|CSWTCH\w*)(?![A-Za-z0-9_$])"
                                  r"|\.clone\.\d+")
ATEXIT_CLEANUP = re.compile(r"__tcf_\d+\Z")
ATEXIT_REGISTRARS = ("__aeabi_atexit", "__cxa_atexit")
SHT_PREINIT_ARRAY = 16
INIT_SECTION_NAMES = (".init_array", ".fini_array", ".preinit_array", ".ctors", ".dtors")
# The linked .dynamic of every generic link (26 entries at 0x673aa0, 208 bytes). Its tag sequence is
# the context's own: retail's .dynamic additionally has DT_SONAME, DT_INIT_ARRAY and DT_INIT_ARRAYSZ,
# which the context link never creates (no DT_INIT/DT_FINI/DT_INIT_ARRAY/DT_FINI_ARRAY tag).
DT_NEEDED, DT_PLTRELSZ, DT_STRTAB, DT_SYMTAB, DT_REL, DT_RELSZ, DT_JMPREL, DT_RELCOUNT = 1, 2, 5, 6, 17, 18, 23, 0x6FFFFFFA
DYNAMIC_TAGS = (1, 1, 1, 1, 1, 1, 1, 16, 4, 5, 6, 10, 11, 3, 2, 20, 23, 17, 18, 19, 0x6FFFFFFA, 0, 0, 0, 0, 0)
# Values equal to the retail .dynamic (DT_SYMBOLIC, DT_SYMENT, DT_PLTGOT, DT_PLTRELSZ, DT_PLTREL,
# DT_RELENT); tests read them from the retail image.
DYNAMIC_RETAIL = {16: 0, 11: 0x10, 3: GOT_ORIGIN, 2: 0x978, 20: 0x11, 19: 8}
# Values of the context layout, not retail: DT_HASH is placed at 0xc00000 by the script; DT_STRSZ is
# the context .dynstr (retail's 0x18f891 also holds the DT_SONAME string, which the context lacks).
DYNAMIC_CONTEXT = {4: 0xC00000, 10: 0x18F87D}
DYNAMIC_FIXED = {**DYNAMIC_RETAIL, **DYNAMIC_CONTEXT}
FIXED_SECTIONS = (
    " .dynamic 0x673aa0 : { *(.dynamic) }",
    " .got 0x673b88 : { *(.got.plt) *(.got) }",
    " .seeds 0xb00000 : { *global-seed.o(.text) *import-seed.o(.text) }",
    " .hash 0xc00000 : { *(.hash) }",
    " .dynsym : { *(.dynsym) }",
    " .dynstr : { *(.dynstr) }",
    " .rel.dyn : { *(.rel.dyn) *(.rel.got) }",
    " .rel.plt : { *(.rel.plt) }",
)


def require(condition, message):
    if not condition:
        raise ValueError(f"generic GOT: {message}")


def canonical_sha(item):
    return digest(json.dumps(item, sort_keys=True, separators=(",", ":"), ensure_ascii=True).encode("ascii"))


_BASE_CACHE = {}


def load_base(root=ROOT):
    """Return the pinned base context manifest (read-only, verified by hash)."""
    path = Path(root) / BASE
    raw = path.read_bytes()
    key = (str(path), digest(raw))
    if key not in _BASE_CACHE:
        require(key[1] == BASE_SHA256, "pinned base GOT context differs")
        base = json.loads(raw)
        require(base.get("schema_version") == 1 and base.get("credit") == ZERO
                and base.get("retail", {}).get("sha256") == retail_got.RETAIL_SHA256
                and base.get("context_symbol_fields") == retail_got.SYMBOL_FIELDS,
                "base GOT context identity differs")
        _BASE_CACHE[key] = base
    return _BASE_CACHE[key]


_ROWS_CACHE = {}


def full_rows(base):
    key = (id(base), json.dumps(BASE_SELECTED_ROWS))
    if key in _ROWS_CACHE:
        return [list(row) for row in _ROWS_CACHE[key]]
    rows = [list(row) for row in base["context_symbols"]]
    for index, row in BASE_SELECTED_ROWS:
        require(row[0] not in {r[0] for r in rows}, "base context already declares its selected row")
        rows.insert(index, list(row))
    require(canonical_sha(rows) == FULL_ROWS_SHA256, "complete retail declaration order differs")
    _ROWS_CACHE[key] = rows
    return [list(row) for row in rows]


def retail_definition_rows(root=ROOT):
    """Name -> pinned retail declaration row for every defined retail global."""
    base = load_base(root)
    key = ("named", id(base))
    if key not in _ROWS_CACHE:
        _ROWS_CACHE[key] = {row[0]: row for row in full_rows(base) if not row[6]}
    return _ROWS_CACHE[key]


def extras_of(spec):
    return list(spec.get("extra_definitions", []))


def foreign_comdats_of(spec):
    """got-tools-v3.7.6, miami_tu_v1: WEAK COMDAT extras whose retail copy the linker kept from
    another TU, {name: {"sha256", "relocations_sha256"}}; uncredited for either TU."""
    return {name: dict(entry) for name, entry in spec.get("foreign_comdats", {}).items()}


def library_comdats_of(spec):
    """got-tools-v3.7.14, miami_tu_v1: WEAK library functions (no tu.tsv row) whose retail copy the
    linker kept from this TU's object, {name: {"sha256", "relocations_sha256"}}; never credited.
    got-tools-v3.7.16: "shared" names the first function of a section that holds several of them."""
    return {name: dict(entry) for name, entry in spec.get("library_comdats", {}).items()}


def weak_statics_of(spec):
    """got-tools-v3.7.16, miami_tu_v1: extra_definitions that are WEAK .bss statics of a selected
    inline function, in a .bss run that no local symbol gives to an object; never credited."""
    return list(spec.get("weak_statics", []))


def open_extras_of(spec):
    """got-tools-v3.7.17, miami_tu_v1: {function: [names]}. A game function of the unit's TU that is
    compiled at its retail size without matching, and the bindings and data sections that only such
    functions use. Its bytes are never compared with retail and it is never credited."""
    return {name: list(bindings) for name, bindings in spec.get("open_extras", {}).items()}


def merged_foreign_rodata(spec):
    """got-tools-v3.7.6: local_rodata entries marked "merged_foreign" (a named string the linker
    pooled into another TU's, or an unowned, .rodata run)."""
    return {name: entry for name, entry in spec.get("local_rodata", {}).items() if entry.get("merged_foreign")}


def comdat_referrers_of(spec):
    """got-tools-v3.7.4, miami_tu_v1: data extras allowed to justify a retail-WEAK COMDAT selection,
    {name: {"sha256", "relocations_sha256"}} (linked bytes and canonical dynamic relocations)."""
    return {name: dict(entry) for name, entry in spec.get("comdat_referrers", {}).items()}


def local_extras_of(spec):
    """got-tools-v3.5 local extras: {compiled global name: {"retail_name", "address", "size"}}. An
    unselected, uncredited function the object defines globally (e.g. an inline base destructor)
    whose retail counterpart is a LOCAL function (e.g. GCC's `.clone.N`): it is linked at that
    retail address, made local by the version script and never exported."""
    return dict(spec.get("local_extras", {}))


def validate_retail_local_extras(retail, spec):
    for name, entry in local_extras_of(spec).items():
        # The name may repeat (e.g. `__tcf_0` per TU); name, address and size together pick exactly one.
        found = [s for s in retail.symbols if s.name == entry["retail_name"] and s.table == ".symtab"
                 and s.st_value == int(entry["address"], 16)]
        require(len(found) == 1 and found[0].st_bind == 0 and found[0].st_type == 2
                and found[0].st_size == entry["size"]
                and not any(s.name == entry["retail_name"] and s.table == ".dynsym" for s in retail.symbols),
                f"{name}: retail local {entry['retail_name']} is not exactly one LOCAL function at the declared "
                "address/size")


def unit_globals_of(spec):
    """got-tools-v3.6 unit_global rows: {name: (span section, offset, size)} for every
    `[offset, size, name, "global"]` row of a bss local_data span: a retail global OBJECT the unit
    defines inside its anchored block, uncredited. got-tools-v3.7.19: also every part with kind "global" of
    a shared plain `.rodata` jump_tables entry."""
    out = {}
    for section, entry in spec.get("local_data", {}).items():
        for row in entry.get("objects", ()) if isinstance(entry, dict) else ():
            if isinstance(row, list) and len(row) == 4 and row[3] == "global":
                require(row[2] not in out, f"{row[2]}: unit_global declared twice")
                out[row[2]] = (section, row[0], row[1])
    shared = spec.get("jump_tables", {}).get(".rodata") if isinstance(spec.get("jump_tables"), dict) else None
    for part in shared.get("parts", ()) if isinstance(shared, dict) else ():
        if isinstance(part, dict) and part.get("kind") == "global":
            require(part["object"] not in out, f"{part['object']}: unit_global declared twice")
            out[part["object"]] = (".rodata", part["offset"], part["size"])
    return out


def validate_unit_globals(spec, root=ROOT):
    rows = retail_definition_rows(root)
    taken = (set(spec["symbols"]) | set(extras_of(spec)) | set(spec.get("discarded_definitions", ()))
             | set(spec.get("local_extras", {})) | set(spec.get("section_companions", ())))
    for name, (section, offset, size) in unit_globals_of(spec).items():
        row = rows.get(name)
        constant = section not in spec.get("local_data", {})  # v3.7.19: a part of the shared .rodata
        entry = spec["jump_tables" if constant else "local_data"][section]
        require(row is not None and row[4] == 1 and row[5] == 0 and row[3] in ((1,) if constant else (1, 2))
                and not (constant and row[6]) and name not in taken
                and int(row[1], 16) == int(entry["address"], 16) + offset and row[2] == size,
                f"{name}: unit_global must be a default-visibility retail global OBJECT at exactly the row's "
                "address and size")


def companions_of(spec):
    """got-tools-v3.6 section_companions: retail global functions placed (uncredited) inside a
    selected section, such as the WEAK inline body sharing its COMDAT section with a selected
    non-virtual thunk."""
    return list(spec.get("section_companions", []))


def validate_companions(spec, root=ROOT):
    names = spec.get("section_companions", [])
    require(isinstance(names, list) and names == sorted(set(names)) and ("section_companions" not in spec or names),
            "section_companions must be a sorted unique nonempty list")
    rows = retail_definition_rows(root)
    taken = (set(spec["symbols"]) | set(extras_of(spec)) | set(spec.get("discarded_definitions", ()))
             | set(spec.get("local_extras", {})))
    for name in names:
        row = rows.get(name) if isinstance(name, str) else None
        require(row is not None and row[4] == 2 and row[5] == 0 and name not in taken,
                f"{name}: a section companion must be an unselected retail global function")


def oversize_bounds_of(spec):
    """got-tools-v3.5.1: {oversize extra: {"next_start", "limit"}} recorded from retail, so replay
    re-checks the overrun bound: `next_start` is the first retail function start after the body,
    `limit` the one after that (or the end of retail .text, whichever is lower)."""
    return dict(spec.get("oversize_bounds", {}))


def validate_oversize_bounds(spec):
    entries = spec.get("oversize_bounds", {})
    require(isinstance(entries, dict) and ("oversize_bounds" not in spec or entries),
            "oversize_bounds must be a nonempty mapping")
    for name, entry in entries.items():
        require(name in extras_of(spec) and isinstance(entry, dict) and set(entry) == {"next_start", "limit"},
                f"{name}: oversize_bounds names an extra_definitions entry with next_start/limit")
        require(_hex(entry["next_start"], f"{name} next_start") < _hex(entry["limit"], f"{name} limit"),
                f"{name}: oversize bound limit must follow next_start")


def retail_oversize_bounds(retail, address):
    text = retail.section(".text")
    starts = sorted({s.st_value & ~1 for s in retail.symbols
                     if s.table == ".symtab" and s.st_type == 2 and s.st_shndx == text.index})
    end = text.sh_addr + text.sh_size
    later = [a for a in starts if a > address] + [end, end]
    require(text.sh_addr <= address < end, f"{address:#x}: oversize extra outside retail .text")
    return {"next_start": hex(min(later[0], end)), "limit": hex(min(later[1], end))}


def validate_local_extras(spec, root=ROOT):
    entries = spec.get("local_extras", {})
    require(isinstance(entries, dict) and ("local_extras" not in spec or entries),
            "local_extras must be a nonempty mapping")
    defined = retail_definition_rows(root)
    taken = set(spec["symbols"]) | set(extras_of(spec)) | set(spec.get("discarded_definitions", ()))
    for name, entry in entries.items():
        require(isinstance(name, str) and NAME.fullmatch(name) and "$" not in name and name not in defined
                and name not in taken and isinstance(entry, dict)
                and {"retail_name", "address", "size"} <= set(entry)
                <= {"retail_name", "address", "size", "padding", "verified"},
                f"{name}: a local extra is an unselected name that is no retail global, with retail_name/address/size"
                " (and optional padding)")
        require("padding" not in entry or (isinstance(entry["padding"], str)
                                           and re.fullmatch(r"(?:[0-9a-f]{2}){1,3}", entry["padding"])),
                f"{name}: local extra padding is 1-3 bytes of lowercase hex")
        require(isinstance(entry["retail_name"], str) and NAME.fullmatch(entry["retail_name"])
                and entry["retail_name"] not in defined, f"{name}: local extra retail_name must be a retail local")
        _hex(entry["address"], f"{name} address")
        require(int(entry["address"], 16) & 1 and isinstance(entry["size"], int) and entry["size"] > 0,
                f"{name}: local extra must be a Thumb function with a positive retail size")
        if "verified" in entry:
            # got-tools-v3.7.7: a real clone body, compared with the retail clone; the bindings
            # only it calls count as used in miami_tu_v1 (still uncredited, still proven live).
            verified = entry["verified"]
            require(spec.get("verification_mode") == TU_MODE and isinstance(verified, dict)
                    and set(verified) == {"sha256", "relocations_sha256"}
                    and all(isinstance(v, str) and SHA.fullmatch(v) for v in verified.values()),
                    f"{name}: verified (sha256, relocations_sha256) is allowed only on a {TU_MODE} local extra")


def live_rows(retail, base):
    """Recompute the complete retail declaration rows (no definitions removed)."""
    _, named = retail_got._named_globals(retail)
    declarations = [s for s in reversed(retail.symbols) if s.table == ".symtab" and s.st_bind > 0
                    and not s.is_undefined and s.name != "_GLOBAL_OFFSET_TABLE_"]
    for kind in (1, 2):
        declarations += [named[row["name"]][1] for row in sorted(base["imports"], key=lambda r: r["name"])
                         if row["type"] == kind]
    return [[retail_got.symbol_metadata(s)[key] for key in retail_got.SYMBOL_FIELDS] for s in declarations]


def _hex(value, label):
    require(isinstance(value, str) and HEX.fullmatch(value) is not None, f"{label} must be a lowercase hex string")
    return int(value, 16)


def references_by_slot(base):
    return {int(row["slot"], 16): row for row in base["global_references"]}


def plt_by_name(base):
    return {row["name"]: row for row in base["plt_imports"]}


SAFE_FLAG = re.compile(r"-O[0-3s]?|-m[A-Za-z0-9][A-Za-z0-9=,._+-]*|-f[A-Za-z0-9][A-Za-z0-9=,._+-]*"
                       r"|-W[A-Za-z0-9=_+-]*|-D[A-Za-z_][A-Za-z0-9_]*(=[A-Za-z0-9_.+-]*)?")
UNSAFE_FLAG = re.compile(r"-fplugin.*|-W[apl],.*|-Wa|-Wp|-Wl|-fdirectives-only|-fpreprocessed"
                         r"|-finput-charset.*|-fextended-identifiers|-fexec-charset.*|-fwide-exec-charset.*|-fpch-.*")
INCLUDE = re.compile(r'^[ \t]*#[ \t]*include[ \t]*"([^"\n]+)"', re.M)
INLINE_ASM = re.compile(r"\b(?:asm|__asm|__asm__)\b")


def include_dirs(flags):
    return [flag[2:] for flag in flags if flag.startswith("-I")]


STRING_OR_CHAR = re.compile(r'"(?:[^"\\\n]|\\.)*"|\'(?:[^\'\\\n]|\\.)*\'')


def asm_tokens(text):
    """Inline-assembly keywords outside string and character literals."""
    return INLINE_ASM.findall(STRING_OR_CHAR.sub(" ", text))


COMMENT = re.compile(r"//[^\n]*|/\*.*?\*/", re.S)
ASM_LABEL = re.compile(r'__asm__[ \t\r\n]*\([ \t\r\n]*"([^"\\\n]*)"[ \t\r\n]*\)[ \t\r\n]*;')
NAMESPACE_OPEN = re.compile(r'(?:\bnamespace(?:\s+[A-Za-z_]\w*)?|\bextern\s*"\x00+")\s*\Z')


LEXEME = re.compile(r'"(?:[^"\\\n]|\\.)*"|\'(?:[^\'\\\n]|\\.)*\'|//[^\n]*|/\*.*?\*/', re.S)


def _blank_literals(text):
    """Comments become spaces and string/char literals become NUL-filled, keeping offsets.

    One left-to-right pass, so a comment marker inside a literal (or a quote inside a
    comment) cannot hide code from the scans.
    """
    def blank(match):
        token = match.group(0)
        if token[0] == '"':
            return '"' + "\x00" * (len(token) - 2) + '"'
        if token[0] == "'":
            return " " * len(token)
        return re.sub(r"[^\n]", " ", token)
    return LEXEME.sub(blank, text)


def check_generated_identifiers(text, label):
    """Reject compiler-generated identifiers spelled in source (strings and comments ignored)."""
    match = GENERATED_IDENTIFIER.search(_blank_literals(text))
    require(match is None, f"{label}: source spells the compiler-generated identifier "
                           f"{match.group(0) if match else ''!r}")


def asm_labels(text):
    """Names of the allowed asm labels in text; reject every other inline-assembly use.

    The only accepted form is `<extern function declaration> __asm__("<name>");` at file or
    namespace (or extern "C") scope: a symbol rename of a declaration with no body. asm
    statements, `asm`/`__asm` spellings and labels on definitions, variables, function
    pointers or typedefs stay rejected. Returns [(name, offset)].
    """
    blanked = _blank_literals(text)
    labels, allowed = [], set()
    for match in ASM_LABEL.finditer(text):
        start = match.start()
        if blanked[start:start + 7] != "__asm__":
            continue
        name = match.group(1)
        # Scope: every enclosing brace must open a namespace or an extern "C" block.
        stack = []
        for index, char in enumerate(blanked[:start]):
            if char == "{":
                stack.append(bool(NAMESPACE_OPEN.search(blanked[:index])))
            elif char == "}" and stack:
                stack.pop()
        boundary = max(blanked.rfind(c, 0, start) for c in ";{}")
        declaration = blanked[boundary + 1:start].strip()
        require(all(stack), f"asm label {name!r} is not at file or namespace scope")
        require(declaration.endswith(")") and "(" in declaration
                and not re.search(r"\(\s*[*&]|[=\[\]]|\btypedef\b|\bstatic\b|\binline\b|\b__attribute__\b",
                                  declaration),
                f"asm label {name!r} must rename a plain extern function declaration with no body")
        require(NAME.fullmatch(name) is not None and "$" not in name, f"asm label {name!r} is not a symbol name")
        labels.append((name, start))
        allowed.add(start)
    others = [m.start() for m in INLINE_ASM.finditer(blanked) if m.start() not in allowed]
    require(not others, "inline assembly is not allowed (only an asm label on an extern function "
                        "declaration is accepted)")
    return labels


def native_path(text):
    """Map a dependency path printed by the toolchain to a local Path."""
    text = text.strip().replace("\\", "/")
    match = re.match(r"/cygdrive/([A-Za-z])/(.*)", text)
    if match:
        text = f"{match.group(1).upper()}:/{match.group(2)}"
    return Path(text).resolve()


def dependency_paths(output):
    """Prerequisites of a `gcc -M` rule (backslash continuations, escaped spaces)."""
    text = output.replace("\\\r\n", " ").replace("\\\n", " ")
    require(text.count(":") >= 1, "gcc -M produced no dependency rule")
    rule = re.split(r":(?:\s|$)", text, maxsplit=1)
    require(len(rule) == 2, "gcc -M dependency rule is malformed")
    words = re.findall(r"(?:\\ |[^\s])+", rule[1])
    return [native_path(word.replace("\\ ", " ")) for word in words]


def check_compiled_inputs(spec, tool, root=ROOT, local_names=(), placeholders=()):
    """Run the unit's own preprocessor: no inline asm after macro expansion, every
    non-toolchain input under src/; every local (non-exported retail) binding is reached
    through an asm label of the preprocessed unit."""
    root = Path(root).resolve()
    src = (root / "src").resolve()
    source = root / spec["source"]
    expanded = tool("gcc", *spec["flags"], "-E", "-P", source, capture_output=True, text=True).stdout
    check_generated_identifiers(expanded, f"{spec['source']} (preprocessed)")
    check_placeholder_sources(expanded, placeholders, spec["source"])
    try:
        labels = asm_labels(expanded)
    except ValueError as error:
        raise ValueError(f"generic GOT: {spec['source']}: preprocessed unit contains inline assembly "
                         f"({error})") from None
    check_asm_label_bindings(spec, {name for name, _ in labels})
    missing = set(local_names) - {name for name, _ in labels}
    require(not missing, "local retail bindings must be reached through an asm label: " + ", ".join(sorted(missing)))
    install = [line.split(":", 1)[1] for line in
               tool("gcc", "-print-search-dirs", capture_output=True, text=True).stdout.splitlines()
               if line.startswith("install:")]
    require(len(install) == 1, "gcc did not report its install directory")
    toolchain = native_path(install[0])
    # .../lib/gcc/<target>/<version>/ -> toolchain prefix
    for _ in range(4):
        toolchain = toolchain.parent
    deps = dependency_paths(tool("gcc", *spec["flags"], "-M", source,
                                 capture_output=True, text=True).stdout)
    require(source.resolve() in deps, "gcc -M does not list the unit source")
    for dep in deps:
        require(src in dep.parents or toolchain in dep.parents,
                f"{dep}: unit input outside src/ and the toolchain")
        require(".gch" not in "".join(dep.suffixes).lower()
                and not any(part.lower().endswith(".gch") for part in dep.parts),
                f"{dep}: precompiled headers are not allowed as unit inputs")
    return deps


def check_flags(flags):
    """Allow only code-generation/warning/define flags; never driver, assembler or linker escapes."""
    for flag in flags:
        if flag.startswith("-I"):
            path = flag[2:].replace("\\", "/")
            parts = path.split("/")
            require(path.startswith("src/") and ".." not in parts and "" not in parts[:-1] and ":" not in path,
                    f"{flag}: include directories must stay under src/")
            continue
        require(SAFE_FLAG.fullmatch(flag) is not None and UNSAFE_FLAG.fullmatch(flag) is None,
                f"{flag}: compiler flag is not allowed by the generic GOT profile")
        require(not (flag.startswith("-D") and asm_tokens(flag[2:].replace("=", " "))),
                f"{flag}: macro definitions must not name inline assembly")


def check_asm_label_bindings(spec, labels):
    """Every asm label renames a declaration to a bound external function (clone or retail name)."""
    bindings = spec.get("external_functions", {})
    for name in sorted(labels):
        require(not name.startswith(".") and name in bindings and name not in spec["symbols"]
                and name not in spec.get("extra_definitions", ()),
                f"asm label {name!r} must name a function bound in external_functions")
        require(".clone." not in name or ASM_LABEL_NAME.fullmatch(name) is not None,
                f"asm label {name!r} is a malformed clone name")


def check_source(spec, root=ROOT):
    """Reject inline assembly in the unit source and every quoted include it reaches under src/;
    an asm label renaming an extern function declaration to a bound name is the only exception."""
    root = Path(root).resolve()
    src = (root / "src").resolve()
    search = [src.parent / d for d in include_dirs(spec["flags"])]
    pending, seen, labels = [(root / spec["source"]).resolve()], set(), set()
    while pending:
        path = pending.pop()
        if path in seen:
            continue
        seen.add(path)
        require(path.is_file() and src in path.parents, f"{path}: unit source must be a file under src/")
        text = path.read_text(encoding="utf-8", errors="strict")
        check_generated_identifiers(text, str(path.relative_to(root)))
        if spec.get("verification_mode") == TU_MODE:
            from .tu_rules import CLONE_SPELLING
            spelled = CLONE_SPELLING.search(text)
            require(spelled is None, f"{path.relative_to(root)}: a {TU_MODE} source spells the GCC clone name "
                                     f"{spelled.group(0) if spelled else ''}")
        try:
            labels.update(name for name, _ in asm_labels(text))
        except ValueError as error:
            raise ValueError(f"generic GOT: {path.relative_to(root)}: {error}") from None
        for name in INCLUDE.findall(text):
            for base in (path.parent, *search):
                candidate = (base / name).resolve()
                if candidate.is_file():
                    if src in candidate.parents:
                        pending.append(candidate)
                    break
    check_asm_label_bindings(spec, labels)


ARM_BINDING_KEYS = frozenset(("address", "size", "sha256", "mode"))


def external_bindings(spec):
    """Validate external_functions; ARM-mode callees carry "mode": "arm".

    Thumb functions and PLT imports use the shared thumb_calls schema. An ARM
    function reached by a Thumb BLX (for example get_info at 0x5792d0) is
    declared with its word-aligned retail address, size, SHA-256 and
    "mode": "arm"; the linked BLX target and the retail ARM symbol are proven
    separately.
    """
    from .thumb_calls import binding_specs
    if "external_functions" not in spec:
        return {}
    entries = spec["external_functions"]
    require(isinstance(entries, dict) and entries, "external_functions must be a nonempty mapping")
    arm = {name: entry for name, entry in entries.items() if isinstance(entry, dict) and "mode" in entry}
    plain = {name: entry for name, entry in entries.items() if name not in arm}
    checked = binding_specs({**spec, "external_functions": plain}) if plain else {}
    for name, entry in arm.items():
        require(isinstance(name, str) and NAME.fullmatch(name) is not None
                and set(entry) == ARM_BINDING_KEYS and entry["mode"] == "arm"
                and isinstance(entry["address"], str) and HEX.fullmatch(entry["address"]) is not None
                and type(entry["size"]) is int and entry["size"] > 0
                and isinstance(entry["sha256"], str) and SHA.fullmatch(entry["sha256"]) is not None,
                f"{name}: ARM external binding requires address, size, sha256 and mode \"arm\"")
        value = int(entry["address"], 16)
        require(0 < value and value % 4 == 0 and value + entry["size"] <= 0x100000000,
                f"{name}: ARM external function needs a word-aligned ARM address")
    return {name: (arm[name] if name in arm else checked[name]) for name in entries}


def validate_arm_binding(retail, name, entry):
    """Prove an ARM-mode external against the live retail image."""
    symbol = select(retail, name, int(entry["address"], 16), kind="code")
    section = retail.sections[symbol.st_shndx]
    require(symbol.is_func and not symbol.is_thumb and symbol.st_value % 4 == 0
            and section.name == ".text" and symbol.st_size == entry["size"]
            and digest(symbol_bytes(retail, symbol)) == entry["sha256"],
            f"{name}: ARM external binding differs from pinned retail evidence")
    mapping = [s for s in retail.symbols if s.table == ".symtab" and s.st_shndx == symbol.st_shndx
               and s.name.startswith(("$a", "$t")) and s.st_value == symbol.st_value]
    require([s.name[:2] for s in mapping] == ["$a"], f"{name}: retail entry is not ARM code")
    # The pinned bytes are only a sound identity if no dynamic relocation rewrites them.
    assert_relocation_free(retail, symbol)


def local_objects(section, entry):
    """The declared compiler-local objects (CSWTCH tables) of a local_rodata span.

    `local_objects` is the sorted list of [offset, size] pairs, each wholly inside the span and
    not overlapping the next. Absent means the span must hold no named symbol at all.
    """
    if "local_objects" not in entry:
        return []
    rows = entry["local_objects"]
    require(isinstance(rows, list) and rows and all(
        isinstance(row, list) and len(row) in (2, 3, 4) and all(type(v) is int for v in row[:2])
        and row[0] >= 0 and row[1] > 0 and row[0] + row[1] <= entry["size"] and object_row_ok(row)
        for row in rows)
        and sorted(rows, key=lambda r: r[0]) == rows and all(a[0] + a[1] <= b[0] for a, b in zip(rows, rows[1:])),
        f"{section}: local_objects must be sorted, disjoint rows inside the span: [offset, size], "
        "[offset, size, _ZZ prefix], [offset, size, _ZZ name, \"exact\"], [offset, size, _ZZ<f>E, \"C.N\"], "
        "[offset, size, name, \"named\"] or [offset, size, retail name, \"foreign\"]")
    return [tuple(row) for row in rows]


def object_row_ok(row):
    """Shape of one local_objects row (see local_objects)."""
    if len(row) == 2:
        return True
    if not isinstance(row[2], str):
        return False
    if len(row) == 3:
        return LOCAL_CONSTANT_PREFIX.fullmatch(row[2]) is not None
    kind = row[3]
    if kind == "exact":
        return LOCAL_CONSTANT_PREFIX.fullmatch(row[2]) is not None
    if kind == "C.N":
        return COMPOUND_PREFIX.fullmatch(row[2]) is not None
    if kind == "named":
        return NAME.fullmatch(row[2]) is not None and not is_generated_name(row[2]) and ".clone." not in row[2]
    if kind == "foreign":
        return NAME.fullmatch(row[2]) is not None
    return False


COMPLETE_DESTRUCTOR = re.compile(r"_Z\w*D1Ev\Z")


def discarded_twin(name, selected):
    """got-tools-v3.4 C2-only units: the selected base-object variant (C2/D2) of a discarded
    complete-object variant (C1/D1), or None. Retail must lack the C1/D1 (checked by name in both
    symbol tables) and the two sections must be identical (analyze_object)."""
    position = structor_position(name)
    if position is None or name[position:position + 2] not in ("C1", "D1"):
        return None
    twin = name[:position + 1] + "2" + name[position + 2:]
    return twin if twin in selected else None


def structor_position(name):
    """Index of the constructor/destructor marker (C1/C2/D0/D1/D2) of `_ZN<source-names><marker>E...`,
    found by walking the length-prefixed source names (so `_ZN3C1EC1Ev` finds the second C1), or
    None for anything else (templates, substitutions, operators)."""
    if not name.startswith("_ZN"):
        return None
    i = 3
    seen = 0
    while i < len(name) and name[i].isdigit():
        j = i
        while j < len(name) and name[j].isdigit():
            j += 1
        i = j + int(name[i:j])
        seen += 1
    if seen and i + 2 < len(name) and name[i] in "CD" and name[i + 1] in "012" and name[i + 2] == "E":
        return i
    return None


def structor_siblings(name):
    """got-tools-v3.7.8: the other constructor (C1/C2) or destructor (D0/D1/D2) variants of a
    `_ZN...<marker>E...` structor name, or an empty set."""
    position = structor_position(name)
    if position is None:
        return set()
    marker = name[position]
    variants = ("C1", "C2") if marker == "C" else ("D0", "D1", "D2")
    return {name[:position] + v + name[position + 2:] for v in variants} - {name}


def vtable_destructors(name):
    """got-tools-v3.7.18: the D0/D1/D2 names of the class whose vtable is *name* (`_ZTV<class>`), or an
    empty set for any other name."""
    if not name.startswith("_ZTV"):
        return set()
    owner = name[4:]
    stem = "_Z" + owner[:-1] if owner.startswith("N") and owner.endswith("E") else "_ZN" + owner
    return {f"{stem}{variant}Ev" for variant in ("D0", "D1", "D2")}


def discarded_sibling(name, kept):
    """The complete-object variant (D1/C1) of a discarded base-object variant (D2/C2)."""
    if DISCARDED_DESTRUCTOR.fullmatch(name):
        candidates = [name[:-4] + "D1Ev"]
    else:
        candidates = [name[:i] + "C1E" + name[i + 3:] for i in range(len(name)) if name.startswith("C2E", i)]
    matches = [c for c in candidates if c in kept]
    require(name.startswith("_Z") and len(matches) == 1,
            f"{name}: discarded definition must be a D2/C2 whose D1/C1 sibling is selected or an extra")
    return matches[0]


def discarded_of(spec):
    return list(spec.get("discarded_definitions", []))


def validate_tu_key(spec):
    """got-tools-v3.7: "tu" is required exactly in miami_tu_v1, where the legacy-only features
    (section_companions, oversize_bounds) are refused."""
    from .tu_rules import LEGACY_ONLY_KEYS, unit_tu
    tu_mode = spec["verification_mode"] == TU_MODE
    require(("tu" in spec) == tu_mode, f"\"tu\" is required in {TU_MODE} and allowed only there")
    if tu_mode:
        unit_tu(spec)
        for key in LEGACY_ONLY_KEYS:
            require(key not in spec, f"{key} is allowed only on legacy units, not in {TU_MODE}")
    require(tu_mode or "comdat_referrers" not in spec, f"comdat_referrers is allowed only in {TU_MODE}")
    require(tu_mode or "foreign_comdats" not in spec, f"foreign_comdats is allowed only in {TU_MODE}")
    require(tu_mode or "kept_weak" not in spec, f"kept_weak is allowed only in {TU_MODE}")
    require(tu_mode or "library_comdats" not in spec, f"library_comdats is allowed only in {TU_MODE}")
    require(tu_mode or "weak_statics" not in spec, f"weak_statics is allowed only in {TU_MODE}")
    require(tu_mode or "open_extras" not in spec, f"open_extras is allowed only in {TU_MODE}")
    require(tu_mode or not any("merged_foreign" in entry for entry in spec.get("local_rodata", {}).values()
                               if isinstance(entry, dict)),
            f"merged_foreign local_rodata is allowed only in {TU_MODE}")


def tu_of(spec):
    return dict(spec["tu"]) if "tu" in spec else None


def validate_spec(spec, root=ROOT):
    """Validate the closed config schema; return (bindings, globals, rodata)."""
    require(isinstance(spec, dict) and set(spec) <= KEYS
            and {"source", "flags", "symbols", "verification_mode"} <= set(spec)
            and spec["verification_mode"] in MODES, "unit keys differ from the generic schema")
    validate_tu_key(spec)
    require(isinstance(spec["source"], str) and spec["source"].startswith("src/")
            and isinstance(spec["flags"], list) and all(isinstance(f, str) for f in spec["flags"])
            and ("-fPIC" in spec["flags"] or "-fpic" in spec["flags"]),
            "generic GOT units require a source path and position-independent flags")
    check_flags(spec["flags"])
    check_source(spec, root)
    require(isinstance(spec["symbols"], dict) and (spec["symbols"] or isinstance(spec, ProofSpec)),
            "selected symbols must be a nonempty mapping")
    spec = proof_spec(spec)  # v3.7.11: a credited static initializer is proven as static_initializer
    symbols = spec["symbols"]
    for name, entry in symbols.items():
        require(NAME.fullmatch(name) and isinstance(entry, dict)
                and set(entry) in ({"kind", "address"}, {"kind", "address", "binding"})
                and entry["kind"] == "code" and entry.get("binding", "local") == "local",
                f"{name}: generic GOT units select code only (optional \"binding\": \"local\")")
        _hex(entry["address"], f"{name} address")
    # The complete retail declaration set, built once.
    declared = {row[0] for row in full_rows(load_base(root))}
    for name in local_selections(spec):
        require(name not in declared, f"{name}: a local selection cannot share a retail global's name")
        require(not name.startswith("_GLOBAL__") and not CSWTCH.fullmatch(name)
                and (".clone." not in name or ASM_LABEL_NAME.fullmatch(name) is not None),
                f"{name}: compiler-generated initializers and tables cannot be selected; "
                "only a well-formed GCC clone, __tcf_N or a named local function")
    for name, entry in (spec.get("external_functions") or {}).items():
        require(name in declared or not (isinstance(entry, dict) and "plt_got" in entry),
                f"{name}: a local binding (no retail declaration) cannot carry plt_got")
    bindings = external_bindings(spec)
    require(not any("arm_code" in entry for entry in bindings.values()),
            "defined ARM callees are not supported by the generic GOT profile")
    require(not set(bindings) & set(symbols), "a selected function cannot also be an external binding")
    base = load_base(root)
    plt = plt_by_name(base)
    for name, entry in bindings.items():
        if "plt_got" in entry:
            row = plt.get(name)
            require(row is not None and row["address"] == hex(int(entry["address"], 0))
                    and row["got_address"] == hex(int(entry["plt_got"], 0)) and row["sha256"] == entry["sha256"]
                    and entry["size"] == 12, f"{name}: PLT binding differs from the pinned retail PLT")
    globals_ = spec.get("external_globals", {})
    require(isinstance(globals_, dict), "external_globals must be a mapping")
    slots = references_by_slot(base)
    seen = set()
    for name, entry in globals_.items():
        require(NAME.fullmatch(name) and isinstance(entry, dict) and set(entry) == {"got_slot"},
                f"{name}: generic external global requires exactly got_slot")
        slot = _hex(entry["got_slot"], f"{name} got_slot")
        row = slots.get(slot)
        require(row is not None and row["name"] == name and slot not in seen,
                f"{name}: retail GOT slot {entry['got_slot']} names a different symbol")
        seen.add(slot)
    rodata = spec.get("local_rodata", {})
    require(isinstance(rodata, dict), "local_rodata must be a mapping")
    spans = []
    for section, entry in rodata.items():
        require(isinstance(section, str) and section.startswith(".rodata") and NAME.fullmatch(section)
                and isinstance(entry, dict) and {"address", "size", "sha256"} <= set(entry)
                <= {"address", "size", "sha256", "local_objects", "merged_foreign", "suffix",
                    "suffix_alignment", "tail_merged"}
                and type(entry["size"]) is int and entry["size"] > 0
                and isinstance(entry["sha256"], str) and SHA.fullmatch(entry["sha256"]),
                f"{section}: local_rodata requires address, size and sha256")
        if "merged_foreign" in entry:
            from .tu_rules import MERGED_SECTION
            require(entry["merged_foreign"] is True and "local_objects" not in entry
                    and entry.get("suffix", True) is True
                    and section.startswith(".rodata.") and not MERGED_SECTION.match(section),
                    f"{section}: merged_foreign must be true on a named .rodata.<name> span without local_objects")
        require("suffix" not in entry or "merged_foreign" in entry,
                f"{section}: suffix is allowed only on a merged_foreign span")
        start = _hex(entry["address"], f"{section} address")
        validate_string_merge_keys(spec, section, entry, start)
        require(not any(len(r) == 4 and r[3] in ("named", "foreign") and r[2] in declared
                        for r in local_objects(section, entry)),
                f"{section}: a named or foreign local object cannot carry a retail global's name")
        spans.append((start, start + entry["size"]))
    spans.sort()
    require(all(a[1] <= b[0] for a, b in zip(spans, spans[1:])), "local_rodata spans overlap")
    extras = spec.get("extra_definitions", [])
    require(isinstance(extras, list) and extras == sorted(set(extras))
            and ("extra_definitions" not in spec or extras), "extra_definitions must be a sorted unique nonempty list")
    defined = retail_definition_rows(root)
    for name in extras:
        row = defined.get(name) if isinstance(name, str) and NAME.fullmatch(name) else None
        require(row is not None and row[4] in (1, 2) and row[5] == 0 and name not in symbols
                and name not in bindings, f"{name}: extra definition must be an unselected defined retail global")
    referrers = spec.get("comdat_referrers", {})
    require(isinstance(referrers, dict) and ("comdat_referrers" not in spec or referrers)
            and list(referrers) == sorted(referrers), "comdat_referrers must be a sorted nonempty mapping")
    for name, entry in referrers.items():
        require(name in extras and defined[name][4] == 1 and isinstance(entry, dict)
                and set(entry) == {"sha256", "relocations_sha256"}
                and all(isinstance(value, str) and SHA.fullmatch(value) for value in entry.values()),
                f"{name}: a COMDAT referrer must be a data extra_definitions entry with sha256 and "
                "relocations_sha256")
    kept = spec.get("kept_weak", [])
    require(isinstance(kept, list) and kept == sorted(set(kept)) and ("kept_weak" not in spec or kept)
            and all(name in symbols for name in kept), "kept_weak must be a sorted unique nonempty list of selections")
    for name in kept:
        require(name in defined and defined[name][3] == 2,
                f"{name}: kept_weak lists only retail-WEAK selections")
    foreign = spec.get("foreign_comdats", {})
    require(isinstance(foreign, dict) and ("foreign_comdats" not in spec or foreign)
            and list(foreign) == sorted(foreign), "foreign_comdats must be a sorted nonempty mapping")
    for name, entry in foreign.items():
        require(name in extras and name not in referrers and defined[name][3] == 2 and isinstance(entry, dict)
                and set(entry) == {"sha256", "relocations_sha256"}
                and all(isinstance(value, str) and SHA.fullmatch(value) for value in entry.values()),
                f"{name}: a foreign COMDAT must be a retail-WEAK extra_definitions entry with sha256 and "
                "relocations_sha256")
    library = spec.get("library_comdats", {})
    require(isinstance(library, dict) and ("library_comdats" not in spec or library)
            and list(library) == sorted(library), "library_comdats must be a sorted nonempty mapping")
    for name, entry in library.items():
        require(name in extras and name not in foreign and defined[name][3:5] == [2, 2]
                and isinstance(entry, dict) and (int(defined[name][1], 16) & 1 or "shared" in entry)
                and set(entry) - {"shared"} == {"sha256", "relocations_sha256"}
                and all(isinstance(entry[key], str) and SHA.fullmatch(entry[key])
                        for key in ("sha256", "relocations_sha256")),
                f"{name}: a library COMDAT must be a retail-WEAK Thumb function in extra_definitions (and not "
                "in foreign_comdats) with sha256 and relocations_sha256")
        require("shared" not in entry or (isinstance(entry["shared"], str) and entry["shared"] in library
                                          and isinstance(library[entry["shared"]], dict)
                                          and library[entry["shared"]].get("shared") == entry["shared"]),
                f"{name}: \"shared\" must name the first library COMDAT of its section, which names itself")
    statics = spec.get("weak_statics", [])
    require(isinstance(statics, list) and ("weak_statics" not in spec or statics)
            and all(isinstance(name, str) for name in statics) and statics == sorted(set(statics)),
            "weak_statics must be a sorted unique nonempty list")
    for name in statics:
        from .tu_rules import static_owner
        owner = static_owner(name)
        require(name in extras and name not in foreign and name not in referrers and defined[name][3:5] == [2, 1]
                and owner in symbols and owner in defined and defined[owner][3] == 2,
                f"{name}: a weak static must be a retail-WEAK object in extra_definitions (and in no other list), "
                "the static of a selected retail-WEAK function")
    opened = spec.get("open_extras", {})
    require(isinstance(opened, dict) and ("open_extras" not in spec or opened)
            and list(opened) == sorted(opened), "open_extras must be a sorted nonempty mapping")
    for name, uses in opened.items():
        require(name in extras and name not in foreign and name not in library and defined[name][4] == 2,
                f"{name}: an open extra must be a function in extra_definitions and in no other list")
        require(isinstance(uses, list) and uses and all(isinstance(use, str) for use in uses)
                and uses == sorted(set(uses))
                and all(use in bindings or use in globals_ or use in rodata or use in spec.get("local_data", {})
                        for use in uses),
                f"{name}: an open extra lists names, sorted and unique, each one declared in external_functions, "
                "external_globals, local_rodata or local_data")
    validate_local_extras(spec, root)
    validate_oversize_bounds(spec)
    validate_companions(spec, root)
    validate_unit_globals(spec, root)
    require(not set(unit_globals_of(spec)) & set(external_bindings(spec)), "a unit_global cannot be a function binding")
    require(not set(companions_of(spec)) & set(external_bindings(spec)), "a section companion cannot be a binding")
    require(not set(local_extras_of(spec)) & set(bindings), "a local extra cannot also be a binding")
    discarded = spec.get("discarded_definitions", [])
    require(isinstance(discarded, list) and discarded == sorted(set(discarded))
            and ("discarded_definitions" not in spec or discarded),
            "discarded_definitions must be a sorted unique nonempty list")
    for name in discarded:
        require(isinstance(name, str) and NAME.fullmatch(name) is not None
                and name not in symbols and name not in extras and name not in bindings
                and name not in globals_, f"{name}: a discarded definition cannot be selected, an extra or external")
        if discarded_twin(name, set(symbols)) is None:
            discarded_sibling(name, set(symbols) | set(extras))
        # Recorded replay (CI) proof of absence; validate_retail repeats it on the live image.
        require(name not in declared, f"{name}: discarded definition exists in retail")
    local_data_of(spec)
    require(not set(rodata) & set(spec.get("local_data", {})), "a section is both local_rodata and local_data")
    static_initializer_of(spec)
    tables = jump_tables_of(spec)
    require(not any(part.get("kind") == "named" and part["object"] in declared
                    for entry in tables.values() for part in entry.get("parts", ())),
            ".rodata: a named part has the name of a retail global")
    names = [*rodata, *spec.get("local_data", {}), *tables]
    require(len(names) == len(set(names)), "a section may appear in only one of local_rodata, local_data and "
                                           "jump_tables")
    return bindings, globals_, rodata


# got-tools-v3.7.13: the only mergeable string section whose tail merging is modelled. GCC -O2 puts
# every string literal there at a 4-byte boundary (SHF_MERGE | SHF_STRINGS, entsize 1, align 4).
TAIL_MERGED_SECTION = ".rodata.str1.4"
STRING_ALIGNMENT = 4


def validate_string_merge_keys(spec, section, entry, start):
    """got-tools-v3.7.13 schema of `suffix_alignment` (a merged_foreign suffix) and `tail_merged`
    (the unit's own `.rodata.str1.4`), both miami_tu_v1 only."""
    if "suffix_alignment" in entry:
        require(spec["verification_mode"] == TU_MODE and entry.get("suffix") is True
                and type(entry["suffix_alignment"]) is int and entry["suffix_alignment"] == STRING_ALIGNMENT
                and start % STRING_ALIGNMENT == 0,
                f"{section}: suffix_alignment must be 4 on a 4-aligned {TU_MODE} merged_foreign suffix")
    if "tail_merged" in entry:
        rows = entry["tail_merged"]
        require(spec["verification_mode"] == TU_MODE and section == TAIL_MERGED_SECTION
                and set(entry) == {"address", "size", "sha256", "tail_merged"} and start % STRING_ALIGNMENT == 0
                and isinstance(rows, list) and rows
                and all(isinstance(row, list) and len(row) == 2
                        and all(type(v) is int and v >= 0 and v % STRING_ALIGNMENT == 0 for v in row)
                        and row[0] != row[1] for row in rows)
                and all(a[0] < b[0] for a, b in zip(rows, rows[1:])),
                f"{section}: tail_merged is a sorted nonempty list of [string offset, containing string offset] "
                f"(4-aligned compiled offsets) on a {TU_MODE} {TAIL_MERGED_SECTION} span")


def tail_merge_model(raw, label):
    """got-tools-v3.7.13: what GNU ld 2.19's SEC_MERGE|SEC_STRINGS pass (bfd/merge.c) makes of one
    `.rodata.str1.4` input section whose strings all start 4-aligned: ([[offset, container
    offset]], {compiled offset: linked offset}, linked bytes). A string is dropped when it is the tail (NUL included) of a longer string and
    the length difference is a multiple of the 4-byte alignment; the others keep their order, each
    at the next 4-byte boundary. Refused: an empty or repeated string, a string that is not
    4-aligned, nonzero padding, or a string with more than one possible surviving container."""
    strings, offset = {}, 0
    while offset < len(raw):
        end = raw.find(b"\0", offset)
        require(end > offset, f"{label}: the pool holds an empty or unterminated string at {offset:#x}")
        text = raw[offset:end + 1]
        require(text not in strings.values(), f"{label}: the pool repeats the string at {offset:#x}")
        strings[offset] = text
        following = min((end + STRING_ALIGNMENT) & -STRING_ALIGNMENT, len(raw))
        require(not any(raw[end + 1:following]), f"{label}: the pool's padding at {end + 1:#x} is not zero")
        offset = following
    containers = {o: [c for c, longer in strings.items() if len(longer) > len(text) and longer.endswith(text)
                      and (len(longer) - len(text)) % STRING_ALIGNMENT == 0] for o, text in strings.items()}
    rows, linked, image = [], {}, b""
    for o, text in strings.items():
        if not containers[o]:
            image += bytes(-len(image) % STRING_ALIGNMENT)
            linked[o] = len(image)
            image += text
    for o, found in containers.items():
        if found:
            kept = [c for c in found if c in linked and not containers[c]]
            require(len(kept) == 1, f"{label}: the string at {o:#x} has several possible containers")
            rows.append([o, kept[0]])
    for o, c in rows:
        linked[o] = linked[c] + len(strings[c]) - len(strings[o])
    return rows, linked, image


def tail_merged_pool(compiled, section, name, entry):
    """got-tools-v3.7.13: prove a `tail_merged` pool in the object; {compiled offset: linked offset}.
    The declared rows are exactly the merges ld makes and the declared size and sha256 are those
    of the merged pool. The link is still ld's own, and its section size, bytes and every literal
    are compared afterwards."""
    require(section.sh_flags & (SHF_MERGE | SHF_STRINGS) == SHF_MERGE | SHF_STRINGS and section.sh_entsize == 1
            and section.sh_addralign == STRING_ALIGNMENT,
            f"{name}: a tail_merged pool must be a mergeable string section with 4-byte alignment")
    rows, linked, image = tail_merge_model(
        compiled.data[section.sh_offset:section.sh_offset + section.sh_size], name)
    require(rows == entry["tail_merged"], f"{name}: the pool's tail merges {rows} differ from tail_merged")
    # The assembler pads the pool's end to its alignment.
    image += bytes(-len(image) % STRING_ALIGNMENT)
    require(len(image) == entry["size"] and digest(image) == entry["sha256"],
            f"{name}: the tail-merged pool ({len(image)} bytes, sha256 {digest(image)}) differs from its declaration")
    return linked


def tail_pool_target(pool, value, word, label):
    """got-tools-v3.7.13: (compiled string offset, symbol offset in the merged pool) of a GOTOFF
    literal with symbol value *value* and addend *word*; it must address a whole string."""
    place = value + word
    require(place in pool, f"{label}: GOTOFF does not address a string start of a tail_merged pool")
    return place, pool[place] - word


def check_extra_tail_reference(tail_pools, target, name):
    """got-tools-v3.7.13: only selections, whose bytes are compared, may address a tail_merged pool."""
    require(target.is_undefined or target.st_shndx not in tail_pools,
            f"{name}: an extra definition addresses a tail_merged pool")


def check_tail_merged_uses(analysis_sites, rodata):
    """got-tools-v3.7.13: every string of a `tail_merged` row is addressed by a selected function,
    so a retail literal word proves its address."""
    used = {(row["section"], row["compiled_offset"]) for row in analysis_sites
            if "compiled_offset" in row and "companion" not in row and row["function"] != STATIC_INIT_KEY}
    for name, entry in rodata.items():
        for offset, _ in entry.get("tail_merged", ()):
            require((name, offset) in used,
                    f"{name}: no selected function addresses the tail-merged string at {offset:#x}")


def jump_tables_of(spec):
    """Validated jump_tables: {".rodata.<selected function>": {"address", "size", "sha256"}}."""
    tables = spec.get("jump_tables", {})
    require(isinstance(tables, dict) and ("jump_tables" not in spec or tables), "jump_tables must be a nonempty mapping")
    for name, entry in tables.items():
        if name == ".rodata":
            shared_rodata_parts(spec, entry)
            continue
        owner = name[len(".rodata."):] if isinstance(name, str) and name.startswith(".rodata.") else None
        require(owner in spec["symbols"] and NAME.fullmatch(name) is not None
                and isinstance(entry, dict) and set(entry) == {"address", "size", "sha256"}
                and type(entry["size"]) is int and entry["size"] > 0 and entry["size"] % 4 == 0
                and isinstance(entry["sha256"], str) and SHA.fullmatch(entry["sha256"]) is not None,
                f"{name}: a jump table is .rodata.<selected function> with address, size (4n) and sha256")
        require(_hex(entry["address"], f"{name} address") % 4 == 0, f"{name}: jump table address is not 4-aligned")
    return tables


def jump_table_layout(compiled, spec, selected, sinit=None):
    """{table section index: description} for each declared jump table, proven in the object.

    The section is `.rodata.<fn>` of the declared size: read-only PROGBITS holding only `$d`,
    `.L*` labels and its section symbol. Every word carries exactly one R_ARM_REL32 REL relocation
    against the section symbol or a LOCAL symbol of the owning function's selected section, and its
    case target (symbol + addend - 4i) is a halfword inside that function's own extent. Section
    groups may hold only the function section, the table and their REL sections.
    """
    table = _symbol_table(compiled)
    result = {}
    owners = {s.name: (index, s) for index, row in selected.items() for s in row[3]}
    for name, entry in jump_tables_of(spec).items():
        if name == ".rodata":
            result.update(shared_jump_table_layout(compiled, spec, entry, owners, table, sinit))
            continue
        fn = name[len(".rodata."):]
        matches = [s for s in compiled.sections if s.name == name]
        require(len(matches) == 1 and matches[0].sh_type == SHT_PROGBITS and matches[0].is_alloc
                and not matches[0].is_exec and not matches[0].sh_flags & 1 and matches[0].sh_size == entry["size"],
                f"{name}: compiled jump table section differs from its declaration")
        section = matches[0]
        require(fn in owners, f"{name}: the owning function is not a selected function of the object")
        owner_index, function = owners[fn]
        start, end = address(function), address(function) + function.st_size
        members = [s for s in table if s.st_shndx == section.index]
        require(all(s.st_bind == 0 and (s.st_type == 3 or (s.st_type == 0 and (s.name == "$d" or MAPPING_SYMBOL.fullmatch(s.name)
                                                                              and s.name.startswith("$d")
                                                                              or s.name.startswith(".L"))))
                    for s in members), f"{name}: jump table section holds named symbols")
        labels = {s.st_value for s in members if s.name.startswith(".L")}
        sites = [r for r in relocations(compiled) if r.type_id and r.target_section == section.index]
        locations = sorted(r.location for r in sites)
        require(locations == list(range(0, section.sh_size, 4)),
                f"{name}: every jump table word needs exactly one relocation")
        raw = compiled.data[section.sh_offset:section.sh_offset + section.sh_size]
        for site in sites:
            target = table[site.symbol_index] if site.symbol_table == ".symtab" else None
            require(site.type_id == R_ARM_REL32 and site.addend is None and site.overlap_width == 4
                    and target is not None and not target.is_undefined and target.st_bind == 0
                    and target.st_shndx == owner_index and target.st_type in (0, 2, 3),
                    f"{name}+{site.location:#x}: jump table entry must be R_ARM_REL32 to the owning function's section")
            addend = struct.unpack_from("<i", raw, site.location)[0]
            case = (target.st_value & ~1 if target.st_type == 2 else target.st_value) + addend - site.location
            require(case % 2 == 0 and start <= case < end,
                    f"{name}+{site.location:#x}: jump table case {case:#x} lies outside {fn}")
        # One owner: the only references are GOTOFF32 literals inside the owning function, each
        # addressing a table start (a `.L` label); the start of the section is referenced.
        references = [r for r in relocations(compiled) if r.type_id and r.target_section != section.index
                      and r.symbol_table == ".symtab" and table[r.symbol_index].st_shndx == section.index]
        offsets = set()
        for site in references:
            target = table[site.symbol_index]
            literal = site.location - (function.st_value & ~1)
            body = symbol_bytes(compiled, function)
            require(site.type_id == R_ARM_GOTOFF32 and site.target_section == owner_index
                    and 0 <= literal and literal + 4 <= len(body) and target.st_bind == 0,
                    f"{name}: jump table referenced other than by a GOTOFF literal of {fn}")
            offset = target.st_value + struct.unpack_from("<i", body, literal)[0]
            require(offset in labels, f"{name}: GOTOFF from {fn}+{literal:#x} does not address a table start")
            offsets.add(offset)
        require(0 in offsets, f"{name}: the jump table start is not referenced by {fn}")
        for group in (s for s in compiled.sections if s.sh_type == SHT_GROUP):
            members_ = set(_group_members(compiled, group))
            if section.index in members_:
                allowed = {owner_index, section.index} | {s.index for s in compiled.sections
                                                          if s.sh_type in (SHT_REL, SHT_RELA)
                                                          and s.sh_info in (owner_index, section.index)}
                require(members_ <= allowed, f"{name}: jump table shares a section group with other sections")
        result[section.index] = {"name": name, "function": fn, "address": int(entry["address"], 16),
                                 "labels": labels}
    return result


def generated_stem(name):
    """`CSWTCH.78` and `CSWTCH.4066` share the stem `CSWTCH`; other names are their own stem."""
    return re.sub(r"\.\d+\Z", "", name) if re.fullmatch(r"CSWTCH\.\d+", name) else name


def shared_rodata_parts(spec, entry):
    """got-tools-v3.7.8: the parts of a shared plain `.rodata` jump_tables entry (miami_tu_v1 with
    -fno-data-sections, where GCC puts every jump table and CSWTCH table of the TU in one plain
    .rodata): {"address", "size", "sha256", "parts": [{"offset", "size", "function"} (a jump table
    of a selected function) or {"offset", "size", "object"} (a compiler LOCAL object such as
    CSWTCH.N)]}, in offset order, 4-aligned, tiling the section with gaps under 4 bytes.
    got-tools-v3.7.15: {"offset", "size", "object", "kind"} is a file-scope or function-local
    constant that retail's symbol table names: kind "named" with its exact symbol name, or "C.N"
    with `_ZZ<f>E`, as in local_objects.
    got-tools-v3.7.19: kind "global" is a file-scope constant that retail exports under exactly that
    name. It has no .symtab file group, so its place proves its owner: a part that is known to be the
    unit's own (a jump table, a named or a C.N part) must lie on each side of it."""
    require(spec.get("verification_mode") == TU_MODE and NO_DATA_SECTIONS in spec.get("flags", ())
            and isinstance(entry, dict) and set(entry) == {"address", "size", "sha256", "parts"}
            and type(entry["size"]) is int and entry["size"] > 0
            and isinstance(entry["sha256"], str) and SHA.fullmatch(entry["sha256"]) is not None
            and isinstance(entry["parts"], list) and entry["parts"],
            ".rodata: a shared jump table section (miami_tu_v1, -fno-data-sections) has address, size, "
            "sha256 and parts")
    require(_hex(entry["address"], ".rodata address") % 4 == 0, ".rodata: shared jump table address is not 4-aligned")
    cursor = 0
    for part in entry["parts"]:
        kind = "function" if isinstance(part, dict) and "function" in part else "object"
        listed = isinstance(part, dict) and "kind" in part
        require(isinstance(part, dict) and set(part) == {"offset", "size", kind, *(["kind"] if listed else [])}
                and type(part["offset"]) is int and type(part["size"]) is int and part["size"] > 0
                and part["offset"] % 4 == 0 and 0 <= part["offset"] - cursor < 4
                and (kind == "function" or listed or re.fullmatch(r"CSWTCH\.\d+", str(part["object"])) is not None)
                and (not listed or (kind == "object" and part["kind"] in ("named", "C.N", "global")
                                    and object_row_ok((part["offset"], part["size"], part["object"],
                                                       "named" if part["kind"] == "global" else part["kind"]))))
                and (kind == "object" or (part["size"] % 4 == 0 and part["function"] in spec["symbols"]))
                and isinstance(part[kind], str) and NAME.fullmatch(part[kind]) is not None,
                f".rodata: part {part!r} must be a 4-aligned jump table (of a selected function, 4n bytes) or "
                "object, in offset order")
        cursor = part["offset"] + part["size"]
    require(0 <= entry["size"] - cursor < 4, ".rodata: the parts do not tile the shared section")
    own = [p["offset"] for p in entry["parts"] if "function" in p or p.get("kind") in ("named", "C.N")]
    require(all(own and own[0] < p["offset"] < own[-1] for p in entry["parts"] if p.get("kind") == "global"),
            ".rodata: a global part needs a jump table, named or C.N part of the unit on each side")
    return entry["parts"]


def shared_part_key(part, stem=False):
    """(offset, size, name, kind) of an object part. A CSWTCH part has kind "CSWTCH", and with *stem*
    the name without its number."""
    kind = part.get("kind", "CSWTCH")
    return (part["offset"], part["size"],
            generated_stem(part["object"]) if stem and kind == "CSWTCH" else part["object"], kind)


def shared_symbol_key(symbol, start=0, stem=False):
    """shared_part_key of the part that *symbol*, an ELF object of the section at *start*, can be. The kind
    of a plainly named object follows its binding: LOCAL is "named", GLOBAL with default visibility is
    "global" (v3.7.19), and anything else, such as WEAK, is no part."""
    head, key = (symbol.st_value - start, symbol.st_size), generated_name_key(symbol.name)
    if key == ("CSWTCH",):
        return head + (generated_stem(symbol.name) if stem else symbol.name, "CSWTCH")
    if key is None:
        kind = {0: "named", 1: "global"}.get(symbol.st_bind)
        return head + (symbol.name, kind if kind != "global" or (symbol.st_other & 3) == 0 else None)
    return head + key


def check_jump_words(compiled, label, section, lo, hi, owner_index, function, sites, table):
    """Each word of [lo, hi) carries one R_ARM_REL32 REL relocation to the owning function's
    section whose case target (symbol + addend - word offset from the table start) is a halfword
    inside the function."""
    start, end = address(function), address(function) + function.st_size
    raw = compiled.data[section.sh_offset:section.sh_offset + section.sh_size]
    mine = [r for r in sites if lo <= r.location < hi]
    require(sorted(r.location for r in mine) == list(range(lo, hi, 4)),
            f"{label}: every jump table word needs exactly one relocation")
    for site in mine:
        target = table[site.symbol_index] if site.symbol_table == ".symtab" else None
        require(site.type_id == R_ARM_REL32 and site.addend is None and site.overlap_width == 4
                and target is not None and not target.is_undefined and target.st_bind == 0
                and target.st_shndx == owner_index and target.st_type in (0, 2, 3),
                f"{label}+{site.location - lo:#x}: jump table entry must be R_ARM_REL32 to the owning "
                "function's section")
        addend = struct.unpack_from("<i", raw, site.location)[0]
        case = (target.st_value & ~1 if target.st_type == 2 else target.st_value) + addend - (site.location - lo)
        require(case % 2 == 0 and start <= case < end,
                f"{label}+{site.location - lo:#x}: jump table case {case:#x} lies outside {function.name}")


def shared_jump_table_layout(compiled, spec, entry, owners, table, sinit=None):
    """got-tools-v3.7.8: the shared plain `.rodata` of a -fno-data-sections TU unit, proven part by
    part. The section has the declared size and is in no section group. Its symbols are the section
    symbol, `$d`, `.L*` labels and each declared CSWTCH object (LOCAL OBJECT, declared offset and
    size). Each jump table part is proven as a per-function jump table (one REL32 per word into its
    selected owner's section, cases inside the owner) and its start is addressed by a GOTOFF literal
    of the owner and of no other function. Object parts and the gaps carry no relocation; the gaps
    are zero. Every reference into the section is a GOTOFF literal of a selected function that
    addresses a part start. The linked section is compared with retail (sha256) like any table.
    got-tools-v3.7.15: a part with a kind is a compiled LOCAL object of that name (or `C.N` prefix),
    offset and size. A GOTOFF literal may address any byte inside it, because GCC reaches objects
    from shared section anchors; for the same reason it needs no reference of its own. The static
    initializer (*sinit*) may address only such parts.
    got-tools-v3.7.19: a "global" part is a compiled GLOBAL OBJECT of that name, offset and size. GCC
    reaches it through the GOT under -fPIC, so a selected function or the static initializer may refer
    to it by a GOT literal, and no GOTOFF literal may address any byte of it."""
    matches = [s for s in compiled.sections if s.name == ".rodata"]
    require(len(matches) == 1 and matches[0].sh_type == SHT_PROGBITS and matches[0].is_alloc
            and not matches[0].is_exec and not matches[0].sh_flags & 1 and matches[0].sh_size == entry["size"],
            ".rodata: compiled shared jump table section differs from its declaration")
    section = matches[0]
    for group in (s for s in compiled.sections if s.sh_type == SHT_GROUP):
        require(section.index not in set(_group_members(compiled, group)), ".rodata: the shared section is grouped")
    parts = entry["parts"]
    objects = [shared_part_key(p) for p in parts if "object" in p]
    members = [s for s in table if s.st_shndx == section.index]
    for s in members:
        key = shared_symbol_key(s)
        require((s.st_bind == 0 and (s.st_type == 3 or (s.st_type == 0 and (s.name == "$d" or s.name.startswith(".L")
                                                                            or (MAPPING_SYMBOL.fullmatch(s.name)
                                                                                and s.name.startswith("$d"))))))
                or (s.st_type == 1 and (s.st_bind == 0 or key[3] == "global") and key in objects),
                f".rodata: shared jump table section holds an undeclared symbol {s.name}")
    found = sorted(shared_symbol_key(s) for s in members if s.st_type == 1)
    require(found == objects, ".rodata: a declared shared object is not a compiled LOCAL object at its offset "
                              "(or GLOBAL, for a global part)")
    sites = [r for r in relocations(compiled) if r.type_id and r.target_section == section.index]
    data = compiled.data[section.sh_offset:section.sh_offset + section.sh_size]
    covered, cursor = set(), 0
    for part in [*parts, None]:
        stop = part["offset"] if part is not None else section.sh_size
        require(not any(data[cursor:stop]), ".rodata: a gap between shared parts is not zero")
        if part is None:
            break
        lo, hi = part["offset"], part["offset"] + part["size"]
        if "function" in part:
            fn = part["function"]
            require(fn in owners, f".rodata: {fn} is not a selected function of the object")
            owner_index, function = owners[fn]
            check_jump_words(compiled, f".rodata[{lo:#x}] ({fn})", section, lo, hi, owner_index, function, sites, table)
            covered.update(range(lo, hi, 4))
        cursor = hi
    require(all(r.location in covered for r in sites), ".rodata: a relocation lies outside the shared jump tables")
    starts = {p["offset"]: p for p in parts}
    named = [p for p in parts if p.get("kind") in ("named", "C.N")]
    exported = [p for p in parts if p.get("kind") == "global"]
    labels = {s.st_value for s in members if s.name.startswith(".L")}
    referenced = {}
    by_section = {index: s for index, s in owners.values()}
    if sinit is not None:
        by_section[sinit["index"]] = sinit["symbol"]
    for site in relocations(compiled):
        if not (site.type_id and site.target_section != section.index and site.symbol_table == ".symtab"
                and table[site.symbol_index].st_shndx == section.index):
            continue
        function = by_section.get(site.target_section)
        if (site.type_id == R_ARM_GOT_BREL and function is not None
                and shared_symbol_key(table[site.symbol_index])[3] == "global"):
            continue  # v3.7.19: analyze_object requires the external_globals entry with its retail GOT slot
        require(site.type_id == R_ARM_GOTOFF32 and function is not None,
                ".rodata: the shared section is referenced other than by a GOTOFF literal of a selected function")
        body = symbol_bytes(compiled, function)
        literal = site.location - (function.st_value & ~1)
        require(0 <= literal and literal + 4 <= len(body), ".rodata: a GOTOFF literal lies outside its function")
        offset = table[site.symbol_index].st_value + struct.unpack_from("<i", body, literal)[0]
        require(not any(p["offset"] <= offset < p["offset"] + p["size"] for p in exported),
                f".rodata: GOTOFF from {function.name}+{literal:#x} addresses a global part")
        if any(p["offset"] <= offset < p["offset"] + p["size"] for p in named):
            continue
        require(sinit is None or site.target_section != sinit["index"],
                f".rodata: the static initializer addresses {offset:#x}, which is not in a named or C.N part")
        part = starts.get(offset)
        require(part is not None, f".rodata: GOTOFF from {function.name}+{literal:#x} does not address a part start")
        require("object" in part or part["function"] == function.name,
                f".rodata: the jump table of {part.get('function')} is addressed by {function.name}")
        referenced.setdefault(offset, set()).add(function.name)
    for part in parts:
        require("kind" in part or part["offset"] in referenced, f".rodata: part at {part['offset']:#x} is not referenced by a "
                                               "selected function")
    return {section.index: {"name": ".rodata", "function": None, "address": int(entry["address"], 16),
                            "labels": labels}}


def validate_retail_jump_table(retail, spec, name, entry):
    """Live: the span is in a non-writable PROGBITS section, has the declared bytes, carries no
    dynamic relocation, holds only `$d` symbols and does not overlap the owning function."""
    start, size = int(entry["address"], 16), entry["size"]
    owner = retail.section_for_address(start)
    require(owner is not None and owner.sh_type == SHT_PROGBITS and owner.is_alloc and not owner.sh_flags & 1
            and not owner.is_exec and start + size <= owner.sh_addr + owner.sh_size,
            f"{name}: retail jump table is not inside a non-writable PROGBITS section")
    require(digest(retail.read_at(start, size)) == entry["sha256"], f"{name}: retail jump table bytes differ")
    require(not retail_got.normalize_relocations(retail, start, size), f"{name}: retail jump table carries relocations")
    inside = [s for s in retail.symbols if s.name and s.st_shndx
              and s.st_value < start + size and start < s.st_value + max(s.st_size, 1)]
    objects = [shared_part_key(p, stem=True) for p in entry.get("parts", ()) if "object" in p]
    # v3.7.8: a shared section's declared objects (CSWTCH.N) are retail LOCAL objects at their
    # offsets, of the declared size, with the same GCC-generated stem (the numbers differ).
    # v3.7.15: one to one, so the retail symbol table proves the extent of every object part. The
    # named and C.N ones also lie in the .symtab file group of the unit's TU.
    # v3.7.19: a global part is a GLOBAL object of exactly that name, once in .symtab and once in .dynsym.
    exported = [key for key in objects if key[3] == "global"]
    require(all(s.name == "$d" or (MAPPING_SYMBOL.fullmatch(s.name) and s.name.startswith("$d"))
                or (s.table == ".symtab" and s.st_bind == 0 and s.st_type == 1
                    and shared_symbol_key(s, start, stem=True) in objects)
                or (s.table in (".symtab", ".dynsym") and s.st_bind == 1 and s.st_type == 1
                    and shared_symbol_key(s, start) in exported) for s in inside),
            f"{name}: retail jump table span holds named symbols")
    require(sorted(shared_symbol_key(s, start, stem=True) for s in inside
                   if s.st_type == 1 and s.table == ".symtab") == objects,
            f"{name}: retail has no object at a declared part, or two")
    require(sorted(shared_symbol_key(s, start) for s in inside if s.st_type == 1 and s.table == ".dynsym") == exported,
            f"{name}: a global part is not exported exactly once by retail")
    if objects:
        from .tu_rules import unit_tu
        groups = {id(s): group for s, group in file_groups(retail)}
        require(all(groups.get(id(s)) == unit_tu(spec) for s in inside
                    if s.st_type == 1 and s.st_bind == 0 and generated_name_key(s.name) != ("CSWTCH",)),
                f"{name}: a named or C.N part is not a retail object of the unit's TU")
        # The jump table on one side of a global part has no name. The `$d` of the section start, which the
        # assembler of the unit's object wrote, places it in the TU.
        require(not exported or any(s.name == "$d" and s.table == ".symtab" and s.st_value == start
                                    and groups.get(id(s)) == unit_tu(spec) for s in inside),
                f"{name}: a section with a global part does not start at a $d of the unit's TU")
    if name == ".rodata":
        for part in entry["parts"]:
            if "function" in part:
                fn = part["function"]
                function = select(retail, fn, int(spec["symbols"][fn]["address"], 0), kind="code")
                require(start + size <= address(function) or address(function) + function.st_size <= start,
                        f"{name}: retail jump table overlaps {fn}")
        return
    fn = name[len(".rodata."):]
    function = select(retail, fn, int(spec["symbols"][fn]["address"], 0), kind="code")
    require(start + size <= address(function) or address(function) + function.st_size <= start,
            f"{name}: retail jump table overlaps {fn}")


def local_selections(spec):
    """Names of the selected retail STB_LOCAL functions (credited by address)."""
    return sorted(name for name, entry in spec["symbols"].items()
                  if isinstance(entry, dict) and entry.get("binding") == "local")


def validate_retail_local_selection(retail, name, entry):
    """By address: the only .symtab FUNC there, STB_LOCAL, in .text, of exactly this name, and no
    .dynsym symbol at the address."""
    value = int(entry["address"], 0)
    at = [s for s in retail.symbols if s.table == ".symtab" and s.st_type == 2 and s.st_value == value]
    require(len(at) == 1 and at[0].name == name and at[0].st_bind == 0
            and retail.sections[at[0].st_shndx].name == ".text"
            and not any(s.table == ".dynsym" and s.st_value == value for s in retail.symbols),
            f"{name}: the retail function at {entry['address']} is not this unexported local function")


def check_atexit_cleanup(compiled, name, symbol):
    """A selected `__tcf_N` must be GCC's own: registered from another section of the same object,
    which also calls __aeabi_atexit or __cxa_atexit."""
    table = _symbol_table(compiled)
    referencing, registering = set(), set()
    for site in relocations(compiled):
        if not site.type_id or site.symbol_table != ".symtab" or site.target_section == symbol.st_shndx:
            continue
        target = table[site.symbol_index]
        if target is symbol:
            referencing.add(site.target_section)
        if site.type_id == R_ARM_THM_CALL and target.is_undefined and target.name in ATEXIT_REGISTRARS:
            registering.add(site.target_section)
    # The same section must both take the cleanup's address and call the registrar.
    require(referencing & registering,
            f"{name}: a selected atexit cleanup must be registered (via __aeabi_atexit/__cxa_atexit) "
            "by a section of the same object that also references it")


def check_clone_selection(compiled, name, symbol, spec, selected_sections):
    """A selected `<f>.clone.N` must be GCC's own: no source can spell it (scan) or label a
    definition with it (asm labels only rename extern declarations), and a selected function of the
    same object calls it."""
    table = _symbol_table(compiled)
    callers = {site.target_section for site in relocations(compiled)
               if site.type_id == R_ARM_THM_CALL and site.symbol_table == ".symtab"
               and table[site.symbol_index] is symbol and site.target_section != symbol.st_shndx}
    require(callers & (set(selected_sections) - {symbol.st_shndx}),
            f"{name}: a selected clone must be called by another selected function of the same object")


def static_initializer_of(spec):
    """The declared static initializer {address, size, sha256}, or None. Credited only through a
    `symbols` entry (credited_initializer). got-tools-v3.8.0: an optional `init_array` is the retail
    address of its .init_array word, where the link then places the unit's own entry."""
    if "static_initializer" not in spec:
        return None
    entry = spec["static_initializer"]
    require(isinstance(entry, dict) and set(entry) - {"init_array"} == {"address", "size", "sha256"}
            and type(entry["size"]) is int and entry["size"] > 0 and entry["size"] % 2 == 0
            and isinstance(entry["sha256"], str) and SHA.fullmatch(entry["sha256"]) is not None,
            "static_initializer requires exactly address, size and sha256")
    value = _hex(entry["address"], "static_initializer address")
    require("init_array" not in entry or _hex(entry["init_array"], "init_array address") % 4 == 0,
            "static_initializer init_array must be the address of a word")
    require(value & 1 or entry["size"] % 4 == 0, "static_initializer ARM size must be a multiple of 4")
    return entry


def credited_initializer(spec):
    """got-tools-v3.7.11: the `symbols` name that credits the TU's static initializer, or None.

    Only a miami_tu_v1 unit may carry it, once, as {"kind": "code", "address", "binding": "local"}
    under its retail name (`_GLOBAL__I_<retail input path>`, ending in the TU's file name) and at
    the address of the declared `static_initializer`, whose proofs it rests on."""
    names = [name for name in spec.get("symbols", ()) if name.startswith(STATIC_INIT_PREFIX)]
    if not names:
        return None
    require(len(names) == 1, "a unit has one static initializer; two are selected")
    name, entry = names[0], spec["symbols"][names[0]]
    declared, tu = static_initializer_of(spec), spec.get("tu")
    require(spec["verification_mode"] == TU_MODE and tu is not None,
            f"{name}: a static initializer cannot be selected outside a miami_tu_v1 unit")
    require(isinstance(entry, dict) and set(entry) == {"kind", "address", "binding"}
            and (entry["kind"], entry["binding"]) == ("code", "local"),
            f"{name}: a selected static initializer requires exactly kind code, address and binding local")
    require(declared is not None and entry["address"] == declared["address"],
            f"{name}: a selected static initializer must be the declared static_initializer")
    require(NAME.fullmatch(name) is not None and name.endswith("_" + input_path_name(tu["name"])),
            f"{name}: the static initializer is not named after the TU {tu['name']}")
    return name


def input_path_name(path):
    """GCC's spelling of an input path inside `_GLOBAL__I_<path>`."""
    return re.sub(r"[^A-Za-z0-9_.$]", "_", path)


class ProofSpec(dict):
    """got-tools-v3.7.15: a unit without its credited static initializer. Only proof_spec makes one,
    after credited_initializer accepted the entry, so it is the one unit whose `symbols` may be
    empty: the initializer is then the unit's only selection. A plain copy is an ordinary unit."""


def proof_spec(spec):
    """The unit without its credited static initializer, which is not proven as a `.text.<name>`
    selection but by the complete static_initializer checks (one body, one proof)."""
    credited = credited_initializer(spec)
    if credited is None:
        return spec
    return ProofSpec({**spec, "symbols": {name: entry for name, entry in spec["symbols"].items()
                                          if name != credited}})


def object_symbol_name(image, spec, name):
    """The name *name* has in the unit's compiled or linked image. Only the credited static
    initializer differs, and only in the input path GCC was given. GCC drops everything up to the
    last `/`, so ours ends in the unit's source when the host spells the path with backslashes and
    is the bare file name when it uses slashes."""
    if name != credited_initializer(spec):
        return name
    found = [s.name for s in _symbol_table(image) if s.name.startswith(STATIC_INIT_PREFIX)]
    source = input_path_name(spec["source"])
    basename = input_path_name(spec["source"].rsplit("/", 1)[-1])
    require(len(found) == 1 and (found[0] in (STATIC_INIT_PREFIX + source, STATIC_INIT_PREFIX + basename)
                                 or found[0].endswith("_" + source)),
            f"{name}: the image needs exactly one static initializer, named after {spec['source']}; found {found}")
    return found[0]


def linked_initializer_row(linked, spec, name):
    """got-tools-v3.7.15: the credited initializer *name* as selected code of the context proof: its
    linked symbol, and the retail address, size, LOCAL binding and digest that got_context._selected
    requires of it. The proof also keeps dynamic relocations and other selected code out of it."""
    entry = spec["static_initializer"]
    return select(linked, object_symbol_name(linked, spec, name), kind="code"), {
        "address": int(entry["address"], 16), "size": entry["size"], "binding": 0, "sha256": entry["sha256"]}


def validate_retail_credited_initializer(retail, spec):
    """By address: the retail function is this unexported local, and its .symtab file group (the
    last STT_FILE symbol before it) is the unit's TU."""
    name = credited_initializer(spec)
    if name is None:
        return
    entry, tu = spec["symbols"][name], spec["tu"]
    validate_retail_local_selection(retail, name, entry)
    table = _symbol_table(retail)
    index = next(i for i, s in enumerate(table) if s.name == name and s.st_value == int(entry["address"], 0))
    group = max((i for i in range(index) if table[i].st_type == 4), default=None)
    require(group == tu["file_symbol_index"] and table[group].name == tu["name"],
            f"{name}: the retail static initializer is not in the .symtab file group of {tu['name']}")


def static_initializer_layout(compiled, spec):
    """Prove the object's static initializer isolated; return its description or None.

    Exactly one LOCAL FUNC `_GLOBAL__I_*` alone (with mapping symbols) in its own executable
    section named `.text.<symbol>`, of the declared size and mode, in no section group; exactly
    one init-like section, a 4-byte `.init_array` holding addend 0 and one R_ARM_TARGET1/ABS32
    relocation to that function; nothing else refers to the function or its section.
    """
    entry = static_initializer_of(spec)
    if entry is None:
        return None
    table = _symbol_table(compiled)
    value = int(entry["address"], 16)
    candidates = [s for s in table if s.name.startswith(STATIC_INIT_PREFIX)]
    require(len(candidates) == 1, "static_initializer needs exactly one _GLOBAL__I_ function in the object")
    symbol = candidates[0]
    require(symbol.st_bind == 0 and symbol.st_type == 2 and 0 < symbol.st_shndx < len(compiled.sections),
            "static initializer must be a defined LOCAL FUNC")
    index = symbol.st_shndx
    section = compiled.sections[index]
    require(section.name == ".text." + symbol.name and NAME.fullmatch(section.name) is not None
            and section.is_exec and section.sh_type == SHT_PROGBITS and address(symbol) == 0
            and symbol.st_size == section.sh_size == entry["size"] and symbol.is_thumb == bool(value & 1),
            "static initializer needs its own .text.<name> section of the declared size and mode")
    others = [s for s in table if s.st_shndx == index and s is not symbol]
    require(all(s.st_bind == 0 and (s.st_type == 3 or (s.st_type == 0 and MAPPING_SYMBOL.fullmatch(s.name)))
                for s in others),
            "static initializer section holds symbols other than mapping symbols")
    arrays = [s for s in compiled.sections
              if s.name in INIT_SECTION_NAMES or s.sh_type in (SHT_INIT_ARRAY, SHT_FINI_ARRAY, SHT_PREINIT_ARRAY)]
    require(len(arrays) == 1 and arrays[0].name == ".init_array" and arrays[0].sh_type == SHT_INIT_ARRAY
            and arrays[0].sh_size == 4 and arrays[0].is_alloc,
            "static initializer needs exactly one 4-byte .init_array and no other init/fini section")
    array = arrays[0]
    require(compiled.data[array.sh_offset:array.sh_offset + 4] == b"\0\0\0\0", ".init_array addend must be 0")
    grouped = set()
    for group in (s for s in compiled.sections if s.sh_type == SHT_GROUP):
        grouped |= set(_group_members(compiled, group))
    require(index not in grouped and array.index not in grouped, "static initializer is in a section group")
    entries = [r for r in relocations(compiled) if r.type_id and r.target_section == array.index]
    require(len(entries) == 1 and entries[0].type_id in (R_ARM_TARGET1, R_ARM_ABS32) and entries[0].location == 0
            and entries[0].symbol_table == ".symtab" and entries[0].addend is None and entries[0].overlap_width == 4
            and table[entries[0].symbol_index] is symbol,
            ".init_array must hold one TARGET1/ABS32 relocation to the static initializer")
    for site in relocations(compiled):
        if site.type_id and site.target_section != array.index and site.symbol_table == ".symtab":
            target = table[site.symbol_index]
            require(target is not symbol and target.st_shndx != index,
                    f"{compiled.sections[site.target_section].name}+{site.location:#x}: "
                    "only .init_array may refer to the static initializer")
    return {"index": index, "array": array.index, "symbol": symbol, "section": section.name,
            "address": value & ~1, "size": entry["size"], "sha256": entry["sha256"], "thumb": value & 1,
            **({"init_array": int(entry["init_array"], 16)} if "init_array" in entry else {})}


def validate_retail_static_initializer(retail, entry):
    """By address: a LOCAL .text FUNC of the declared size and bytes, named exactly once by retail
    .init_array (R_ARM_RELATIVE words), with no other entry pointing into it."""
    value = int(entry["address"], 16)
    start, size = value & ~1, entry["size"]
    matches = [s for s in retail.symbols if s.table == ".symtab" and s.st_value == value and s.st_type == 2]
    require(len(matches) == 1 and matches[0].st_bind == 0 and matches[0].st_size == size
            and retail.sections[matches[0].st_shndx].name == ".text"
            and digest(retail.read_at(start, size)) == entry["sha256"],
            "static_initializer: retail LOCAL .text function at the address differs")
    require(not any(s.table == ".dynsym" and s.st_value == value for s in retail.symbols),
            "static_initializer: retail function is exported")
    array = retail.section(".init_array")
    end = array.sh_addr + array.sh_size
    kinds = {r.location: r.type_id for r in relocations(retail) if array.sh_addr <= r.location < end}
    words = []
    for place in range(array.sh_addr, end, 4):
        require(kinds.get(place) == R_ARM_RELATIVE, f"retail .init_array entry {place:#x} is not R_ARM_RELATIVE")
        words.append(struct.unpack("<I", retail.read_at(place, 4))[0])
    inside = [w for w in words if start <= (w & ~1) < start + size]
    require(inside == [value], "static_initializer: retail .init_array must name it exactly once")
    require("init_array" not in entry
            or int(entry["init_array"], 16) == array.sh_addr + 4 * words.index(value),
            "static_initializer: another word of retail .init_array names it")


def validate_linked_dynamic(linked, base):
    """The linked .dynamic has the pinned tag sequence and unit-independent values, DT_NEEDED in the
    pinned DSO order, and its address entries name the linked dynamic sections (so it never gains
    DT_INIT_ARRAY/DT_INIT_ARRAYSZ or any other init/fini tag)."""
    dynamic = linked.sections_named(".dynamic")
    require(len(dynamic) == 1 and (dynamic[0].sh_addr, dynamic[0].sh_size) == (0x673AA0, 8 * len(DYNAMIC_TAGS)),
            ".dynamic placement differs from the pinned context")
    raw = linked.data[dynamic[0].sh_offset:dynamic[0].sh_offset + dynamic[0].sh_size]
    rows = list(struct.iter_unpack("<II", raw))
    require(tuple(tag for tag, _ in rows) == DYNAMIC_TAGS, ".dynamic tags differ from the pinned context")
    values = dict(rows)
    require(all(values[tag] == want for tag, want in DYNAMIC_FIXED.items())
            and all(value == 0 for tag, value in rows if tag == 0),
            ".dynamic values differ from the pinned context")
    require(linked.needed_libraries() == [row["name"] for row in base["dsos"]], ".dynamic DT_NEEDED differs")
    def extent(name):
        section = linked.sections_named(name)
        require(len(section) == 1, f"{name}: linked dynamic section missing")
        return section[0].sh_addr, section[0].sh_size
    require(values[DT_STRTAB] == extent(".dynstr")[0] and values[DT_SYMTAB] == extent(".dynsym")[0]
            and (values[DT_JMPREL], values[DT_PLTRELSZ]) == extent(".rel.plt")
            and (values[DT_REL], values[DT_RELSZ]) == extent(".rel.dyn")
            and values[DT_RELCOUNT] <= values[DT_RELSZ] // 8,
            ".dynamic addresses differ from the linked dynamic sections")


def validate_linked_static_initializer(linked, sinit):
    """The placed initializer equals the retail bytes exactly (no masking); no init/fini output but
    the declared .init_array word, which holds the initializer's address."""
    word = sinit.get("init_array") if sinit is not None else None
    require(not any(s.name in INIT_SECTION_NAMES or (word is None or s.name != INIT_WORD) and s.sh_type in (
                        SHT_INIT_ARRAY, SHT_FINI_ARRAY, SHT_PREINIT_ARRAY)
                    for s in linked.sections), "linked image has an init/fini array section")
    if sinit is None:
        return
    require(word is None or linked.read_at(word, 4) == struct.pack("<I", sinit["address"] | sinit["thumb"]),
            "linked .init_array word does not hold the static initializer's address")
    require(digest(linked.read_at(sinit["address"], sinit["size"])) == sinit["sha256"],
            "static initializer: linked bytes differ from retail")


LOCAL_STATIC = re.compile(r"_ZG?VZ|_ZZ")
RELRO_SECTION = re.compile(r"\.data\.rel\.ro\.local(?:\.[A-Za-z0-9_.$]+)?\Z")


def local_data_of(spec):
    """Validated local_data: writable compiler-local storage reached only by GOTOFF.

    {"<compiled section>": {"address", "size", "kind": "bss"|"data"|"relro", "sha256" (data, relro),
                            "objects": [[offset, size, name(, "foreign")], ...],
                            "relocations": [offset, ...] (relro only)}}
    Objects match retail and the object one to one by (offset, size); function-local statics and
    their guards (_ZZ.../_ZGVZ...) must also match by name (generated suffixes normalised). A
    `foreign` row is a retail object of another owner; the unit reserves it with an unreferenced
    placeholder. `relro` (got-tools-v3.4) is `.data.rel.ro.local*`: each listed offset holds one
    R_ARM_ABS32 to a LOCAL target the link places, which retail resolves by one R_ARM_RELATIVE.
    """
    data = spec.get("local_data", {})
    require(isinstance(data, dict) and ("local_data" not in spec or data), "local_data must be a nonempty mapping")
    spans = []
    for section, entry in data.items():
        kind = entry.get("kind") if isinstance(entry, dict) else None
        keys = ({"address", "size", "kind", "objects"} | ({"sha256"} if kind in ("data", "relro") else set())
                | ({"relocations"} if kind == "relro" else set()))
        prefix_ok = (RELRO_SECTION.fullmatch(section) is not None if kind == "relro"
                     else section.startswith(".bss" if kind == "bss" else ".data")
                     and not section.startswith(".data.rel")) if isinstance(section, str) else False
        require(isinstance(section, str) and NAME.fullmatch(section) and kind in ("bss", "data", "relro")
                and prefix_ok and set(entry) == keys
                and type(entry["size"]) is int and entry["size"] > 0
                and (kind == "bss" or (isinstance(entry["sha256"], str) and SHA.fullmatch(entry["sha256"]))),
                f"{section}: local_data requires address, size, kind (bss/data/relro), objects (and data/relro "
                "sha256, relro relocations); relro sections are .data.rel.ro.local[.<name>]")
        start = _hex(entry["address"], f"{section} address")
        rows = entry["objects"]
        require(isinstance(rows, list) and rows and all(
                    isinstance(r, list) and len(r) in (3, 4) and type(r[0]) is int and type(r[1]) is int
                    and r[0] >= 0 and r[1] > 0 and r[0] + r[1] <= entry["size"]
                    and isinstance(r[2], str) and NAME.fullmatch(r[2])
                    and (len(r) == 3 or (r[3] == "foreign" and kind != "relro")
                         or (r[3] == "global" and kind == "bss")) for r in rows)
                and sorted(rows, key=lambda r: r[0]) == rows and all(a[0] + a[1] <= b[0] for a, b in zip(rows, rows[1:])),
                f"{section}: local_data objects must be sorted disjoint [offset, size, name(, \"foreign\")] "
                "inside the span (no foreign rows in relro)")
        if kind == "relro":
            offsets = entry["relocations"]
            require(isinstance(offsets, list) and offsets and all(type(o) is int and o >= 0 and o % 4 == 0
                                                                  and o + 4 <= entry["size"] for o in offsets)
                    and offsets == sorted(set(offsets)) and start % 4 == 0,
                    f"{section}: relro relocations must be sorted unique 4-aligned word offsets inside the span")
        spans.append((start, start + entry["size"]))
    spans.sort()
    require(all(a[1] <= b[0] for a, b in zip(spans, spans[1:])), "local_data spans overlap")
    return data


def data_name_key(name):
    """Function-local statics and guards compare by name, generated suffixes normalised."""
    return generated_name_key(name) or (name,)


def local_objects_match(found, declared, by_name=False):
    """found: sorted [offset, size, name]; declared: rows. (offset, size) one to one; names too for
    function-local statics and guards and for foreign rows (found must then carry the retail
    name; the compiled side passes the row's retail name for a checked placeholder)."""
    return (len(found) == len(declared)
            and all(f[:2] == d[:2] and (data_name_key(f[2]) == data_name_key(d[2])
                                        or (len(d) == 3 and not by_name
                                            and not (LOCAL_STATIC.match(f[2]) or LOCAL_STATIC.match(d[2]))))
                    for f, d in zip(found, declared)))


def placed_data(spec):
    """local_rodata plus local_data: every unit data section the script places."""
    return {**validate_spec(spec)[2], **local_data_of(spec),
            **{name: {**entry, "jump_table": True} for name, entry in jump_tables_of(spec).items()}}


def record_fields(spec):
    bindings, globals_, rodata = validate_spec(spec)
    fields = {"verification": "got_linked_code", "external_functions": bindings,
              "external_globals": globals_, "context_sha256": BASE_SHA256, "context_profile": PROFILE}
    if rodata:
        fields["local_rodata"] = rodata
    if extras_of(spec):
        fields["extra_definitions"] = extras_of(spec)
    if discarded_of(spec):
        fields["discarded_definitions"] = discarded_of(spec)
    if local_extras_of(spec):
        fields["local_extras"] = local_extras_of(spec)
    if oversize_bounds_of(spec):
        fields["oversize_bounds"] = oversize_bounds_of(spec)
    if companions_of(spec):
        fields["section_companions"] = companions_of(spec)
    if local_data_of(spec):
        fields["local_data"] = local_data_of(spec)
    if static_initializer_of(spec) is not None:
        fields["static_initializer"] = static_initializer_of(spec)
    if jump_tables_of(spec):
        fields["jump_tables"] = jump_tables_of(spec)
    if tu_of(spec) is not None:
        fields["tu"] = tu_of(spec)
    if comdat_referrers_of(spec):
        fields["comdat_referrers"] = comdat_referrers_of(spec)
    if foreign_comdats_of(spec):
        fields["foreign_comdats"] = foreign_comdats_of(spec)
    if spec.get("kept_weak"):
        fields["kept_weak"] = list(spec["kept_weak"])
    if library_comdats_of(spec):
        fields["library_comdats"] = library_comdats_of(spec)
    if weak_statics_of(spec):
        fields["weak_statics"] = weak_statics_of(spec)
    if open_extras_of(spec):
        fields["open_extras"] = open_extras_of(spec)
    return fields


RECORD_EVIDENCE_KEYS = frozenset({"origin", "section", "size", "sha256"})


def record_checker(spec):
    """check_record for many records of one unit: the fields derive from the unit alone, so
    they are validated and serialized once instead of once per selected symbol."""
    expected = record_fields(spec)
    serialized = {key: json.dumps(value, sort_keys=True) for key, value in expected.items()}

    def check(record):
        require(set(record) == set(expected) | RECORD_EVIDENCE_KEYS
                and all(json.dumps(record[key], sort_keys=True) == value
                        for key, value in serialized.items()),
                "verification record disagrees with configuration/context")
        return expected["external_functions"]
    return check


def check_record(spec, record):
    return record_checker(spec)(record)


def validate_retail_span_symbols(retail, section, entry):
    """Named retail symbols overlapping a local_rodata span: only STB_LOCAL STT_OBJECT CSWTCH.N
    tables lying wholly inside it, matching local_objects one to one by (offset, size)."""
    start, size = int(entry["address"], 16), entry["size"]
    rows = local_objects(section, entry)
    declared = {(r[0], r[1], r[2]): r[3] for r in rows if len(r) == 4 and r[3] in ("named", "foreign")}
    named = [s for s in retail.symbols if s.name and s.st_shndx and s.st_type in (1, 2)]
    inside = [s for s in named if s.st_value < start + size and start < s.st_value + max(s.st_size, 1)]

    def key(s):
        generated = local_object_key(s, start)
        if generated is not None:
            return generated
        identity = (s.st_value - start, s.st_size, s.name)
        return identity + (declared[identity],) if identity in declared else None
    require(all(s.st_bind == 0 and s.st_type == 1 and s.table == ".symtab" and key(s) is not None
                and start <= s.st_value and s.st_value + s.st_size <= start + size for s in inside),
            f"{section}: retail span overlaps a named symbol")
    require(sorted((key(s) for s in inside), key=lambda k: k[0]) == rows,
            f"{section}: retail compiler-local objects differ from local_objects")


def validate_retail_local_data(retail, section, entry):
    """The span lies in writable retail .bss (NOBITS) or .data (PROGBITS); it carries no dynamic
    relocation; data bytes equal the pinned hash; every named retail symbol overlapping it is an
    STB_LOCAL STT_OBJECT lying wholly inside, matching objects one to one."""
    start, size = int(entry["address"], 16), entry["size"]
    owner = retail.section_for_address(start)
    want = {"bss": (SHT_NOBITS, ".bss"), "data": (SHT_PROGBITS, ".data"),
            "relro": (SHT_PROGBITS, ".data.rel.ro")}[entry["kind"]]
    require(owner is not None and (owner.sh_type, owner.name) == want and owner.is_alloc
            and owner.sh_flags & 1 and start + size <= owner.sh_addr + owner.sh_size,
            f"{section}: retail span is not inside writable {want[1]}")
    sites = sorted((site.location - start, site.type_id, site.symbol_index, site.addend)
                   for site in relocations(retail)
                   if site.type_id and start < site.location + site.overlap_width and site.location < start + size)
    expected = [(o, R_ARM_RELATIVE, 0, None) for o in entry.get("relocations", [])]
    require(sites == expected, f"{section}: retail span dynamic relocations differ from "
                               + ("one R_ARM_RELATIVE per declared word" if expected else "none"))
    if entry["kind"] in ("data", "relro"):
        require(digest(retail.read_at(start, size)) == entry["sha256"], f"{section}: retail bytes differ")
    named = [s for s in retail.symbols if s.table == ".symtab" and s.name and s.st_shndx
             and not MAPPING_SYMBOL.fullmatch(s.name) and s.st_type != 4]
    inside = [s for s in named if s.st_value < start + size and start < s.st_value + max(s.st_size, 1)]
    globals_ = {r[2]: (start + r[0], r[1]) for r in entry["objects"] if len(r) == 4 and r[3] == "global"}
    require(all((s.st_bind == 0 or (s.name in globals_ and (s.st_value, s.st_size) == globals_[s.name]))
                and s.st_type == 1 and start <= s.st_value
                and s.st_value + s.st_size <= start + size for s in inside),
            f"{section}: retail span overlaps a global, function, untyped or straddling symbol")
    for name, (value, size_) in globals_.items():
        dyn = [s for s in retail.symbols if s.table == ".dynsym" and s.name == name]
        require(len(dyn) == 1 and dyn[0].st_type == 1 and dyn[0].st_bind in (1, 2)
                and (dyn[0].st_value, dyn[0].st_size) == (value, size_),
                f"{section}: retail {name} is not a global OBJECT at the row's address and size")
    require(local_objects_match(sorted([s.st_value - start, s.st_size, s.name] for s in inside), entry["objects"],
                                by_name=entry["kind"] == "relro"),
            f"{section}: retail local objects differ from objects")


def validate_discarded_absent(retail, names):
    """A discarded definition has no retail symbol of its name, local or global, in either table."""
    for name in names:
        require(not any(s.name == name for s in retail.symbols if s.table in (".symtab", ".dynsym")),
                f"{name}: discarded definition exists in live retail .symtab/.dynsym")


def validate_retail(retail, spec, root=ROOT):
    """Prove every declared context identity against the live pinned retail image."""
    from .thumb_calls import retail_bindings
    bindings, globals_, rodata = validate_spec(spec, root)
    validate_retail_credited_initializer(retail, spec)
    spec = proof_spec(spec)
    base = load_base(root)
    require(digest(retail.data) == retail_got.RETAIL_SHA256
            and (retail.e_type, retail.e_machine, retail.e_flags) == (ET_DYN, EM_ARM, 0x05000002),
            "live retail image differs")
    tables = retail_got._inventory_tables(retail)
    require(tables == tuple(base[key] for key in ("got", "plt", "global_references", "plt_imports", "imports")),
            "live retail GOT/PLT/import inventory differs from the pinned context")
    require(live_rows(retail, base) == full_rows(base), "live retail declaration rows differ")
    plain = {name: entry for name, entry in bindings.items() if "mode" not in entry}
    require((retail_bindings(retail, {**spec, "external_functions": plain}) if plain else {}) == plain,
            "external function bindings differ from retail")
    for name, entry in bindings.items():
        if "mode" in entry:
            validate_arm_binding(retail, name, entry)
    for name, entry in local_bindings(spec, base).items():
        symbol = select(retail, name, int(entry["address"], 0), kind="code")
        require(symbol.st_bind == 0 and symbol.table == ".symtab"
                and not any(s.name == name for s in retail.symbols if s.table == ".dynsym"),
                f"{name}: a binding outside the retail declaration set must be a local retail function")
    slots = references_by_slot(base)
    for name, entry in globals_.items():
        slot = int(entry["got_slot"], 16)
        row = slots[slot]
        site = [r for r in base["got"]["relocations"] if r["offset"] == slot - GOT_ORIGIN]
        require(len(site) == 1 and site[0]["type"] == row["relocation_type"]
                and (site[0]["symbol"] == name if row["relocation_type"] == 21 else site[0]["symbol"] == "")
                and retail.read_at(slot, 4) == struct.pack("<I", int(row["value"], 16)),
                f"{name}: retail GOT slot relocation identity differs")
        if row["relocation_type"] == 23:
            symbol = select(retail, name, int(row["value"], 16))
            require(symbol.st_value == int(row["value"], 16), f"{name}: retail GOT slot value differs")
    for section, entry in rodata.items():
        start, size = int(entry["address"], 16), entry["size"]
        owner = retail.section_for_address(start)
        require(owner is not None and owner.sh_type == SHT_PROGBITS and owner.is_alloc
                and not owner.is_exec and not owner.sh_flags & 1
                and start + size <= owner.sh_addr + owner.sh_size,
                f"{section}: retail span is not inside read-only PROGBITS")
        require(digest(retail.read_at(start, size)) == entry["sha256"], f"{section}: retail bytes differ")
        require(not retail_got.normalize_relocations(retail, start, size),
                f"{section}: retail span carries relocations")
        validate_retail_span_symbols(retail, section, entry)
    check_merged_foreign_retail(retail, spec, root)
    for name, entry in spec["symbols"].items():
        symbol = select(retail, name, int(entry["address"], 0), kind="code")
        require(retail.sections[symbol.st_shndx].name == ".text", f"{name}: retail selection is not .text")
        if name in local_selections(spec):
            validate_retail_local_selection(retail, name, entry)
    validate_discarded_absent(retail, discarded_of(spec))
    for section, entry in local_data_of(spec).items():
        validate_retail_local_data(retail, section, entry)
    if static_initializer_of(spec) is not None:
        validate_retail_static_initializer(retail, spec["static_initializer"])
    for name, entry in jump_tables_of(spec).items():
        validate_retail_jump_table(retail, spec, name, entry)
    defined = retail_definition_rows(root)
    for name in extras_of(spec):
        row = defined[name]
        symbol = select(retail, name, int(row[1], 16))
        require((symbol.st_size, symbol.st_bind, symbol.st_type) == (row[2], row[3], row[4]),
                f"{name}: retail extra definition identity differs")
    validate_retail_local_extras(retail, spec)
    return {"profile": PROFILE, "context_sha256": BASE_SHA256, "credit": ZERO}


def _symbol_table(elf):
    return [s for s in elf.symbols if s.table == ".symtab"]


def file_groups(elf):
    """[(symbol, (file name, index) or None)] of .symtab: the last STT_FILE symbol before each one."""
    rows, group = [], None
    for index, symbol in enumerate(s for s in getattr(elf, "symbols", ()) if s.table == ".symtab"):
        if symbol.st_type == 4:
            group = (symbol.name, str(index))
        rows.append((symbol, group))
    return rows


def selected_layout(compiled, spec):
    """Selected code sections and where each is placed.

    Usually one function per `.text.<symbol>` section. A COMDAT section may hold several
    selected functions (GCC puts an inline virtual and its ARM non-virtual thunk in one
    group); they must tile the section contiguously from offset 0 in retail order, the
    section must be named after one of them, and every symbol must agree on one retail
    section address. Returns ({section index: (name, address, size, [symbols])}, {name: start}).
    """
    spec = proof_spec(spec)
    sections, starts = {}, {}
    companions = companions_of(spec)
    rows = retail_definition_rows() if companions else {}
    placed = [(name, int(entry["address"], 0)) for name, entry in spec["symbols"].items()]
    placed += [(name, int(rows[name][1], 16)) for name in companions]
    for name, retail in placed:
        symbol = select(compiled, name, kind="code")
        section = compiled.sections[symbol.st_shndx]
        if name in companions:
            require(symbol.st_size == rows[name][2] and symbol.st_bind == rows[name][3] and symbol.st_type == 2,
                    f"{name}: section companion size/binding differs from retail")
        require(symbol.is_thumb == bool(retail & 1) and symbol.st_size > 0 and section.is_exec,
                f"{name}: expected a selected function in an executable section")
        start = (retail & ~1) - address(symbol)
        row = sections.setdefault(section.index, (section.name, start, section.sh_size, []))
        require(row[1] == start, f"{name}: section placement disagrees with its other selected symbols")
        row[3].append(symbol)
        starts[name] = retail & ~1
    for index, (name, start, size, symbols) in sections.items():
        symbols.sort(key=address)
        cursor = 0
        section_ = compiled.sections[index]
        for symbol in symbols:
            # Selected symbols tile the section from offset 0; between two of them only alignment
            # padding (<4 bytes, zero or Thumb nop fill, ending 4-aligned) is allowed, uncredited.
            require(address(symbol) == cursor or (cursor > 0 and inter_padding_ok(compiled, section_, cursor,
                                                                               address(symbol))),
                    f"{symbol.name}: expected its own function section "
                    "(selected symbols must tile their section from offset 0)")
            cursor = address(symbol) + symbol.st_size
        # Bytes past the last symbol are assembler alignment padding: they are linked inside the
        # selected span (so check_spans keeps them off every other placement) but never credited.
        require(name in {".text." + s.name for s in symbols} and cursor <= size
                and selected_padding_ok(compiled, compiled.sections[index], cursor),
                f"{symbols[0].name}: expected its own function section")
        others = [s for s in _symbol_table(compiled) if s.st_shndx == index and s.st_bind
                  and s.name not in spec["symbols"] and s.name not in companions]
        require(not others, f"{name}: section defines unselected globals")
        if any(s.name in companions for s in symbols):
            require(any(s.name not in companions for s in symbols),
                    f"{name}: a section companion needs a selected function in its section")
            check_companion_group(compiled, index)
    return sections, starts


def check_companion_group(compiled, index):
    """A section with companions is in no section group, or in one holding only it and its REL."""
    rels = {s.index for s in compiled.sections if s.sh_type in (SHT_REL, SHT_RELA) and s.sh_info == index}
    for group in (s for s in compiled.sections if s.sh_type == SHT_GROUP):
        members = set(_group_members(compiled, group))
        require(index not in members or members <= {index} | rels,
                f"{group.name}: a companion section's group holds other sections")


def _group_members(compiled, section):
    raw = compiled.data[section.sh_offset:section.sh_offset + section.sh_size]
    require(len(raw) >= 4 and len(raw) % 4 == 0, f"{section.name}: malformed section group")
    return list(struct.unpack(f"<{len(raw) // 4}I", raw))[1:]


def span_member_keys(members, rows, label, retail_names=frozenset()):
    """Row keys of the compiled LOCAL OBJECTs of a span: generated objects by their generated key,
    `named` rows by exact name, `foreign` rows by a placeholder of exactly that offset and size whose
    name is neither generated nor a retail name. Other objects (v2 file-scope statics) get no key."""
    named = {(r[0], r[1], r[2]) for r in rows if len(r) == 4 and r[3] == "named"}
    foreign = {(r[0], r[1]): r[2] for r in rows if len(r) == 4 and r[3] == "foreign"}
    keys = []
    for s in members:
        generated = local_object_key(s)
        if generated is not None:
            keys.append(generated)
        elif (s.st_value, s.st_size, s.name) in named:
            keys.append((s.st_value, s.st_size, s.name, "named"))
        elif (s.st_value, s.st_size) in foreign:
            retail_name = foreign[(s.st_value, s.st_size)]
            require(s.st_type == 1 and not is_generated_name(s.name) and s.name != retail_name
                    and s.name not in retail_names and ".clone." not in s.name,
                    f"{label}: placeholder {s.name} for foreign {retail_name} must be a LOCAL OBJECT whose "
                    "name is neither generated nor retail")
            keys.append((s.st_value, s.st_size, retail_name, "foreign"))
    return sorted(keys, key=lambda k: k[0])


def source_identifier(name):
    """The source identifier of a namespace-scope variable symbol: the name itself when unmangled,
    else the last length-prefixed source name of `_Z[L]<n><id>` / `_ZN...[L]<n><id>E`; None when the
    name is not of that shape."""
    if not name.startswith("_Z"):
        return name if re.fullmatch(r"[A-Za-z_]\w*", name) else None
    rest, nested = name[2:], name.startswith("_ZN")
    rest = rest[1:] if nested else rest
    last = None
    while rest and (rest[0].isdigit() or rest[0] == "L"):
        rest = rest[1:] if rest[0] == "L" else rest
        digits = re.match(r"\d+", rest)
        if not digits:
            return None
        length = int(digits.group(0))
        last = rest[digits.end():digits.end() + length]
        rest = rest[digits.end() + length:]
        if len(last) != length:
            return None
        if not nested:
            break
    return last if last and rest == ("E" if nested else "") else None


def check_placeholder_sources(expanded, placeholders, label):
    """Each foreign placeholder's identifier occurs exactly once in the preprocessed unit (strings and
    comments blanked): its own definition, so no code can reach it, not even through a section
    anchor plus an instruction immediate."""
    text = _blank_literals(expanded)
    for name in placeholders:
        identifier = source_identifier(name)
        require(identifier is not None, f"{name}: foreign placeholder name is not a plain variable name")
        count = len(re.findall(r"(?<![A-Za-z0-9_$])" + re.escape(identifier) + r"(?![A-Za-z0-9_$])", text))
        require(count == 1, f"{label}: foreign placeholder {identifier} appears {count} times in the "
                            "preprocessed unit (only its definition is allowed)")


def check_foreign_unreferenced(compiled, index, rows, label):
    """No relocation targets a foreign placeholder by address: every relocation whose symbol lies in
    the span section (section symbol included) has S + A outside each foreign row, and no
    relocation patches a word inside a foreign row."""
    spans = [(r[0], r[0] + r[1], r[2]) for r in rows if len(r) == 4 and r[3] == "foreign"]
    if not spans:
        return
    table = _symbol_table(compiled)
    for site in relocations(compiled):
        if not site.type_id:
            continue
        if site.target_section == index:
            require(not any(lo < site.location + site.overlap_width and site.location < hi for lo, hi, _ in spans),
                    f"{label}+{site.location:#x}: a foreign placeholder carries a relocation")
        if site.symbol_table != ".symtab":
            continue
        target = table[site.symbol_index]
        if target.st_shndx != index:
            continue
        if site.addend is not None:
            addend = site.addend
        else:
            patched = compiled.sections[site.target_section]
            require(not patched.is_nobits and site.overlap_width == 4,
                    f"{label}: reference into the span has no readable implicit addend")
            addend = struct.unpack_from("<i", compiled.data, patched.sh_offset + site.location)[0]
        offset = target.st_value + addend
        for lo, hi, name in spans:
            require(not lo <= offset < hi,
                    f"{site.section}+{site.location:#x}: references foreign {name} ({label}+{offset:#x})")


FORBIDDEN_DATA_SECTION_PREFIXES = (".text", ".init_array", ".fini_array", ".preinit_array", ".ctors", ".dtors",
                                   ".tdata", ".tbss", ".data.rel.ro", ".got", ".dynamic", ".note", ".ARM.", ".gnu")
DEFAULT_DATA_SECTION = re.compile(r"\.rodata(?:\.str1\.\d+|\.cst\d+)?\Z|\.data\Z|\.bss\Z|\.data\.rel\.ro\.local\Z")


def check_section_names(compiled, spec):
    """Section attributes (got-tools-v3.4) are allowed on data only. Every executable section is
    GCC's `.text.<function defined in it>` (or an empty `.text`). A placed data section's name
    avoids code, init/fini, TLS, relro (except a relro row's own `.data.rel.ro.local[.x]`), GOT,
    dynamic, note, ARM and GNU names, and is not `.rodata.<selected function>` unless it is that
    function's declared jump table. Returns the placed data sections GCC would not name by default
    (a section attribute), for provenance."""
    table = _symbol_table(compiled)
    for section in compiled.sections:
        if section.is_alloc and section.is_exec and (section.sh_size or section.name != ".text"):
            names = {".text." + s.name for s in table if s.st_shndx == section.index and s.st_type == 2}
            require(section.name in names, f"{section.name}: executable sections must be GCC's .text.<function>")
    data = {**validate_spec(spec)[2], **local_data_of(spec)}
    tables = jump_tables_of(spec)
    custom = []
    for name, entry in {**data, **tables}.items():
        relro = entry.get("kind") == "relro"
        require((RELRO_SECTION.fullmatch(name) is not None) == relro
                and (relro or not name.startswith(FORBIDDEN_DATA_SECTION_PREFIXES)),
                f"{name}: a data section may not use a code, init/fini, TLS, relro, GOT, dynamic, note, ARM or "
                "GNU name")
        require(name in tables or name[len(".rodata."):] not in spec["symbols"] or not name.startswith(".rodata."),
                f"{name}: .rodata.<selected function> is reserved for that function's jump table")
        matches = [s for s in compiled.sections if s.name == name]
        if len(matches) != 1 or DEFAULT_DATA_SECTION.fullmatch(name) or name in tables:
            continue
        stem = next((p for p in (".data.rel.ro.local.", ".rodata.", ".data.", ".bss.") if name.startswith(p)), None)
        leaders = {s.name for s in table if s.st_shndx == matches[0].index and s.st_value == 0 and s.name}
        if stem is None or name[len(stem):] not in leaders:
            custom.append(name)
    return sorted(custom)


EXTRA_DEFAULT_PREFIXES = (".text.", ".rodata.", ".data.", ".bss.", ".data.rel.ro.", ".data.rel.ro.local.",
                          ".data.rel.", ".data.rel.local.")


THUNK_PREFIXES = ("_ZThn", "_ZTv", "_ZTh")


def check_oversize_extra(compiled, name, symbol, section, row, selected):
    """got-tools-v3.5: an uncredited Thumb function extra whose compiled size exceeds retail is
    accepted only as the target of a selected thunk. It starts its own section at offset 0; beside
    it the section holds only mapping symbols, its section symbol and local aliases of its start;
    it ends at sh_size (padding under 4 bytes); a selected `_ZThn`/`_ZTv` thunk's relocation targets
    it (or a local alias of its start). Linking the whole section at the retail address keeps the
    overrun inside fixed_spans; build_context bounds it against retail .text."""
    table = _symbol_table(compiled)
    require(symbol.st_type == 2 and symbol.is_thumb and int(row[1], 16) & 1 and address(symbol) == 0,
            f"{name}: only a Thumb function extra may outgrow its retail size")
    others = [s for s in table if s.st_shndx == section.index and s is not symbol]
    require(all(s.st_bind == 0 and (s.st_type == 3 or (s.st_type == 0 and MAPPING_SYMBOL.fullmatch(s.name))
                                    or (s.st_type == 2 and s.st_value == symbol.st_value)) for s in others),
            f"{name}: an oversize extra's section holds symbols other than mapping symbols and aliases of its start")
    require(section.sh_size - symbol.st_size < 4 and selected_padding_ok(compiled, section, symbol.st_size),
            f"{name}: an oversize extra must end its section (padding under 4 bytes)")
    aliases = {id(symbol)} | {id(s) for s in others if s.st_type == 2}
    thunks = {s.st_shndx for row_ in selected.values() for s in row_[3] if s.name.startswith(THUNK_PREFIXES)}
    targeted = any(r.type_id in (R_ARM_REL32, R_ARM_THM_CALL, 1, 28, 29) and r.target_section in thunks
                   and r.symbol_table == ".symtab" and id(table[r.symbol_index]) in aliases
                   for r in relocations(compiled))
    require(targeted, f"{name}: an extra may outgrow its retail size only as the target of a selected thunk")
    return {"retail_size": row[2], "compiled_size": symbol.st_size,
            "compiled_sha256": digest(symbol_bytes(compiled, symbol))}


def check_oversize_site(compiled, extra, site, target, bindings, globals_, rodata_sections, selected, extra_sections):
    """A relocation of an oversize extra goes through the selected-code binding rules (declared
    callee, declared GOT global, GOT base, placed GOTOFF span, selected/extra/local-alias callee);
    it is recorded uncredited. New GOT or PLT entries are impossible: the context proof pins both."""
    kind = None
    if site.type_id == R_ARM_THM_CALL:
        if target.is_undefined:
            require(target.st_bind == 1 and target.name in bindings,
                    f"{extra['name']}+{site.location:#x}: oversize extra calls undeclared {target.name}")
            kind = "binding"
        else:
            require(target.st_type == 2 and (target.st_shndx in selected or target.st_shndx in extra_sections),
                    f"{extra['name']}+{site.location:#x}: oversize extra calls an unplaced local")
            kind = "local"
    elif site.type_id == R_ARM_GOT_BREL:
        require(target.name in globals_, f"{extra['name']}+{site.location:#x}: GOT reference to undeclared {target.name}")
        kind = "got"
    elif site.type_id == R_ARM_BASE_PREL:
        require(target.name == "_GLOBAL_OFFSET_TABLE_" and target.is_undefined,
                f"{extra['name']}: BASE_PREL must reference _GLOBAL_OFFSET_TABLE_")
        kind = "gotpc"
    elif site.type_id == R_ARM_GOTOFF32:
        require(target.st_bind == 0 and target.st_shndx in rodata_sections,
                f"{extra['name']}+{site.location:#x}: GOTOFF target is not a placed unit span")
        kind = "gotoff"
    else:
        raise ValueError(f"generic GOT: {extra['name']}+{site.location:#x}: relocation type {site.type_id} "
                         "is not allowed in an oversize extra")
    return {"extra": extra["name"], "offset": site.location, "type": site.type_id, "symbol": target.name,
            "kind": kind, "credit": 0}


def check_extra_section_name(section, name, custom):
    """An extra definition's section is GCC's default `<kind prefix>.<name>` (code only in
    `.text.<name>`); any other name is a section attribute, allowed on data only, under the data
    section-name rules, and recorded in `custom`."""
    if section.is_exec:
        require(section.name == ".text." + name, f"{name}: an extra function must live in .text.{name}")
        return
    if any(section.name == prefix + name for prefix in EXTRA_DEFAULT_PREFIXES if prefix != ".text."):
        return
    require(not section.name.startswith(FORBIDDEN_DATA_SECTION_PREFIXES),
            f"{section.name}: an extra definition's section may not use a code, init/fini, TLS, relro, GOT, "
            "dynamic, note, ARM or GNU name")
    custom.append(section.name)


def check_relro_relocations(compiled, index, entry, placed, label):
    """Every relocation of a relro section is one REL R_ARM_ABS32 at a declared word offset, to a
    defined LOCAL symbol (or section symbol) of a section the link places at a proven address, so
    ld resolves it by R_ARM_RELATIVE; the declared offsets are exactly the relocated words."""
    table = _symbol_table(compiled)
    sites = [r for r in relocations(compiled) if r.type_id and r.target_section == index]
    require(sorted(r.location for r in sites) == entry["relocations"],
            f"{label}: relocated words differ from the declared relro relocations")
    for site in sites:
        target = table[site.symbol_index] if site.symbol_table == ".symtab" else None
        require(site.type_id == R_ARM_ABS32 and site.addend is None and site.overlap_width == 4
                and target is not None and not target.is_undefined and target.st_bind == 0
                and target.st_shndx in placed and target.st_type in (0, 1, 2, 3),
                f"{label}+{site.location:#x}: a relro word must be one R_ARM_ABS32 to a LOCAL symbol of a "
                "placed unit section")


def check_compiled_span_symbols(table, index, name, entry, retail_names=frozenset()):
    """The compiled local read-only section has no global or function symbols, and its local
    objects are exactly the declared local_objects (CI re-checks this from the config)."""
    members = [s for s in table if s.st_shndx == index and s.st_type in (1, 2)]
    require(all(s.st_bind == 0 and s.st_type == 1 for s in members)
            and not any(s.st_shndx == index and s.st_bind for s in table),
            f"{name}: local read-only section defines global or function symbols")
    # File-scope named statics (e.g. `static const char text[]`) stay accepted as in v2 unless a
    # `named` or `foreign` row claims them; generated objects must equal local_objects one to one.
    rows = local_objects(name, entry)
    keys = span_member_keys(members, rows, name, retail_names)
    if not rows:
        # Retail names nothing in the span (no local_objects): suffix-less _ZZ statics stay unkeyed,
        # as in v3.2; the span hash proves their bytes and they are never credited.
        keys = [k for k in keys if not (len(k) == 4 and k[3] == "exact")]
    require(keys == rows, f"{name}: compiled local objects differ from local_objects")


def discarded_relocations(compiled, discarded_sections, kept_bindings):
    """Imports of the discarded sections (must be kept bindings); no kept relocation may target a
    symbol defined in a discarded section."""
    table = _symbol_table(compiled)
    imports = set()
    for site in relocations(compiled):
        if not site.type_id:
            continue
        require(site.symbol_table == ".symtab", f"{site.section}: relocation does not use .symtab")
        target = table[site.symbol_index]
        if site.target_section in discarded_sections:
            if target.is_undefined and target.st_bind:
                imports.add(target.name)
            continue
        require(target.st_shndx not in discarded_sections,
                f"{site.section}+{site.location:#x}: kept relocation references discarded section "
                f"{compiled.sections[target.st_shndx].name if target.st_shndx in discarded_sections else ''}")
    allowed = set(kept_bindings) | {"_GLOBAL_OFFSET_TABLE_"}
    require(imports <= allowed, "discarded definitions import symbols outside the kept bindings: "
            + ", ".join(sorted(imports - allowed)))
    return imports


def relocation_identity(compiled, index):
    """Relocations of one section as (offset, type, target): the target is the symbol name for a
    named symbol, else its section name plus symbol value and implicit addend."""
    table = _symbol_table(compiled)
    section = compiled.sections[index]
    rows = []
    for site in relocations(compiled):
        if not site.type_id or site.target_section != index:
            continue
        target = table[site.symbol_index]
        if target.name and target.st_type != 3:
            identity = ("symbol", target.name)
        else:
            implicit = struct.unpack_from("<i", compiled.data, section.sh_offset + site.location)[0]
            identity = ("section", compiled.sections[target.st_shndx].name, target.st_value, implicit, site.addend)
        rows.append((site.location, site.type_id, identity))
    return sorted(rows)


def check_discarded_twins(compiled, spec, discarded_sections):
    """A discarded C1/D1 kept out of a C2-only unit is byte- and relocation-identical to its
    selected C2/D2: same size, same section bytes, same relocations by (offset, type, target)."""
    table = _symbol_table(compiled)
    for index, name in discarded_sections.items():
        twin = discarded_twin(name, set(spec["symbols"]))
        if twin is None:
            continue
        mine, = [s for s in table if s.name == name and not s.is_undefined]
        other, = [s for s in table if s.name == twin and not s.is_undefined]
        a, b = compiled.sections[index], compiled.sections[other.st_shndx]
        require(a is not b and address(mine) == 0 and address(other) == 0 and mine.st_size == other.st_size
                and mine.st_type == other.st_type and (mine.st_value & 1) == (other.st_value & 1)
                and a.sh_size == b.sh_size
                and compiled.data[a.sh_offset:a.sh_offset + a.sh_size] == compiled.data[b.sh_offset:b.sh_offset + b.sh_size]
                and relocation_identity(compiled, index) == relocation_identity(compiled, other.st_shndx),
                f"{name}: a discarded complete-object variant must be identical to its selected {twin}")


def discarded_layout(compiled, discarded):
    """{section index: name} for each discarded definition, proven isolated in the object.

    Each D2/C2 owns its executable section; besides it the section holds only mapping symbols,
    its section symbol and local aliases. The section is not in an SHT_GROUP with any kept
    section (its own relocation sections excepted).
    """
    table = _symbol_table(compiled)
    result = {}
    for name in discarded:
        matches = [s for s in table if s.name == name and not s.is_undefined]
        require(len(matches) == 1 and matches[0].st_bind in (1, 2) and matches[0].st_type == 2
                and 0 < matches[0].st_shndx < len(compiled.sections),
                f"{name}: discarded definition must be one defined function")
        index = matches[0].st_shndx
        section = compiled.sections[index]
        require(section.is_exec and section.sh_type == SHT_PROGBITS and index not in result,
                f"{name}: discarded definition needs its own executable section")
        others = [s for s in table if s.st_shndx == index and s is not matches[0]]
        # Allowed: the section symbol, $a/$t/$d mapping symbols and local function aliases.
        require(all(s.st_bind == 0 and (s.st_type == 3 or (s.st_type == 0 and MAPPING_SYMBOL.fullmatch(s.name))
                                        or (s.st_type == 2 and not s.name.startswith("$")))
                    for s in others),
                f"{name}: discarded section holds symbols other than mapping symbols and local aliases")
        result[index] = name
    own_relocs = {s.index for s in compiled.sections if s.sh_type in (SHT_REL, SHT_RELA) and s.sh_info in result}
    for group in (s for s in compiled.sections if s.sh_type == SHT_GROUP):
        members = set(_group_members(compiled, group))
        if members & set(result):
            require(members <= set(result) | own_relocs,
                    f"{group.name}: discarded section shares a section group with kept sections")
    return result


def check_nobits_extra(compiled, name, symbol, section, row):
    """A zero-initialised OBJECT extra (a WEAK function-local static or its _ZGVZ guard): alone at
    offset 0 of its own writable NOBITS section of exactly the retail size, aligned at its retail
    address, and in no section group other than one holding only that section."""
    table = _symbol_table(compiled)
    value = int(row[1], 16)
    others = [s for s in table if s.st_shndx == section.index and s is not symbol
              and not (s.st_bind == 0 and (s.st_type == 3 or MAPPING_SYMBOL.fullmatch(s.name)))]
    require(row[4] == 1 and symbol.st_type == 1 and symbol.st_bind == row[3]
            and section.is_alloc and section.sh_flags & 1 and not section.is_exec
            and address(symbol) == 0 and symbol.st_size == section.sh_size == row[2] > 0
            and value % max(section.sh_addralign, 1) == 0 and not others,
            f"{name}: a NOBITS extra must be an OBJECT alone in its own writable NOBITS section of the "
            "retail size, aligned at its retail address")
    for group in (s for s in compiled.sections if s.sh_type == SHT_GROUP):
        members = set(_group_members(compiled, group))
        require(section.index not in members or members == {section.index},
                f"{name}: a NOBITS extra's section group must hold only that section")


def validate_retail_nobits_extra(retail, extra):
    """Live: the retail span of a NOBITS extra lies in retail NOBITS .bss, carries no dynamic
    relocation, and no other named symbol overlaps it."""
    start, size = extra["address"], extra["retail_size"]
    owner = retail.section_for_address(start)
    require(owner is not None and owner.sh_type == SHT_NOBITS and owner.name == ".bss"
            and start + size <= owner.sh_addr + owner.sh_size,
            f"{extra['name']}: retail span of a NOBITS extra is not inside .bss")
    require(not any(start <= site.location + site.overlap_width - 1 and site.location < start + size
                    for site in relocations(retail) if site.type_id),
            f"{extra['name']}: retail NOBITS extra span carries a dynamic relocation")
    overlapping = [s for s in retail.symbols if s.name and s.name != extra["name"] and s.st_shndx
                   and not MAPPING_SYMBOL.fullmatch(s.name)
                   and s.st_value < start + size and start < s.st_value + max(s.st_size, 1)]
    require(not overlapping, f"{extra['name']}: retail NOBITS extra span overlaps "
                             + ", ".join(sorted({s.name for s in overlapping})[:3]))


def selected_padding_ok(compiled, section, cursor):
    """Trailing padding is shorter than 4 bytes, or (an 8-aligned section whose literal pool holds
    a double) shorter than sh_addralign with the section size a multiple of it; padding of 4 bytes
    or more must be zero or Thumb nop (0x46c0) fill. Relocations in padding are rejected by
    selected_owner, and build_context requires the linked padding to equal retail."""
    pad = section.sh_size - cursor
    if pad < 4:
        return True
    align = section.sh_addralign
    fill = compiled.data[section.sh_offset + cursor:section.sh_offset + section.sh_size]
    return (align > 4 and align & (align - 1) == 0 and pad < align and section.sh_size % align == 0
            and len(fill) == pad and pad % 2 == 0
            and (not any(fill) or fill == b"\xc0\x46" * (pad // 2)))


def inter_padding_ok(compiled, section, cursor, next_start):
    gap = next_start - cursor
    fill = compiled.data[section.sh_offset + cursor:section.sh_offset + next_start]
    return (0 < gap < 4 and gap % 2 == 0 and next_start % 4 == 0 and len(fill) == gap
            and (not any(fill) or fill == b"\xc0\x46" * (gap // 2)))


def selected_padding(compiled, spec, analysis):
    """(retail address, bytes) of every gap between selected symbols and every trailing padding."""
    rows = []
    for index, (name, start, size, symbols) in selected_layout(compiled, spec)[0].items():
        section = compiled.sections[index]
        cursor = 0
        for symbol in sorted(symbols, key=address) + [None]:
            end = size if symbol is None else address(symbol)
            if end > cursor:
                rows.append((start + cursor, compiled.data[section.sh_offset + cursor:section.sh_offset + end]))
            if symbol is not None:
                cursor = address(symbol) + symbol.st_size
    return rows


def selected_owner(sections, index, location):
    for symbol in sections[index][3]:
        if address(symbol) <= location < address(symbol) + symbol.st_size:
            return symbol
    raise ValueError(f"generic GOT: relocation at {location:#x} lies in selected-section padding")


def analyze_object(compiled, spec, root=ROOT):
    """Classify every relocation of the unchanged compiler object; reject anything unproven."""
    bindings, globals_, rodata = validate_spec(spec, root)
    spec = proof_spec(spec)
    require((compiled.e_type, compiled.e_machine, compiled.e_flags) == (ET_REL, EM_ARM, 0x05000000),
            "compiler output must be ARM EABI5 ET_REL")
    table = _symbol_table(compiled)
    all_definitions = [s for s in table if s.st_bind > 0 and not s.is_undefined]
    extras = extras_of(spec)
    discarded = discarded_of(spec)
    local_extras = local_extras_of(spec)
    # got-tools-v3.6: a local extra may be a compiled LOCAL function (a file-local static), unique by
    # name in the object; a compiled global local extra keeps the v3.5 rules (made local at link).
    local_symbols = {}
    for name in local_extras:
        found = [s for s in table if s.name == name and not s.is_undefined and s.st_type == 2]
        require(len(found) == 1, f"{name}: a local extra must be exactly one defined function in the object")
        local_symbols[name] = found[0]
    global_local_extras = [n for n, s in local_symbols.items() if s.st_bind > 0]
    locals_selected = local_selections(spec)
    require(not set(local_extras) & set(locals_selected), "a local extra cannot also be a selection")
    globals_selected = [name for name in spec["symbols"] if name not in locals_selected]
    companions = companions_of(spec)
    unit_globals = unit_globals_of(spec)
    require(sorted(s.name for s in all_definitions) == sorted([*globals_selected, *extras, *discarded,
                                                               *global_local_extras, *companions, *unit_globals]),
            "object defines global symbols outside the selected set, extra_definitions and "
            "discarded_definitions: " + ", ".join(sorted({s.name for s in all_definitions}
                                                         ^ {*globals_selected, *extras, *discarded,
                                                            *global_local_extras, *companions,
                                                            *unit_globals})))
    definitions = [s for s in all_definitions if s.name not in discarded and s.name not in local_extras]
    discarded_sections = discarded_layout(compiled, discarded)
    check_discarded_twins(compiled, spec, discarded_sections)
    selected, starts = selected_layout(compiled, spec)
    for name in locals_selected:
        symbol = select(compiled, name, kind="code")
        require(symbol.st_bind == 0, f"{name}: a local selection must be a LOCAL function in the object")
        if ATEXIT_CLEANUP.fullmatch(name):
            check_atexit_cleanup(compiled, name, symbol)
        if ".clone." in name:
            check_clone_selection(compiled, name, symbol, spec, selected)
    sinit = static_initializer_layout(compiled, spec)
    if sinit is not None:
        starts = {**starts, STATIC_INIT_KEY: sinit["address"]}
    tables = jump_table_layout(compiled, spec, selected, sinit)
    retail_names = frozenset(row[0] for row in full_rows(load_base(root)))
    custom_sections = check_section_names(compiled, spec)
    check_tu_section_attributes(compiled, spec, custom_sections)
    placeholders = []
    rodata_sections = {index: (row["name"], row["address"]) for index, row in tables.items()}
    tail_pools = {}  # got-tools-v3.7.13: section index -> {compiled string offset: linked offset}
    for name, entry in rodata.items():
        matches = [s for s in compiled.sections if s.name == name]
        require(len(matches) == 1 and matches[0].is_alloc and not matches[0].is_exec
                and not matches[0].sh_flags & 1 and matches[0].sh_type == SHT_PROGBITS
                and (matches[0].sh_size == entry["size"] or "tail_merged" in entry)
                and int(entry["address"], 16) % max(matches[0].sh_addralign, 1) == 0,
                f"{name}: compiled local read-only section differs from its declaration or alignment")
        require("suffix_alignment" not in entry or matches[0].sh_addralign == entry["suffix_alignment"],
                f"{name}: the compiled string's alignment differs from suffix_alignment")
        if "tail_merged" in entry:
            tail_pools[matches[0].index] = tail_merged_pool(compiled, matches[0], name, entry)
        check_compiled_span_symbols(table, matches[0].index, name, entry, retail_names)
        check_foreign_unreferenced(compiled, matches[0].index, local_objects(name, entry), name)
        foreign_rows = {(r[0], r[1]) for r in local_objects(name, entry) if len(r) == 4 and r[3] == "foreign"}
        placeholders += [s.name for s in table if s.st_shndx == matches[0].index and s.st_type == 1
                         and (s.st_value, s.st_size) in foreign_rows and local_object_key(s) is None]
        rodata_sections[matches[0].index] = (name, int(entry["address"], 16))
    data_sections, relro_sections = {}, {}
    for name, entry in local_data_of(spec).items():
        matches = [s for s in compiled.sections if s.name == name]
        want = SHT_NOBITS if entry["kind"] == "bss" else SHT_PROGBITS
        require(len(matches) == 1 and matches[0].is_alloc and not matches[0].is_exec
                and matches[0].sh_flags & 1 and matches[0].sh_type == want
                and matches[0].sh_size == entry["size"]
                and int(entry["address"], 16) % max(matches[0].sh_addralign, 1) == 0,
                f"{name}: compiled local writable section differs from its declaration or alignment")
        index = matches[0].index
        members = [s for s in table if s.st_shndx == index and s.name and not MAPPING_SYMBOL.fullmatch(s.name)
                   and s.st_type != 3 and not s.name.startswith(".L")]
        declared_globals = {r[2]: (r[0], r[1]) for r in entry["objects"] if len(r) == 4 and r[3] == "global"}
        rows_ = retail_definition_rows(root) if declared_globals else {}
        require(all((s.st_bind == 0 and s.st_type == 1)
                    or (s.name in declared_globals and s.st_type == 1 and s.st_bind == rows_[s.name][3]
                        and (s.st_other & 3) == 0 and (s.st_value, s.st_size) == declared_globals[s.name]
                        and matches[0].sh_type == SHT_NOBITS)
                    for s in members)
                and not any(s.st_shndx == index and s.st_bind and s.name not in declared_globals for s in table),
                f"{name}: local writable section defines undeclared global, function or untyped symbols")
        foreign = {(r[0], r[1]): r[2] for r in entry["objects"] if len(r) == 4 and r[3] == "foreign"}
        found = []
        for s in sorted(members, key=lambda s: s.st_value):
            retail_name = foreign.get((s.st_value, s.st_size))
            if retail_name is not None:
                placeholders.append(s.name)
                require(not is_generated_name(s.name) and s.name != retail_name and s.name not in retail_names
                        and ".clone." not in s.name,
                        f"{name}: placeholder {s.name} for foreign {retail_name} must be a LOCAL OBJECT whose "
                        "name is neither generated nor retail")
            found.append([s.st_value, s.st_size, retail_name or s.name])
        require(local_objects_match(found, entry["objects"], by_name=entry["kind"] == "relro"),
                f"{name}: compiled local objects differ from objects")
        check_foreign_unreferenced(compiled, index, entry["objects"], name)
        if entry["kind"] == "relro":
            relro_sections[index] = entry
        if entry["kind"] == "data":
            require(digest(compiled.data[matches[0].sh_offset:matches[0].sh_offset + entry["size"]])
                    == entry["sha256"], f"{name}: compiled data bytes differ from retail")
        rodata_sections[index] = data_sections[index] = (name, int(entry["address"], 16))
    defined_rows = dict(retail_definition_rows(root))
    for name, entry in local_extras.items():
        # [name, address, size, binding, type, visibility, undefined]: the compiled global is weak or
        # global; its retail counterpart is LOCAL, so binding is checked against the object only.
        defined_rows[name] = [entry["retail_name"], entry["address"], entry["size"], local_symbols[name].st_bind, 2,
                              0, False]
    extra_sections, oversize = {}, {}
    shared = shared_relro_groups(compiled, spec, extras, all_definitions)
    shared_code = shared_code_groups(compiled, spec, extras, all_definitions)
    shared.update(shared_code)
    for name in [*extras, *local_extras]:
        symbol = local_symbols[name] if name in local_symbols else [s for s in all_definitions if s.name == name][0]
        section = compiled.sections[symbol.st_shndx]
        row = defined_rows[name]
        if section.index in shared:
            continue  # got-tools-v3.7.7 (C2): placed below, by symbol, with the whole section
        owners = [s for s in all_definitions if s.st_shndx == section.index and s.name not in discarded]
        if symbol.st_bind == 0:
            # A compiled LOCAL: no global and no other named function may share its section.
            others = [s for s in table if s.st_shndx == section.index and s is not symbol and s.st_type == 2
                      and s.st_value != symbol.st_value]
            require(not owners and not others, f"{name}: a local extra needs its own section")
            owners = [symbol]
        if 0 < symbol.st_shndx < len(compiled.sections) and section.sh_type == SHT_NOBITS:
            check_nobits_extra(compiled, name, symbol, section, row)
        else:
            require(0 < symbol.st_shndx < len(compiled.sections) and section.is_alloc and not section.is_nobits
                    and section.sh_type == SHT_PROGBITS and address(symbol) == 0 and owners == [symbol]
                    and 0 < symbol.st_size <= section.sh_size and symbol.st_type == row[4]
                    and symbol.st_bind == row[3]
                    and (symbol.st_type != 2 or symbol.is_thumb == bool(int(row[1], 16) & 1)),
                    f"{name}: extra definition needs its own allocated section matching the retail type/mode")
            require(not (name in local_extras and (symbol.st_size > row[2] or not section.is_exec
                                                   or (section.sh_size > row[2]
                                                       and not (section.sh_size - symbol.st_size < 4
                                                                and selected_padding_ok(compiled, section,
                                                                                        symbol.st_size))))),
                    f"{name}: a local extra must be code no larger than its retail local")
            if symbol.st_size > row[2]:
                oversize[section.index] = check_oversize_extra(compiled, name, symbol, section, row, selected)
        require(section.index not in selected and section.index not in rodata_sections
                and section.index not in extra_sections, f"{name}: extra definition section is shared")
        check_plain_relro_extra(spec, name, section, custom_sections)
        extra_sections[section.index] = {"name": name, "section": section.name, "size": section.sh_size,
                                          "address": int(row[1], 16) & ~1 if row[4] == 2 else int(row[1], 16),
                                          "retail_size": row[2], "nobits": section.sh_type == SHT_NOBITS,
                                          "compiled_size": symbol.st_size}
        if name in local_extras:
            extra_sections[section.index]["local"] = local_extras[name]["retail_name"]
            padding = compiled.data[section.sh_offset + symbol.st_size:section.sh_offset + section.sh_size].hex()
            # Trailing alignment padding past the retail size is declared in the unit (replay re-checks
            # it here) and compared with retail live (got-tools-v3.6.1).
            declared_padding = local_extras[name].get("padding")
            require((declared_padding == padding) if section.sh_size > row[2] else declared_padding is None,
                    f"{name}: local extra padding differs from its declared padding")
            if section.sh_size > row[2]:
                extra_sections[section.index]["padding"] = padding
            extra_sections[section.index]["compiled_local"] = symbol.st_bind == 0
        if section.index in oversize:
            extra_sections[section.index]["oversize"] = oversize[section.index]
    for index, members in shared.items():
        require(index not in selected and index not in rodata_sections and index not in extra_sections,
                f"{compiled.sections[index].name}: a shared relro section is also placed otherwise")
        check_group = check_shared_code_group if index in shared_code else check_shared_relro_group
        extra_sections[index] = check_group(compiled, spec, compiled.sections[index], members, defined_rows)
    for section in compiled.sections:
        if section.is_alloc and section.sh_size:
            require(section.index in selected or section.index in rodata_sections or section.index in extra_sections
                    or section.index in discarded_sections
                    or (sinit is not None and section.index in (sinit["index"], sinit["array"])),
                    f"object allocates undeclared section {section.name}")
    # got-tools-v3.7.14: a library COMDAT's relocations are classified and proven like a selection's.
    # v3.7.16: a shared section holds several, in offset order.
    libraries = {index: sorted((s for s in all_definitions if s.st_shndx == index
                                and s.name in library_comdats_of(spec)), key=address)
                 for index, extra in extra_sections.items() if extra["name"] in library_comdats_of(spec)}
    starts = {**starts, **{symbol.name: extra_sections[index]["address"] + address(symbol)
                           for index, symbols_ in libraries.items() for symbol in symbols_}}
    sites, used_functions, used_globals, extra_imports, extra_relocations = [], set(), set(), set(), 0
    extra_called, extra_got, oversize_sites = set(), set(), []
    verified_called = set()  # got-tools-v3.7.7: bindings reached from verified local extras
    foreign_sites = []  # got-tools-v3.7.18: uses of declared bindings in foreign COMDAT functions
    # Uncredited, unverified bodies removed by /DISCARD/: their imports must already be bound and
    # they never count toward the "all declared externals are used" checks below.
    discarded_imports = (discarded_relocations(compiled, discarded_sections, set(bindings) | set(globals_))
                         if discarded_sections else set())
    for site in relocations(compiled):
        if not site.type_id or site.target_section in discarded_sections:
            continue
        if sinit is not None and site.target_section == sinit["array"]:
            continue  # proven by static_initializer_layout; the section is discarded at link time
        if site.target_section in tables:
            continue  # proven by jump_table_layout; the linked bytes are compared with retail
        if site.target_section in relro_sections:
            continue  # proven by check_relro_relocations; linked bytes and RELATIVE sites match retail
        if site.target_section in extra_sections and site.target_section not in libraries:
            # Unselected, uncredited code/data: GNU ld resolves it against the same context; its
            # effects are bounded by the complete GOT/import/dynamic-relocation proofs.
            require(site.symbol_table == ".symtab" and site.addend is None, "extra definition relocation is not REL")
            target = table[site.symbol_index]
            if target.is_undefined and target.st_bind:
                extra_imports.add(target.name)
                (extra_got if site.type_id == R_ARM_GOT_BREL else extra_called).add(target.name)
                # got-tools-v3.7.18: a use counts only for the kind of binding that the unit declares.
                declared = target.name in (globals_ if site.type_id == R_ARM_GOT_BREL else bindings)
                foreign_row = compared_foreign_site(compiled, spec, extra_sections[site.target_section], site)
                if declared and foreign_row:
                    foreign_sites.append({**foreign_row, "symbol": target.name, "kind": (
                        "got" if site.type_id == R_ARM_GOT_BREL else "plt" if "plt_got" in bindings[target.name]
                        else "arm" if "mode" in bindings[target.name] else "thumb")})
                if declared and (foreign_row
                                 or verified_call_site(extra_sections[site.target_section], local_extras, site)):
                    verified_called.add(target.name)
            check_extra_tail_reference(tail_pools, target, extra_sections[site.target_section]["name"])
            extra_relocations += 1
            if "oversize" in extra_sections[site.target_section]:
                oversize_sites.append(check_oversize_site(compiled, extra_sections[site.target_section], site,
                                                          target, bindings, globals_, rodata_sections,
                                                          selected, extra_sections))
            continue
        initializer = sinit is not None and site.target_section == sinit["index"]
        library = [s for s in libraries.get(site.target_section, ()) if address(s) <= site.location][-1:]
        library = library[0] if library else None  # the library COMDAT holding the site
        require((site.target_section in selected or initializer or library) and site.symbol_table == ".symtab"
                and site.addend is None and site.overlap_width == 4,
                "relocation outside selected code or not canonical REL")
        owner = sinit["symbol"] if initializer else library or selected_owner(selected, site.target_section,
                                                                              site.location)
        companion = owner.name in companions
        before_functions, before_globals = set(used_functions), set(used_globals)
        function = STATIC_INIT_KEY if initializer else owner.name
        offset = site.location - address(owner)
        require(offset <= owner.st_size - 4, f"{function}: relocation crosses its extent")
        target = table[site.symbol_index]
        if library:
            check_extra_tail_reference(tail_pools, target, owner.name)
        word = struct.unpack_from("<I", symbol_bytes(compiled, owner), offset)[0]
        row = {"function": function, "offset": offset, "type": site.type_id,
               "symbol": target.name, "implicit": word}
        # The static initializer may only call declared bindings, (v3.7.11) selected functions of its
        # own TU and (v3.7.15) verified local extras, whose bytes are compared with the retail clone.
        # It never uses REL32.
        require(not initializer or site.type_id != R_ARM_REL32,
                f"{function}+{offset:#x}: REL32 is not allowed in the static initializer")
        if (site.type_id == R_ARM_THM_CALL and initializer and not target.is_undefined
                and "verified" in local_extras.get(target.name, {})):
            require(site.location % 2 == 0, f"{function}: misaligned Thumb call")
            row["kind"] = "extra"
        elif site.type_id == R_ARM_THM_CALL and initializer and (target.is_undefined
                                                               or target.name not in spec["symbols"]):
            require(site.location % 2 == 0 and target.is_undefined and target.st_bind == 1 and target.name in bindings,
                    f"{function}+{offset:#x}: static initializer call to undeclared {target.name or '<local>'}")
            binding = bindings[target.name]
            row["kind"] = "plt" if "plt_got" in binding else "arm" if "mode" in binding else "thumb"
            used_functions.add(target.name)
        elif site.type_id == R_ARM_THM_CALL:
            require(site.location % 2 == 0, f"{function}: misaligned Thumb call")
            local_code = {**{index: row_[1] for index, row_ in selected.items()},
                          **{index: extra["address"] for index, extra in extra_sections.items()}}
            if target.name in spec["symbols"] and not target.is_undefined:
                row["kind"] = "selected"
            elif (target.st_bind == 0 and target.st_type == 2 and target.st_shndx in local_code
                    and 0 <= (target.st_value & ~1) < compiled.sections[target.st_shndx].sh_size):
                # Local alias (e.g. GCC's .LTHUNKn) of a function in a selected or extra section.
                row["kind"] = "local"
                row["section"] = compiled.sections[target.st_shndx].name
                row["target_address"] = local_code[target.st_shndx] + (target.st_value & ~1)
                row["thumb"] = target.st_value & 1
            elif (target.name in extras or target.name in local_extras) and not target.is_undefined:
                row["kind"] = "extra"
            else:
                require(target.is_undefined and target.st_bind == 1 and target.name in bindings,
                        f"{function}+{site.location:#x}: call to undeclared {target.name or '<local>'}")
                binding = bindings[target.name]
                row["kind"] = "plt" if "plt_got" in binding else "arm" if "mode" in binding else "thumb"
                used_functions.add(target.name)
        elif site.type_id == R_ARM_REL32:
            # PC-relative literal of an ARM non-virtual thunk (`.word .LTHUNKn - (.LTHUNKPCn + 8)`):
            # only to a function defined in a selected or extra section, whose retail address is fixed.
            code_sections = {**{index: row_[1] for index, row_ in selected.items()},
                             **{index: extra["address"] for index, extra in extra_sections.items()}}
            require(site.location % 4 == 0 and not target.is_undefined and target.st_type == 2
                    and target.st_shndx in code_sections
                    and 0 <= (target.st_value & ~1) < compiled.sections[target.st_shndx].sh_size,
                    f"{function}+{site.location:#x}: REL32 must reference a selected or extra function")
            row["kind"] = "rel32"
            row["section"] = compiled.sections[target.st_shndx].name
            row["target_address"] = code_sections[target.st_shndx] + (target.st_value & ~1)
            row["thumb"] = target.st_value & 1
        elif site.type_id == R_ARM_BASE_PREL:
            require(target.name == "_GLOBAL_OFFSET_TABLE_" and target.is_undefined,
                    f"{function}: BASE_PREL must reference _GLOBAL_OFFSET_TABLE_")
            row["kind"] = "gotpc"
        elif site.type_id == R_ARM_GOT_BREL:
            require(target.name in globals_ and target.st_bind in (1, 2) and word == 0,
                    f"{function}+{site.location:#x}: GOT reference to undeclared {target.name or '<local>'}")
            row["kind"] = "got"
            used_globals.add(target.name)
        elif site.type_id == R_ARM_GOTOFF32 and target.st_type == 2:
            row.update(gotoff_code_row(compiled, function, site, target, word, selected, extra_sections, spec))
        elif site.type_id == R_ARM_GOTOFF32:
            require(target.st_bind == 0 and target.st_shndx in rodata_sections,
                    f"{function}+{site.location:#x}: GOTOFF target is not declared local_rodata/local_data")
            row["kind"] = "gotoff"
            row["section"], row["section_address"] = rodata_sections[target.st_shndx]
            row["target_offset"] = target.st_value
            if target.st_shndx in tail_pools:
                # got-tools-v3.7.13: a whole string only; ld moves the reference to its merged place.
                row["compiled_offset"], row["target_offset"] = tail_pool_target(
                    tail_pools[target.st_shndx], target.st_value, word, f"{function}+{site.location:#x}")
        else:
            raise ValueError(f"generic GOT: {function}+{site.location:#x}: unsupported relocation type {site.type_id}")
        if companion or library:
            # Uncredited companion code: its bindings are extra-only, never selected coverage.
            row["library" if library else "companion"] = True
            extra_called |= used_functions - before_functions
            extra_got |= used_globals - before_globals
            if library:
                # Compared with retail after the link, so a declared binding only it uses is proven.
                verified_called |= (used_functions - before_functions) | (used_globals - before_globals)
                extra_imports |= (used_functions - before_functions) | (used_globals - before_globals)
            used_functions.intersection_update(before_functions)
            used_globals.intersection_update(before_globals)
        sites.append(row)
    check_tail_merged_uses(sites, rodata)
    for index in rodata_sections:
        require(index in tables or index in relro_sections
                or not any(s.type_id and s.target_section == index for s in relocations(compiled)),
                "local read-only or writable section carries relocations")
    for index, entry in relro_sections.items():
        check_relro_relocations(compiled, index, entry, set(rodata_sections) | set(selected),
                                rodata_sections[index][0])
    # got-tools-v3.5: a binding used only by extra or discarded definitions may be declared (live
    # retail proof as usual); it never counts as selected coverage and is recorded as extra-only.
    others_functions = (extra_called | discarded_imports) & set(bindings)
    others_globals = (extra_got | discarded_imports) & set(globals_)
    require(used_functions | others_functions == set(bindings), "declared external_functions are not all called: "
            + ", ".join(sorted(set(bindings) - used_functions - others_functions)))
    require(used_globals | others_globals == set(globals_), "declared external_globals are not all GOT-referenced: "
            + ", ".join(sorted(set(globals_) - used_globals - others_globals)))
    extra_only = sorted((set(bindings) - used_functions) | (set(globals_) - used_globals))
    open_sites = check_open_extras(compiled, spec, extra_sections, extra_only, verified_called, rodata_sections,
                                   root)
    imports = {s.name for s in table if s.st_bind > 0 and s.is_undefined}
    require(imports <= used_functions | used_globals | extra_imports | discarded_imports | {"_GLOBAL_OFFSET_TABLE_"},
            "object imports unused or undeclared symbols")
    return {"definitions": [s.name for s in definitions], "sites": sites,
            "discarded": [{"name": name, "section": compiled.sections[index].name}
                          for index, name in sorted(discarded_sections.items(), key=lambda x: x[1])],
            "extras": sorted((member for extra in extra_sections.values() for member in extra.get("members", [extra])),
                             key=lambda e: e["address"]),
            "extra_relocations": extra_relocations, "starts": starts,
            "jump_tables": sorted(row_["name"] for row_ in tables.values()),
            "custom_data_sections": custom_sections,
            "foreign_placeholders": sorted(placeholders),
            "tail_merged_pools": {compiled.sections[index].name: pool for index, pool in tail_pools.items()},
            "extra_only_bindings": extra_only, "open_sites": open_sites,
            "foreign_sites": foreign_sites,
            "companions": [{"name": name, "address": starts[name], "size": retail_definition_rows(root)[name][2]}
                           for name in companions],
            "oversize_relocations": oversize_sites,
            "static_initializer": None if sinit is None else {
                key: sinit[key] for key in ("section", "address", "size", "sha256",
                                            *(("thumb", "init_array") if "init_array" in sinit else ()))},
            "sections": {row_[0]: row_[1] for row_ in selected.values()},
            "section_sizes": {row_[0]: row_[2] for row_ in selected.values()}}


def context_rows(base, definitions, spec):
    rows = full_rows(base)
    kept = [row for row in rows if row[0] not in definitions]
    removed = {row[0]: row for row in rows if row[0] in definitions}
    require(set(removed) == set(definitions), "a selected definition is not a retail global")
    for name in definitions:
        if name in extras_of(spec) or name in companions_of(spec) or name in unit_globals_of(spec):
            require(not removed[name][6], f"{name}: extra definition is a retail import")
            continue
        value = int(spec["symbols"][name]["address"], 0)
        name_, address_, size, binding, kind, visibility, undefined = removed[name]
        require(int(address_, 16) == value and kind == 2 and not undefined and visibility == 0,
                f"{name}: selected address/type differs from the retail declaration")
    return kept, removed


UNIT_NAMES = ".unit_names"


def early_context(base, context, removed, got_names):
    """(assembly, expected symbol rows) of the early metadata object.

    got-tools-v3.7.12: a retail global that the unit defines keeps its place in the retail
    declaration order as an undefined reference. GNU ld assigns GOT slots by walking its symbol
    hash table, and bfd rehashes that table as it grows, so leaving out the names of a large unit
    (over two thousand in ScriptCommands.cpp) moves a rehash and swaps hash-chained slots. The
    references sit in a non-allocated section that the context script discards. Names with a GOT
    slot are left out here: the global seed object already references them."""
    symbols = {s.name: s for s in retail_got._decode_context_rows(context)}
    lines, expected = retail_got.metadata_assembly(()).splitlines(), []
    header = len(lines)
    for row in full_rows(base):
        name = row[0]
        if name in got_names:
            continue
        if name in removed:
            require(NAME.fullmatch(name) is not None, f"{name}: unsupported metadata declaration")
            lines += [f'.pushsection {UNIT_NAMES},"",%progbits', f".word {name}", ".popsection"]
            expected.append([name, "0x0", 0, 1, 0, 0, True])
        else:
            lines += retail_got.metadata_assembly((symbols[name],)).splitlines()[header:]
            expected.append(row)
    return "\n".join(lines) + "\n", expected


# got-tools-v3.8.0: the output section of the unit's own .init_array word. Another name than
# .init_array keeps ld from adding DT_INIT_ARRAY to the pinned .dynamic.
INIT_WORD = ".sia"


def unit_sections(placements, rodata, extras=(), sinit=None):
    """(output section, address, input section) for every unit input the script places."""
    rows = [(f".sel{i}", address_, section)
            for i, (section, address_) in enumerate(sorted(placements.items(), key=lambda x: x[1]))]
    constant = sorted((n, e) for n, e in rodata.items() if "kind" not in e and not e.get("jump_table"))
    writable = sorted((n, e) for n, e in rodata.items() if "kind" in e)
    tables = sorted((n, e) for n, e in rodata.items() if e.get("jump_table"))
    rows += [(f".lro{i}", int(entry["address"], 16), name) for i, (name, entry) in enumerate(constant)]
    rows += [(f".lda{i}", int(entry["address"], 16), name) for i, (name, entry) in enumerate(writable)]
    rows += [(f".jt{i}", int(entry["address"], 16), name) for i, (name, entry) in enumerate(tables)]
    # got-tools-v3.7.7 (C2): the members of a shared relro section place it once, at its base.
    placed_extras = {}
    for extra in extras:
        placed_extras.setdefault(extra["section"], extra.get("shared", {}).get("section_address", extra["address"]))
    rows += [(f".ext{i}", address_, section) for i, (section, address_) in enumerate(placed_extras.items())]
    if sinit is not None:
        require(NAME.fullmatch(sinit["section"]) is not None, "static initializer section name is not plain")
        rows.append((".sinit", sinit["address"], sinit["section"]))
        if "init_array" in sinit:
            rows.append((INIT_WORD, sinit["init_array"], ".init_array"))
    return rows


def unit_pattern(unit_object):
    """Input-file pattern that matches only unit_object but is still a wildcard.

    A plain file name in a SECTIONS input statement makes GNU ld load that file
    while it reads the -T script, before every command-line input. The unit's
    symbols would then enter the linker hash table ahead of the metadata and
    seed objects. GNU ld assigns GOT slots by walking that table (and bfd
    rehashes it as it grows), so two GOT symbols that share a hash chain could
    swap slots when the unit references one of them. A wildcard pattern leaves
    the object at its command-line position, after the seeds. Requiring a plain
    file name keeps anything else from being injected into the script.
    """
    require(NAME.fullmatch(unit_object) is not None and "$" not in unit_object,
            "unit object name is not a plain file name")
    return f"[{unit_object[0]}]{unit_object[1:]}"


def render_script(placements, rodata, unit_object, extras=(), discarded=(), sinit=None):
    pattern = unit_pattern(unit_object)
    entries = [(address_, f" {name} {address_:#x} : {{ {pattern}({section}) }}")
               for name, address_, section in unit_sections(placements, rodata, extras, sinit)]
    entries.append((PLT_ADDRESS, f" .plt {PLT_ADDRESS:#x} : {{ *(.plt) }}"))
    discard = [f" /DISCARD/ : {{ {row_pattern}({row_section}) }}" for row_pattern, row_section in
               [("*early-context.o", UNIT_NAMES), *((pattern, row["section"]) for row in discarded)]]
    if sinit is not None and "init_array" not in sinit:
        discard.append(f" /DISCARD/ : {{ {pattern}(.init_array) }}")
    lines = ["SECTIONS {", *discard, *(text for _, text in sorted(entries)), *FIXED_SECTIONS, "}", ""]
    return "\n".join(lines)


def validate_linked_dynsym_names(linked, base, analysis):
    """The linked defined .dynsym names equal the retail declaration set (context rows plus the
    selected and extra definitions, which together are every defined retail global), with no
    discarded name; no symbol-versioning section may be created (the discard version script is
    anonymous)."""
    require(not any(s.name.startswith(".gnu.version") for s in linked.sections),
            "linked image has a symbol-versioning section")
    # The two seed objects' public symbols are the only non-retail definitions of the context.
    expected = {row[0] for row in full_rows(base) if not row[6]} | {"seed_globals", "seed_imports"}
    names = [s.name for s in linked.symbols if s.table == ".dynsym" and not s.is_undefined and s.name]
    require(len(names) == len(set(names)), "linked .dynsym defines a name twice")
    discarded = {row["name"] for row in analysis.get("discarded", ())}
    require(set(names) == expected and not set(names) & discarded,
            "linked defined .dynsym names differ from the retail declaration set: "
            + ", ".join(sorted(set(names) ^ expected)[:5]))
    # got-tools-v3.6.1: values too. Context rows link as absolute retail values and every declared
    # definition (selection, extra, companion, unit_global) at its retail address, so each defined
    # name carries its retail row's value; only the two seed symbols are the context's own. This
    # catches ld-provided exports such as _end/__bss_start taking link-time values.
    values = {row[0]: int(row[1], 16) for row in full_rows(base) if not row[6]}
    moved = sorted(s.name for s in linked.symbols if s.table == ".dynsym" and not s.is_undefined and s.name
                   and s.name in values and s.st_value != values[s.name])
    require(not moved, "linked .dynsym values differ from the retail declaration rows: " + ", ".join(moved[:5]))


def discard_version_script(discarded):
    """Anonymous version script making exactly the discarded names local (no version nodes)."""
    names = [row["name"] for row in discarded]
    require(names and all(NAME.fullmatch(n) and "$" not in n and "*" not in n for n in names),
            "discarded names must be plain symbol names")
    return "{ local: " + " ".join(f"{name};" for name in names) + " };\n"


def validate_linked_unit_sections(linked, compiled, placements, rodata, extras=(), discarded=(), sinit=None):
    """Every unit output section exists once, at its address, with its input's size; no output
    section and no linked symbol comes from a discarded definition."""
    for name, address_, section in unit_sections(placements, rodata, extras, sinit):
        inputs = compiled.sections_named(section)
        outputs = linked.sections_named(name)
        require(len(inputs) == 1 and len(outputs) == 1,
                f"{name}: unit output section is missing or ambiguous")
        # got-tools-v3.7.13: ld shortens a tail_merged pool to its declared (proven) size.
        size = (rodata[section]["size"] if name.startswith(".lro") and "tail_merged" in rodata[section]
                else inputs[0].sh_size)
        require((outputs[0].sh_addr, outputs[0].sh_size) == (address_, size),
                f"{name}: unit output section differs from {section} at {address_:#x}")
        require(not name.startswith(".lda") or outputs[0].sh_type == inputs[0].sh_type
                or (inputs[0].sh_type == SHT_NOBITS and not any(
                    linked.data[outputs[0].sh_offset:outputs[0].sh_offset + outputs[0].sh_size])),
                f"{name}: local writable output section type differs from {section}")
    placed = {section for _, _, section in unit_sections(placements, rodata, extras, sinit)}
    for row in discarded:
        require(not linked.sections_named(row["section"]) and row["section"] not in placed,
                f"{row['section']}: discarded definition section reached the linked output")
        require(not any(s.name == row["name"] for s in linked.symbols),
                f"{row['name']}: discarded definition is present in the linked .symtab/.dynsym")
    names = {row["name"] for row in discarded}
    if names:
        dynsym = [s for s in linked.symbols if s.table == ".dynsym"]
        for site in relocations(linked):
            require(not (site.symbol_table == ".dynsym" and site.symbol_index < len(dynsym)
                         and dynsym[site.symbol_index].name in names),
                    f"dynamic relocation at {site.location:#x} references a discarded definition")


INTERWORKING_GLUE = (".glue_7", ".glue_7t")


def validate_no_interworking_glue(linked):
    """ld must reach ARM-mode externals by a direct BLX, never through veneers it synthesizes."""
    glue = [s.name for s in linked.sections if s.name in INTERWORKING_GLUE]
    require(not glue, f"linked unit contains ARM/Thumb interworking glue section(s) {', '.join(glue)}; "
                      "the generic GOT profile requires direct BL/BLX calls to retail addresses")


def _branch(word_pair, place):
    first, second = word_pair
    require(first & 0xF800 == 0xF000 and second & 0xE800 == 0xE800, f"{place:#x}: not a Thumb BL/BLX")
    offset = ((first & 0x7FF) << 12) | ((second & 0x7FF) << 1)
    if offset & 0x400000:
        offset -= 0x800000
    if second & 0x1000:
        return "bl", place + 4 + offset
    return "blx", ((place + 4) & ~3) + offset


def validate_linked_sites(linked, analysis, spec, placements):
    """Prove each object relocation resolved to its declared retail identity."""
    from .thumb_calls import validate_plt
    bindings, globals_, rodata = validate_spec(spec)
    require(placements == analysis["sections"], "linker placements differ from the selected layout")
    starts = analysis["starts"]
    evidence = []
    for row in analysis["sites"]:
        place = starts[row["function"]] + row["offset"]
        word = struct.unpack("<I", linked.read_at(place, 4))[0]
        implicit = row["implicit"] - (1 << 32) if row["implicit"] & 0x80000000 else row["implicit"]
        if row["kind"] in ("thumb", "arm", "plt", "selected", "extra", "local"):
            kind, target = _branch(struct.unpack("<HH", linked.read_at(place, 4)), place)
            if row["kind"] == "thumb":
                expected = ("bl", int(bindings[row["symbol"]]["address"], 0) & ~1)
            elif row["kind"] == "arm":
                expected = ("blx", int(bindings[row["symbol"]]["address"], 16))
            elif row["kind"] == "plt":
                validate_plt(linked, row["symbol"], bindings[row["symbol"]])
                expected = ("blx", int(bindings[row["symbol"]]["address"], 0))
            elif row["kind"] == "extra":
                local_extra = local_extras_of(spec).get(row["symbol"])
                retail_value = int(local_extra["address"] if local_extra else
                                   retail_definition_rows()[row["symbol"]][1], 16)
                expected = ("bl", retail_value & ~1) if retail_value & 1 else ("blx", retail_value)
            elif row["kind"] == "local":
                expected = ("bl", row["target_address"]) if row["thumb"] else ("blx", row["target_address"])
            else:
                expected = ("bl", starts[row["symbol"]])
            require((kind, target) == expected,
                    f"{row['function']}+{row['offset']:#x}: call to {row['symbol']} resolved to {kind} {target:#x}")
        elif row["kind"] == "rel32":
            # AAELF R_ARM_REL32: ((S + A) | T) - P, S without the Thumb bit.
            require(word == (((row["target_address"] + implicit) | row["thumb"]) - place) & 0xFFFFFFFF,
                    f"{row['function']}+{row['offset']:#x}: PC-relative literal to {row['symbol']} differs")
        elif row["kind"] == "gotoff_code":
            require(word == ((row["target_address"] | row["thumb"]) - GOT_ORIGIN) & 0xFFFFFFFF,
                    f"{row['function']}+{row['offset']:#x}: GOTOFF literal to {row['target']} differs")
        elif row["kind"] == "gotpc":
            require(word == (GOT_ORIGIN + implicit - place) & 0xFFFFFFFF,
                    f"{row['function']}+{row['offset']:#x}: GOT base literal differs")
        elif row["kind"] == "got":
            slot = int(globals_[row["symbol"]]["got_slot"], 16)
            require(word == slot - GOT_ORIGIN, f"{row['function']}+{row['offset']:#x}: {row['symbol']} "
                    f"resolved to GOT offset {word:#x}, declared slot {slot:#x}")
        else:
            target = row["section_address"] + row["target_offset"] + implicit
            require(word == (target - GOT_ORIGIN) & 0xFFFFFFFF,
                    f"{row['function']}+{row['offset']:#x}: GOTOFF literal differs")
        evidence.append({**row, "linked_word": hex(word)})
    for name, entry in rodata.items():
        start = int(entry["address"], 16)
        require(digest(linked.read_at(start, entry["size"])) == entry["sha256"],
                f"{name}: linked local read-only bytes differ from retail")
    for name, entry in local_data_of(spec).items():
        if entry["kind"] in ("data", "relro"):
            require(digest(linked.read_at(int(entry["address"], 16), entry["size"])) == entry["sha256"],
                    f"{name}: linked local data bytes differ from retail")
    for name, entry in jump_tables_of(spec).items():
        require(digest(linked.read_at(int(entry["address"], 16), entry["size"])) == entry["sha256"],
                f"{name}: linked jump table bytes differ from retail")
    return evidence


def fixed_spans(compiled, spec, analysis):
    """Every address range this link fixes, as (start, end, label)."""
    spans = [(0x27E3C8, 0x27E3C8 + 3656, ".plt"), (0x673AA0, 0x673B88, ".dynamic"),
             (GOT_ORIGIN, GOT_ORIGIN + 14000, ".got"),
             # The seed objects (.seeds 0xb00000) and the dynamic tables placed from .hash at
             # 0xc00000 upward; retail ends below 0xae2800, so no unit span may reach them.
             (0xB00000, 0xC00000, ".seeds"), (0xC00000, 1 << 32, ".hash and dynamic tables")]
    for name, start in analysis["sections"].items():
        spans.append((start, start + analysis["section_sizes"][name], name))
    for name, entry in placed_data(spec).items():
        start = int(entry["address"], 16)
        spans.append((start, start + entry["size"], name))
    for extra in analysis["extras"]:
        spans.append((extra["address"], extra["address"] + extra["size"], extra["name"]))
    sinit = analysis.get("static_initializer")
    if sinit is not None:
        spans.append((sinit["address"], sinit["address"] + sinit["size"], ".sinit"))
        if "init_array" in sinit:
            spans.append((sinit["init_array"], sinit["init_array"] + 4, INIT_WORD))
    return sorted(spans)


def check_spans(compiled, spec, analysis):
    spans = fixed_spans(compiled, spec, analysis)
    for left, right in zip(spans, spans[1:]):
        require(left[1] <= right[0], f"{left[2]} [{left[0]:#x},{left[1]:#x}) overlaps {right[2]} at {right[0]:#x}")
    return spans


def validate_linked_extras(linked, extras):
    """Each unselected definition is linked at, and only at, its retail address."""
    rows = retail_definition_rows()
    for extra in extras:
        row = rows[extra["name"]] if "local" not in extra else [extra["local"], hex(extra["address"] | 1),
                                                                 extra["retail_size"], 0, 2, 0, False]
        matches = [s for s in linked.defined_symbols(".symtab") if s.name == extra["name"]]
        require(len(matches) == 1 and matches[0].st_value == int(row[1], 16)
                and matches[0].st_type == row[4] and matches[0].st_shndx != SHN_ABS,
                f"{extra['name']}: extra definition is not linked at its retail address")
        section = linked.sections[matches[0].st_shndx]
        shared = extra.get("shared")
        require((section.sh_addr, section.sh_size) == ((shared["section_address"], shared["section_size"]) if shared
                                                        else (extra["address"], extra["size"])),
                f"{extra['name']}: extra output section placement differs")
        if extra.get("nobits"):
            require(section.sh_type == SHT_NOBITS or (section.sh_type == SHT_PROGBITS and not any(
                linked.data[section.sh_offset:section.sh_offset + section.sh_size])),
                f"{extra['name']}: NOBITS extra output section is not zero-initialised storage")


def validate_linked_extra_dynsym(linked, extras):
    """Each extra's .dynsym entry is the retail row field for field (value, binding, type,
    visibility, defined, one entry, no versioned or hidden alias); st_size alone follows the
    compiled function, so an oversize extra exports its compiled size (recorded in provenance)."""
    rows = retail_definition_rows()
    dynsym = [s for s in linked.symbols if s.table == ".dynsym"]
    for extra in extras:
        if "local" in extra:
            # LOCAL in retail: never exported, LOCAL in the linked .symtab.
            local = [s for s in linked.symbols if s.name == extra["name"]]
            require(not any(s.table == ".dynsym" for s in local)
                    and all(s.st_bind == 0 for s in local if s.table == ".symtab"),
                    f"{extra['name']}: local extra is exported or not LOCAL in the link")
            continue
        name, row = extra["name"], rows[extra["name"]]
        found = [s for s in dynsym if s.name == name]
        compiled = extra["compiled_size"]
        require(len(found) == 1 and not found[0].is_undefined and found[0].st_value == int(row[1], 16)
                and found[0].st_bind == row[3] and found[0].st_type == row[4] and (found[0].st_other & 3) == row[5]
                and found[0].st_shndx != SHN_ABS
                and found[0].st_size == compiled and (compiled <= row[2] or "oversize" in extra),
                f"{name}: extra .dynsym entry differs from retail beyond the compiled st_size")


def gotoff_code_row(compiled, function, site, target, word, selected, extra_sections, spec):
    """got-tools-v3.6 gotoff_code: a GOTOFF32 literal holding a function's address relative to the
    GOT (GCC's PIC address of a file-local static, e.g. a callback or a `__tcf_N` for atexit). The
    target is a named FUNC (or a LOCAL alias with its value) in a selected or local-extra section,
    implicit addend 0; never a section symbol, a discarded, static-initializer, global-extra, data
    or undefined target. The linked word is ((S | T) - GOT_ORIGIN)."""
    where = f"{function}+{site.location:#x}"
    require(not target.is_undefined and target.name and word == 0,
            f"{where}: GOTOFF to code needs a named defined function and addend 0")
    local_extras = local_extras_of(spec)
    index = target.st_shndx
    if index in selected:
        start, names = selected[index][1], {s.name: s for s in selected[index][3]}
    elif index in extra_sections and "local" in extra_sections[index]:
        start = extra_sections[index]["address"]
        names = {extra_sections[index]["name"]: None}
    else:
        raise ValueError(f"generic GOT: {where}: GOTOFF to code must target a selected or local-extra function")
    if target.name in names:
        name = target.name
    else:
        # A LOCAL alias (same value) of exactly one named function of that section.
        same = [s for s in _symbol_table(compiled) if s.st_shndx == index and s.name in names
                and s.st_value == target.st_value and s.st_type == 2]
        require(target.st_bind == 0 and len(same) == 1, f"{where}: GOTOFF alias names no single function")
        name = same[0].name
    retail_name = local_extras[name]["retail_name"] if name in local_extras else name
    return {"kind": "gotoff_code", "target": name, "retail_name": retail_name,
            "target_address": start + (target.st_value & ~1), "thumb": target.st_value & 1,
            "section": compiled.sections[index].name}


def check_retail_gotoff_code(retail, sites, starts, spec, root=ROOT):
    """Live: each gotoff_code literal in retail resolves to a FUNC carrying the target's retail name
    and retail binding (LOCAL for a local extra or local selection, else the declared row's)."""
    rows = retail_definition_rows(root)
    locals_selected = local_selections(spec)
    for row in sites:
        if row.get("kind") != "gotoff_code":
            continue
        place = starts[row["function"]] + row["offset"]
        value = (GOT_ORIGIN + struct.unpack("<I", retail.read_at(place, 4))[0]) & 0xFFFFFFFF
        binding = (0 if row["target"] in local_extras_of(spec) or row["target"] in locals_selected
                   else rows[row["target"]][3])
        found = [s for s in retail.symbols if s.table == ".symtab" and s.st_type == 2 and s.st_value == value
                 and s.name == row["retail_name"] and s.st_bind == binding]
        require(len(found) == 1 and value == row["target_address"] | row["thumb"],
                f"{row['function']}+{row['offset']:#x}: retail GOTOFF literal does not resolve to "
                f"{row['retail_name']}")


def validate_linked_companions(linked, companions, retail=None):
    """Each companion is linked at its retail address with its .dynsym entry equal to the retail row
    (st_size included); its linked bytes equal retail when live. Recorded uncredited."""
    rows = retail_definition_rows()
    out = []
    for companion in companions:
        name, row = companion["name"], rows[companion["name"]]
        found = [s for s in linked.symbols if s.table == ".dynsym" and s.name == name]
        require(len(found) == 1 and not found[0].is_undefined and found[0].st_value == int(row[1], 16)
                and found[0].st_size == row[2] and found[0].st_bind == row[3] and found[0].st_type == row[4]
                and (found[0].st_other & 3) == row[5] and found[0].st_shndx != SHN_ABS,
                f"{name}: section companion .dynsym entry differs from retail")
        data = linked.read_at(companion["address"], companion["size"])
        if retail is not None:
            require(data == retail.read_at(companion["address"], companion["size"]),
                    f"{name}: linked section companion bytes differ from retail")
        out.append({"name": name, "address": hex(companion["address"]), "size": companion["size"],
                    "sha256": digest(data), "credit": 0})
    return out


def validate_linked_unit_globals(linked, spec):
    """Each unit_global's linked .dynsym entry equals its pinned retail row (value, size, binding,
    type, visibility), defined once, and no dynamic relocation falls inside its span."""
    rows = retail_definition_rows()
    for name in unit_globals_of(spec):
        row = rows[name]
        found = [s for s in linked.symbols if s.table == ".dynsym" and s.name == name]
        require(len(found) == 1 and not found[0].is_undefined and found[0].st_value == int(row[1], 16)
                and found[0].st_size == row[2] and found[0].st_bind == row[3] and found[0].st_type == row[4]
                and (found[0].st_other & 3) == row[5] and found[0].st_shndx != SHN_ABS,
                f"{name}: unit_global .dynsym entry differs from retail")
        start = int(row[1], 16)
        got = linked.section(".got")
        require(not any(site.type_id and start <= site.location < start + row[2]
                        and not got.sh_addr <= site.location < got.sh_addr + got.sh_size
                        for site in relocations(linked)),
                f"{name}: a dynamic relocation falls inside the unit_global")


def check_oversize_overrun(spec, extras, retail=None):
    """An oversize extra's whole compiled section stays below its recorded bound: it may reach the
    next retail function start but never the one after it, nor the end of retail .text. The bound is
    recorded in `oversize_bounds` (so replay re-checks it) and compared with retail when live."""
    bounds = oversize_bounds_of(spec)
    oversize = {e["name"] for e in extras if "oversize" in e}
    require(set(bounds) == oversize, "oversize_bounds must list exactly the oversize extras: "
            + ", ".join(sorted(set(bounds) ^ oversize)))
    for extra in extras:
        if "oversize" not in extra:
            continue
        start, end = extra["address"], extra["address"] + extra["size"]
        bound = bounds[extra["name"]]
        if retail is not None:
            require(retail_oversize_bounds(retail, start) == bound,
                    f"{extra['name']}: recorded oversize_bounds differ from retail")
        next_start, limit = int(bound["next_start"], 16), int(bound["limit"], 16)
        require(start + extra["retail_size"] <= next_start and end <= limit,
                f"{extra['name']}: oversize extra overrun [{start + extra['retail_size']:#x},{end:#x}) passes "
                f"its bound {limit:#x} (a second retail function start or the end of .text)")


def oversize_provenance(linked, extras, retail):
    rows = []
    for extra in extras:
        if "oversize" not in extra:
            continue
        start, info = extra["address"], extra["oversize"]
        rows.append({"name": extra["name"], "retail_size": info["retail_size"], "compiled_size": info["compiled_size"],
                     "retail_sha256": digest(retail.read_at(start, info["retail_size"])) if retail is not None else None,
                     "compiled_sha256": info["compiled_sha256"],
                     "overrun": [hex(start + info["retail_size"]), hex(start + extra["size"])], "credit": 0})
    return rows


def uncredited_objects(spec):
    """Every object row of a placed span, with its retail address: none of them earns credit."""
    rows = []
    for name, entry in validate_spec(spec)[2].items():
        for row in local_objects(name, entry):
            kind = row[3] if len(row) == 4 else "generated"
            rows.append({"span": name, "address": hex(int(entry["address"], 16) + row[0]), "size": row[1],
                         "name": row[2] if len(row) > 2 else "CSWTCH", "binding": "local", "kind": kind})
    for name, entry in local_data_of(spec).items():
        for row in entry["objects"]:
            global_ = len(row) == 4 and row[3] == "global"
            rows.append({"span": name, "address": hex(int(entry["address"], 16) + row[0]), "size": row[1],
                         "name": row[2], "binding": "global" if global_ else "local",
                         "kind": row[3] if len(row) == 4 else entry["kind"], "credit": 0})
    for name, entry in jump_tables_of(spec).items():
        for part in entry.get("parts", ()):
            if "object" in part:
                rows.append({"span": name, "address": hex(int(entry["address"], 16) + part["offset"]),
                             "size": part["size"], "name": generated_stem(part["object"]),
                             "binding": "global" if part.get("kind") == "global" else "local",
                             "kind": part.get("kind", "generated"), "credit": 0})
    return rows


def relro_spans(spec):
    """{(start, size): [absolute word address, ...]} of the declared relro local_data."""
    return {(int(e["address"], 16), e["size"]): [int(e["address"], 16) + o for o in e["relocations"]]
            for e in local_data_of(spec).values() if e["kind"] == "relro"}


def validate_dynamic_relocation_sites(linked, extras, relro=None):
    """Dynamic relocations only patch the proven GOT, uncredited extra definitions, or exactly the
    declared words of relro spans (one R_ARM_RELATIVE against symbol 0 each, as in retail): never
    selected code, other local data or the static initializer."""
    relro = relro or {}
    got = linked.section(".got")
    allowed = {address for words in relro.values() for address in words}
    seen = set()
    for site in relocations(linked):
        if not site.type_id or (got.sh_addr <= site.location < got.sh_addr + got.sh_size):
            continue
        in_relro = any(start <= site.location < start + size for start, size in relro)
        if in_relro:
            require(site.location in allowed and site.location not in seen and site.type_id == R_ARM_RELATIVE
                    and site.symbol_index == 0 and site.addend is None and site.section == ".rel.dyn",
                    f"dynamic relocation at {site.location:#x} is not a declared relro R_ARM_RELATIVE")
            seen.add(site.location)
            continue
        require(any(e["address"] <= site.location and site.location + site.overlap_width
                    <= e["address"] + e["size"] for e in extras if not e.get("nobits")),
                f"dynamic relocation at {site.location:#x} lies outside the proven GOT and extra definitions")
    require(seen == allowed, "linked relro spans miss declared R_ARM_RELATIVE relocations: "
            + ", ".join(hex(a) for a in sorted(allowed - seen)))


def validate_linked_rel_dyn(linked, baseline=None, relro_words=0, extra_sites=0):
    """.rel.dyn holds its R_ARM_RELATIVE entries first and DT_RELCOUNT counts exactly them; DT_RELSZ
    covers every entry; the (possibly grown) dynamic relocation sections stay above .hash and
    overlap no other allocated section (.dynamic and .got are pinned below)."""
    rel_dyn = [site.type_id for site in relocations(linked) if site.section == ".rel.dyn"]
    relative = rel_dyn.count(R_ARM_RELATIVE)
    require(rel_dyn[:relative] == [R_ARM_RELATIVE] * relative,
            ".rel.dyn does not hold its R_ARM_RELATIVE entries first")
    dynamic = linked.sections_named(".dynamic")[0]
    values = dict(struct.iter_unpack("<II", linked.data[dynamic.sh_offset:dynamic.sh_offset + dynamic.sh_size]))
    require(values[DT_RELCOUNT] == relative and values[DT_RELSZ] == 8 * len(rel_dyn),
            "DT_RELCOUNT/DT_RELSZ differ from the linked .rel.dyn")
    if baseline is not None:
        # The context's own .rel.dyn entries (GOT slots), plus extras' sites, plus the declared
        # relro words: nothing else may grow it.
        require(len(rel_dyn) == baseline + extra_sites + relro_words,
                f".rel.dyn holds {len(rel_dyn)} entries, expected the context baseline {baseline} plus "
                f"{extra_sites} extra-definition and {relro_words} relro sites")
    for name in (".rel.dyn", ".rel.plt"):
        section = linked.section(name)
        require(section.sh_addr >= 0xC00000 and not any(
                    other is not section and other.is_alloc and other.sh_size
                    and other.sh_addr < section.sh_addr + section.sh_size and section.sh_addr < other.sh_addr + other.sh_size
                    for other in linked.sections),
                f"{name}: grown dynamic relocations overlap another section or left the context region")


def toolchain_identity(tool):
    """Compiler and assembler identity that keys cached context objects."""
    version = tool("gcc", "-dumpversion", capture_output=True, text=True).stdout.strip()
    assembler = tool("as", "--version", capture_output=True, text=True).stdout.splitlines()
    require(version == "4.4.0" and assembler, f"expected GCC 4.4.0, found {version!r}")
    return [version, assembler[0].strip()]


def _cached(tool, directory, cache, name, kind, text, args, identity):
    """Compile/assemble deterministic context sources once per content and toolchain hash."""
    raw = text.encode("ascii")
    source = directory / name
    source.write_bytes(raw)
    key = digest(raw + json.dumps([kind, args, identity]).encode())
    cached = cache / f"{key}{Path(name).suffix}.o"
    target = source.with_suffix(".o")
    if not cached.is_file():
        tool(kind, *args, "-c" if kind == "gcc" else "-o", *([source.name, "-o", target.name] if kind == "gcc"
             else [target.name, source.name]), cwd=directory)
        cache.mkdir(parents=True, exist_ok=True)
        temporary = cache / f".{key}.{os.getpid()}.tmp"
        shutil.copyfile(target, temporary)
        os.replace(temporary, cached)
    else:
        shutil.copyfile(cached, target)
    return target


def local_bindings(spec, base):
    """external_functions that are not retail globals: STB_LOCAL retail functions (GCC IPA
    clones and the like) that only an asm-label extern can reach. They have no context row,
    so the link defines each as a hidden absolute function at its retail address."""
    names = {row[0] for row in full_rows(base)}
    rows = {name: entry for name, entry in validate_spec(spec)[0].items() if name not in names}
    for name, entry in rows.items():
        require("plt_got" not in entry, f"{name}: a local retail function has no PLT entry")
        address_ = int(entry["address"], 0)
        require(bool(address_ & 1) != ("mode" in entry), f"{name}: local binding address/mode mismatch")
    return rows


def local_binding_assembly(rows):
    """Hidden absolute STT_FUNC definitions (Thumb via .thumb_set) for local bindings."""
    lines = [".syntax unified", ".thumb"]
    for name, entry in sorted(rows.items()):
        require(NAME.fullmatch(name) is not None and not name.startswith("."), f"{name}: unsupported binding name")
        address_ = int(entry["address"], 0)
        lines += [f".global {name}", f".hidden {name}", f".type {name}, %function",
                  f".thumb_set {name}, 0x{address_ & ~1:x}" if address_ & 1 else f".set {name}, 0x{address_:x}",
                  f".size {name}, {entry['size']}"]
    return "\n".join(lines) + "\n"


def validate_local_binding_object(elf, rows):
    """The assembled object only defines the declared hidden absolute functions."""
    require(not any(section.is_alloc and section.sh_size for section in elf.sections),
            "local binding object allocates bytes")
    public = sorted((s for s in elf.symbols if s.table == ".symtab" and s.name and s.st_bind),
                    key=lambda s: s.name)
    require([(s.name, s.st_value, s.st_size, s.st_bind, s.st_type, s.st_other & 3, s.st_shndx) for s in public]
            == [(name, int(entry["address"], 0), entry["size"], 1, 2, 2, SHN_ABS)
                for name, entry in sorted(rows.items())],
            "local binding object does not define exactly the declared hidden functions")


def validate_linked_local_bindings(linked, rows):
    """Each local binding is a local .symtab function at its retail address, never dynamic."""
    for name, entry in rows.items():
        matches = [s for s in linked.symbols if s.name == name]
        require(len(matches) == 1 and matches[0].table == ".symtab" and matches[0].st_bind == 0
                and matches[0].st_value == int(entry["address"], 0) and matches[0].st_type == 2,
                f"{name}: local binding is not a local function at its retail address in the link")


def build_context(obj, output, placements, spec, records, *, tool, retail=None, root=ROOT):
    """Link the unchanged object into the pinned complete context and prove it."""
    from .got_build import _binary, _dsos, _metadata_object
    from .race_reset_context import validate_seed_objects
    obj, output = Path(obj).absolute(), Path(output).absolute()
    compiled = ElfFile.load(str(obj))
    unit, credited, spec = spec, credited_initializer(spec), proof_spec(spec)
    locals_ = local_bindings(spec, load_base(root))
    analysis = analyze_object(compiled, spec, root)
    check_oversize_overrun(spec, analysis["extras"], retail)
    check_compiled_inputs(spec, tool, root, set(locals_), analysis.get("foreign_placeholders", ()))
    require(placements == analysis["sections"], "linker placements differ from the selected retail addresses")
    if retail is not None:
        validate_retail(retail, spec, root)
        check_tail_merged_retail(retail, spec, analysis["tail_merged_pools"], root)
        check_retail_gotoff_code(retail, analysis["sites"], analysis["starts"], spec, root)
        check_open_extras_retail(retail, spec, analysis["extras"], analysis.get("open_sites", ()))
        for place, fill in selected_padding(compiled, spec, analysis):
            require(retail.read_at(place, len(fill)) == fill,
                    f"selected-section padding at {place:#x} differs from retail")
        for extra in analysis["extras"]:
            if extra["nobits"]:
                validate_retail_nobits_extra(retail, extra)
            if "padding" in extra:
                fill = bytes.fromhex(extra["padding"])
                start = extra["address"] + extra["compiled_size"]
                require(retail.read_at(start, len(fill)) == fill and not any(
                    s.table == ".symtab" and s.st_type == 2 and extra["address"] < (s.st_value & ~1) < start + len(fill)
                    for s in retail.symbols),
                    f"{extra['name']}: local extra padding differs from retail or covers a retail function")
    base = load_base(root)
    rows, removed = context_rows(base, analysis["definitions"], spec)
    comdat = check_comdat_emission(compiled, spec, removed, analysis["extras"], root)
    foreign_callers = check_foreign_comdats(compiled, spec, analysis["extras"], root, retail)
    check_library_comdats(compiled, spec, analysis["extras"], root, retail)
    static_functions = check_weak_statics(compiled, spec, analysis, root, retail)
    check_spans(compiled, spec, analysis)
    locals_selected = local_selections(spec)
    for name in spec["symbols"]:
        symbol = select(compiled, name, kind="code")
        expected = (0, records[name]["size"]) if name in locals_selected else (removed[name][3], removed[name][2])
        require((symbol.st_bind, symbol.st_size) == expected,
                f"{name}: compiled binding/size differs from retail declaration")
    context = {**{key: base[key] for key in ("schema_version", "retail", "dsos", "got", "plt",
                                             "global_references", "plt_imports", "imports")},
               "profile": PROFILE, "credit": ZERO, "context_symbol_fields": retail_got.SYMBOL_FIELDS,
               "context_symbols": rows}
    binaries = {name: _binary(name) for name in ("gcc", "as", "ld")}
    dsos = _dsos(binaries["gcc"])
    directory = output.parent / (output.stem + ".got-generic")
    if directory.exists():
        shutil.rmtree(directory)
    directory.mkdir(parents=True)
    cache = output.parent / ".got-generic-cache"
    unit_object = "selected.o"
    shutil.copyfile(obj, directory / unit_object)
    sources = retail_got._render_sources(context)
    got_names = {row["name"] for row in base["global_references"]}
    early_text, early_rows = early_context(base, context, removed, got_names)
    sources["early_metadata"] = (sources["early_metadata"][0], early_text)
    metadata_rows = {"early_metadata": early_rows, "late_metadata": [row for row in rows if row[0] in got_names]}
    for role in ("global_source", "import_source"):
        require(digest(sources[role][1].encode("ascii")) == base["artifacts"][role]["sha256"],
                f"{role}: generated seed source differs from the pinned artifact")
    identity = toolchain_identity(tool)
    seeds = {}
    for role in ("global_source", "import_source"):
        name, text = sources[role]
        seeds[role] = _cached(tool, directory, cache, name, "gcc", text, retail_got.HARNESS_FLAGS, identity)
    validate_seed_objects(seeds["global_source"], seeds["import_source"])
    metadata = {}
    for role, expected_rows in metadata_rows.items():
        name, text = sources[role]
        metadata[role] = _cached(tool, directory, cache, name, "as", text, ["-march=armv5te", "-meabi=5"],
                                 identity)
        _metadata_object(metadata[role], expected_rows)
    local_objects_ = []
    if locals_:
        local_object = _cached(tool, directory, cache, "local-bindings.s", "as", local_binding_assembly(locals_),
                               ["-march=armv5te", "-meabi=5"], identity)
        validate_local_binding_object(ElfFile.load(str(local_object)), locals_)
        local_objects_ = [local_object.name]
    script = directory / "context.ld"
    sinit = analysis["static_initializer"]
    script.write_bytes(render_script(placements, placed_data(spec), unit_object,
                                     analysis["extras"], analysis["discarded"], sinit).encode("ascii"))
    before = digest((directory / unit_object).read_bytes())
    require(before == digest(compiled.data), "selected object changed before link")
    linked_path = directory / "linked.elf"
    version = []
    hidden = [*analysis["discarded"], *({"name": e["name"]} for e in analysis["extras"]
                                        if "local" in e and not e.get("compiled_local"))]
    if hidden:
        # GNU ld 2.19 keeps a global defined in a /DISCARD/ed section in .dynsym (as an absolute
        # symbol); an anonymous version script makes exactly those names (and the local extras,
        # LOCAL in retail) local so they vanish from .dynsym.
        (directory / "discard.ver").write_bytes(discard_version_script(hidden).encode("ascii"))
        version = ["--version-script", "discard.ver"]
    tool("ld", "-shared", "-Bsymbolic", "-L", dsos[0].parent, "-rpath-link", dsos[0].parent,
         "-T", script.name, "-Map", "context.map", *version, "-o", linked_path.name,
         metadata["early_metadata"].name, *dsos, seeds["global_source"].name, seeds["import_source"].name,
         unit_object, metadata["late_metadata"].name, *local_objects_, cwd=directory)
    require(digest((directory / unit_object).read_bytes()) == before, "selected object changed during link")
    linked = ElfFile.load(str(linked_path))
    require(not any(s.name == UNIT_NAMES for s in linked.sections), "early context name references were not discarded")
    validate_linked_unit_sections(linked, compiled, placements, placed_data(spec), analysis["extras"],
                                  analysis["discarded"], sinit)
    validate_linked_static_initializer(linked, sinit)
    validate_linked_dynamic(linked, base)
    validate_no_interworking_glue(linked)
    validate_linked_dynsym_names(linked, base, analysis)
    validate_linked_local_bindings(linked, locals_)
    selected = [select(linked, name, kind="code") for name in spec["symbols"]]
    profile = {**got_context.PROFILE, "name": PROFILE, "selected": {
        s.name: {"address": int(spec["symbols"][s.name]["address"], 0), "size": records[s.name]["size"],
                 "binding": 0 if s.name in locals_selected else removed[s.name][3],
                 # Byte equality with retail is enforced by build.verify immediately after this
                 # proof (with a first-differing-byte report), so the context proof pins actual bytes.
                 "sha256": digest(symbol_bytes(linked, s))} for s in selected}}
    if credited is not None:
        placed, row = linked_initializer_row(linked, unit, credited)
        profile["selected"][placed.name] = row
        selected = [*selected, placed]
    extras = analysis["extras"]
    got_context._validate_linked_context(linked, context, selected, profile=profile,
                                         extra_definitions=frozenset([*(e["name"] for e in extras),
                                                                      *companions_of(spec),
                                                                      *unit_globals_of(spec)]))
    # got-tools-v3.8.0: the placed .init_array word has one R_ARM_RELATIVE, like a relro word.
    pointers = relro_spans(spec)
    if sinit is not None and "init_array" in sinit:
        pointers[sinit["init_array"], 4] = [sinit["init_array"]]
    validate_dynamic_relocation_sites(linked, extras, pointers)
    got = linked.section(".got")
    extra_sites = sum(1 for site in relocations(linked) if site.section == ".rel.dyn" and site.type_id
                      and not got.sh_addr <= site.location < got.sh_addr + got.sh_size
                      and any(e["address"] <= site.location < e["address"] + e["size"] for e in extras))
    validate_linked_rel_dyn(linked, sum(1 for row in context["got"]["relocations"] if row["section"] == ".rel.dyn"),
                            sum(len(words) for words in pointers.values()), extra_sites)
    validate_linked_extras(linked, extras)
    validate_linked_extra_dynsym(linked, extras)
    referrer_proof = check_comdat_referrers(linked, compiled, spec, extras, comdat, retail)
    local_extra_proof = check_verified_local_extras(linked, spec, extras, retail)
    foreign_proof = check_foreign_comdats_linked(linked, spec, extras, retail)
    library_proof = check_library_comdats_linked(linked, spec, extras, retail)
    companion_rows = validate_linked_companions(linked, analysis.get("companions", ()), retail)
    validate_linked_unit_globals(linked, spec)
    evidence = validate_linked_sites(linked, analysis, spec, placements)
    open_starts = {extra["name"]: extra["address"] for extra in extras if extra["name"] in open_extras_of(spec)}
    open_evidence = validate_linked_sites(linked, {**analysis, "sites": analysis["open_sites"],
                                                   "starts": open_starts}, spec, placements) if open_starts else []
    # got-tools-v3.7.18: the declared bindings that foreign COMDAT functions use.
    foreign_starts = {extra["name"]: extra["address"] for extra in extras if extra["name"] in foreign_comdats_of(spec)}
    foreign_evidence = validate_linked_sites(linked, {**analysis, "sites": analysis["foreign_sites"],
                                                      "starts": foreign_starts}, spec, placements) if foreign_starts else []
    (directory / "provenance.json").write_text(json.dumps({
        "profile": PROFILE, "verification_mode": spec["verification_mode"], "tu": tu_of(spec),
        "comdat_callers": comdat,
        "comdat_referrers": referrer_proof,
        "verified_local_extras": local_extra_proof,
        "foreign_comdats": {name: {**foreign_proof[name], "referenced_from": foreign_callers[name], "credit": 0}
                            for name in foreign_proof},
        "library_comdats": {name: {**proof, "credit": 0} for name, proof in library_proof.items()},
        "weak_statics": {name: {"function": owner, "credit": 0} for name, owner in static_functions.items()},
        "open_extras": open_extra_provenance(linked, spec, extras),
        "open_extra_relocations": open_evidence,
        "foreign_comdat_relocations": foreign_evidence,
        "base_context_sha256": BASE_SHA256, "object_sha256": before,
        "linked_sha256": digest(linked.data), "relocation_proofs": evidence,
        "uncredited_extra_definitions": extras,
        "uncredited_discarded": analysis["discarded"],
        "uncredited_local_data": sorted(local_data_of(spec)),
        "uncredited_jump_tables": sorted(jump_tables_of(spec)),
        "uncredited_objects": uncredited_objects(spec),
        "relro_relocations": {hex(start): [hex(a) for a in words] for (start, _), words in relro_spans(spec).items()},
        "custom_data_sections": analysis.get("custom_data_sections", []),
        "extra_only_bindings": analysis.get("extra_only_bindings", []),
        "oversize_extra": oversize_provenance(linked, extras, retail),
        "uncredited_companions": companion_rows,
        "uncredited_local_extras": [{"name": e["name"], "retail_name": e["local"], "address": hex(e["address"]),
                                     "retail_size": e["retail_size"], "compiled_size": e["compiled_size"],
                                     # A plain local extra's bytes are never compared with retail: a
                                     # stand-in. v3.7.7: a verified one is compared (local_extra_proof).
                                     "stand_in": "verified" not in local_extras_of(spec).get(e["name"], {}),
                                     "credit": 0}
                                    for e in extras if "local" in e],
        "oversize_relocations": analysis.get("oversize_relocations", []),
        "local_bindings": sorted(locals_),
        "static_initializer": sinit, "credited_static_initializer": credited,
        "retail_mode": "live" if retail is not None else "recorded_replay", "credit": ZERO,
    }, indent=2) + "\n", encoding="utf-8")
    os.replace(linked_path, output)
    return ElfFile.load(str(output))


SHF_MERGE = 0x10
SHF_STRINGS = 0x20


REFERRER_PREFIXES = (".data.rel.ro.", ".rodata.", ".data.")
# got-tools-v3.7.6: under -fno-data-sections GCC puts a GLOBAL vtable in plain .data.rel.ro.
PLAIN_RELRO = (".data.rel.ro", ".data.rel.ro.local")
NO_DATA_SECTIONS = "-fno-data-sections"


def check_referrer_padding(compiled, extra):
    """got-tools-v3.7.5: a referrer section's alignment padding [retail size, section size) is all
    zero, carries no relocation and no symbol of any binding starts in it, so nothing compiled
    there (a LOCAL static placed into the section, say) can justify a COMDAT."""
    name, section = extra["name"], compiled.section(extra["section"])
    shared = extra.get("shared", {})
    offset = shared.get("offset", 0)
    start, end = offset + extra["retail_size"], offset + extra["size"]
    require(section is not None and section.sh_size == shared.get("section_size", end),
            f"{name}: COMDAT referrer section differs")
    padding = compiled.data[section.sh_offset + start:section.sh_offset + end]
    # got-tools-v3.7.8: gas pads a Thumb code section to its alignment with nops (0x46c0), e.g. a
    # 2-byte foreign COMDAT body (IReferenceCounted::onDelete); the linked comparison covers it.
    require(not any(padding) or (section.is_exec and len(padding) % 2 == 0
                                 and start % 2 == 0 and padding == b"\xc0\x46" * (len(padding) // 2)),
            f"{name}: COMDAT referrer padding is not zero (or Thumb nop fill in code)")
    require(not any(site.type_id and site.target_section == section.index and site.location + 4 > start
                    and site.location < end for site in relocations(compiled)),
            f"{name}: COMDAT referrer padding carries a relocation")
    require(not any(s.st_shndx == section.index and start <= s.st_value < end for s in _symbol_table(compiled)),
            f"{name}: a symbol starts in the COMDAT referrer padding")


def verified_call_site(extra, local_extras, site):
    """got-tools-v3.7.8 (review should-fix): a relocation of a verified local extra's compared
    body (offset below the retail clone size), never one in its declared padding."""
    return "verified" in local_extras.get(extra["name"], {}) and site.location < extra["retail_size"]


def compared_foreign_site(compiled, spec, extra, site):
    """got-tools-v3.7.18: a call or a GOT literal inside the body of a declared foreign COMDAT function.
    check_foreign_comdats requires that the unit reaches the function, and check_foreign_comdats_linked
    compares its linked bytes with retail. Returns the start of the site's row, whose declared binding
    validate_linked_sites then compares with the linked site, in replay too; None for any other site."""
    section = compiled.sections[site.target_section]
    if site.type_id not in (R_ARM_THM_CALL, R_ARM_GOT_BREL) or not section.is_exec:
        return None
    foreign = foreign_comdats_of(spec)
    for member in extra.get("members", [extra]):
        offset = site.location - (member["address"] - extra["address"])
        if member["name"] in foreign and 0 <= offset <= member["retail_size"] - 4:
            word = struct.unpack_from("<I", compiled.data, section.sh_offset + site.location)[0]
            return {"function": member["name"], "offset": offset, "type": site.type_id, "implicit": word}
    return None


def check_extra_only_bindings(spec, extra_only, verified_called):
    """got-tools-v3.7.7: in miami_tu_v1 a binding no selected function uses is refused, unless a
    verified local extra (a real clone body compared with retail) calls it, or (v3.7.14) a library
    COMDAT or (v3.7.18) a foreign COMDAT function, which are compared with retail too, or (v3.7.17) a
    declared open extra lists it (check_open_extras)."""
    listed = {use for uses in open_extras_of(spec).values() for use in uses}
    refused = sorted(set(extra_only) - set(verified_called) - listed)
    require(not refused or spec["verification_mode"] != TU_MODE,
            f"extra-only bindings are allowed only on legacy units, not in {TU_MODE}: " + ", ".join(refused)
            + " (a binding used only by a verified local extra, a library or foreign COMDAT function or a declared "
            "open extra is allowed)")


def check_open_extras(compiled, spec, extra_sections, extra_only, verified_called, data_sections, root=ROOT):
    """got-tools-v3.7.17: the extra-only bindings of a miami_tu_v1 unit. An open extra is a game function of
    the unit's TU (tu.tsv), alone in its section and compiled at exactly its retail size, and it lists
    exactly the bindings that it uses and nothing proven does (a selection, the static initializer, a
    verified local extra, a library COMDAT or a foreign COMDAT function), and the placed data sections
    (*data_sections*: {index: (name, address)}) that no other section refers to. So an undeclared extra
    cannot bring in a binding or a section, and an entry or a name that is not needed is refused. A plain extra function may import
    nothing undeclared either: the context would resolve the name without any check.

    Returns one row per call, GOT literal and data literal of an open extra, for validate_linked_sites:
    each must reach the declared retail address or slot in the link."""
    check_extra_only_bindings(spec, extra_only, verified_called)
    if spec.get("verification_mode") != TU_MODE:
        return []
    from .tu_rules import code_tu, read_tu_rows, unit_tu
    bindings, globals_ = external_bindings(spec), spec.get("external_globals", {})
    opened, table = open_extras_of(spec), _symbol_table(compiled)
    compared = {*foreign_comdats_of(spec), *library_comdats_of(spec), *local_extras_of(spec)}
    plain = {}
    for index, extra in extra_sections.items():
        for member in extra.get("members", [extra]):
            if member["name"] not in compared and compiled.sections[index].is_exec:
                plain.setdefault(index, []).append(member)
    placed = {member["name"]: (index, member) for index, members in plain.items() for member in members}
    tu_rows = read_tu_rows(Path(root) / "config/tu.tsv") if opened else {}
    for name in opened:
        require(name in placed and "shared" not in placed[name][1]
                and placed[name][1]["compiled_size"] == placed[name][1]["retail_size"],
                f"{name}: an open extra must be a function alone in its section, compiled at its retail size")
        owner, reason = code_tu(tu_rows, placed[name][1]["address"])
        require(owner == unit_tu(spec), f"{name}: an open extra must be a game function of the unit's TU "
                                        f"({reason or 'it belongs to ' + '#'.join(owner)})")
    sites = [site for site in relocations(compiled) if site.type_id and site.symbol_table == ".symtab"]
    stand_ins = {index for index, extra in extra_sections.items()
                 if "verified" not in local_extras_of(spec).get(extra["name"], {"verified": None})}
    proven_data = {table[site.symbol_index].st_shndx for site in sites
                   if site.target_section not in plain and site.target_section not in stand_ins}
    rows, uses, unproven = [], {name: set() for name in opened}, set(extra_only) - set(verified_called)
    for site in sites:
        members = plain.get(site.target_section)
        if not members:
            continue
        name, target = members[0]["name"], table[site.symbol_index]
        if target.st_shndx in data_sections:
            section_name, start = data_sections[target.st_shndx]
            if target.st_shndx not in proven_data:
                require(name in opened, f"{', '.join(member['name'] for member in members)}: only this extra "
                                        f"function uses {section_name}; declare it as an open extra")
                uses[name].add(section_name)
                unproven.add(section_name)
            # A global that the unit defines there may also be reached through its GOT slot, which the link
            # compares with retail's (the complete .got, _validate_linked_context).
            if name in opened and not (site.type_id == R_ARM_GOT_BREL and target.st_bind
                                       and target.st_shndx in proven_data):
                require(site.type_id == R_ARM_GOTOFF32 and site.location % 4 == 0
                        and site.location + 4 <= placed[name][1]["compiled_size"],
                        f"{name}+{site.location:#x}: an open extra uses {section_name} in an unsupported way")
                word = struct.unpack_from("<I", compiled.data,
                                          compiled.sections[site.target_section].sh_offset + site.location)[0]
                rows.append({"function": name, "offset": site.location, "type": site.type_id,
                             "symbol": target.name, "implicit": word, "kind": "gotoff", "section": section_name,
                             "section_address": start, "target_offset": target.st_value})
            continue
        if not target.is_undefined or not target.st_bind or target.name == "_GLOBAL_OFFSET_TABLE_":
            continue
        require(target.name in bindings or target.name in globals_,
                f"{', '.join(member['name'] for member in members)}: an extra function imports the undeclared "
                f"{target.name}; declare the binding (and, if only the extra uses it, the open extra)")
        if name not in opened:
            continue
        uses[name].add(target.name)
        extra, section = placed[name][1], compiled.sections[site.target_section]
        require(site.location % 2 == 0 and site.location + 4 <= extra["compiled_size"],
                f"{name}+{site.location:#x}: a relocation of an open extra crosses its extent")
        word = struct.unpack_from("<I", compiled.data, section.sh_offset + site.location)[0]
        binding = bindings.get(target.name)
        if site.type_id == R_ARM_THM_CALL and binding is not None:
            kind = "plt" if "plt_got" in binding else "arm" if "mode" in binding else "thumb"
        else:
            require(site.type_id == R_ARM_GOT_BREL and target.name in globals_ and word == 0,
                    f"{name}+{site.location:#x}: an open extra uses {target.name} in an unsupported way")
            kind = "got"
        rows.append({"function": name, "offset": site.location, "type": site.type_id, "symbol": target.name,
                     "implicit": word, "kind": kind})
    for name, listed in opened.items():
        needed = sorted(uses[name] & unproven)
        require(listed == needed, f"{name}: an open extra must list exactly the names that only open extras "
                                  f"use: {', '.join(needed) or 'none, so the entry is not needed'}")
    return rows


def retail_references(retail, start, size):
    """got-tools-v3.7.17: ({(kind, target)}, {literal}) of the retail function [start, start+size): its
    BL/BLX calls in Thumb code and the aligned words of its literal pools, by the mapping symbols."""
    marks = {s.st_value: s.name[:2] for s in _symbol_table(retail)
             if MAPPING_SYMBOL.fullmatch(s.name) and start <= s.st_value < start + size}
    require(marks.get(start) == "$t", f"{start:#x}: no Thumb mapping symbol marks the retail function")
    calls, words, state, place = set(), set(), None, start
    while place < start + size:
        state = marks.get(place, state)
        if state == "$d":
            if place % 4 == 0 and place + 4 <= start + size:
                words.add(struct.unpack("<I", retail.read_at(place, 4))[0])
        elif state == "$t" and place + 4 <= start + size:
            pair = struct.unpack("<HH", retail.read_at(place, 4))
            if pair[0] & 0xF800 == 0xF000 and pair[1] & 0xE800 == 0xE800:
                calls.add(_branch(pair, place))
        place += 2
    return calls, words


def check_open_extras_retail(retail, spec, extras, open_sites):
    """got-tools-v3.7.17, live: retail's own function refers to every name its open extra lists, by a
    BL/BLX to the declared address, a literal of the declared GOT slot, or for a data section every
    GOTOFF literal that the compiled extra has. (validate_retail has proven that the symbol, its bytes, the
    slot and the section's bytes are what the unit declares.)"""
    bindings, globals_ = external_bindings(spec), spec.get("external_globals", {})
    placed = {extra["name"]: extra for extra in extras}
    for name, uses in open_extras_of(spec).items():
        calls, words = retail_references(retail, placed[name]["address"], placed[name]["retail_size"])
        for use in uses:
            entry = bindings.get(use)
            if entry is None and use not in globals_:
                literals = {(row["section_address"] + row["target_offset"] + row["implicit"] - GOT_ORIGIN) & 0xFFFFFFFF
                            for row in open_sites if row["function"] == name and row.get("section") == use}
                found = bool(literals) and literals <= words
            elif entry is None:
                found = int(globals_[use]["got_slot"], 16) - GOT_ORIGIN in words
            else:
                value = int(entry["address"], 0)
                found = (("bl", value & ~1) if value & 1 else ("blx", value)) in calls
            require(found, f"{name}: retail's own function does not refer to {use}")


def open_extra_provenance(linked, spec, extras):
    """got-tools-v3.7.17: what each open extra is and that nobody compared it."""
    placed = {extra["name"]: extra for extra in extras}
    return {name: {"address": hex(placed[name]["address"]), "size": placed[name]["compiled_size"],
                   "only_open_uses": uses, "linked_sha256": digest(linked.read_at(placed[name]["address"],
                                                                             placed[name]["compiled_size"])),
                   "bytes_compared": False, "credit": 0} for name, uses in open_extras_of(spec).items()}


def check_verified_local_extras(linked, spec, extras, retail=None):
    """got-tools-v3.7.7: a local extra with "verified" is a real clone body. Its compiled size
    equals the retail clone's, and its linked bytes and dynamic relocations equal the retail clone
    word for word (live) and the recorded digests (replay). It is never credited."""
    proof = {}
    for extra in extras:
        entry = local_extras_of(spec).get(extra["name"], {})
        if "verified" not in entry:
            continue
        # v3.7.7.1: the digests cover the function body (the retail clone's size); declared
        # trailing padding is checked separately against retail, as for any local extra.
        padding = len(bytes.fromhex(extra.get("padding", "")))
        require(extra["compiled_size"] == extra["retail_size"] and extra["size"] == extra["retail_size"] + padding,
                f"{extra['name']}: a verified local extra must compile to its retail clone's size")
        proof[extra["name"]] = compare_with_retail(extra["name"], linked, retail, extra["address"],
                                                   extra["retail_size"], entry["verified"])
    return proof


def check_tu_section_attributes(compiled, spec, custom_sections):
    """got-tools-v3.7.7: in miami_tu_v1 a section attribute on data may only name GCC's default
    -fdata-sections section for its object (`.rodata.<symbol>` and the like), and such a section
    holds that one object. Legacy units keep the v3.4 provenance-only rule."""
    if spec.get("verification_mode") != TU_MODE:
        return
    require(not custom_sections, f"{', '.join(custom_sections)}: a section attribute in {TU_MODE} must use GCC's "
                                 "default name for its object (.rodata.<symbol>)")
    table = _symbol_table(compiled)
    for section in compiled.sections:
        stem = next((p for p in (".data.rel.ro.local.", ".data.rel.ro.", ".rodata.", ".data.", ".bss.")
                     if section.name.startswith(p)), None)
        if stem is None or not section.is_alloc or section.is_exec or DEFAULT_DATA_SECTION.fullmatch(section.name):
            continue
        objects = [s for s in table if s.st_shndx == section.index and s.st_type == 1]
        if any(s.name == section.name[len(stem):] for s in objects):
            require(len(objects) == 1, f"{section.name}: a named data section holds more than one object")


def shared_relro_groups(compiled, spec, extras, all_definitions):
    """got-tools-v3.7.7 (C2): under -fno-data-sections in miami_tu_v1, a plain .data.rel.ro(.local)
    section holding more than one extra definition: {section index: [member symbols by offset]}."""
    if spec.get("verification_mode") != TU_MODE or NO_DATA_SECTIONS not in spec.get("flags", ()):
        return {}
    groups = {}
    for symbol in all_definitions:
        if symbol.name in extras and 0 < symbol.st_shndx < len(compiled.sections) \
                and compiled.sections[symbol.st_shndx].name in PLAIN_RELRO:
            groups.setdefault(symbol.st_shndx, []).append(symbol)
    return {index: sorted(members, key=lambda s: s.st_value) for index, members in groups.items() if len(members) > 1}


def shared_code_groups(compiled, spec, extras, all_definitions):
    """got-tools-v3.7.8: in miami_tu_v1, an executable section holding more than one extra
    definition (GCC puts a virtual destructor and its virtual thunks in one COMDAT section, e.g.
    IAttributeExchangingObject D1 + _ZTv0_n12_...D1Ev): {section index: [members by offset]}."""
    if spec.get("verification_mode") != TU_MODE:
        return {}
    groups = {}
    for symbol in all_definitions:
        if symbol.name in extras and symbol.st_type == 2 and 0 < symbol.st_shndx < len(compiled.sections) \
                and compiled.sections[symbol.st_shndx].is_exec:
            groups.setdefault(symbol.st_shndx, []).append(symbol)
    return {index: sorted(members, key=address) for index, members in groups.items() if len(members) > 1}


THUNK_ALIAS = re.compile(r"\.LTHUNK\d+\Z")
NON_VIRTUAL_THUNK = re.compile(r"_ZThn[1-9][0-9]*_(.+)")


def check_shared_thunk_alias(compiled, spec, section, alias, members):
    """got-tools-v3.7.16: the `.LTHUNKn` that GCC 4.4 (config/arm/arm.c) emits with
    `.thumb_set .LTHUNKn,<function>` as the target of an ARM non-virtual thunk's literal
    `.word .LTHUNKn-(.LTHUNKPCm+7)`. The assembler keeps the name only because that word has a
    relocation. Inside a shared code section it is accepted when it is a second name of one declared
    member and nothing but that member's own `_ZThn` thunk in the section uses it:
    - LOCAL FUNC, unique in the object, with the member's value (Thumb bit), size and visibility;
    - its only relocation is the REL32 in the last word of `_ZThn<k>_<f>`, a declared ARM member of
      the section, for the member `_Z<f>`, with the addend of GCC's expression;
    - the unit declares the name nowhere, so it can be neither selected nor placed.
    It adds no bytes: the members alone still tile the section."""
    where = f"{section.name}: {alias.name}"
    table = _symbol_table(compiled)
    require(sum(s.name == alias.name for s in table) == 1, f"{where} is not unique in the object")
    declared = {name for value in spec.values() if isinstance(value, (dict, list)) for name in value
                if isinstance(name, str)}
    require(alias.name not in declared, f"{where}: a compiler alias cannot be declared in the unit")
    targets = [m for m in members if (m.st_value, m.st_size, m.st_other) ==
               (alias.st_value, alias.st_size, alias.st_other)]
    require(alias.st_bind == 0 and alias.st_type == 2 and len(targets) == 1 and targets[0].is_thumb,
            f"{where} is not a LOCAL alias of a declared Thumb member")
    sites = [site for site in relocations(compiled)
             if site.symbol_table == ".symtab" and table[site.symbol_index] is alias]
    require(len(sites) == 1, f"{where} must be used by exactly one relocation, its thunk's literal")
    site = sites[0]
    thunks = [m for m in members if site.target_section == section.index
              and address(m) + m.st_size - 4 == site.location]
    thunk = NON_VIRTUAL_THUNK.fullmatch(thunks[0].name) if thunks else None
    require(thunk is not None and not thunks[0].is_thumb and "_Z" + thunk[1] == targets[0].name
            and site.type_id == R_ARM_REL32 and site.addend is None
            and struct.unpack_from("<i", compiled.data, section.sh_offset + site.location)[0]
            == site.location - (address(thunks[0]) + 4 + 7),
            f"{where} is used by something other than the literal of the _ZThn thunk of {targets[0].name}")


def check_shared_code_group(compiled, spec, section, members, defined_rows):
    """got-tools-v3.7.8: extra functions placed by symbol inside one shared code section. Every
    member is a plain extra (not a foreign COMDAT, referrer or local extra), or (v3.7.10) every
    member is a declared foreign COMDAT, which check_foreign_comdats and check_foreign_comdats_linked
    then prove one by one (each member's bytes, padding and relocations against retail, so the whole
    tiled section). A mix is refused: ld keeps or drops an input section whole, so one part cannot
    come from the unit TU and another from a foreign TU. (v3.7.16) Or every member is a library
    COMDAT whose "shared" names the first one, and no other entry does; check_library_comdats and
    check_library_comdats_linked then prove the owner of the section and each member's bytes, padding
    and relocations. Each member's compiled
    type, binding, Thumb mode and size equal its retail row; the members tile the section from
    offset 0 in compiled order at one retail base (so retail keeps them contiguous, as one input
    section), with only alignment padding (under 4 bytes, zero or Thumb nop) between them and
    after the last; and nothing else is defined in the section, except (v3.7.16) GCC's `.LTHUNKn`
    alias of a member (check_shared_thunk_alias). Uncredited, like any extra."""
    table = _symbol_table(compiled)
    names = {m.name for m in members}
    foreign = names & set(foreign_comdats_of(spec))
    require(not foreign or foreign == names,
            f"{section.name}: a shared code section mixes foreign COMDATs with other members: "
            f"{', '.join(sorted(names - foreign))} must be a plain extra function or, like the rest, in "
            "foreign_comdats (all members or none)")
    library = library_comdats_of(spec)
    if names == {name for name, entry in library.items() if entry.get("shared") == members[0].name}:
        library = {}
    special = set(comdat_referrers_of(spec)) | set(local_extras_of(spec)) | set(library)
    for member in members:
        row = defined_rows[member.name]
        require(member.name not in special and member.st_type == 2 == row[4] and member.st_bind == row[3]
                and member.is_thumb == bool(int(row[1], 16) & 1) and member.st_size == row[2] > 0,
                f"{member.name}: a member of shared {section.name} must be a plain extra function "
                "(or one of an all-foreign COMDAT group, or of the library COMDATs that declare this section "
                "as \"shared\") whose compiled size, binding and mode equal retail")
    others = []
    for symbol in table:
        if symbol.st_shndx != section.index or symbol.st_type not in (1, 2) or symbol.name in names:
            continue
        if THUNK_ALIAS.match(symbol.name):
            check_shared_thunk_alias(compiled, spec, section, symbol, members)
        else:
            others.append(symbol.name)
    require(not others, f"{section.name}: a shared code section defines undeclared symbols: {', '.join(others)}")
    require(address(members[0]) == 0, f"{section.name}: the first shared code member must start at offset 0")
    bases = {(int(defined_rows[m.name][1], 16) & ~1) - address(m) for m in members}
    require(len(bases) == 1, f"{section.name}: shared code members are not at one retail base in compiled order")
    base = bases.pop()
    records = []
    for member, after in zip(members, [*members[1:], None]):
        end = address(member) + member.st_size
        stop = address(after) if after is not None else section.sh_size
        fill = compiled.data[section.sh_offset + end:section.sh_offset + stop]
        padding = (end == stop or (after is not None and inter_padding_ok(compiled, section, end, stop))
                   or (after is None and stop - end < 4 and (stop - end) % 2 == 0 and len(fill) == stop - end
                       and (not any(fill) or fill == b"\xc0\x46" * ((stop - end) // 2))))
        require(padding, f"{member.name}: the gap after a shared code member must be alignment padding")
        require(not any(s.st_shndx == section.index and end <= address(s) < stop and s.name not in ("$t", "$a", "$d")
                        for s in table),
                f"{member.name}: a symbol starts in the padding after a shared code member")
        require(not any(site.type_id and site.target_section == section.index and site.location + 4 > end
                        and site.location < stop for site in relocations(compiled)),
                f"{member.name}: the padding after a shared code member carries a relocation")
        records.append({"name": member.name, "section": section.name, "address": base + address(member),
                        "size": stop - address(member), "retail_size": member.st_size,
                        "compiled_size": member.st_size, "nobits": False,
                        "shared": {"section_address": base, "section_size": section.sh_size,
                                   "offset": address(member)}})
    return {"name": members[0].name, "section": section.name, "address": base, "size": section.sh_size,
            "retail_size": section.sh_size, "compiled_size": section.sh_size, "nobits": False,
            "members": records}


def check_shared_relro_group(compiled, spec, section, members, defined_rows):
    """got-tools-v3.7.7 (C2): extras placed by symbol inside one shared plain relro section. Every
    member is a declared comdat_referrers data object whose compiled size equals its retail size;
    the members tile the section from offset 0 in retail order at one base (retail address minus
    offset is the same for all); each gap after a member (to the next member or the section end)
    is under 8 bytes, all zero, with no relocation and no symbol; and nothing else is defined in the
    section. Each member's own range and relocations are then compared with retail like any
    referrer (check_comdat_referrers), so the whole section is proven and nothing is credited."""
    table = _symbol_table(compiled)
    names = {m.name for m in members}
    require(section.is_alloc and not section.is_exec and section.sh_type == SHT_PROGBITS,
            f"{section.name}: a shared relro section must be allocated PROGBITS data")
    for member in members:
        row = defined_rows[member.name]
        require(member.name in comdat_referrers_of(spec) and member.st_type == 1 == row[4]
                and member.st_bind == row[3] and member.st_size == row[2] > 0,
                f"{member.name}: a member of shared {section.name} must be a declared comdat_referrers object "
                "whose compiled size equals its retail size")
    others = [s.name for s in table if s.st_shndx == section.index and s.st_type in (1, 2) and s.name not in names]
    require(not others, f"{section.name}: a shared relro section defines undeclared symbols: {', '.join(others)}")
    require(members[0].st_value == 0, f"{section.name}: the first shared relro member must start at offset 0")
    bases = {int(defined_rows[m.name][1], 16) - m.st_value for m in members}
    require(len(bases) == 1, f"{section.name}: shared relro members are not at one retail base in compiled order")
    base = bases.pop()
    records = []
    for member, after in zip(members, [*members[1:], None]):
        end = member.st_value + member.st_size
        stop = after.st_value if after is not None else section.sh_size
        require(0 <= stop - end < 8 and (stop - member.st_value) % 4 == 0,
                f"{member.name}: the gap after a shared relro member must be alignment padding (under 8 bytes)")
        gap = compiled.data[section.sh_offset + end:section.sh_offset + stop]
        require(not any(gap) and not any(site.type_id and site.target_section == section.index
                                         and site.location + 4 > end and site.location < stop
                                         for site in relocations(compiled))
                and not any(s.st_shndx == section.index and end <= s.st_value < stop and s.name != "$d"
                            for s in table),
                f"{member.name}: the gap after a shared relro member is not plain zero padding")
        records.append({"name": member.name, "section": section.name, "address": base + member.st_value,
                        "size": stop - member.st_value, "retail_size": member.st_size,
                        "compiled_size": member.st_size, "nobits": False,
                        "shared": {"section_address": base, "section_size": section.sh_size,
                                   "offset": member.st_value}})
    return {"name": members[0].name, "section": section.name, "address": base, "size": section.sh_size,
            "retail_size": section.sh_size, "compiled_size": section.sh_size, "nobits": False,
            "members": records}


def check_plain_relro_extra(spec, name, section, custom_sections=()):
    """got-tools-v3.7.6 (C): under -fno-data-sections GCC puts a GLOBAL vtable (a COMDAT referrer,
    or a key-function vtable such as _ZTV7Mission) in plain .data.rel.ro(.local). Such an extra is
    accepted only when it is declared in comdat_referrers, which compares its own range and the
    relocations in it with retail (recorded digests in replay) and gives no credit. Every other
    section name goes through check_extra_section_name unchanged."""
    if section.name in PLAIN_RELRO and NO_DATA_SECTIONS in spec.get("flags", ()):
        require(name in comdat_referrers_of(spec),
                f"{name}: an extra in plain {section.name} (-fno-data-sections) must be declared in "
                "comdat_referrers, so its bytes and relocations are compared with retail")
        return
    check_extra_section_name(section, name, custom_sections)
    # got-tools-v3.7.7: the TU section-attribute rule covers extras too. Only GCC's own names
    # (the default per-object section, or a plain section under -fno-data-sections) are allowed.
    require(spec.get("verification_mode") != TU_MODE or section.is_exec
            or any(section.name == prefix + name for prefix in EXTRA_DEFAULT_PREFIXES)
            or DEFAULT_DATA_SECTION.fullmatch(section.name) is not None,
            f"{name}: a section attribute in {TU_MODE} must use GCC's default name for its object "
            f"(.rodata.<symbol>), not {section.name}")


def check_referrer_static(spec, extra, root=ROOT, compiled=None):
    """got-tools-v3.7.4: the compile-time conditions on a declared COMDAT referrer: (a) compiled
    st_size and section size equal the retail size; (c) GCC's default section name only; (d) its
    retail span lies in the unit's TU per config/tu-data.tsv, never waived by the exception list.
    The section may carry trailing alignment padding (under 8 bytes); the post-link proof covers the
    whole linked section, padding included."""
    from .tu_layout import data_tu, read_data_ranges
    from .tu_rules import read_symbols, retail_section, unit_tu
    name = extra["name"]
    require(extra["compiled_size"] == extra["retail_size"] <= extra["size"] < extra["retail_size"] + 8
            and extra["size"] % 4 == 0 and not extra.get("nobits")
            and "local" not in extra and "oversize" not in extra,
            f"{name}: a COMDAT referrer's compiled size must equal its retail size")
    require(any(extra["section"] == prefix + name for prefix in REFERRER_PREFIXES)
            or (extra["section"] in PLAIN_RELRO and NO_DATA_SECTIONS in spec.get("flags", ())),
            f"{name}: a COMDAT referrer must use its default section name (or plain .data.rel.ro under "
            f"-fno-data-sections), not {extra['section']}")
    rows = read_symbols(Path(root) / "config/symbols.tsv").get(name, [])
    require(len(rows) == 1, f"{name}: a COMDAT referrer needs exactly one retail global")
    section, value, size, _ = rows[0]
    found, reason = data_tu(read_data_ranges(Path(root) / "config/tu-data.tsv"), retail_section(section),
                            value, size)
    require(found == unit_tu(spec) and (value, size) == (extra["address"], extra["retail_size"]),
            f"{name}: a COMDAT referrer's retail span must lie in the unit's TU per config/tu-data.tsv "
            f"({reason or (found and found[0])})")
    if compiled is not None:
        check_referrer_padding(compiled, extra)


def start_anchored(spec, row, address):
    """Whether a tu.tsv row attributes *address* to the unit TU by an anchor at its own start."""
    from .tu_rules import unit_tu
    if row is None or (row["tu"], row["file_symbol_index"]) != unit_tu(spec):
        return False
    first = row["evidence"].split(";")[0]
    return (first.startswith(f"anchor:start@{address:#x}[")
            and first.endswith(f"={row['tu']}#{row['file_symbol_index']}"))


VIRTUAL_THUNK = re.compile(r"_ZTv0_n([1-9][0-9]*)_(N.+)")


def virtual_thunk_target(name):
    """(target function name, vcall offset) of a `_ZTv0_n<offset>_<encoding>` virtual thunk, or None."""
    match = VIRTUAL_THUNK.fullmatch(name)
    return ("_Z" + match.group(2), int(match.group(1))) if match else None


def check_thunk_body(compiled, name, thunk, target, offset):
    """got-tools-v3.7.10: *thunk* is GCC 4.4's 16-byte Thumb virtual thunk for vcall offset -*offset*
    (push {r4, lr}; ldr r3, [r0]; subs r3, #offset; ldr r3, [r3]; adds r0, r0, r3; bl target;
    pop {r4, pc}), and its BL, resolved by the assembler without a relocation, reaches the first
    instruction of *target* in the same section."""
    start = address(thunk)
    body = symbol_bytes(compiled, thunk)
    require(thunk.is_thumb and target.is_thumb and thunk.st_size == len(body) == 16 and offset < 256,
            f"{name}: not a 16-byte Thumb virtual thunk")
    words = struct.unpack("<8H", body)
    require(words[:5] == (0xB510, 0x6803, 0x3B00 | offset, 0x681B, 0x18C0) and words[7] == 0xBD10,
            f"{name}: the body is not the virtual thunk its name declares")
    require(not any(site.type_id and site.target_section == thunk.st_shndx and site.location + 4 > start
                    and site.location < start + 16 for site in relocations(compiled)),
            f"{name}: the thunk body carries a relocation")
    require(_branch(words[5:7], start + 10) == ("bl", address(target)),
            f"{name}: the thunk does not branch to {target.name}")


def check_anchored_thunk(spec, name, rows, compiled, removed):
    """got-tools-v3.7.10: a kept_weak virtual thunk with no anchor at its own start, placed by the
    anchored function it belongs to. The assembler puts a mapping symbol at the first instruction
    of a code input section (retail agrees: 66 of its 24,987 sized functions lack one at their start,
    all of them such thunks), so a function whose nearest anchor below is another function's start is not the
    start of an input section: it continues that function's. Required, for `_ZTv0_n<k>_<f>`:

    * `_Z<f>` is a selected retail-WEAK function of this unit with an `anchor:start` row of this TU
      at its own address, and the thunk's row (this TU) names exactly that anchor,
      `anchor:below-<distance>@<that address>`;
    * retail puts the thunk directly after it: only alignment padding (under 4 bytes) between the
      end of the function and the thunk, and no other tu.tsv function;
    * the compiler puts both, WEAK, in the function's own `.text.<f>` COMDAT section, the function at
      offset 0 and the thunk at the retail distance, both with their retail sizes;
    * the compiled thunk body is that thunk and branches to that function (check_thunk_body). The
      selection's byte comparison then proves the same of retail."""
    from .tu_rules import unit_tu
    parsed = virtual_thunk_target(name)
    require(parsed is not None, f"{name}: it is not a virtual thunk of an anchored function either")
    target, offset = parsed
    require(target in spec["symbols"] and target in removed and name in removed
            and removed[target][3] == 2 == removed[name][3],
            f"{name}: its function {target} is not a retail-WEAK selection of this unit")
    place = int(spec["symbols"][name]["address"], 16) & ~1
    base = int(spec["symbols"][target]["address"], 16) & ~1
    row = rows.get(place)
    tu, index = unit_tu(spec)
    require(start_anchored(spec, rows.get(base), base),
            f"{name}: its function {target} has no tu.tsv row of this TU anchored at its own start")
    first = row["evidence"].split(";")[0]
    require((row["tu"], row["file_symbol_index"]) == (tu, index)
            and first.startswith(f"anchor:below-{place - base:#x}@{base:#x}[")
            and first.endswith(f"={tu}#{index}"),
            f"{name}: its tu.tsv anchor is not the start of its function {target}")
    end = base + removed[target][2]
    require(0 <= place - end < 4 and place % 4 == 0 and not any(base < other < place for other in rows),
            f"{name}: retail does not place it directly after its function {target}")
    thunk, function = select(compiled, name, kind="code"), select(compiled, target, kind="code")
    section = compiled.sections[thunk.st_shndx]
    require(function.st_shndx == thunk.st_shndx and section.name == ".text." + target
            and function.st_bind == 2 == thunk.st_bind
            and address(function) == 0 and address(thunk) == place - base
            and (function.st_size, thunk.st_size) == (removed[target][2], removed[name][2]),
            f"{name}: it does not share the compiled COMDAT section of {target} at its retail offset and sizes")
    require(address(thunk) == function.st_size
            or inter_padding_ok(compiled, section, function.st_size, address(thunk)),
            f"{name}: the gap after {target} is not alignment padding")
    check_thunk_body(compiled, name, thunk, function, offset)


def check_kept_weak(spec, name, root=ROOT, compiled=None, removed=None):
    """got-tools-v3.7.6 (E): a retail-WEAK selection with no matched caller yet. It is still compiled
    WEAK in a section group from the unit's source (checked by the caller) and byte-compared like
    every selection. Its tu.tsv row must attribute it to this TU by a mapping symbol at the
    function's own start (`anchor:start@<address>`), not by the nearest anchor below, so the
    retail object that kept this copy is this TU's object. got-tools-v3.7.10: the one other accepted
    form is a virtual thunk proven to continue its anchored function's input section
    (check_anchored_thunk)."""
    from .tu_rules import read_tu_rows, unit_tu
    place = int(spec["symbols"][name]["address"], 16) & ~1
    rows = read_tu_rows(Path(root) / "config/tu.tsv")
    row = rows.get(place)
    if start_anchored(spec, row, place):
        return
    message = f"{name}: kept_weak needs a tu.tsv row of this TU anchored at the function's own start"
    require(compiled is not None and row is not None and (row["tu"], row["file_symbol_index"]) == unit_tu(spec)
            and row["evidence"].startswith("anchor:below-"), message)
    try:
        check_anchored_thunk(spec, name, rows, compiled, removed or {})
    except ValueError as error:
        raise ValueError(f"{message} ({error})") from error


def check_comdat_emission(compiled, spec, removed, extras=(), root=ROOT):
    """got-tools-v3.7, miami_tu_v1: a selection that is WEAK in retail (a COMDAT copy kept from this
    TU) must be a compiler-emitted COMDAT: its section is in an SHT_GROUP, and a relocation in
    another section that the unit itself emits references it, so GCC emitted it because of compiled
    source. A hand-written duplicate (a plain or __attribute__((weak)) definition) is not in a group
    and is rejected.

    The referencing section may be another selected code section, or (v3.7.3, restricted in v3.7.4)
    the section of a declared `comdat_referrers` data extra, such as the vtable that holds a
    retail-WEAK inline virtual or event destructor. A referrer must pass check_referrer_static here,
    and after the link check_comdat_referrers proves its linked bytes and dynamic relocations equal
    retail (recorded digests in replay), including the slot that points at the selection. Any other
    extra (undeclared data, executable stand-ins, local extras), an external object and the
    selection's own section never count. A GCC clone name is never a COMDAT selection.
    Returns {name: [referencing sections]}."""
    if spec["verification_mode"] != TU_MODE:
        return {}
    from .tu_rules import CLONE_SPELLING
    table = _symbol_table(compiled)
    grouped = set()
    for group in (s for s in compiled.sections if s.sh_type == SHT_GROUP):
        grouped.update(_group_members(compiled, group))
    # selected_layout is keyed by section index (got-tools-v3.7.6 fix: v3.7 to v3.7.5 looked the
    # indices up as names, so a selected code caller never counted; that failed closed).
    emitted = set(selected_layout(compiled, spec)[0])
    referrers = comdat_referrers_of(spec)
    analysed = {extra["name"]: extra for extra in extras}
    for name in referrers:
        require(name in analysed, f"{name}: declared COMDAT referrer is not an analysed extra definition")
        check_referrer_static(spec, analysed[name], root, compiled)
        section = compiled.section(analysed[name]["section"])
        require(section is not None and section.is_alloc and not section.is_exec,
                f"{name}: a COMDAT referrer must be allocated data")
        emitted.add(section.index)
    found = {}
    for name in spec["symbols"]:
        if name not in removed or removed[name][3] != 2:
            continue
        require(not CLONE_SPELLING.fullmatch(name), f"{name}: a GCC clone is never a COMDAT selection")
        symbol = select(compiled, name, kind="code")
        require(symbol.st_bind == 2 and symbol.st_shndx in grouped,
                f"{name}: retail WEAK (COMDAT) selection must be a compiler-emitted COMDAT definition in "
                "a section group, not a hand-written one")
        callers = sorted({compiled.sections[site.target_section].name for site in relocations(compiled)
                          if site.type_id and site.target_section != symbol.st_shndx
                          and site.target_section in emitted
                          and table[site.symbol_index].name == name})
        if name in spec.get("kept_weak", ()):
            require(not callers, f"{name}: kept_weak is not needed: {', '.join(callers)} already references it")
            check_kept_weak(spec, name, root, compiled, removed)
            found[name] = ["kept_weak"]
            continue
        require(callers, f"{name}: retail WEAK (COMDAT) selection is not emitted by a matched caller "
                         "(no selected section or declared COMDAT referrer references it)")
        found[name] = callers
    return found


def referrer_image(elf, start, size):
    """(bytes, canonical dynamic relocations) of a linked or retail span: [offset, type, symbol]
    per dynamically relocated word (symbol name for symbol-based types, "" for R_ARM_RELATIVE)."""
    dynsym = [s for s in elf.symbols if s.table == ".dynsym"]
    rows = []
    for site in relocations(elf):
        if not site.type_id or not start <= site.location < start + size or site.section.startswith(".rel.plt"):
            continue
        require(site.section == ".rel.dyn" and site.addend is None and site.location % 4 == 0
                and site.location + 4 <= start + size, f"{site.location:#x}: unexpected dynamic relocation")
        symbol = dynsym[site.symbol_index] if site.symbol_index else None
        rows.append([site.location - start, site.type_id, symbol.name if symbol is not None else ""])
    return elf.read_at(start, size), sorted(rows)


def resolved_words(elf, start, size):
    """Per word: what the loader makes of it. R_ARM_RELATIVE: the in-place address; ABS32 against
    a defined symbol: its address plus the in-place addend; against an import: (name, addend)."""
    require(size % 4 == 0, f"{start:#x}+{size}: a COMDAT referrer span is whole words")
    data, rows = referrer_image(elf, start, size)
    dynsym = [s for s in elf.symbols if s.table == ".dynsym"]
    by_offset = {row[0]: row for row in rows}
    words = []
    for offset in range(0, size - size % 4, 4):
        word = struct.unpack_from("<I", data, offset)[0]
        row = by_offset.get(offset)
        if row is None:
            words.append(("raw", word))
        elif row[1] == R_ARM_RELATIVE:
            words.append(("address", word))
        elif row[1] == R_ARM_ABS32:
            symbol = [s for s in dynsym if s.name == row[2]]
            words.append(("address", (symbol[0].st_value + word) & 0xFFFFFFFF)
                         if symbol and not symbol[0].is_undefined else ("import", row[2], word))
        else:
            words.append(("type", row[1], row[2], word))
    return words


def own_rodata_ranges(spec, root=ROOT):
    """The unit's own TU .rodata runs from config/tu-data.tsv."""
    from .tu_layout import read_data_ranges
    from .tu_rules import unit_tu
    key = unit_tu(spec)
    return [(item.start, item.end) for item in read_data_ranges(Path(root) / "config/tu-data.tsv")
            if item.section == ".rodata" and (item.tu, item.file_symbol_index) == key]


TEXT_CONTROL = frozenset(b"\t\n\r")


def check_retail_string_span(retail, section, first, nul):
    """got-tools-v3.7.7.1: retail bytes [first, nul) are one string's text, terminated by the NUL
    at *nul*: printable ASCII, tab, CR and LF, or valid UTF-8; no retail symbol at a byte after
    *first* (up to and including the NUL) and no dynamic relocation anywhere in it."""
    text = retail.read_at(first, nul - first)
    try:
        decoded = text.decode("utf-8")
    except UnicodeDecodeError:
        decoded = None
    require(decoded is not None and all(c >= 0x20 and c != 0x7f or c in TEXT_CONTROL for c in text if c < 0x80),
            f"{section}: the suffix's retail string {first:#x}..{nul:#x} is not one text string "
            "(non-text bytes before the suffix, such as a jump table)")
    require(not any(s.st_shndx and first < s.st_value <= nul for s in getattr(retail, "symbols", ())),
            f"{section}: a retail symbol lies inside the suffix's retail string {first:#x}..{nul:#x}")
    require(not any(first - 3 < r.location <= nul for r in relocations(retail)),
            f"{section}: a relocation lies inside the suffix's retail string {first:#x}..{nul:#x}")


def rodata_object_ends(retail):
    """The first address after each sized retail .symtab data object in .rodata."""
    return {s.st_value + s.st_size for s in getattr(retail, "symbols", ())
            if s.table == ".symtab" and s.st_type == 1 and s.st_size > 0
            and 0 < s.st_shndx < len(retail.sections) and retail.sections[s.st_shndx].name == ".rodata"}


def follows_retail_object(retail, start):
    """got-tools-v3.7.7.1: *start* is the first byte after a sized retail data object in .rodata
    (a symbol-bounded object, such as a LOCAL table with st_size), so a string may begin there
    without a preceding NUL."""
    return start in rodata_object_ends(retail)


def follows_retail_jump_table(retail, start):
    """got-tools-v3.7.8: the retail function whose jump table ends exactly at *start*, or None.
    The table starts at the nearest `$d` below *start* (a 4-aligned whole number of words before
    it); every word w gives a case address table + w that is a halfword inside one retail .symtab
    function F; the word at *start* is not another case of F (the table ends there); and F's body
    holds a 4-aligned GOTOFF literal addressing the table start. Then the
    bytes before *start* are F's table and *start* is the first byte after it (SoundManager's "%f"
    after Preferences::LoadAndApply's table, GSSplash's widgetSplashKorean after GSLoading::draw's)."""
    marks = [s.st_value for s in getattr(retail, "symbols", ())
             if s.table == ".symtab" and s.name == "$d" and start - 0x1000 < s.st_value < start]
    if not marks:
        return None
    table = max(marks)
    if (start - table) % 4 or table % 4:
        return None
    functions = [s for s in retail.symbols if s.table == ".symtab" and s.st_type == 2 and s.st_size > 0
                 and 0 < s.st_shndx < len(retail.sections) and retail.sections[s.st_shndx].is_exec]
    owners = set()
    for place in range(table, start, 4):
        case = table + struct.unpack("<i", retail.read_at(place, 4))[0]
        found = [f for f in functions if address(f) <= case < address(f) + f.st_size]
        if case % 2 or len(found) != 1:
            return None
        owners.add((found[0].name, address(found[0]), found[0].st_size))
    if len(owners) != 1:
        return None
    name, first, size = owners.pop()
    # Maximal: the word at *start* is not another case of F, so the table cannot extend over it.
    after = table + struct.unpack("<i", retail.read_at(start, 4).ljust(4, b"\0"))[0]
    if after % 2 == 0 and first <= after < first + size:
        return None
    body = retail.read_at(first, size)
    literal = struct.pack("<I", (table - GOT_ORIGIN) & 0xFFFFFFFF)
    if not any(body[i:i + 4] == literal for i in range((4 - first % 4) % 4, size - 3, 4)):
        return None
    return name


def retail_string_start(retail, owner, start, ends):
    """The first byte of the retail string holding *start*: the byte after the previous NUL or
    after a sized retail data object."""
    while start > owner.sh_addr and retail.read_at(start - 1, 1) != b"\0" and start not in ends:
        start -= 1
    return start


def foreign_string_tables(retail, spec):
    """got-tools-v3.7.15: [(start, end)] of the retail .rodata objects that cannot hold a string
    ld's merging placed for this unit. Each is a sized, named LOCAL .symtab object, in the file group
    (the last STT_FILE symbol before it) of another TU, with a NUL between two of its nonzero bytes.
    Such an object is several strings, or no string at all. GCC puts a variable into a mergeable
    string section only if it is one string without an inner NUL (varasm.c, mergeable_string_section),
    so its input section is never merged and no literal shares its bytes."""
    from .tu_rules import unit_tu
    own = unit_tu(spec)
    if own is None:
        return []
    return [(s.st_value, s.st_value + s.st_size) for s, group in file_groups(retail)
            if s.name and s.st_type == 1 and s.st_bind == 0 and group not in (None, own)
            and 0 < s.st_shndx < len(retail.sections) and retail.sections[s.st_shndx].name == ".rodata"
            and b"\0" in retail.read_at(s.st_value, s.st_size).strip(b"\0")]


def check_linker_tail_choice(retail, section, owner, start, text, spec):
    """got-tools-v3.7.13: retail *start* is the one address GNU ld gives a 4-aligned string *text*
    (NUL included) that it merges into the tail of a longer one. ld (bfd/merge.c: strrevcmp_align,
    merge_strings) sorts the strings by their length modulo the alignment, then by their bytes read
    backwards, compared unsigned, a shorter one first. It merges a string into the next surviving
    string if that one ends with it at a multiple of the alignment. Strings with *text* at a
    4-aligned tail have equal lengths modulo 4, so of all of them in retail .rodata the one holding
    *start* must come first by reversed bytes. The model assumes a merge group whose strings all
    start 4-aligned; ld sorts a group with an unaligned string without the length step, which is not
    covered. A 4-aligned occurrence whose string does not itself start 4-aligned is ambiguous and
    refused. So is a containing string that a named retail symbol starts or a sized one covers: ld
    never merges into a named object. An occurrence inside another TU's table of strings
    (foreign_string_tables, v3.7.15) is no candidate. Returns the start of the containing string."""
    require(len(text) > 1 and start % STRING_ALIGNMENT == 0, f"{section}: not a 4-aligned nonempty tail")
    ends, tables = rodata_object_ends(retail), foreign_string_tables(retail, spec)
    image = retail.read_at(owner.sh_addr, owner.sh_size)
    found, at = [], image.find(text)
    while at >= 0:
        place = owner.sh_addr + at
        first = retail_string_start(retail, owner, place, ends)
        inside = any(low <= place and place + len(text) <= high for low, high in tables)
        if not inside and first < place and place % STRING_ALIGNMENT == 0:
            require(first % STRING_ALIGNMENT == 0,
                    f"{section}: a possible container of the string at {place:#x} starts unaligned at {first:#x}")
            found.append((image[first - owner.sh_addr:at + len(text) - 1][::-1], place, first))
        at = image.find(text, at + 1)
    chosen = [row for row in found if row[1] == start]
    require(len(chosen) == 1, f"{section}: {start:#x} is not the 4-aligned tail of a longer 4-aligned string")
    best = min(row[0] for row in found)
    require(chosen[0][0] == best and sum(row[0] == best for row in found) == 1,
            f"{section}: ld would merge the string into another string than the one at {chosen[0][2]:#x}")
    first = chosen[0][2]
    require(not any(s.name and s.st_shndx and s.st_type != 3 and not MAPPING_SYMBOL.fullmatch(s.name)
                    and s.st_value <= start and first < s.st_value + max(s.st_size, 1)
                    for s in getattr(retail, "symbols", ())),
            f"{section}: the containing string at {first:#x} is a named retail object, which ld never merges into")
    return first


def check_tail_merged_retail(retail, spec, pools, root=ROOT):
    """got-tools-v3.7.13: a tail_merged pool lies wholly in one of the unit's own TU .rodata runs, on
    a retail string boundary, and is nothing but 4-aligned text strings with NUL padding: no
    retail symbol but `$d` anywhere in it. Its bytes equal sha256 like every local_rodata span.
    Each merged string sits where ld's own choice over the whole retail .rodata puts it. *pools*
    is analyze_object's {section: {compiled string offset: linked offset}}."""
    for section, entry in spec.get("local_rodata", {}).items():
        if "tail_merged" not in entry:
            continue
        start, size = int(entry["address"], 16), entry["size"]
        owner = retail.section_for_address(start)
        require(owner is not None and owner.name == ".rodata"
                and any(a <= start and start + size <= b for a, b in own_rodata_ranges(spec, root)),
                f"{section}: tail_merged pool is not inside one of the unit's own TU .rodata runs")
        data = retail.read_at(start, size)
        require(digest(data) == entry["sha256"], f"{section}: tail_merged retail bytes differ")
        require(start == owner.sh_addr or retail.read_at(start - 1, 1) == b"\0"
                or follows_retail_object(retail, start) or follows_retail_jump_table(retail, start) is not None,
                f"{section}: tail_merged pool does not start on a retail string boundary")
        require(not any(s.name != "$d" and s.st_shndx and start <= s.st_value < start + size
                        for s in getattr(retail, "symbols", ())),
                f"{section}: a retail symbol lies inside the tail_merged pool")
        rows, strings, _ = tail_merge_model(data, section)
        require(not rows, f"{section}: the retail pool still holds an unmerged tail")
        for offset in strings:
            check_retail_string_span(retail, section, start + offset, start + data.index(b"\0", offset))
        for compiled_offset, container in entry["tail_merged"]:
            place, first = (pools[section][o] for o in (compiled_offset, container))
            require(check_linker_tail_choice(retail, section, owner, start + place,
                                             data[place:data.index(b"\0", place) + 1], spec) == start + first,
                    f"{section}: the string at {start + place:#x} is not in its declared container")


def check_merged_foreign_retail(retail, spec, root=ROOT):
    """got-tools-v3.7.6: a merged_foreign span is one whole NUL-terminated string (NUL padding
    after it; "" is all NULs) starting on a retail string boundary, in retail .rodata outside the
    unit's own TU runs, and the own TU's .rodata carries no copy of a non-empty string. Its bytes
    equal sha256 (checked with every local_rodata span, live and on the linked image)."""
    entries = merged_foreign_rodata(spec)
    if not entries:
        return
    own = own_rodata_ranges(spec, root)
    for section, entry in entries.items():
        start, size = int(entry["address"], 16), entry["size"]
        data = retail.read_at(start, size)
        end = data.find(b"\0")
        owner = retail.section_for_address(start)
        require(owner is not None and owner.name == ".rodata" and end >= 0 and not any(data[end:]),
                f"{section}: merged_foreign span is not one whole NUL-terminated string in retail .rodata")
        require(digest(data) == entry["sha256"], f"{section}: merged_foreign retail bytes differ")
        # Size: the string and its NUL exactly, or that plus NUL padding up to the next 4-byte
        # boundary (fewer than 4 bytes), with no retail symbol but $d in the padding.
        suffix = entry.get("suffix") is True
        if suffix:
            # Suffix-merged: the whole compiled string (NUL included) is the tail of a longer retail
            # string and ends exactly at its NUL terminator; padding follows the rule below.
            # v3.7.7.1: the walk back also stops after a sized retail object (IGPUpdater's 4-byte
            # "\r\n\r\n" arrays end where the "GET %s ..." string holding emptyText begins).
            ends = rodata_object_ends(retail)
            first = retail_string_start(retail, owner, start, ends)
            # got-tools-v3.7.7.1: the walked-back span is one retail string: text bytes only
            # (printable ASCII, tab, CR, LF or valid UTF-8), no retail symbol after its first
            # byte and no relocation in it. Jump-table words before a string are not a string.
            check_retail_string_span(retail, section, first, start + end)
            require(not any(a < start + size and first < b for a, b in own),
                    f"{section}: the retail string holding the suffix lies in the unit's own TU .rodata")
            if "suffix_alignment" in entry:
                check_linker_tail_choice(retail, section, owner, start, data[:end + 1], spec)
        require(size == end + 1 or (size - (end + 1) < 4 and (start + size) % 4 == 0),
                f"{section}: merged_foreign size must be the string length or padding to the next "
                "4-byte boundary")
        require(not any(s.name != "$d" and s.st_shndx and start + end + 1 <= s.st_value < start + size
                        for s in getattr(retail, "symbols", ())),
                f"{section}: merged_foreign padding carries a retail symbol")
        require(suffix or start == owner.sh_addr or retail.read_at(start - 1, 1) == b"\0"
                or follows_retail_object(retail, start) or follows_retail_jump_table(retail, start) is not None,
                f"{section}: merged_foreign span does not start on a retail string boundary")
        require(not any(a < start + size and start < b for a, b in own),
                f"{section}: merged_foreign span lies in the unit's own TU .rodata")
        text = data[:end + 1]
        if end:  # an own-TU copy of "" cannot be told apart from NUL padding
            for a, b in own:
                block = retail.read_at(a, b - a)
                at = block.find(text)
                while at >= 0:
                    previous = block[at - 1] if at else (retail.read_at(a - 1, 1)[0] if a > owner.sh_addr else 0)
                    # got-tools-v3.7.13: with suffix_alignment, an own text string that merely ends
                    # with the text is no copy: check_linker_tail_choice proved ld's choice over it.
                    longer = False
                    if previous != 0 and "suffix_alignment" in entry:
                        first = retail_string_start(retail, owner, a + at, ends)
                        longer = a <= first < a + at
                        if longer:
                            check_retail_string_span(retail, section, first, a + at + end)
                    require(previous != 0 and (not suffix or longer),
                            f"{section}: the unit's own TU .rodata also carries this string at {a + at:#x}")
                    at = block.find(text, at + 1)


def comdat_copy_extras(entries, extras, what):
    analysed = {extra["name"]: extra for extra in extras}
    for name in entries:
        require(name in analysed, f"{name}: declared {what} COMDAT is not an analysed extra definition")
    return {name: analysed[name] for name in entries}


def foreign_comdat_extras(spec, extras):
    return comdat_copy_extras(foreign_comdats_of(spec), extras, "foreign")


def grouped_sections(compiled):
    grouped = set()
    for group in (s for s in compiled.sections if s.sh_type == SHT_GROUP):
        grouped.update(_group_members(compiled, group))
    return grouped


def check_comdat_copy(compiled, name, extra, grouped, what):
    """A foreign or library COMDAT in the object: WEAK, in a section group, of retail's size."""
    symbol = [s for s in _symbol_table(compiled) if s.name == name and not s.is_undefined]
    require(len(symbol) == 1 and symbol[0].st_bind == 2 and symbol[0].st_shndx in grouped,
            f"{name}: a {what} COMDAT must be compiled WEAK in a section group")
    require(extra["compiled_size"] == extra["retail_size"] <= extra["size"] < extra["retail_size"] + 8
            and "local" not in extra and "oversize" not in extra and not extra.get("nobits"),
            f"{name}: a {what} COMDAT's compiled size must equal its retail size")
    check_referrer_padding(compiled, extra)


def retail_text_anchors(retail):
    """got-tools-v3.7.14: tu_rules.text_anchors of the live image (the catalogue's file groups)."""
    from .tu_rules import text_anchors
    text, current, rows = retail.section(".text").index, None, []
    for index, symbol in enumerate(_symbol_table(retail)):
        if symbol.st_type == 4:
            current = str(index)
        elif symbol.st_bind == 0 and symbol.st_shndx == text and symbol.st_type in (0, 1, 2):
            rows.append((symbol.st_value & ~1 if symbol.st_type == 2 else symbol.st_value, current, symbol.name))
    return text_anchors(rows)


def committed_text_anchors(root, retail=None):
    """tu_rules.read_text_anchors of config/symbols.tsv, whose hash is not pinned; live, they must
    equal the retail image's own (got-tools-v3.7.15)."""
    from .tu_rules import read_text_anchors
    anchors = read_text_anchors(Path(root) / "config/symbols.tsv")
    require(retail is None or anchors == retail_text_anchors(retail),
            "the .text anchors of config/symbols.tsv differ from the retail image's")
    return anchors


def check_library_comdats(compiled, spec, extras, root=ROOT, retail=None):
    """got-tools-v3.7.14, miami_tu_v1: each library COMDAT is compiled WEAK in a section group with
    its retail size, and its retail copy is a library function (no tu.tsv row) that came from the
    unit TU's own object (tu_rules.library_location_error), by the committed symbol table, which
    must agree with a live retail image (committed_text_anchors). No reference is required: retail's
    caller may not be matched yet, and the mapping symbol at its start proves that this object
    emitted it. analyze_object checks its relocations like a selection's; validate_linked_sites and
    check_library_comdats_linked prove the linked result. got-tools-v3.7.16: the "shared" entries are
    exactly those in a shared section of the object (check_shared_code_group compared the members)."""
    from .tu_rules import library_comdat_error, read_function_rows, read_symbols, read_tu_rows, unit_tu
    chosen = comdat_copy_extras(library_comdats_of(spec), extras, "library")
    if not chosen:
        return
    config = Path(root) / "config"
    rows, functions = read_tu_rows(config / "tu.tsv"), read_function_rows(config / "functions.tsv")
    anchors = committed_text_anchors(root, retail)
    symbols, grouped = read_symbols(config / "symbols.tsv"), grouped_sections(compiled)
    for name, extra in chosen.items():
        check_comdat_copy(compiled, name, extra, grouped, "library")
        value = int(retail_definition_rows(root)[name][1], 16)
        require(value & ~1 == extra["address"]
                and list(symbols.get(name, ())) == [(".text", value, extra["retail_size"], 2)],
                f"{name}: a library COMDAT needs exactly one retail function at its address")
        entries = library_comdats_of(spec)
        require(("shared" in entries[name]) == ("shared" in extra),
                f"{name}: \"shared\" is declared exactly for a library COMDAT in a shared section")
        problem = library_comdat_error(name, entries, symbols, rows, functions, anchors, unit_tu(spec))
        require(problem is None, f"{name}: a library COMDAT's retail copy must come from the unit TU ({problem})")


def check_weak_statics(compiled, spec, analysis, root=ROOT, retail=None):
    """got-tools-v3.7.16, miami_tu_v1: each weak static is a NOBITS extra (check_nobits_extra) that is
    compiled WEAK in a section group and that the selected function `_Z<f>` of its name, and no other
    selected code, reaches through its GOT slot. Its place fits the unit TU by the committed tables
    (tu_rules.weak_static_error), whose .bss local symbols must agree with a live retail image, and
    live nothing in retail but that function uses it. Returns {name: function}."""
    names = weak_statics_of(spec)
    if not names:
        return {}
    from .tu_layout import read_data_ranges
    from .tu_rules import read_bss_locals, read_symbols, read_tu_rows, static_owner, unit_tu, weak_static_error
    config = Path(root) / "config"
    bss_locals, symbols = read_bss_locals(config / "symbols.tsv"), read_symbols(config / "symbols.tsv")
    rows, ranges = read_tu_rows(config / "tu.tsv"), read_data_ranges(config / "tu-data.tsv")
    require(retail is None or bss_locals == retail_bss_locals(retail),
            "the .bss local symbols of config/symbols.tsv differ from the retail image's")
    analysed, grouped, found = {e["name"]: e for e in analysis["extras"]}, grouped_sections(compiled), {}
    for name in names:
        extra, owner = analysed.get(name), static_owner(name)
        symbol = [s for s in _symbol_table(compiled) if s.name == name and not s.is_undefined]
        require(extra is not None and extra.get("nobits") and len(symbol) == 1 and symbol[0].st_bind == 2
                and symbol[0].st_shndx in grouped, f"{name}: a weak static must be compiled WEAK in .bss, in a section group")
        uses = [row for row in analysis["sites"] if row["symbol"] == name]
        require(uses and all(row["function"] == owner and row["kind"] == "got" for row in uses),
                f"{name}: a weak static must be used by its function {owner}, through the GOT, and by no other")
        problem = weak_static_error(name, spec["symbols"], symbols, rows, ranges, bss_locals, unit_tu(spec))
        require(problem is None and symbols[name][0][1:3] == (extra["address"], extra["retail_size"]),
                f"{name}: a weak static must be one that the unit TU supplied ({problem or 'address differs'})")
        if retail is not None:
            start = int(spec["symbols"][owner]["address"], 16) & ~1
            check_retail_static_uses(retail, name, extra["address"], int(spec["external_globals"][name]["got_slot"], 16),
                                     start, start + retail_definition_rows(root)[owner][2])
        found[name] = owner
    return found


def retail_bss_locals(retail):
    """got-tools-v3.7.16: tu_rules.read_bss_locals of the live image."""
    bss, rows = retail.section(".bss").index, []
    for symbol, group in file_groups(retail):
        if symbol.st_bind == 0 and symbol.st_shndx == bss and symbol.st_type in (0, 1, 2):
            rows.append((symbol.st_value, symbol.st_size, group[1] if group else ""))
    return sorted(rows)


def check_retail_static_uses(retail, name, value, slot, start, end):
    """got-tools-v3.7.16: in retail only the function [start, end) uses the WEAK static *name* at
    *value*. PIC code loads its GOT slot through a 4-aligned literal, the slot's offset from the GOT
    origin; every such word in executable sections lies in the function, and no literal holds the
    object's own offset. No dynamic relocation but the slot's refers to the object. So no kept code
    of another object uses it. A copy of such code that the linker discarded would have a kept twin."""
    def places(target):
        word, found = struct.pack("<I", (target - GOT_ORIGIN) & 0xFFFFFFFF), []
        for section in retail.sections:
            if section.is_exec and section.sh_size:
                data, at = retail.read_at(section.sh_addr, section.sh_size), -1
                while (at := data.find(word, at + 1)) >= 0:
                    if (section.sh_addr + at) % 4 == 0:
                        found.append(section.sh_addr + at)
        return found
    used = places(slot)
    require(used and all(start <= place and place + 4 <= end for place in used) and not places(value),
            f"{name}: retail code other than its own function uses the weak static")
    dynsym = [s for s in retail.symbols if s.table == ".dynsym"]
    sites = {site.location for site in relocations(retail) if site.type_id
             and ((site.symbol_index and dynsym[site.symbol_index].name == name)
                  or retail.read_at(site.location, 4) == struct.pack("<I", value))}
    require(sites == {slot}, f"{name}: a retail relocation other than its GOT slot's refers to the weak static")


def check_foreign_comdats(compiled, spec, extras, root=ROOT, retail=None):
    """got-tools-v3.7.6, miami_tu_v1: each foreign COMDAT is compiled WEAK in a section group, with
    its compiled size equal to the retail size (padding as for referrers), its retail copy lies in
    another TU (or outside the game rows: a library copy that the unit's own object did not supply,
    v3.7.15), and a selected section of the unit references it, directly or through other accepted
    foreign COMDATs. Returns {name: [referencing sections]}."""
    from .tu_layout import read_data_ranges
    from .tu_rules import foreign_location_error, read_symbols, read_tu_rows, retail_section, unit_tu
    chosen = foreign_comdat_extras(spec, extras)
    if not chosen:
        return {}
    table = _symbol_table(compiled)
    grouped = grouped_sections(compiled)
    rows = read_tu_rows(Path(root) / "config/tu.tsv")
    ranges = read_data_ranges(Path(root) / "config/tu-data.tsv")
    symbols = read_symbols(Path(root) / "config/symbols.tsv")
    anchors = committed_text_anchors(root, retail)
    sections = {}
    for name, extra in chosen.items():
        check_comdat_copy(compiled, name, extra, grouped, "foreign")
        found_rows = symbols.get(name, [])
        require(len(found_rows) == 1, f"{name}: a foreign COMDAT needs exactly one retail global")
        section, value, size, kind = found_rows[0]
        problem = foreign_location_error(rows, ranges, retail_section(section), value, size, kind, unit_tu(spec),
                                         anchors)
        require(problem is None and (value & ~1 if kind == 2 else value) == extra["address"]
                and size == extra["retail_size"],
                f"{name}: a foreign COMDAT's retail copy must lie outside the unit TU "
                f"({problem or 'address differs'}; a copy in the unit TU is a plain extra)")
        sections.setdefault(compiled.section(extra["section"]).index, []).append(name)
    # got-tools-v3.7.10: the members of a shared section are one retail input section, so they have
    # one owner: the same foreign TU, or no game row at all (a library copy).
    for index, members in sections.items():
        found = [rows.get(chosen[name]["address"]) for name in members]
        owners = {None if row is None else (row["tu"], row["file_symbol_index"]) for row in found}
        require(len(members) == 1 or len(owners) == 1,
                f"{compiled.sections[index].name}: the foreign COMDATs sharing it have different retail owners")
    selected = set(selected_layout(compiled, spec)[0])
    referenced = {}
    for site in relocations(compiled):
        if site.type_id and site.target_section is not None:
            target = table[site.symbol_index].name
            if target in chosen and site.target_section != compiled.section(chosen[target]["section"]).index:
                referenced.setdefault(target, set()).add(site.target_section)
    # Accepted COMDAT referrers (byte-compared vtables of the unit) seed the frontier too.
    referrer_sections = {compiled.section(extra["section"]).index for extra in extras
                         if extra["name"] in comdat_referrers_of(spec) and compiled.section(extra["section"])}
    # A WEAK vtable GCC 4.4 emits with no reference left (the inline constructor's vptr store was
    # optimised away) is accepted unreferenced: its bytes still equal retail, it is never credited,
    # and it seeds the frontier for the destructors it points to.
    orphans = {name: [] for name, extra in chosen.items()
               if name not in referenced and extra_is_object(extra, compiled)}
    reached = dict(orphans)
    # got-tools-v3.7.8: GCC emits an inline virtual destructor's D0/D1/D2 (or C1/C2) together. A
    # foreign structor COMDAT whose structor sibling the unit selects is accepted unreferenced (the
    # split-TU destructor family: CGameFactory.cpp's D0 beside Application.cpp's WEAK D1). Its bytes
    # still equal retail and it is never credited.
    names = set(spec["symbols"])
    for name, extra in chosen.items():
        siblings = sorted(structor_siblings(name) & names)
        if name not in reached and siblings and not extra_is_object(extra, compiled):
            reached[name] = [f"structor sibling {siblings[0]}"]
    frontier = (set(selected) | referrer_sections
                | {compiled.section(chosen[n]["section"]).index for n in reached})

    def spread(frontier):
        while frontier:
            new = set()
            for name, callers in referenced.items():
                if name not in reached and callers & (frontier | {i for i, names_ in sections.items()
                                                                      if any(n in reached for n in names_)}):
                    reached[name] = sorted(compiled.sections[i].name for i in callers)
                    new.add(compiled.section(chosen[name]["section"]).index)
            frontier = new

    spread(frontier)
    # got-tools-v3.7.18: an unreached vtable also counts as unreferenced when only the class's own
    # destructors refer to it and they are foreign COMDATs of the unit (an inline virtual destructor
    # stores its own vtable pointer).
    for name, extra in chosen.items():
        if (name not in reached and extra_is_object(extra, compiled)
                and all(set(sections.get(index, [None])) <= vtable_destructors(name) for index in referenced[name])):
            reached[name] = sorted(compiled.sections[index].name for index in referenced[name])
            spread({compiled.section(extra["section"]).index})
    for name in chosen:
        require(name in reached, f"{name}: a foreign COMDAT is not referenced by a selected function or "
                                 "COMDAT referrer of the unit")
    return reached


def extra_is_code(extra, image):
    """Whether the retail/linked address of an extra lies in an executable section."""
    section = image.section_for_address(extra["address"]) if hasattr(image, "section_for_address") else None
    return section is not None and section.is_exec


def extra_is_object(extra, compiled):
    section = compiled.section(extra["section"])
    return section is not None and not section.is_exec


def compare_with_retail(name, linked, retail, start, size, entry):
    """Linked bytes and dynamic relocations of [start, start+size) equal the recorded digests and,
    live, retail word for word (relocated words resolving to the same address)."""
    data, rows = referrer_image(linked, start, size)
    actual = {"sha256": digest(data), "relocations_sha256": digest(json.dumps(rows).encode("ascii"))}
    if retail is not None:
        theirs_data, theirs_rows = referrer_image(retail, start, size)
        differ = []
        if rows or theirs_rows:
            mine, theirs = resolved_words(linked, start, size), resolved_words(retail, start, size)
            differ = [f"+{4 * i:#x}: linked {a} retail {b}" for i, (a, b) in enumerate(zip(mine, theirs)) if a != b]
        elif data != theirs_data:
            differ = [f"+{i:#x}" for i in range(size) if data[i:i + 1] != theirs_data[i:i + 1]]
        require(not differ and data == theirs_data and rows == theirs_rows,
                f"{name}: linked bytes differ from retail: " + "; ".join(differ[:12])
                + (f" (+{len(differ) - 12} more)" if len(differ) > 12 else ""))
    require(actual == entry, f"{name}: linked digests differ from the recorded "
                             f"{json.dumps(entry, sort_keys=True)}: {json.dumps(actual, sort_keys=True)} "
                             f"(over [{start:#x}, {start + size:#x}), {size} bytes; copy this exact value)")
    return actual


def check_foreign_comdats_linked(linked, spec, extras, retail=None):
    """got-tools-v3.7.6: each foreign COMDAT's linked section equals retail (recorded digests in
    replay), padding included, and the retail gap after it is plain zero padding."""
    return check_comdat_copies_linked(linked, foreign_comdats_of(spec), extras, retail, "foreign")


def check_library_comdats_linked(linked, spec, extras, retail=None):
    """got-tools-v3.7.14: the same proof for each library COMDAT."""
    digests = {name: {key: value for key, value in entry.items() if key != "shared"}
               for name, entry in library_comdats_of(spec).items()}
    return check_comdat_copies_linked(linked, digests, extras, retail, "library")


def check_comdat_copies_linked(linked, entries, extras, retail, what):
    proof = {}
    for name, extra in comdat_copy_extras(entries, extras, what).items():
        start, size = extra["address"], extra["size"]
        if retail is not None and size > extra["retail_size"]:
            gap = start + extra["retail_size"]
            fill = retail.read_at(gap, size - extra["retail_size"])
            nop = extra_is_code(extra, retail) and fill == b"\xc0\x46" * (len(fill) // 2) and len(fill) % 2 == 0
            require((not any(fill) or nop)
                    and not any(site.type_id and gap < site.location + 4 and site.location < start + size
                                for site in relocations(retail))
                    and not any(s.name != "$d" and s.st_shndx and gap <= s.st_value < start + size
                                for s in retail.symbols),
                    f"{name}: retail padding after the {what} COMDAT is not plain zero padding")
        proof[name] = compare_with_retail(name, linked, retail, start, size, entries[name])
    return proof


def check_comdat_referrers(linked, compiled, spec, extras, comdat, retail=None):
    """got-tools-v3.7.4: each declared COMDAT referrer's linked bytes and dynamic relocations equal
    the digests recorded in the unit (and evidence) over the whole linked section (alignment
    padding included); live, they equal retail word for word
    (non-relocated words byte-equal, relocated words resolving to the same address), else the
    differing words are reported. Every slot through which a referrer justifies a COMDAT selection
    resolves to that selection's retail address."""
    referrers = comdat_referrers_of(spec)
    if not referrers:
        return {}
    analysed = {extra["name"]: extra for extra in extras}
    proof = {}
    for name, entry in referrers.items():
        extra = analysed[name]
        start, size = extra["address"], extra["size"]
        data, rows = referrer_image(linked, start, size)
        actual = {"sha256": digest(data), "relocations_sha256": digest(json.dumps(rows).encode("ascii"))}
        if retail is not None:
            # got-tools-v3.7.5: the retail gap after the object is plain zero padding.
            gap_start = start + extra["retail_size"]
            require(not any(retail.read_at(gap_start, size - extra["retail_size"]))
                    and not any(site.type_id and gap_start < site.location + 4 and site.location < start + size
                                for site in relocations(retail))
                    and not any(s.name != "$d" and s.st_shndx and gap_start <= s.st_value < start + size
                                for s in retail.symbols),
                    f"{name}: retail padding after the COMDAT referrer is not plain zero padding")
            mine, theirs = resolved_words(linked, start, size), resolved_words(retail, start, size)
            differ = [f"+{4 * i:#x}: linked {a} retail {b}" for i, (a, b) in enumerate(zip(mine, theirs)) if a != b]
            require(not differ and len(mine) == len(theirs) and data == retail.read_at(start, size)
                    and rows == referrer_image(retail, start, size)[1],
                    f"{name}: linked COMDAT referrer differs from retail: " + "; ".join(differ[:12])
                    + (f" (+{len(differ) - 12} more)" if len(differ) > 12 else ""))
        require(actual == entry, f"{name}: linked COMDAT referrer digests differ from the recorded "
                                 f"{json.dumps(entry, sort_keys=True)}: {json.dumps(actual, sort_keys=True)} "
                                 f"(over the linked section, {size} bytes; copy this exact value)")
        proof[name] = actual
    table = _symbol_table(compiled)
    for selection, callers in comdat.items():
        target = int(spec["symbols"][selection]["address"], 16)
        by_section = {}
        for name, extra in analysed.items():
            if name in referrers and extra["section"] in callers:
                by_section.setdefault(extra["section"], []).append(extra)
        for section_name, members in by_section.items():
            section = compiled.section(section_name)
            slots = [site.location for site in relocations(compiled)
                     if site.type_id and site.target_section == section.index
                     and table[site.symbol_index].name == selection]
            # got-tools-v3.7.7 (C2): in a shared relro section every slot lies in one member's own
            # retail range and resolves there; a single referrer is the offset-0 case.
            for location in slots:
                owner = [m for m in members if m.get("shared", {}).get("offset", 0) <= location
                         < m.get("shared", {}).get("offset", 0) + m["size"]]
                offset = location - (owner[0].get("shared", {}).get("offset", 0) if owner else 0)
                words = resolved_words(linked, owner[0]["address"], owner[0]["size"]) if owner else []
                require(owner and offset + 4 <= owner[0]["retail_size"]
                        and words[offset // 4] == ("address", target),
                        f"{selection}: a slot of COMDAT referrer {owner[0]['name'] if owner else section_name} "
                        f"does not resolve to its retail address {target:#x}")
            require(slots, f"{selection}: COMDAT referrer section {section_name} has no slot for it")
    return proof


def merged_string_report(compiled, literal_targets):
    """got-tools-v3.5.1 diagnostic: a compiled string-literal pool (`.rodata.str*`, SHF_STRINGS)
    whose literals the retail code reaches at addresses that do not keep their compiled distances
    was split by the retail linker (strings merged with another TU's copy, or tail-merged). ld places
    whole input sections only, so the unit must give each such string its own section."""
    lines = []
    for index, targets in sorted(literal_targets.items()):
        section = compiled.sections[index]
        if not section.sh_flags & SHF_STRINGS or len({a - o for o, a in targets.items()}) < 2:
            continue
        lines.append(f"suggest: {section.name} is not contiguous in retail (the retail linker merged its "
                     "strings); write each string as its own named array, e.g. "
                     "`static const char kName[] = \"...\";`, so -fdata-sections gives it a section:")
        raw = compiled.data[section.sh_offset:section.sh_offset + section.sh_size]
        for offset, address_ in sorted(targets.items()):
            text = raw[offset:raw.index(b"\0", offset) if b"\0" in raw[offset:] else len(raw)]
            lines.append(f"  +{offset:#x} {text!r}: retail {address_:#x}")
    return lines


def suggest_tail_merged(compiled, section, targets, retail, spec):
    """got-tools-v3.7.13: the tail_merged entry of a literal pool whose retail addresses are those
    ld's own tail merging gives it, or None. validate and analyze prove it."""
    if section.name != TAIL_MERGED_SECTION or spec["verification_mode"] != TU_MODE:
        return None
    try:
        rows, linked, image = tail_merge_model(
            compiled.data[section.sh_offset:section.sh_offset + section.sh_size], section.name)
    except ValueError:
        return None
    starts = {address_ - linked.get(offset, -1) for offset, address_ in targets.items()}
    if not rows or len(starts) != 1 or not set(targets) <= set(linked):
        return None
    start, size = starts.pop(), (len(image) + STRING_ALIGNMENT - 1) & -STRING_ALIGNMENT
    return {"address": hex(start), "size": size, "sha256": digest(retail.read_at(start, size)), "tail_merged": rows}


def suggest(spec, compiled, retail, root=ROOT):
    """Derive the config entries for a measured object from retail (no native tools)."""
    unit = {**spec, "verification_mode": spec.get("verification_mode") if spec.get("verification_mode") in MODES
            else MODE}
    for key in ("external_functions", "external_globals", "local_rodata", "extra_definitions", "local_data",
                "static_initializer", "jump_tables", "oversize_bounds"):
        unit.pop(key, None)
    spec = proof_spec(spec)
    discarded = discarded_of(spec)
    base = load_base(root)
    plt = {int(row["address"], 16): row for row in base["plt_imports"]}
    slots = references_by_slot(base)
    table = _symbol_table(compiled)
    functions, globals_, rodata, local_data, jump_tables = {}, {}, {}, {}, {}
    literal_targets = {}
    extras = sorted(s.name for s in table if s.st_bind > 0 and not s.is_undefined and s.name not in spec["symbols"]
                    and s.name not in discarded and s.name not in local_extras_of(spec)
                    and s.name not in companions_of(spec))
    sections, _ = selected_layout(compiled, spec)

    def scan(index, start):
        raw = compiled.data[compiled.sections[index].sh_offset:][:compiled.sections[index].sh_size]
        for site in relocations(compiled):
            if site.target_section != index or not site.type_id:
                continue
            target = table[site.symbol_index]
            place = start + site.location
            word = struct.unpack("<I", retail.read_at(place, 4))[0]
            if (site.type_id == R_ARM_THM_CALL and target.st_bind and target.name not in spec["symbols"]
                    and target.name not in extras and target.name not in local_extras_of(spec)):
                kind, destination = _branch(struct.unpack("<HH", retail.read_at(place, 4)), place)
                if destination in plt:
                    row = plt[destination]
                    functions[target.name] = {"address": row["address"], "size": 12, "sha256": row["sha256"],
                                              "plt_got": row["got_address"]}
                else:
                    callee = select(retail, target.name, destination | (kind == "bl"), kind="code")
                    functions[target.name] = {"address": hex(callee.st_value), "size": callee.st_size,
                                              "sha256": digest(symbol_bytes(retail, callee))}
                    if not callee.is_thumb:
                        functions[target.name]["mode"] = "arm"
            elif site.type_id == R_ARM_GOT_BREL:
                slot = GOT_ORIGIN + word
                row = slots.get(slot)
                require(row is not None and row["name"] == target.name,
                        f"retail GOT slot {slot:#x} is {row and row['name']}, object references {target.name}")
                globals_[target.name] = {"got_slot": hex(slot)}
            elif site.type_id == R_ARM_GOTOFF32 and (target.st_type == 2 or (
                    0 < target.st_shndx < len(compiled.sections) and compiled.sections[target.st_shndx].is_exec)):
                continue  # gotoff_code (v3.6): a selection or a local extra the unit declares
            elif site.type_id == R_ARM_GOTOFF32:
                implicit = struct.unpack("<i", raw[site.location:site.location + 4])[0]
                section = compiled.sections[target.st_shndx]
                start_rodata = (GOT_ORIGIN + word - target.st_value - implicit) & 0xFFFFFFFF
                literal_targets.setdefault(section.index, {})[target.st_value + implicit] = \
                    (GOT_ORIGIN + word) & 0xFFFFFFFF
                if section.sh_flags & 1:
                    relro = RELRO_SECTION.fullmatch(section.name) is not None
                    entry = {"address": hex(start_rodata), "size": section.sh_size,
                             "kind": "relro" if relro else "bss" if section.is_nobits else "data",
                             "objects": sorted([s.st_value, s.st_size, s.name] for s in table
                                               if s.st_shndx == section.index and s.st_type == 1)}
                    if not section.is_nobits:
                        entry["sha256"] = digest(retail.read_at(start_rodata, section.sh_size))
                    if relro:
                        entry["relocations"] = sorted(r.location for r in relocations(compiled)
                                                      if r.type_id and r.target_section == section.index)
                    local_data[section.name] = entry
                    continue
                data = retail.read_at(start_rodata, section.sh_size)
                if any(r.type_id and r.target_section == section.index for r in relocations(compiled)):
                    # A relocated read-only section is proposed only as a jump table; analyze proves it.
                    jump_tables[section.name] = {"address": hex(start_rodata), "size": section.sh_size,
                                                 "sha256": digest(data)}
                    continue
                rodata[section.name] = {"address": hex(start_rodata), "size": section.sh_size, "sha256": digest(data)}
                objects = [list(local_object_key(s)) for s in table
                           if s.st_shndx == section.index and s.st_type == 1 and s.st_bind == 0
                           and local_object_key(s) is not None
                           # A suffix-less _ZZ row only when retail names that very object.
                           and (local_object_key(s)[-1] != "exact" or any(
                               r.name == s.name and r.table == ".symtab" and r.st_bind == 0 and r.st_type == 1
                               and r.st_value == start_rodata + s.st_value and r.st_size == s.st_size
                               for r in retail.symbols))]
                # A named file-scope static that retail also names (same name, offset, size, LOCAL).
                objects += [[s.st_value, s.st_size, s.name, "named"] for s in table
                            if s.st_shndx == section.index and s.st_type == 1 and s.st_bind == 0
                            and local_object_key(s) is None and not is_generated_name(s.name)
                            and any(r.name == s.name and r.table == ".symtab" and r.st_bind == 0 and r.st_type == 1
                                    and r.st_value == start_rodata + s.st_value and r.st_size == s.st_size
                                    for r in retail.symbols)]
                objects.sort(key=lambda row: row[0])
                if objects:
                    rodata[section.name]["local_objects"] = objects

    code = [(index, start) for index, (_, start, _, _) in sections.items()]
    for index, start in code:
        scan(index, start)
    # got-tools-v3.5: imports of extra and discarded definitions (bodies that need not match retail
    # offset for offset) are looked up by name: PLT import, else the unique retail function; GOT
    # globals by their unique retail slot.
    others = {s.st_shndx for s in table if not s.is_undefined
              and (s.name in extras or s.name in discarded or s.name in local_extras_of(spec))}
    names = plt_by_name(base)
    by_name = {}
    for row in base["global_references"]:
        by_name.setdefault(row["name"], []).append(row)
    rows_ = retail_definition_rows(root)
    starts_ = {}
    for name in [*extras, *local_extras_of(spec)]:
        address_ = (int(local_extras_of(spec)[name]["address"], 16) if name in local_extras_of(spec)
                    else int(rows_[name][1], 16)) & ~1
        for s in table:
            if s.name == name and not s.is_undefined and s.st_type == 2:
                starts_[s.st_shndx] = address_ - (s.st_value & ~1)
    for site in relocations(compiled):
        if site.target_section not in others or not site.type_id:
            continue
        target = table[site.symbol_index]
        if (site.type_id == R_ARM_GOTOFF32 and site.target_section in starts_ and not target.is_undefined
                and target.st_type != 2 and not compiled.sections[target.st_shndx].is_exec
                and not compiled.sections[target.st_shndx].sh_flags & 1):
            # A read-only span an extra reaches: placed where the retail literal word points. If the
            # extra's code differs from retail, the linked span's retail sha256 check fails.
            section = compiled.sections[target.st_shndx]
            raw = compiled.data[compiled.sections[site.target_section].sh_offset:]
            implicit = struct.unpack("<i", raw[site.location:site.location + 4])[0]
            word = struct.unpack("<I", retail.read_at(starts_[site.target_section] + site.location, 4))[0]
            start_rodata = (GOT_ORIGIN + word - target.st_value - implicit) & 0xFFFFFFFF
            rodata.setdefault(section.name, {"address": hex(start_rodata), "size": section.sh_size,
                                             "sha256": digest(retail.read_at(start_rodata, section.sh_size))})
            continue
        if not (target.is_undefined and target.st_bind) or target.name in spec["symbols"]:
            continue
        if site.type_id == R_ARM_THM_CALL and target.name not in functions:
            if target.name in names:
                row = names[target.name]
                functions[target.name] = {"address": row["address"], "size": 12, "sha256": row["sha256"],
                                          "plt_got": row["got_address"]}
            else:
                callee = select(retail, target.name, kind="code")
                functions[target.name] = {"address": hex(callee.st_value), "size": callee.st_size,
                                          "sha256": digest(symbol_bytes(retail, callee))}
                if not callee.is_thumb:
                    functions[target.name]["mode"] = "arm"
        elif site.type_id == R_ARM_GOT_BREL and target.name not in globals_:
            rows = by_name.get(target.name, [])
            require(len(rows) == 1, f"{target.name}: no unique retail GOT slot for an extra-definition import")
            globals_[target.name] = {"got_slot": rows[0]["slot"]}
    # Read-only sections reached only through relro words: each retail word holds the target's
    # address, which fixes the target section's start (every word must agree).
    for name, entry in list(local_data.items()):
        if entry["kind"] != "relro":
            continue
        section_index, = [sec.index for sec in compiled.sections if sec.name == name]
        relro_start = int(entry["address"], 16)
        raw_relro = compiled.data[compiled.sections[section_index].sh_offset:]
        for r in relocations(compiled):
            if not (r.type_id and r.target_section == section_index):
                continue
            target = table[r.symbol_index]
            section = compiled.sections[target.st_shndx]
            if section.sh_flags & 1 or section.is_exec or section.index in sections:
                continue
            implicit = struct.unpack_from("<i", raw_relro, r.location)[0]
            value = struct.unpack("<I", retail.read_at(relro_start + r.location, 4))[0]
            start_rodata = (value - target.st_value - implicit) & 0xFFFFFFFF
            if section.name in rodata:
                require(int(rodata[section.name]["address"], 16) == start_rodata,
                        f"{section.name}: relro words disagree on the section address")
                continue
            data = retail.read_at(start_rodata, section.sh_size)
            rodata[section.name] = {"address": hex(start_rodata), "size": section.sh_size, "sha256": digest(data)}
            objects = sorted((list(local_object_key(s_)) for s_ in table
                              if s_.st_shndx == section.index and s_.st_type == 1 and s_.st_bind == 0
                              and local_object_key(s_) is not None), key=lambda row: row[0])
            if objects:
                rodata[section.name]["local_objects"] = objects
    anchors = {name: int(entry["address"], 16) for name, entry in {**rodata, **local_data, **jump_tables}.items()}
    initializer = suggest_static_initializer(compiled, retail, anchors)
    if initializer is not None:
        unit["static_initializer"], index = initializer
        scan(index, int(unit["static_initializer"]["address"], 16) & ~1)
    if functions:
        unit["external_functions"] = dict(sorted(functions.items()))
    if globals_:
        unit["external_globals"] = dict(sorted(globals_.items()))
    if local_extras_of(spec):
        # got-tools-v3.6.1: record a local extra's trailing padding past its retail size.
        unit["local_extras"] = {}
        for name, entry in local_extras_of(spec).items():
            entry = {k: v for k, v in entry.items() if k != "padding"}
            found = [s for s in table if s.name == name and not s.is_undefined and s.st_type == 2]
            if len(found) == 1:
                section = compiled.sections[found[0].st_shndx]
                if section.sh_size > entry["size"]:
                    entry["padding"] = compiled.data[section.sh_offset + found[0].st_size:
                                                     section.sh_offset + section.sh_size].hex()
            unit["local_extras"][name] = entry
    for index, targets in literal_targets.items():
        entry = suggest_tail_merged(compiled, compiled.sections[index], targets, retail, unit)
        if entry is not None:
            rodata[compiled.sections[index].name] = entry
            literal_targets[index] = {}
    for line in merged_string_report(compiled, literal_targets):
        print(line, file=sys.stderr)
    if rodata:
        unit["local_rodata"] = rodata
    if local_data:
        unit["local_data"] = dict(sorted(local_data.items()))
    if jump_tables:
        unit["jump_tables"] = dict(sorted(jump_tables.items()))
    if extras:
        unit["extra_definitions"] = extras
        rows = retail_definition_rows(root)
        bounds = {name: retail_oversize_bounds(retail, int(rows[name][1], 16) & ~1) for name in extras
                  for s in table if s.name == name and not s.is_undefined and s.st_type == 2
                  and s.st_size > rows[name][2]}
        if bounds:
            unit["oversize_bounds"] = bounds
    return unit


def suggest_static_initializer(compiled, retail, anchors=None):
    """({address, size, sha256, init_array}, section index) for the object's `_GLOBAL__I_` function: the one
    retail .init_array target of the same size and mode whose bytes equal it outside relocation
    fields. A suggestion only; build_context compares the placed bytes exactly."""
    table = _symbol_table(compiled)
    candidates = [s for s in table if s.name.startswith(STATIC_INIT_PREFIX) and s.st_type == 2 and s.st_shndx]
    if len(candidates) != 1:
        return None
    symbol = candidates[0]
    section = compiled.sections[symbol.st_shndx]
    body = bytearray(compiled.data[section.sh_offset:section.sh_offset + section.sh_size])
    mask = bytearray(b"\xff" * len(body))
    for site in relocations(compiled):
        if site.type_id and site.target_section == section.index:
            mask[site.location:site.location + site.overlap_width] = bytes(site.overlap_width)
    anchors = anchors or {}

    def gotoff_agrees(start):
        # Identical initializers recur across TUs: each GOTOFF literal must land on the start the
        # selected code derived for the same compiled section (unknown sections are not checked).
        for site in relocations(compiled):
            if site.target_section != section.index or site.type_id != R_ARM_GOTOFF32:
                continue
            target = table[site.symbol_index]
            name = compiled.sections[target.st_shndx].name
            implicit = struct.unpack("<i", bytes(body[site.location:site.location + 4]))[0]
            word = struct.unpack("<I", retail.read_at(start + site.location, 4))[0]
            if name in anchors and (GOT_ORIGIN + word - target.st_value - implicit) & 0xFFFFFFFF != anchors[name]:
                return False
        return True

    array = retail.section(".init_array")
    words = {struct.unpack("<I", retail.read_at(place, 4))[0]: place
             for place in range(array.sh_addr, array.sh_addr + array.sh_size, 4)}
    found = []
    for value in sorted(words):
        if bool(value & 1) != symbol.is_thumb:
            continue
        raw = retail.read_at(value & ~1, len(body))
        if all((a & m) == (b & m) for a, b, m in zip(body, raw, mask)) and gotoff_agrees(value & ~1):
            found.append(value)
    if len(found) != 1:
        return None
    value = found[0]
    return ({"address": hex(value), "size": len(body), "sha256": digest(retail.read_at(value & ~1, len(body))),
             "init_array": hex(words[value])}, section.index)


def main(argv=None):
    """python -m tools.got_generic suggest <unit> <object.o> <retail.so>"""
    from .project import CONFIG, load_retail
    argv = sys.argv[1:] if argv is None else argv
    if len(argv) != 4 or argv[0] != "suggest":
        print(main.__doc__)
        return 2
    _, unit, obj, retail_path = argv
    spec = CONFIG["units"][unit]
    print(json.dumps(suggest(spec, ElfFile.load(obj), load_retail(Path(retail_path))), indent=2))
    return 0


if __name__ == "__main__":
    sys.exit(main())
