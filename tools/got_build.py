"""Pinned tools, DSOs and metadata objects of the uncredited Miami context builds."""

import os
from pathlib import Path
import shutil

from . import retail_got
from .elf import ElfFile, EM_ARM, ET_REL, SHN_ABS
from .project import digest


def _require(condition, message):
    if not condition:
        raise ValueError(message)


def _binary(name):
    found = shutil.which(os.environ.get("ARM_PREFIX", "arm-eabi-") + name)
    _require(found is not None, f"missing ARM tool: {name}")
    return Path(found).resolve()


def _dsos(compiler):
    override = os.environ.get("MIAMI_GOT_DSO_DIR")
    if override:
        directory = Path(override).resolve()
    else:
        directories = [parent / "build/platforms/android-8/arch-arm/usr/lib"
                       for parent in compiler.parents]
        directory = next((candidate for candidate in directories
                          if all((candidate / name).is_file() for name, _ in retail_got.DSO_PINS)), None)
        _require(directory is not None, "cannot locate pinned Android-8 DSOs; set MIAMI_GOT_DSO_DIR")
    paths = [directory / name for name, _ in retail_got.DSO_PINS]
    for path, (_, expected_hash) in zip(paths, retail_got.DSO_PINS):
        _require(path.is_file() and digest(path.read_bytes()) == expected_hash,
                 f"pinned DSO bytes differ: {path.name}")
    return paths


def _hashes(paths):
    return {str(path.resolve()): digest(path.read_bytes()) for path in paths}


def _unchanged(expected):
    for filename, expected_hash in expected.items():
        path = Path(filename)
        _require(path.is_file() and digest(path.read_bytes()) == expected_hash,
                 f"context input changed during build: {filename}")


def _metadata_object(path, expected):
    elf = ElfFile.load(str(path))
    _require(elf.e_machine == EM_ARM and elf.e_type == ET_REL and elf.e_flags == 0x05000000,
             f"{path.name}: metadata must be ARM EABI5 ET_REL")
    _require(not any(section.is_alloc and section.sh_size for section in elf.sections),
             f"{path.name}: metadata allocates bytes")
    actual = [symbol for symbol in elf.symbols if symbol.table == ".symtab" and symbol.name
              and symbol.st_bind > 0]
    _require(len(actual) == len(expected), f"{path.name}: metadata public symbol count differs")
    fields = ("name", "address", "size", "binding", "type", "visibility", "undefined")
    for symbol, row in zip(actual, expected):
        _require([retail_got.symbol_metadata(symbol)[key] for key in fields] == row,
                 f"{path.name}: metadata public identity/order differs")
        _require(symbol.is_undefined or symbol.st_shndx == SHN_ABS,
                 f"{path.name}: metadata definition is not absolute")
        _require(not symbol.is_undefined or not (symbol.st_value or symbol.st_size),
                 f"{path.name}: import has an assigned value or size")
