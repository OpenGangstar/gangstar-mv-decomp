
"""Read, identify, and extract the supported Android retail ELF."""

import hashlib
import json
import operator
import struct
from collections import defaultdict
from dataclasses import dataclass
from pathlib import Path
from zipfile import ZipFile

from .elf import EM_ARM, ET_DYN, ET_REL, SHT_REL, SHT_RELA, SHT_SYMTAB, SHT_DYNSYM, ElfFile

ROOT = Path(__file__).resolve().parents[1]
BASE = ROOT / "baselib/libGangster2.so"
BUILD = ROOT / "build/android-arm"
CONFIG = json.loads((ROOT / "config/android-arm.json").read_text(encoding="utf-8"))
R_ARM_TLS_DESC = 13
R_ARM_COPY = 20


def digest(data):
    return hashlib.sha256(data).hexdigest()


def retail_blob(path):
    if path.suffix.lower() == ".apk":
        with ZipFile(path) as package:
            allowed = {f"lib/{abi}/{BASE.name}" for abi in ("armeabi", "armeabi-v7a")}
            entries = [entry for entry in package.infolist() if entry.filename in allowed]
            if len(entries) != 1:
                raise ValueError("APK must contain exactly one supported libGangster2.so entry")
            data = package.read(entries[0])
    else:
        data = path.read_bytes()
    actual = digest(data)
    if actual != CONFIG["retail_sha256"]:
        raise ValueError(f"retail SHA-256 mismatch: {actual}")
    return data


def load_retail(path=BASE):
    elf = ElfFile.parse(str(path), retail_blob(path))
    if elf.e_machine != EM_ARM or elf.e_type != ET_DYN or elf.e_flags >> 24 != 5:
        raise ValueError("expected ARM EABI5 shared object")
    return elf


def write_json(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8", newline="\n")


def address(symbol):
    return symbol.st_value & ~1 if symbol.is_func else symbol.st_value


def named_symbols(elf, name):
    """Symbols of *elf* called *name*, from an index that is rebuilt when the symbol list changes.

    Replace a Symbol in the list to rename it: assigning ``symbol.name`` in place is not seen."""
    if not name:
        return []
    snapshot, index = elf.__dict__.get("_named_symbols", ((), {}))
    if len(snapshot) != len(elf.symbols) or not all(map(operator.is_, snapshot, elf.symbols)):
        index = {}
        for symbol in elf.symbols:
            index.setdefault(symbol.name, []).append(symbol)
        elf.__dict__["_named_symbols"] = tuple(elf.symbols), index
    return [symbol for symbol in index.get(name, ()) if symbol.name == name]


def select(elf, name, value=None, *, kind=None):
    matches = {}
    for symbol in named_symbols(elf, name):
        if symbol.is_undefined or symbol.table != ".symtab" or not 0 < symbol.st_shndx < len(elf.sections):
            continue
        if value is not None and value != symbol.st_value:
            continue
        if (kind == "code" and not symbol.is_func) or (kind == "data" and not symbol.is_object):
            continue
        if symbol.is_func or symbol.is_object:
            matches[(symbol.st_shndx, symbol.st_value, symbol.st_size)] = symbol
    if len(matches) != 1:
        raise ValueError(f"{name}: expected one defined symbol, found {len(matches)}")
    return next(iter(matches.values()))


def symbol_bytes(elf, symbol):
    section = elf.sections[symbol.st_shndx]
    offset = address(symbol) - section.sh_addr
    if (section.is_nobits or symbol.st_size <= 0
            or offset < 0 or offset + symbol.st_size > section.sh_size):
        raise ValueError(f"{symbol.name}: no complete file-backed symbol span")
    start = section.sh_offset + offset
    data = elf.data[start:start + symbol.st_size]
    if len(data) != symbol.st_size:
        raise ValueError(f"{symbol.name}: truncated symbol")
    return data


@dataclass(frozen=True)
class Relocation:
    section: str
    symbol_table: str
    target_section: int | None
    location: int
    type_id: int
    symbol_index: int
    addend: int | None
    overlap_width: int = 4


def relocations(elf):
    """Read ELF32 ARM relocations without applying them."""
    for section in elf.sections:
        if section.sh_type not in (SHT_REL, SHT_RELA):
            continue
        explicit_addend = section.sh_type == SHT_RELA
        size = 12 if explicit_addend else 8
        end = section.sh_offset + section.sh_size
        if (section.sh_entsize != size or section.sh_offset < 0 or section.sh_size < 0
                or section.sh_size % size or end > len(elf.data)
                or not 0 < section.sh_link < len(elf.sections)
                or (elf.e_type == ET_REL and not 0 < section.sh_info < len(elf.sections))):
            raise ValueError(f"{section.name}: invalid relocation table")
        symbols = elf.sections[section.sh_link]
        if (symbols.sh_type not in (SHT_SYMTAB, SHT_DYNSYM) or symbols.sh_entsize != 16
                or symbols.sh_size % 16):
            raise ValueError(f"{section.name}: invalid linked symbol table")
        symbol_count = symbols.sh_size // 16
        target = section.sh_info if elf.e_type == ET_REL else None
        for offset in range(section.sh_offset, end, size):
            location, info = struct.unpack_from("<II", elf.data, offset)
            symbol_index, type_id = info >> 8, info & 255
            if symbol_index >= symbol_count:
                raise ValueError(f"{section.name}: symbol index {symbol_index} out of range")
            if target is not None and type_id and location >= elf.sections[target].sh_size:
                raise ValueError(f"{section.name}: relocation offset 0x{location:x} outside target section")
            addend = struct.unpack_from("<i", elf.data, offset + 8)[0] if explicit_addend else None
            width = 4
            if target is None and type_id == R_ARM_TLS_DESC:
                width = 8  # Dynamic descriptor has two ARM32 words.
            elif target is None and type_id == R_ARM_COPY:
                start = symbols.sh_offset + symbol_index * symbols.sh_entsize
                if start < 0 or start + 16 > len(elf.data):
                    raise ValueError(f"{section.name}: truncated copy relocation symbol")
                width = struct.unpack_from("<I", elf.data, start + 8)[0]  # Elf32_Sym.st_size
            yield Relocation(section.name, symbols.name, target, location, type_id,
                             symbol_index, addend, width)


def relocation_sites(elf):
    sites = defaultdict(list)
    for entry in relocations(elf):
        if entry.type_id:  # R_ARM_NONE has no effect.
            sites[entry.target_section].append(entry)
    return sites


def assert_relocation_free(elf, symbol, sites=None):
    if sites is None:
        sites = relocation_sites(elf)
    key = symbol.st_shndx if elf.e_type == ET_REL else None
    start = address(symbol)
    for entry in sites.get(key, ()):
        if (entry.overlap_width > 0 and entry.location < start + symbol.st_size
                and start < entry.location + entry.overlap_width):
            raise ValueError(
                f"{symbol.name}: relocation touches symbol at 0x{entry.location:x} "
                f"({entry.section}, ARM type {entry.type_id}, "
                f"{entry.symbol_table}[{entry.symbol_index}], "
                f"overlap width {entry.overlap_width}); unsupported by this verifier"
            )
