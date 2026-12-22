"""got-tools-v3.7 repository rules for per-TU units (miami_tu_v1).

None of these checks needs the retail binary. They read the committed tables
``config/tu.tsv`` (code) and ``config/tu-data.tsv`` (data anchor runs), whose
SHA-256 values ``record`` pins in ``config/android-arm-evidence.json``
(``tu_layout``) after checking them against retail with ``tu-layout --check``.

A TU is keyed by ``(name, file_symbol_index)``, never by the basename alone.

Rules:

1. ``tu.tsv``, ``tu-data.tsv`` match the recorded SHA-256 values, and the
   address set of ``tu.tsv`` equals the game rows of ``config/functions.tsv``.
2. Every selected address of a TU unit has a resolved ``tu.tsv`` row of the
   unit's TU (COMDAT and clone conflict rows included: the row is the anchor TU).
3. At most one unit per TU, and the source basename equals the TU name.
4. A unit without ``"tu"`` must be on ``config/tu-legacy-units.txt``. That list
   may only shrink against the list at ``TU_BASE_REF``, which must resolve
   (``TU_BOOTSTRAP=1`` only while the base has no lists), and no legacy unit may
   select an address in a TU that already has a TU unit.
5. Every placed definition of a TU unit that is not a selection has the unit's
   TU: code ``extra_definitions``, ``local_extras``, the selected twin of each
   ``discarded_definitions`` entry, data ``extra_definitions``, and the
   ``local_rodata``, ``local_data`` and ``jump_tables`` spans, except SHF_MERGE spans
   (exactly ``.rodata.str<N>.<M>`` or ``.rodata.cst<N>``), which are never TU-owned. Exceptions go on
   ``config/tu-extra-exceptions.txt`` (``unit<TAB>name``), which may only shrink.
6. ``section_companions`` and ``oversize_bounds`` are legacy-only. TU units must
   not spell a GCC clone name (``.clone.N``, ``.constprop.N``, ``.isra.N``,
   ``.part.N``) in source.
"""

from __future__ import annotations

import csv
import hashlib
import json
import re
import subprocess
from pathlib import Path, PurePosixPath

TU_MODE = "miami_tu_v1"
LEGACY_LIST = "config/tu-legacy-units.txt"
EXCEPTION_LIST = "config/tu-extra-exceptions.txt"
TABLES = ("config/tu.tsv", "config/tu-data.tsv")
LEGACY_ONLY_KEYS = ("section_companions", "oversize_bounds")
# Matches anywhere in the source text, string literals and comments included, so an asm label or
# a comment that spells a clone name is rejected as well.
CLONE_SPELLING = re.compile(r"[A-Za-z_]\w*\.(?:clone|constprop|isra|part)\.\d+")
# SHF_MERGE sections: ld keeps one copy of each merged string or constant, often from another TU,
# so their spans are never TU-owned. They stay byte- and SHA-verified by got_generic.
MERGED_SECTION = re.compile(r"\.rodata\.(?:str\d+\.\d+|cst\d+)\Z")
STT_FUNC = 2
STT_OBJECT = 1


def unit_tu(spec):
    """The unit's TU key, or None for a legacy unit."""
    value = spec.get("tu")
    if value is None:
        return None
    if (not isinstance(value, dict) or set(value) != {"name", "file_symbol_index"}
            or not isinstance(value["name"], str) or not isinstance(value["file_symbol_index"], int)
            or isinstance(value["file_symbol_index"], bool)):
        raise ValueError('"tu" must be {"name": str, "file_symbol_index": int}')
    return value["name"], str(value["file_symbol_index"])


def retail_section(name):
    """The retail output section a compiled data section is placed in."""
    for prefix in (".data.rel.ro", ".rodata", ".bss", ".data"):
        if name == prefix or name.startswith(prefix + "."):
            return prefix
    return name


def read_tu_rows(path):
    with open(path, encoding="utf-8", newline="") as handle:
        return {int(row["address"], 16): row for row in csv.DictReader(handle, delimiter="\t")}


def read_symbols(path):
    """Defined .symtab globals by name: [(section, value, size, type)]."""
    found = {}
    with open(path, encoding="utf-8", newline="") as handle:
        for row in csv.DictReader(handle, delimiter="\t"):
            if row["binding"] in ("1", "2") and row["section"] and row["value"]:
                found.setdefault(row["name"], []).append(
                    (row["section"], int(row["value"], 16), int(row["size"]), int(row["type"])))
    return found


def read_list(text):
    return [line.strip() for line in text.splitlines() if line.strip() and not line.lstrip().startswith("#")]


def code_tu(rows, address):
    row = rows.get(address & ~1)
    if row is None:
        return None, f"{address & ~1:#x} is not a game function in config/tu.tsv"
    if not row["tu"]:
        return None, f"{address & ~1:#x} is unresolved in config/tu.tsv"
    return (row["tu"], row["file_symbol_index"]), ""


def check_shrink(current, previous, label):
    """Entries added since the previous committed list (None: the list is new)."""
    if previous is None:
        return []
    added = sorted(set(current) - set(previous))
    return [f"{label} may only shrink; added: {', '.join(added[:10])}"] if added else []


def check_units(units, rows, ranges, symbols, legacy, exceptions, read_source):
    """All per-unit TU rules; returns error strings."""
    from .got_generic import discarded_twin
    from .tu_layout import data_tu

    errors = []
    owners = {}
    tu_units = {}
    for unit, spec in sorted(units.items()):
        try:
            key = unit_tu(spec)
        except ValueError as error:
            errors.append(f"{unit}: {error}")
            continue
        if key is None:
            if unit not in legacy:
                errors.append(f"{unit}: a unit without \"tu\" must be on {LEGACY_LIST}")
            continue
        if unit in legacy:
            errors.append(f"{unit}: a TU unit cannot stay on {LEGACY_LIST}")
        if spec.get("verification_mode") != TU_MODE:
            errors.append(f"{unit}: a \"tu\" unit must use {TU_MODE}")
        tu_units.setdefault(key, []).append(unit)
        if PurePosixPath(spec["source"]).name != key[0]:
            errors.append(f"{unit}: source {spec['source']} is not named after its TU {key[0]}")
        for name in LEGACY_ONLY_KEYS:
            if name in spec:
                errors.append(f"{unit}: {name} is allowed only on legacy units")
        try:
            text = read_source(spec["source"])
        except OSError as error:
            errors.append(f"{unit}: {error}")
        else:
            spelled = CLONE_SPELLING.search(text)
            if spelled:
                errors.append(f"{unit}: a GCC clone name is spelled in source: {spelled.group(0)}")

        def expect(found, reason, what, allowed=False):
            if allowed:
                return
            if found is None:
                errors.append(f"{unit}: {what}: {reason}")
            elif found != key:
                errors.append(f"{unit}: {what} belongs to {found[0]}#{found[1]}, not {key[0]}#{key[1]}")

        for name, entry in spec["symbols"].items():
            found, reason = code_tu(rows, int(entry["address"], 16))
            expect(found, reason, f"selection {name}")
        for name in spec.get("extra_definitions", []):
            matches = symbols.get(name, [])
            if len(matches) != 1:
                expect(None, f"{len(matches)} retail globals carry this name", f"extra {name}",
                       (unit, name) in exceptions)
                continue
            section, value, size, kind = matches[0]
            if kind == STT_FUNC:
                found, reason = code_tu(rows, value)
            else:
                found, reason = data_tu(ranges, section, value, size)
            expect(found, reason, f"extra {name}", (unit, name) in exceptions)
        for name in spec.get("comdat_referrers", {}):
            # got-tools-v3.7.4: a COMDAT referrer's retail span lies in the unit's TU,
            # unconditionally: the exception list never waives it.
            matches = symbols.get(name, [])
            if name not in spec.get("extra_definitions", []) or len(matches) != 1 or matches[0][3] != STT_OBJECT:
                errors.append(f"{unit}: COMDAT referrer {name} must be one retail data object among the extras")
                continue
            section, value, size, _ = matches[0]
            found, reason = data_tu(ranges, retail_section(section), value, size)
            expect(found, reason, f"COMDAT referrer {name}")
        for name, entry in spec.get("local_extras", {}).items():
            found, reason = code_tu(rows, int(entry["address"], 16))
            expect(found, reason, f"local extra {name}", (unit, name) in exceptions)
        for name in spec.get("discarded_definitions", []):
            twin = discarded_twin(name, spec["symbols"])
            if twin is None:
                expect(None, "no selected C2/D2 twin", f"discarded {name}", (unit, name) in exceptions)
                continue
            found, reason = code_tu(rows, int(spec["symbols"][twin]["address"], 16))
            expect(found, reason, f"discarded {name} (twin {twin})", (unit, name) in exceptions)
        for key_name in ("local_rodata", "jump_tables", "local_data"):
            for section, entry in spec.get(key_name, {}).items():
                if MERGED_SECTION.match(section):
                    continue
                found, reason = data_tu(ranges, retail_section(section), int(entry["address"], 16), entry["size"])
                expect(found, reason, f"{key_name} {section}", (unit, section) in exceptions)
    for key, names in tu_units.items():
        if len(names) > 1:
            errors.append(f"TU {key[0]}#{key[1]} has several units: {', '.join(names)}")
        for unit in names:
            owners[key] = unit
    for unit, spec in sorted(units.items()):
        if "tu" in spec:
            continue
        for name, entry in spec["symbols"].items():
            if entry.get("kind") != "code":
                continue
            found, _ = code_tu(rows, int(entry["address"], 16))
            if found in owners:
                errors.append(f"{unit}: legacy selection {name} lies in {found[0]}, which has TU unit {owners[found]}")
    return errors


def resolve_ref(root, ref):
    """The commit *ref* names, or None when it cannot be resolved (for example a shallow checkout)."""
    try:
        return subprocess.check_output(["git", "rev-parse", "--verify", "--quiet", f"{ref}^{{commit}}"],
                                       cwd=root, stderr=subprocess.DEVNULL).decode("ascii").strip() or None
    except (OSError, subprocess.CalledProcessError):
        return None


def previous_text(root, path, ref):
    """The committed text of *path* at *ref*, or None when the file is absent there."""
    try:
        return subprocess.check_output(["git", "show", f"{ref}:{path}"], cwd=root,
                                       stderr=subprocess.DEVNULL).decode("utf-8")
    except (OSError, subprocess.CalledProcessError):
        return None


def check_lists_against_base(root, base_ref, bootstrap, current):
    """got-tools-v3.7.1 shrink-only lists. *current* maps each list path to its entries.

    An unresolvable base ref is an error, so a shallow CI checkout cannot skip the check. If the
    base lacks a list, that is an error too, except with TU_BOOTSTRAP=1, which is accepted only
    while the base has none of the lists (the commit that first creates them). Once a list exists
    on the base, bootstrap is refused and the list may only shrink against it.
    """
    if resolve_ref(root, base_ref) is None:
        return [f"TU_BASE_REF {base_ref!r} does not resolve to a commit; fetch the base "
                "(fetch-depth 0 or git fetch origin main)"]
    previous = {path: previous_text(root, path, base_ref) for path in current}
    if bootstrap:
        present = sorted(path for path, text in previous.items() if text is not None)
        return ([f"TU_BOOTSTRAP is only for the commit that first creates the lists; {', '.join(present)} "
                 f"already exist at {base_ref}"] if present else [])
    errors = []
    for path, entries in current.items():
        if previous[path] is None:
            errors.append(f"{path} is absent at {base_ref}; only the commit that creates it may set TU_BOOTSTRAP=1")
        else:
            errors += check_shrink(entries, read_list(previous[path]), path)
    return errors


RECORDED_ONLY = (*TABLES, "config/android-arm-evidence.json#tu_layout")


def recorded_changes(root, base_ref):
    """Coordinator-recorded TU files that differ from the base, for an explicit reviewer notice.
    CI cannot tell a hand-edited table from a recorded one when the digest changes with it."""
    root = Path(root)
    if resolve_ref(root, base_ref) is None:
        return []
    changed = []
    for path in TABLES:
        if previous_text(root, path, base_ref) != (root / path).read_text(encoding="utf-8"):
            changed.append(path)
    old = previous_text(root, "config/android-arm-evidence.json", base_ref)
    now = json.loads((root / "config/android-arm-evidence.json").read_text(encoding="utf-8")).get("tu_layout")
    if (json.loads(old).get("tu_layout") if old else None) != now:
        changed.append("config/android-arm-evidence.json#tu_layout")
    return changed


def table_digests(root):
    return {path: hashlib.sha256((Path(root) / path).read_bytes()).hexdigest() for path in TABLES}


def check_tables(root, evidence):
    """tu.tsv/tu-data.tsv integrity without the retail binary."""
    root = Path(root)
    recorded = evidence.get("tu_layout")
    if recorded is None:
        return ["config/android-arm-evidence.json records no tu_layout digests; run record"]
    errors = []
    actual = table_digests(root)
    for path in TABLES:
        if recorded.get(path) != actual[path]:
            errors.append(f"{path} differs from its recorded SHA-256; run tu-layout and record")
    with open(root / "config/functions.tsv", encoding="utf-8", newline="") as handle:
        game = {int(row["address"], 16) for row in csv.DictReader(handle, delimiter="\t") if row["origin"] == "game"}
    if set(read_tu_rows(root / "config/tu.tsv")) != game:
        errors.append("config/tu.tsv addresses differ from the game rows of config/functions.tsv")
    return errors


def check_repository(root, config, base_ref="origin/main", bootstrap=False):
    """Every TU rule for the repository at *root*; returns (errors, notices)."""
    from .tu_layout import read_data_ranges

    root = Path(root)
    evidence = json.loads((root / "config/android-arm-evidence.json").read_text(encoding="utf-8"))
    errors = check_tables(root, evidence)
    legacy = read_list((root / LEGACY_LIST).read_text(encoding="utf-8"))
    exception_lines = read_list((root / EXCEPTION_LIST).read_text(encoding="utf-8"))
    errors += check_lists_against_base(root, base_ref, bootstrap,
                                       {LEGACY_LIST: legacy, EXCEPTION_LIST: exception_lines})
    exceptions = {tuple(line.split("\t", 1)) for line in exception_lines}
    errors += check_units(config["units"], read_tu_rows(root / "config/tu.tsv"),
                          read_data_ranges(root / "config/tu-data.tsv"), read_symbols(root / "config/symbols.tsv"),
                          set(legacy), exceptions,
                          lambda source: (root / source).read_text(encoding="utf-8"))
    changed = recorded_changes(root, base_ref)
    notices = ([f"NOTICE: coordinator-recorded TU files differ from {base_ref}: {', '.join(changed)}. "
                "Only the coordinator records these (tu-layout and record against retail); CI cannot "
                "check them against retail."] if changed else [])
    return errors, notices


def record_digests(elf, root):
    """For ``record``: prove both tables against retail, then return their digests."""
    from .tu_layout import run
    root = Path(root)
    run(elf, root / "config/functions.tsv", root / "config/tu.tsv", True, root / "config/tu-data.tsv")
    return table_digests(root)
