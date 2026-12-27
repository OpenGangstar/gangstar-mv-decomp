
"""Reject retail inputs and generated objects in Git's tracked files."""

import csv
import os
import re
import io
import subprocess
from pathlib import Path

from .disasm import listing_extent, matched_extents
from .project import CONFIG, ROOT
from .tu_rules import check_repository as check_tu_rules

FORBIDDEN_DIRS = {"baselib", "build", "toolchain"}
FORBIDDEN_SUFFIXES = {".so", ".elf", ".o", ".bin", ".apk", ".ipa", ".obb", ".dex",
                      ".zip", ".tar", ".gz", ".xz", ".7z", ".rar", ".stackdump", ".gch"}


SOURCE_SUFFIXES = {".c", ".cc", ".cpp", ".cxx", ".h", ".hh", ".hpp", ".hxx", ".inc", ".inl"}
# Existing declaration labels on extern variables (a rename, no code). Every other inline
# assembly in src/ must be an asm label on an extern function declaration.
ALLOWED_VARIABLE_LABELS = {("src/game/meta/ItemSetupSceneNode.cpp", "_ZL18s_billboardFactory")}
VARIABLE_LABEL = re.compile(r'__asm__\s*\(\s*"([^"\\\n]*)"\s*\)\s*'
                            r'__attribute__\s*\(\(\s*visibility\s*\(\s*"hidden"\s*\)\s*\)\)\s*;')


def check_inline_assembly(entry, text):
    """Reject inline assembly in sources for every verification mode, not only generic GOT."""
    from .got_generic import asm_labels
    for match in VARIABLE_LABEL.finditer(text):
        if (entry, match.group(1)) in ALLOWED_VARIABLE_LABELS:
            text = text[:match.start()] + " " * (match.end() - match.start() - 1) + ";" + text[match.end():]
    try:
        asm_labels(text)
    except ValueError as error:
        raise SystemExit(f"{entry}: {error}")


def duplicate_selections(config):
    """(address, kind, units) for every retail span selected by two or more units. Names are not
    unique in retail (six local `__tcf_0`), so the key is the retail address and kind."""
    owners = {}
    for unit, spec in config["units"].items():
        for name, entry in spec["symbols"].items():
            owners.setdefault((int(entry["address"], 0) & ~1, entry["kind"]), []).append(f"{unit}:{name}")
    return [(address, kind, units) for (address, kind), units in sorted(owners.items()) if len(units) > 1]


def main():
    duplicates = duplicate_selections(CONFIG)
    if duplicates:
        raise SystemExit("Retail span selected by two units:\n" + "\n".join(
            f"{address:#x} {kind}: {', '.join(units)}" for address, kind, units in duplicates))
    # got-tools-v3.7 per-TU rules; the previous legacy/exception lists come from TU_BASE_REF.
    errors, notices = check_tu_rules(ROOT, CONFIG, os.environ.get("TU_BASE_REF", "origin/main"),
                                     os.environ.get("TU_BOOTSTRAP") == "1")
    for notice in notices:
        print(notice)
    if errors:
        raise SystemExit("Translation-unit rules failed:\n" + "\n".join(errors[:50]))
    tracked = subprocess.check_output(["git", "ls-files", "-z"], cwd=ROOT)
    blocked = []
    entries = set(tracked.decode("utf-8").split("\0")) - {""}
    expected_assembly = {"asm/functions.tsv"}
    if "asm/functions.tsv" in entries:
        manifest = subprocess.check_output(["git", "cat-file", "blob", ":asm/functions.tsv"], cwd=ROOT)
        functions = subprocess.check_output(["git", "cat-file", "blob", ":config/functions.tsv"], cwd=ROOT)
        matched = matched_extents(io.StringIO(functions.decode("utf-8")))
        finished = set()
        for row in csv.DictReader(io.StringIO(manifest.decode("utf-8")), delimiter="\t"):
            relative = Path(row["path"])
            if (row["area"] in ("libraries", "unassigned") or row["component"]
                    or relative.is_absolute() or ".." in relative.parts
                    or len(relative.parts) != 2 or relative.parts[0] != row["area"]
                    or relative.suffix != ".s"):
                raise SystemExit("Invalid game assembly index row: " + row["path"])
            listings = finished if listing_extent(row) in matched else expected_assembly
            listings.add("asm/" + relative.as_posix())
        missing = expected_assembly - entries
        if missing:
            raise SystemExit("Indexed game listings missing from Git: " + ", ".join(sorted(missing)))
        stale = finished & entries
        if stale:
            raise SystemExit("Delete the listings of matched functions: " + ", ".join(sorted(stale)))
    staged = subprocess.check_output(["git", "ls-files", "--stage", "-z"], cwd=ROOT)
    objects = []
    for record in staged.decode("utf-8").split("\0"):
        if not record:
            continue
        metadata, entry = record.split("\t", 1)
        mode, oid, stage = metadata.split()
        if stage != "0":
            raise SystemExit("Unmerged index entry: " + entry)
        objects.append((entry, oid))
    contents = subprocess.check_output(
        ["git", "cat-file", "--batch"], cwd=ROOT,
        input="".join(oid + "\n" for _, oid in objects).encode("ascii"),
    )
    position = 0
    for entry, oid in objects:
        end = contents.index(b"\n", position)
        object_id, kind, size = contents[position:end].split()
        if object_id.decode("ascii") != oid or kind != b"blob":
            raise SystemExit("Expected tracked blob: " + entry)
        start = end + 1
        position = start + int(size) + 1
        magic = contents[start:start + 4]
        path = Path(entry)
        if path.parts[0] == "asm" and entry not in expected_assembly:
            blocked.append(entry)
            continue
        if (path.parts[0].lower() in FORBIDDEN_DIRS or path.suffix.lower() in FORBIDDEN_SUFFIXES
                or any(part.lower().endswith(".gch") for part in path.parts)):
            blocked.append(entry)
            continue
        if magic in (b"\x7fELF", b"PK\x03\x04", b"dex\n", b"gpch"):
            blocked.append(entry)
            continue
        if path.parts[0] == "src" and path.suffix.lower() in SOURCE_SUFFIXES:
            check_inline_assembly(entry, contents[start:start + int(size)].decode("utf-8", "replace"))
    if blocked:
        raise SystemExit("Tracked retail input or generated binary:\n" + "\n".join(blocked))
    print("Tracked-file check passed")


if __name__ == "__main__":
    main()
