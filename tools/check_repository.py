
"""Reject retail inputs and generated objects in Git's tracked files."""

import subprocess
from pathlib import Path

from .project import ROOT

FORBIDDEN_DIRS = {"baselib", "build", "toolchain", "asm"}
FORBIDDEN_SUFFIXES = {".so", ".elf", ".o", ".bin", ".apk", ".ipa", ".obb", ".dex",
                      ".zip", ".tar", ".gz", ".xz", ".7z", ".rar", ".stackdump"}


def main():
    tracked = subprocess.check_output(["git", "ls-files", "-z"], cwd=ROOT)
    blocked = []
    for entry in tracked.decode("utf-8").split("\0"):
        if not entry:
            continue
        path = Path(entry)
        if path.parts[0].lower() in FORBIDDEN_DIRS or path.suffix.lower() in FORBIDDEN_SUFFIXES:
            blocked.append(entry)
            continue
        blob = subprocess.check_output(["git", "cat-file", "blob", f":{entry}"], cwd=ROOT)
        if blob.startswith((b"\x7fELF", b"PK\x03\x04", b"dex\n")):
            blocked.append(entry)
    if blocked:
        raise SystemExit("Tracked retail input or generated binary:\n" + "\n".join(blocked))
    print("Tracked-file check passed")


if __name__ == "__main__":
    main()
