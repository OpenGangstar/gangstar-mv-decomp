
"""Read, identify, and extract the supported Android retail ELF."""

import hashlib
import json
import struct
from pathlib import Path
from zipfile import ZipFile

from .elf import EM_ARM, ET_DYN, ET_REL, SHT_REL, SHT_RELA, ElfFile

ROOT = Path(__file__).resolve().parents[1]
BASE = ROOT / "baselib/libGangster2.so"
BUILD = ROOT / "build/android-arm"
CONFIG = json.loads((ROOT / "config/android-arm.json").read_text(encoding="utf-8"))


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


def select(elf, name, value=None, *, kind=None):
    matches = {}
    for symbol in elf.defined_symbols(".symtab"):
        if symbol.name != name or not 0 < symbol.st_shndx < len(elf.sections):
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


def relocation_sites(elf):
    """Return relocation start offsets keyed by target section (or none for dynamic)."""
    sites = {}
    for section in elf.sections:
        if section.sh_type not in (SHT_REL, SHT_RELA):
            continue
        size = 8 if section.sh_type == SHT_REL else 12
        if section.sh_entsize != size or section.sh_size % size:
            raise ValueError(f"{section.name}: invalid relocation table")
        key = section.sh_info if elf.e_type == ET_REL else None
        offsets = sites.setdefault(key, set())
        for offset in range(section.sh_offset, section.sh_offset + section.sh_size, size):
            location, info = struct.unpack_from("<II", elf.data, offset)
            if info & 255:  # R_ARM_NONE has no effect.
                offsets.add(location)
    return sites


def assert_relocation_free(elf, symbol, sites=None):
    if sites is None:
        sites = relocation_sites(elf)
    key = symbol.st_shndx if elf.e_type == ET_REL else None
    start = address(symbol)
    if any(start - 3 <= site < start + symbol.st_size for site in sites.get(key, ())):
        raise ValueError(f"{symbol.name}: relocation touches symbol; unsupported by this verifier")
