"""Validate external Thumb call context without emitting dependency code.

The absolute Thumb declarations follow WCH tools/thumb_bindings.py at
69988911f45f44aa0abe5305ed57be7161e1d984. Its license is retained in
src/game/rendering/WCH-LICENSE.txt. Only GNU ld resolves relocations.
ARM PLT context is independently decoded and tied to its dynamic import;
the absolute declaration contains no implementation of that import.
"""

import re
import struct

from .project import address, assert_relocation_free, digest, relocations, select, symbol_bytes
from .elf import EM_ARM, ET_REL, ET_EXEC, ET_DYN, SHN_ABS, SHT_PROGBITS

NAME = re.compile(r"[A-Za-z_.$][A-Za-z0-9_.$]*\Z")
ARM_CODE_PROFILE = "aeabi_f2uiz_v1"
ARM_CODE_ALIASES = frozenset(("__aeabi_f2uiz", "__fixunssfsi"))
ARM_CODE_ADDRESS = 0x376e2c
ARM_CODE_SIZE = 84
ARM_CODE_SHA256 = "1bfbab489e0e7b2166376f736f04f891a50f7bf04191cfb8731e5294b752d66f"


def _arm_code_entry(name, entry):
    if (not isinstance(name, str) or name not in ARM_CODE_ALIASES or not isinstance(entry, dict)
            or set(entry) != {"address", "size", "sha256", "arm_code"}
            or entry.get("arm_code") != ARM_CODE_PROFILE
            or not isinstance(entry.get("address"), str)
            or int(entry["address"], 0) != ARM_CODE_ADDRESS
            or type(entry.get("size")) is not int or entry["size"] != ARM_CODE_SIZE
            or entry.get("sha256") != ARM_CODE_SHA256):
        raise ValueError("defined ARM binding differs from the registered AEABI float-to-uint32 profile")


def binding_specs(spec):
    if "external_functions" not in spec:
        return {}
    entries = spec["external_functions"]
    if not isinstance(entries, dict) or not entries:
        raise ValueError("external_functions must be a nonempty mapping")
    if any(entry["kind"] != "code" for entry in spec["symbols"].values()):
        raise ValueError("external Thumb calls support code units only")
    for name, entry in entries.items():
        if (not isinstance(name, str) or not NAME.fullmatch(name) or not isinstance(entry, dict)
                or set(entry) not in ({"address", "size", "sha256"},
                                     {"address", "size", "sha256", "plt_got"},
                                     {"address", "size", "sha256", "arm_code"})):
            raise ValueError("external Thumb binding requires name, address, size and SHA-256")
        if not isinstance(entry["address"], str):
            raise ValueError(f"{name}: external address must be an integer string")
        value = int(entry["address"], 0)
        if "plt_got" in entry:
            if (not 0 < value <= 0xffffffff or value % 4 or entry["size"] != 12
                    or not isinstance(entry["plt_got"], str)):
                raise ValueError(f"{name}: ARM PLT binding requires an aligned 12-byte entry")
            got = int(entry["plt_got"], 0)
            if not 0 < got <= 0xfffffffc or got % 4:
                raise ValueError(f"{name}: invalid ARM PLT GOT slot")
        elif "arm_code" in entry:
            _arm_code_entry(name, entry)
        elif not 0 < value <= 0xffffffff or not value & 1:
            raise ValueError(f"{name}: external function must have a Thumb symbol address")
        if (type(entry["size"]) is not int or entry["size"] <= 0
                or (value & ~1) + entry["size"] > 0x100000000):
            raise ValueError(f"{name}: invalid external function size")
        if not isinstance(entry["sha256"], str) or not re.fullmatch(r"[0-9a-f]{64}", entry["sha256"]):
            raise ValueError(f"{name}: invalid external function SHA-256")
    return entries


def validate_arm_code(elf, name, entry):
    """Prove the closed, real ARM definition; never synthesize its implementation.

    The sole profile models the observed AEABI float-bits-in-r0 to uint32-in-r0
    helper. Both original names alias the same defined ARM function.
    """
    _arm_code_entry(name, entry)
    if elf.e_machine != EM_ARM or elf.e_type != ET_DYN or elf.e_flags != 0x05000002:
        raise ValueError("defined ARM context requires the original ARM EABI5 shared image")
    symbol = select(elf, name, ARM_CODE_ADDRESS, kind="code")
    section = elf.sections[symbol.st_shndx]
    if (symbol.table != ".symtab" or symbol.st_bind != 1 or symbol.st_type != 2
            or symbol.st_other != 0 or symbol.is_thumb or symbol.st_size != ARM_CODE_SIZE
            or section.name != ".text" or section.sh_type != SHT_PROGBITS
            or section.sh_flags != 6 or not section.is_alloc or not section.is_exec
            or symbol.st_value % 4 or symbol.st_value < section.sh_addr
            or symbol.st_value + symbol.st_size > section.sh_addr + section.sh_size
            or digest(symbol_bytes(elf, symbol)) != ARM_CODE_SHA256):
        raise ValueError("defined ARM function identity, mode, metadata or full bytes differ")
    assert_relocation_free(elf, symbol)
    if (len([s for s in elf.sections if s.name == ".text"]) != 1
            or any(s is not section and s.is_alloc and s.sh_size
                   and s.sh_addr < ARM_CODE_ADDRESS + ARM_CODE_SIZE
                   and ARM_CODE_ADDRESS < s.sh_addr + s.sh_size for s in elf.sections)):
        raise ValueError("defined ARM function storage is ambiguous or overlaps another allocated section")
    aliases = [s for s in elf.defined_symbols(".symtab") if s.is_func
               and (s.st_value & ~1) == ARM_CODE_ADDRESS]
    if (len(aliases) != len(ARM_CODE_ALIASES) or {s.name for s in aliases} != ARM_CODE_ALIASES
            or any((s.st_value, s.st_size, s.st_bind, s.st_type, s.st_other, s.st_shndx) !=
                   (symbol.st_value, symbol.st_size, 1, 2, 0, symbol.st_shndx) for s in aliases)):
        raise ValueError("defined ARM alias identities differ from the registered profile")
    mappings = [(s.name, s.st_value, s.st_size, s.st_bind, s.st_type, s.st_other)
                for s in elf.symbols if s.table == ".symtab" and s.st_shndx == symbol.st_shndx
                and s.name.startswith(("$a", "$t", "$d"))
                and symbol.st_value <= s.st_value < symbol.st_value + symbol.st_size]
    if mappings != [("$a", ARM_CODE_ADDRESS, 0, 0, 0, 0)]:
        raise ValueError("defined ARM entry requires its exact original ARM mapping")


def validate_plt(elf, name, entry):
    """Prove an ARM PLT entry's bytes, decoded GOT slot and loader import identity."""
    location = int(entry["address"], 0)
    section = elf.section(".plt")
    if (section is None or not section.is_exec or not section.is_alloc or section.sh_size < 20
            or (section.sh_size - 20) % 12
            or location < section.sh_addr + 20
            or (location - section.sh_addr - 20) % 12
            or location + 12 > section.sh_addr + section.sh_size):
        raise ValueError(f"{name}: address is not a complete ARM PLT entry")
    data = elf.read_at(location, 12)
    if digest(data) != entry["sha256"]:
        raise ValueError(f"{name}: ARM PLT entry hash differs from pinned evidence")
    first, second, third = struct.unpack("<III", data)
    if (first & 0xfffff000 != 0xe28fc000 or second & 0xfffff000 != 0xe28cc000
            or third & 0xfffff000 != 0xe5bcf000):
        raise ValueError(f"{name}: unsupported ARM PLT instructions")

    def immediate(word):
        value, rotation = word & 0xff, ((word >> 8) & 15) * 2
        return ((value >> rotation) | (value << (32 - rotation))) & 0xffffffff

    got = (location + 8 + immediate(first) + immediate(second) + (third & 0xfff)) & 0xffffffff
    got_section = elf.section(".got")
    if (got != int(entry["plt_got"], 0) or got % 4 or got_section is None
            or not got_section.is_alloc or got_section.is_nobits
            or not got_section.sh_addr <= got < got + 4 <= got_section.sh_addr + got_section.sh_size):
        raise ValueError(f"{name}: ARM PLT decoded GOT slot disagrees with evidence")
    effective = [site for site in relocations(elf) if site.type_id and site.overlap_width > 0]
    if any(site.location < location + 12 and location < site.location + site.overlap_width
           for site in effective):
        raise ValueError(f"{name}: relocation touches ARM PLT instructions")
    sites = [site for site in effective
             if site.location < got + 4 and got < site.location + site.overlap_width]
    if (len(sites) != 1 or sites[0].location != got or sites[0].type_id != 22
            or sites[0].section != ".rel.plt"
            or sites[0].symbol_table != ".dynsym" or sites[0].target_section is not None
            or sites[0].addend is not None):
        raise ValueError(f"{name}: ARM PLT slot lacks a unique REL JUMP_SLOT import")
    imports = [symbol for symbol in elf.symbols if symbol.table == ".dynsym"]
    imported = imports[sites[0].symbol_index]
    if (imported.name != name or not imported.is_undefined
            or imported.st_bind != 1 or not imported.is_func):
        raise ValueError(f"{name}: ARM PLT import identity disagrees with evidence")


def retail_bindings(elf, spec):
    entries = binding_specs(spec)
    for name, entry in entries.items():
        if "arm_code" in entry:
            validate_arm_code(elf, name, entry)
            continue
        if "plt_got" in entry:
            validate_plt(elf, name, entry)
            continue
        symbol = select(elf, name, int(entry["address"], 0), kind="code")
        assert_relocation_free(elf, symbol)
        if (not symbol.is_thumb or elf.sections[symbol.st_shndx].name != ".text"
                or symbol.st_size != entry["size"] or digest(symbol_bytes(elf, symbol)) != entry["sha256"]):
            raise ValueError(f"{name}: external Thumb binding differs from pinned retail evidence")
    return entries


def validate_record(spec, record):
    entries = binding_specs(spec)
    if entries:
        if record.get("verification") != "linked_code" or record.get("external_functions") != entries:
            raise ValueError("external Thumb binding evidence disagrees with configuration")
    elif "external_functions" in record or "verification" in record:
        raise ValueError("unexpected linked-code verification evidence")
    return entries


def validate_object(elf, symbols, entries, *, allow_self_calls=False):
    """Allow only complete, non-overlapping REL Thumb calls to declared imports.

    The default linker path may additionally enable exact selected-entry self-calls.
    """
    if type(allow_self_calls) is not bool:
        raise ValueError("self-call opt-in must be an internal boolean")
    arm_names = {name for name, entry in entries.items() if "arm_code" in entry}
    if arm_names:
        symbols = list(symbols)
        binding_specs({"symbols": {s.name: {"kind": "code"} for s in symbols},
                       "external_functions": entries})
        if elf.e_machine != EM_ARM or elf.e_type != ET_REL or elf.e_flags != 0x05000000:
            raise ValueError("defined ARM callers require a compiler ARM EABI5 relocatable object")
        for name in arm_names:
            imports = [s for s in elf.symbols if s.table == ".symtab" and s.name == name]
            if (len(imports) != 1 or not imports[0].is_undefined
                    or (imports[0].st_value, imports[0].st_size, imports[0].st_bind,
                        imports[0].st_other) != (0, 0, 1, 0)
                    or imports[0].st_type not in (0, 2)):
                raise ValueError("defined ARM compiler import must be unique global undefined/default")
        selected_sections = {s.st_shndx for s in symbols}
        for site in relocations(elf):
            table = [s for s in elf.symbols if s.table == site.symbol_table]
            if not 0 <= site.symbol_index < len(table):
                raise ValueError("defined ARM caller contains an invalid relocation symbol index")
            if table[site.symbol_index].name in arm_names and (
                    site.symbol_table != ".symtab" or site.target_section not in selected_sections
                    or site.type_id != 10 or site.addend is not None or site.overlap_width != 4):
                raise ValueError("defined ARM context supports only original selected canonical REL Thumb calls")
    definitions = elf.defined_symbols(".symtab")
    defined = {symbol.name for symbol in definitions}
    if defined & entries.keys():
        raise ValueError("external Thumb binding would replace a compiled definition")
    used = set()
    occupied = set()
    for symbol in symbols:
        if (not symbol.is_thumb or address(symbol) != 0 or symbol.st_size <= 0
                or elf.sections[symbol.st_shndx].sh_size < symbol.st_size):
            raise ValueError(f"{symbol.name}: linked-code mode requires an in-bounds Thumb function")
        if any(other.st_shndx == symbol.st_shndx and other.st_size
               and (other.is_func or other.is_object)
               and (address(other), other.st_size) != (0, symbol.st_size)
               for other in definitions):
            raise ValueError(f"{symbol.name}: selected section contains another sized definition")
        start, end = address(symbol), address(symbol) + symbol.st_size
        for relocation in relocations(elf):
            if relocation.target_section != symbol.st_shndx or not relocation.type_id:
                continue
            if not (start <= relocation.location and relocation.location + 4 <= end):
                raise ValueError(f"{symbol.name}: relocation extends outside selected code")
            if (relocation.type_id != 10 or relocation.addend is not None
                    or relocation.location % 2 or relocation.symbol_table != ".symtab"):
                raise ValueError(f"{symbol.name}: unsupported external Thumb call relocation")
            table = [s for s in elf.symbols if s.table == relocation.symbol_table]
            target = table[relocation.symbol_index]
            self_call = allow_self_calls and not target.is_undefined and target.name == symbol.name
            if self_call:
                from .self_calls import validate_target
                if not entries:
                    raise ValueError("self-call build path requires external bindings")
                if arm_names:
                    raise ValueError("self-calls with defined ARM dependencies require separate verification")
                validate_target(elf, symbol, target, relocation)
            elif (not target.is_undefined
                    or target.st_bind != 1 or target.st_type not in (0, 2)
                    or target.name not in entries):
                raise ValueError(f"{symbol.name}: unsupported external Thumb call relocation")
            data = symbol_bytes(elf, symbol)
            first, second = struct.unpack_from("<HH", data, relocation.location - start)
            if first & 0xf800 != 0xf000 or second & 0xf800 != 0xf800:
                raise ValueError(f"{symbol.name}: relocation does not address a Thumb BL instruction")
            if (first, second) != (0xf7ff, 0xfffe):
                raise ValueError(f"{symbol.name}: external Thumb call requires the canonical -4 addend")
            extent = {(symbol.st_shndx, offset) for offset in range(relocation.location, relocation.location + 4)}
            if occupied & extent:
                raise ValueError(f"{symbol.name}: overlapping Thumb call relocations")
            occupied.update(extent)
            if not self_call:
                used.add(target.name)
    if used != entries.keys():
        raise ValueError("external Thumb binding is not referenced by selected code")


def binding_assembly(entries):
    lines = [".syntax unified", ".thumb"]
    for name, entry in sorted(entries.items()):
        if "plt_got" in entry or "arm_code" in entry:
            if "arm_code" in entry:
                _arm_code_entry(name, entry)
            lines.extend((f".global {name}", f".type {name}, %function",
                          f".set {name}, 0x{int(entry['address'], 0):08x}"))
        else:
            lines.extend((f".global {name}", f".thumb_set {name}, 0x{int(entry['address'], 0) & ~1:08x}"))
    return "\n".join(lines) + "\n"


def validate_linked_arm_calls(original, symbols, entries, linked):
    """Prove final direct BLX state/target at each original named ARM-call role.

    GNU ld must perform interworking normally. This hook neither applies nor
    masks relocations. Full selected-byte retail comparison remains required.
    """
    arm_names = {name for name, entry in entries.items() if "arm_code" in entry}
    if not arm_names:
        return []
    symbols = list(symbols)
    validate_object(original, symbols, entries)
    # Normal --gc-sections links can omit legacy EF_ARM_HASENTRY (0x2).
    # Both observed headers retain exactly EABI5 without float/ABI changes.
    if (linked.e_machine != EM_ARM or linked.e_type not in (ET_EXEC, ET_DYN)
            or linked.e_flags not in (0x05000000, 0x05000002)):
        raise ValueError("defined ARM link proof requires ARM EABI5 output")
    original_data, linked_data = original.data, linked.data
    if any(s.is_alloc and s.sh_size and s.sh_addr < ARM_CODE_ADDRESS + ARM_CODE_SIZE
           and ARM_CODE_ADDRESS < s.sh_addr + s.sh_size for s in linked.sections):
        raise ValueError("defined ARM context must not allocate dependency storage in the linked image")
    for name in arm_names:
        targets = [s for s in linked.symbols if s.table == ".symtab" and s.name == name]
        if (len(targets) != 1 or targets[0].st_shndx != SHN_ABS
                or (targets[0].st_value, targets[0].st_size, targets[0].st_bind,
                    targets[0].st_type, targets[0].st_other) != (ARM_CODE_ADDRESS, 0, 1, 2, 0)):
            raise ValueError("linked ARM binding must remain unique zero-byte absolute FUNC metadata")
    table = [s for s in original.symbols if s.table == ".symtab"]
    sites = list(relocations(original))
    evidence = []
    for symbol in symbols:
        result = select(linked, symbol.name, kind="code")
        if not result.is_thumb or result.st_size != symbol.st_size:
            raise ValueError("linked ARM caller mode/extent differs from original selected symbol")
        assert_relocation_free(linked, result)
        code = symbol_bytes(linked, result)
        for site in sites:
            if site.target_section != symbol.st_shndx:
                continue
            target = table[site.symbol_index]
            if target.name not in arm_names:
                continue
            offset = site.location - address(symbol)
            first, second = struct.unpack_from("<HH", code, offset)
            if first & 0xf800 != 0xf000 or second & 0xf800 != 0xe800 or second & 1:
                raise ValueError("defined ARM call must link to a canonical direct Thumb BLX")
            displacement = ((first & 0x7ff) << 12) | ((second & 0x7ff) << 1)
            if displacement & 0x400000:
                displacement -= 0x800000
            call_address = address(result) + offset
            consumer_pc = (call_address + 4) & ~3
            destination = consumer_pc + displacement
            if destination != ARM_CODE_ADDRESS or destination % 4:
                raise ValueError("defined ARM BLX target differs; veneers and shifted targets are forbidden")
            evidence.append({"caller": symbol.name, "object_offset": offset,
                "linked_call_address": hex(call_address), "consumer_pc": hex(consumer_pc),
                "target_name": target.name, "target_address": hex(destination),
                "arm_code": ARM_CODE_PROFILE})
    if {row["target_name"] for row in evidence} != arm_names:
        raise ValueError("defined ARM binding lacks a proved selected BLX call")
    if original.data != original_data or linked.data != linked_data:
        raise ValueError("defined ARM verification changed input bytes")
    return evidence
