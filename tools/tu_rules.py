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
4. A unit without ``"tu"`` must be on ``config/tu-legacy-units.txt``, unless it
   selects only data of a retail file that kept no function. That list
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
7. got-tools-v3.7.6: a legacy unit on ``config/tu-profile-units.txt`` (a closed
   bespoke verification profile) may coexist with the TU unit of its TU. It must
   exist, stay a legacy unit (no ``"tu"``, on the legacy list) and keep a bespoke
   mode (not default, ``miami_got_generic_v1`` or ``miami_tu_v1``); no TU unit may
   select one of its symbols or addresses. The list may only shrink against
   ``TU_BASE_REF``; while the base lacks it, it must be a subset of
   ``PROFILE_SEED``. The build.py profile locks are unchanged. Lines are
   ``unit<TAB>kind<TAB>reason``: kind ``profile`` (reason ``profile``) as above, or
   ``residual``: a default/generic-mode legacy unit that cannot join its TU unit
   for the written reason (e.g. flags the TU unit cannot take).
8. got-tools-v3.7.6: a ``foreign_comdats`` extra must lie in another TU and a
   ``merged_foreign`` local_rodata span outside the unit's own TU runs; neither
   uses the exception list. got_generic proves their bytes against retail.
9. got-tools-v3.7.6: a local extra standing in for a LOCAL ``.clone.N`` that
   config/tu.tsv does not list is accepted when the clone is in the unit TU's
   .symtab file group and both tu.tsv neighbours belong to the unit TU.
10. got-tools-v3.7.14: a ``library_comdats`` extra is a WEAK library function with no tu.tsv row
   whose retail copy came from the unit TU's object (library_location_error); it never uses the
   exception list. got_generic proves its bytes against retail; it is never credited. A
   ``foreign_comdats`` function with such a retail copy is refused. Both rules read
   ``config/functions.tsv`` and ``config/symbols.tsv``, whose hashes are not pinned: a live build
   compares the anchors of ``symbols.tsv`` with the retail image, but replay relies on the two files.
   got-tools-v3.7.16: several of them may share one input section (``"shared"``), and the first
   function of the TU's object is accepted on the evidence of first_function_error.
11. got-tools-v3.7.16: a ``weak_statics`` extra is the WEAK `.bss` static of an inline function that the
   unit selects, in a run of tu-data.tsv that only reaches it because no local symbol follows
   (weak_static_error); it never uses the exception list. got_generic proves against retail that
   nothing but the function uses it.
12. got-tools-v3.7.17: an ``open_extras`` function is an unmatched game function of the unit's own TU, of
   its retail size in tu.tsv, that no unit selects (open_extra_error); it never uses the exception list.
   got_generic checks its size and the bindings it lists; its bytes are not compared, and it is never credited.
"""

from __future__ import annotations

import csv
import hashlib
import io
import json
import re
import subprocess
from pathlib import Path, PurePosixPath
from types import MappingProxyType

TU_MODE = "miami_tu_v1"
LEGACY_LIST = "config/tu-legacy-units.txt"
EXCEPTION_LIST = "config/tu-extra-exceptions.txt"
PROFILE_LIST = "config/tu-profile-units.txt"
PLAIN_MODES = ("default", "miami_got_generic_v1", TU_MODE)
# got-tools-v3.7.6: the seed lines (unit<TAB>kind<TAB>reason): the 45 bespoke-profile units on
# origin/main 2083cf4 and the residuals from the coordinator's rollout/residuals.tsv. The list file may be created only as a subset of these
# exact lines; after that it may only shrink against the base.
COEXIST_KINDS = ("profile", "residual")
RESIDUAL_MODES = ("default", "miami_got_generic_v1")
PROFILE_SEED = frozenset((
    "achievement-update-rule\tprofile\tprofile",
    "achievement-update-stat\tprofile\tprofile",
    "achievements-localization\tprofile\tprofile",
    "animobject-constructors\tprofile\tprofile",
    "application-instance\tprofile\tprofile",
    "buffer-stream-constructors\tprofile\tprofile",
    "buffer-stream-read-string\tprofile\tprofile",
    "buffer-stream-reserve-buffer\tprofile\tprofile",
    "camera-init\tprofile\tprofile",
    "camera-manager-update\tprofile\tprofile",
    "car-sounds-unregister\tprofile\tprofile",
    "character-blood-puddle-objects\tprofile\tprofile",
    "character-free-blood-objects\tprofile\tprofile",
    "character-onspawn\tprofile\tprofile",
    "character-remove-collisions\tprofile\tprofile",
    "driving-hud-show\tprofile\tprofile",
    "file-manager-constructors\tprofile\tprofile",
    "file-stream-exists\tprofile\tprofile",
    "file-stream-load\tprofile\tprofile",
    "follow-camera-update\tprofile\tprofile",
    "game-object-manager-create-from-metatype\tprofile\tprofile",
    "game-object-manager-load-metatypes\tprofile\tprofile",
    "game-object-manager-load-spawn-points\tprofile\tprofile",
    "hit-warning-constructors\tprofile\tprofile",
    "hit-warning-destructors\tprofile\tprofile",
    "hud-element-destructors\tprofile\tprofile",
    "hud-manager-blink\tprofile\tprofile",
    "item-setup-scene-node\tprofile\tprofile",
    "level-object-drop-scene-node\tprofile\tprofile",
    "menu-focus-family\tprofile\tprofile",
    "menu-manager-constructors\tprofile\tprofile",
    "mission-condition-be-quick-destructors\tprofile\tprofile",
    "mission-condition-protect-car-destructors\tprofile\tprofile",
    "objective-update-localization\tprofile\tprofile",
    "race-reset\tprofile\tprofile",
    "scene-node-manager-get-pool-id\tprofile\tprofile",
    "side-mission-next-timer\tprofile\tprofile",
    "soundfade-clean\tprofile\tprofile",
    "spawn-npc\tprofile\tprofile",
    "statistics-constructors\tprofile\tprofile",
    "stream-write-stream\tprofile\tprofile",
    "structs-spawnpoint-read\tprofile\tprofile",
    "structs-vehicle-read\tprofile\tprofile",
    "warmup-family\tprofile\tprofile",
    "weapon-destructors\tprofile\tprofile",
    "setup-render-layer\tresidual\tneeds -fno-tree-ch; breaks 5 Car.cpp functions (world, a5ab2af)",
    "file-manager-names\tresidual\tStringToShortName/StringToBaseName need default ivopts; FileManager.cpp needs -fno-ivopts (char-mission, 12e6617)",
    "hud-wanted-meter-draw2d-thunk\tresidual\tverified thunk whose target WantedMeter::draw2d is unmatched (near miss); a TU unit cannot emit the thunk without defining draw2d (rendering)",
))
TABLES = ("config/tu.tsv", "config/tu-data.tsv")
LEGACY_ONLY_KEYS = ("section_companions", "oversize_bounds")
# Matches anywhere in the source text, string literals and comments included, so an asm label or
# a comment that spells a clone name is rejected as well.
CLONE_SPELLING = re.compile(r"[A-Za-z_]\w*\.(?:clone|constprop|isra|part)\.\d+")
# SHF_MERGE sections: ld keeps one copy of each merged string or constant, often from another TU,
# so their spans are never TU-owned. They stay byte- and SHA-verified by got_generic.
MERGED_SECTION = re.compile(r"\.rodata\.(?:str\d+\.\d+|cst\d+)\Z")
INITIALIZER_PREFIX = "_GLOBAL__I_"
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


_SYMBOLS_CACHE = {}


def read_symbols(path):
    """Defined .symtab globals by name: ((section, value, size, type), ...). Immutable: the result
    of the last file content is shared between callers."""
    raw = Path(path).read_bytes()
    key = hashlib.sha256(raw).digest()
    if key not in _SYMBOLS_CACHE:
        found = MappingProxyType({name: tuple(rows) for name, rows in _parse_symbols(raw).items()})
        _SYMBOLS_CACHE.clear()
        _SYMBOLS_CACHE[key] = found
    return _SYMBOLS_CACHE[key]


def _parse_symbols(raw):
    found = {}
    with io.StringIO(raw.decode("utf-8"), newline="") as handle:
        for row in csv.DictReader(handle, delimiter="\t"):
            if row["binding"] in ("1", "2") and row["section"] and row["value"]:
                found.setdefault(row["name"], []).append(
                    (row["section"], int(row["value"], 16), int(row["size"]), int(row["type"])))
    return found


CLONE_NAME = re.compile(r".+\.clone\.[0-9]+")


def read_local_clones(path):
    """got-tools-v3.7.6: LOCAL FUNC `.clone.N` symbols of .symtab by name:
    [(value, size, preceding_local_file)]."""
    found = {}
    with open(path, encoding="utf-8", newline="") as handle:
        for row in csv.DictReader(handle, delimiter="\t"):
            if (row["binding"] == "0" and row["type"] == "2" and row["section"] == ".text" and row["value"]
                    and CLONE_NAME.fullmatch(row["name"]) and row["preceding_local_file"].isdigit()):
                found.setdefault(row["name"], []).append(
                    (int(row["value"], 16), int(row["size"]), int(row["preceding_local_file"])))
    return found


def clone_location_error(rows, clones, retail_name, address, key):
    """got-tools-v3.7.6 (F): why *retail_name* at *address* is not a local clone of TU *key*, or
    None. It must be one LOCAL FUNC `.clone.N` symbol at that address whose .symtab file group is
    the TU's file symbol, and the nearest tu.tsv rows below and above it must both be resolved
    rows of the same TU, so no other TU's function lies between them."""
    # got-tools-v3.7.8: a `.clone.N` name may repeat in .symtab (one per TU); the address picks
    # the symbol, compared with the Thumb bit cleared on both sides.
    matches = [m for m in clones.get(retail_name, []) if m[0] & ~1 == address & ~1]
    if len(matches) != 1:
        return f"{retail_name} is not one LOCAL FUNC .clone.N symbol at {address & ~1:#x}"
    if key is None or str(matches[0][2]) != key[1]:
        return f"{retail_name} is not in the .symtab file group of the unit TU"
    below = [a for a in rows if a < address & ~1]
    above = [a for a in rows if a > address & ~1]
    for side in (max(below, default=None), min(above, default=None)):
        row = rows.get(side)
        if row is None or (row["tu"], row["file_symbol_index"]) != key:
            return f"a tu.tsv neighbour of {address & ~1:#x} is not a function of the unit TU"
    return None


def text_anchors(symbols):
    """got-tools-v3.7.14: {address: (file symbol indices, labels)} of the LOCAL symbols of .text,
    from (address, file symbol index or None, name) rows."""
    found = {}
    for address, owner, name in symbols:
        owners, labels = found.setdefault(address, (set(), set()))
        owners.add(owner)
        labels.add(name)
    return found


_ANCHORS_CACHE = {}


def read_text_anchors(path):
    """text_anchors of config/symbols.tsv. Read-only: shared between callers like read_symbols."""
    key = hashlib.sha256(Path(path).read_bytes()).digest()
    if key not in _ANCHORS_CACHE:
        rows = []
        with open(path, encoding="utf-8", newline="") as handle:
            for row in csv.DictReader(handle, delimiter="\t"):
                if row["binding"] == "0" and row["section"] == ".text" and row["type"] in ("0", "1", "2"):
                    value = int(row["value"], 16)
                    rows.append((value & ~1 if row["type"] == "2" else value,
                                 row["preceding_local_file"] or None, row["name"]))
        _ANCHORS_CACHE.clear()
        _ANCHORS_CACHE[key] = text_anchors(rows)
    return _ANCHORS_CACHE[key]


def read_function_rows(path):
    """config/functions.tsv by address."""
    with open(path, encoding="utf-8", newline="") as handle:
        found = {}
        for row in csv.DictReader(handle, delimiter="\t"):
            found.setdefault(int(row["address"], 16), []).append(row)
        return found


def library_location_error(rows, functions, anchors, value, size, key):
    """got-tools-v3.7.14: why the retail function [value, value+size) is not a library function
    that the linker kept from TU *key*'s object, or None.

    It is no game function: no tu.tsv row, and one functions.tsv row of this size in the
    libraries area, for one symbol. The linker places an input section whole, and the assembler
    puts a mapping symbol, local to its object, at the section's first instruction. So a `$t` at
    the function's own start names the object that supplied this copy. Every local symbol there
    must belong to the TU's .symtab file group. The nearest addresses with local symbols below the
    start and from the end on, and every one inside the function, must belong to it alone too, so
    the copy lies inside the TU's code range. Only the object's first function may have another
    object below it (v3.7.16, first_function_error).

    The local symbols of an object without an STT_FILE symbol fall into the file group before them,
    so a copy from such an object could pass for that group's TU; that would misattribute it, but its
    bytes are still compared with retail and it is never credited."""
    return library_section_error(rows, functions, anchors, [(value | 1, size)], key)


def library_section_error(rows, functions, anchors, members, key):
    """library_location_error for one input section holding *members*, [(value with its Thumb bit,
    size)] in address order. got-tools-v3.7.16: they lie one after another with under 4 bytes of
    padding, each is a library function on its own, and the mapping symbol at the section's start
    is `$a` when the first one is ARM code. The owner is proven once, for the whole section: a
    member without a mapping symbol of its own continues the code before it, because the assembler
    marks the first instruction of every code section."""
    start, end, owner = members[0][0] & ~1, (members[-1][0] & ~1) + members[-1][1], {key[1]}
    cursor = start
    for value, size in members:
        if value & ~1 in rows:
            return "it is a game function in config/tu.tsv"
        found = functions.get(value & ~1, [])
        if (len(found) != 1 or found[0]["area"] != "libraries" or found[0]["origin"] == "game"
                or found[0]["size"] != str(size) or "," in found[0]["symbol_indices"]):
            return "it is not one library function in config/functions.tsv"
        if not 0 <= (value & ~1) - cursor < 4:
            return f"the functions sharing its section are not adjacent at {value & ~1:#x}"
        cursor = (value & ~1) + size
    owners, labels = anchors.get(start, (set(), set()))
    mark, mode = ("$t", "Thumb") if members[0][0] & 1 else ("$a", "ARM")
    if mark not in labels:
        return f"no {mode} mapping symbol marks its start {start:#x}"
    if owners != owner:
        return f"the local symbols at its start {start:#x} are not the unit TU's alone"
    below, above = max((a for a in anchors if a < start), default=None), min((a for a in anchors if a >= end),
                                                                             default=None)
    outside = f"[{start:#x}, {end:#x}) does not lie inside the unit TU's code range"
    if above is None or anchors[above][0] != owner:
        return outside
    if below is None or anchors[below][0] != owner:
        problem = first_function_error(anchors, start, end, below, key)
        if problem:
            return f"{outside}, and {problem}"
    if any(anchors[a][0] != owner for a in anchors if start < a < end):
        return "it holds a local symbol of another object"
    return None


def first_function_error(anchors, start, end, below, key):
    """got-tools-v3.7.16: why the code [start, end), whose start only TU *key*'s local symbols mark,
    is not the first code of that TU's object, or None. *below* is the nearest address before it
    with local symbols.

    The linker takes the objects in link order, both for .symtab (each object's STT_FILE symbol, then
    its other local symbols) and for .text (all sections of one object together). In the pinned
    library the 746 file groups follow each other in .text in .symtab order. So the evidence is:
    - *below* belongs to one other object, with an earlier STT_FILE symbol;
    - no local symbol of the TU's group lies before *start*;
    - after the code the group holds the TU's own `_GLOBAL__I_` function, which GCC names after the
      source file. An object without an STT_FILE symbol would add its symbols to the group after it,
      and its code would lie after it too, so everything up to that function is this object's.
      That holds even if the mapping symbol at *start* is that of an empty section."""
    owners = anchors[below][0] if below is not None else set()
    if len(owners) != 1 or None in owners or int(next(iter(owners))) >= int(key[1]):
        return "the code before it is not one earlier object's"
    if any(key[1] in anchors[a][0] for a in anchors if a < start):
        return "it is not the first code of the unit TU's group"
    if not any(a >= end and found == {key[1]} and any(
            label.startswith(INITIALIZER_PREFIX) and label.endswith("_" + key[0]) for label in labels)
               for a, (found, labels) in anchors.items()):
        return "no source-file marker of the unit TU follows it"
    return None


def library_comdat_error(name, entries, symbols, rows, functions, anchors, key):
    """Why the library COMDAT *name* of a unit with these ``library_comdats`` *entries* was not kept
    from TU *key*'s object, or None. *symbols* is read_symbols.

    got-tools-v3.7.16: ``"shared": <first function>`` names the input section of a function that
    does not have one for itself. Its members are all entries with that value, the first function
    included. An ARM member is GCC's non-virtual thunk `_ZThn<k>_<f>` of a member `_Z<f>`."""
    from .got_generic import NON_VIRTUAL_THUNK
    first = entries[name].get("shared")
    names = [name] if first is None else [other for other in entries if entries[other].get("shared") == first]
    members = []
    for member in names:
        found = symbols.get(member, ())
        if len(found) != 1 or found[0][0] != ".text" or found[0][3] != STT_FUNC:
            return "it is not a function" if member == name else f"{member} in its section is not a function"
        members.append((found[0][1], found[0][2], member))
    if first is None:
        value, size, _ = members[0]
        return library_location_error(rows, functions, anchors, value, size, key)
    members.sort(key=lambda member: member[0] & ~1)
    if len(members) < 2 or members[0][2] != first:
        return f"{first} is not the first of several library COMDATs in one section"
    for value, _, member in members:
        thunk = NON_VIRTUAL_THUNK.fullmatch(member)
        if not value & 1 and (thunk is None or "_Z" + thunk[1] not in names):
            return f"ARM code {member} is not the non-virtual thunk of a function in its section"
    return library_section_error(rows, functions, anchors, [member[:2] for member in members], key)


def static_owner(name):
    """got-tools-v3.7.16: `_Z<f>` for the function-local static `_ZZ<f>E<length><identifier>`, else
    None. A static with a discriminator (`..._0`) has no owner here."""
    found = [match for match in re.finditer(r"E(\d+)", name)
             if re.fullmatch(r"[A-Za-z_]\w*", name[match.end():]) and len(name) - match.end() == int(match[1])]
    if not name.startswith("_ZZ") or len(found) != 1 or found[0].start() < 4:
        return None
    return "_Z" + name[3:found[0].start()]


def open_extra_error(name, symbols, rows, selected, key):
    """got-tools-v3.7.17: why *name* cannot be an open extra of TU *key*, or None. It is one retail
    function with a tu.tsv row of that name and size in the TU, and no unit selects it: *selected* holds
    the name and the even address of every selection of every unit."""
    matches = symbols.get(name, [])
    if len(matches) != 1 or matches[0][0] != ".text" or matches[0][3] != STT_FUNC:
        return "it is not one retail function"
    _, value, size, _ = matches[0]
    found, reason = code_tu(rows, value)
    if found != key:
        return reason or f"it belongs to {found[0]}#{found[1]}"
    row = rows[value & ~1]
    if int(row["size"]) != size or row["symbol"] != name:
        return "its config/tu.tsv row has another size or symbol"
    if name in selected or value & ~1 in selected:
        return "a unit selects it"
    return None


def read_bss_locals(path):
    """got-tools-v3.7.16: sorted (address, size, file symbol index) of the LOCAL symbols of .bss."""
    with open(path, encoding="utf-8", newline="") as handle:
        return sorted((int(row["value"], 16), int(row["size"]), row["preceding_local_file"])
                      for row in csv.DictReader(handle, delimiter="\t")
                      if row["binding"] == "0" and row["section"] == ".bss" and row["type"] in ("0", "1", "2"))


def weak_static_error(name, selections, symbols, rows, ranges, bss_locals, key):
    """got-tools-v3.7.16: why the retail WEAK static *name* is not one that TU *key*'s object may have
    supplied, or None.

    tu-data.tsv gives a run to the object of the last local symbol before it, up to the next local
    symbol. A WEAK static in its own COMDAT section has no local symbol, so past the run owner's last
    one the table only says "this object or a later one, before the next owner". The linker keeps the
    first copy in link order. The evidence is:
    - *name* is a static of a function `_Z<f>` that the unit selects, and a mapping symbol of the unit
      TU marks that function's own start (`anchor:start` in tu.tsv). The object that supplied the
      function references its static, so it emitted it too; the kept copy is its own or an earlier one.
    - The run belongs to an object linked before the unit TU and the next run to one linked after it.
    - No local symbol of any object lies in the run from *name* on, or covers it, so none proves an
      owner.
    An earlier object in the run could have emitted the static only if its code used it; the live
    check (got_generic.check_retail_static_uses) shows that nothing in retail but `_Z<f>` does."""
    found = symbols.get(name, ())
    if len(found) != 1 or found[0][0] != ".bss" or found[0][3] != STT_OBJECT or found[0][2] < 1:
        return "it is not one sized .bss object"
    _, value, size, _ = found[0]
    owner = static_owner(name)
    if owner is None or owner not in selections:
        return "it is not a static of a function that the unit selects"
    start = int(selections[owner]["address"], 16) & ~1
    row = rows.get(start)
    if (row is None or (row["tu"], row["file_symbol_index"]) != key
            or not row["evidence"].startswith(f"anchor:start@{start:#x}[")):
        return f"no mapping symbol of the unit TU marks the start of {owner}"
    runs = sorted((item for item in ranges if item.section == ".bss"), key=lambda item: item.start)
    inside = [i for i, item in enumerate(runs) if item.start <= value and value + size <= item.end]
    if len(inside) != 1 or inside[0] + 1 == len(runs):
        return "it does not lie in one .bss run with another after it"
    run, following = runs[inside[0]], runs[inside[0] + 1]
    if (run.tu, run.file_symbol_index) == key:
        return "it lies in the unit TU's own run: a plain extra definition is enough"
    if not run.tu or not following.tu:
        return "a .bss run beside it has several owners"
    if not int(run.file_symbol_index) < int(key[1]) < int(following.file_symbol_index):
        return f"the unit TU is not linked between {run.tu} and {following.tu}"
    if bss_locals is None or any(a + max(s, 1) > value and a < run.end for a, s, _ in bss_locals):
        return "a local symbol of another object lies at or after it in the run"
    return None


def read_list(text):
    return [line.strip() for line in text.splitlines() if line.strip() and not line.lstrip().startswith("#")]


def code_tu(rows, address):
    row = rows.get(address & ~1)
    if row is None:
        return None, f"{address & ~1:#x} is not a game function in config/tu.tsv"
    if not row["tu"]:
        return None, f"{address & ~1:#x} is unresolved in config/tu.tsv"
    return (row["tu"], row["file_symbol_index"]), ""


def initializer_error(rows, name, address, key):
    """got-tools-v3.7.11: why the selection *name* at *address* is not the one static initializer of
    TU *key*, or None. The tu.tsv row must carry exactly that retail symbol, be anchored by its own
    source-file marker (not by neighbours) and be the TU's only `_GLOBAL__I_` row."""
    row = rows.get(address & ~1)
    if row is None or (row["tu"], row["file_symbol_index"]) != key:
        return None  # already reported by the selection rule
    if row["symbol"] != name:
        return f"config/tu.tsv names {row['symbol']} at {address & ~1:#x}"
    if not row["evidence"].split(";")[0].endswith(f",{name}]={key[0]}#{key[1]}"):
        return f"{address & ~1:#x} is not anchored by the TU's own source-file marker in config/tu.tsv"
    if sum(1 for other in rows.values() if (other["tu"], other["file_symbol_index"]) == key
           and other.get("symbol", "").startswith(INITIALIZER_PREFIX)) != 1:
        return "the TU has several static initializers in config/tu.tsv"
    return None


def foreign_location_error(rows, ranges, section, value, size, kind, key, anchors):
    """got-tools-v3.7.6: why a retail copy is not foreign to TU *key*, or None. Code must be a
    resolved tu.tsv row of another TU, or not a game function at all (a library copy); data must
    not touch the TU's own runs of its section (another TU's or an unowned run is fine).
    got-tools-v3.7.15: a library copy whose start is marked by the unit TU's local symbols alone
    (*anchors*, see text_anchors) came from the unit's own object, so it is not foreign."""
    if kind == STT_FUNC:
        row = rows.get(value & ~1)
        if row is None:
            if anchors.get(value & ~1, (set(), set()))[0] == {key[1]}:
                return "the unit TU's object supplied this library function: declare it in library_comdats"
            return None
        if not row["tu"]:
            return f"{value & ~1:#x} is unresolved in config/tu.tsv"
        return "it lies in the unit TU" if (row["tu"], row["file_symbol_index"]) == key else None
    own = [item for item in ranges if item.section == section and (item.tu, item.file_symbol_index) == key
           and item.start < value + max(size, 1) and value < item.end]
    return "it lies in the unit TU" if own else None


def structor_siblings(name):
    from .got_generic import structor_siblings as siblings
    return siblings(name)


def selected_sibling(name, selected):
    """got-tools-v3.7.7: the selected D1/C1 of a discarded D2/C2, or None."""
    from .got_generic import discarded_sibling
    try:
        sibling = discarded_sibling(name, set(selected))
    except ValueError:
        return None
    return sibling if sibling in selected else None


def check_shrink(current, previous, label):
    """Entries added since the previous committed list (None: the list is new)."""
    if previous is None:
        return []
    added = sorted(set(current) - set(previous))
    return [f"{label} may only shrink; added: {', '.join(added[:10])}"] if added else []


def parse_coexist(lines):
    """got-tools-v3.7.6: tu-profile-units.txt lines `unit<TAB>kind<TAB>reason` -> ({unit: kind},
    errors). kind is "profile" (reason "profile") or "residual" (a nonempty reason)."""
    kinds, errors = {}, []
    for line in lines:
        fields = line.split("\t")
        if (len(fields) != 3 or fields[1] not in COEXIST_KINDS or not fields[2].strip()
                or (fields[1] == "profile") != (fields[2] == "profile")):
            errors.append(f"{PROFILE_LIST}: malformed line {line!r} (want unit<TAB>profile<TAB>profile "
                          "or unit<TAB>residual<TAB>reason)")
            continue
        if fields[0] in kinds:
            errors.append(f"{PROFILE_LIST} lists a unit more than once: {fields[0]}")
        kinds[fields[0]] = fields[1]
    return kinds, errors


def check_profile_units(units, profile_units, legacy, rows=None):
    """got-tools-v3.7.6: each listed unit exists, stays legacy, and no TU unit selects one of its
    symbols or addresses. A "profile" unit keeps a bespoke mode. A "residual" unit is in default or
    miami_got_generic_v1 mode; why it cannot join its TU unit (flags the TU cannot take, a thunk
    whose target is unmatched, ...) is the reviewed reason column, fixed by the seed."""
    if not isinstance(profile_units, dict):
        profile_units = {unit: "profile" for unit in profile_units}
    errors = []
    selected = {}
    for unit, spec in units.items():
        if "tu" in spec:
            for name, entry in spec["symbols"].items():
                selected[name] = unit
                selected[int(entry["address"], 16) & ~1] = unit
    for unit in sorted(profile_units):
        spec = units.get(unit)
        if spec is None:
            errors.append(f"{unit}: listed on {PROFILE_LIST} but not a configured unit")
            continue
        mode = spec.get("verification_mode", "default")
        if "tu" in spec or unit not in legacy:
            errors.append(f"{unit}: a unit on {PROFILE_LIST} must stay a legacy unit on {LEGACY_LIST}")
        if profile_units[unit] == "profile" and mode in PLAIN_MODES:
            errors.append(f"{unit}: a unit on {PROFILE_LIST} must keep a bespoke verification mode, not {mode}")
        if profile_units[unit] == "residual":
            if mode not in RESIDUAL_MODES:
                errors.append(f"{unit}: a residual unit on {PROFILE_LIST} must use a mode in "
                              f"{', '.join(RESIDUAL_MODES)}, not {mode}")
        for name, entry in spec["symbols"].items():
            owner = selected.get(name) or selected.get(int(entry["address"], 16) & ~1)
            if owner is not None:
                errors.append(f"{unit}: profile selection {name} is also selected by TU unit {owner}")
    return errors


def check_units(units, rows, ranges, symbols, legacy, exceptions, read_source, profile_units=frozenset(),
                local_clones=None, functions=None, anchors=None, bss_locals=None):
    """All per-unit TU rules; returns error strings."""
    from .got_generic import discarded_twin
    from .tu_layout import data_tu

    errors = []
    owners = {}
    tu_units = {}
    data_only = {}
    selected = {item for spec in units.values() for name, entry in spec["symbols"].items()
                for item in (name, int(entry["address"], 0) & ~1)}
    for unit, spec in sorted(units.items()):
        try:
            key = unit_tu(spec)
        except ValueError as error:
            errors.append(f"{unit}: {error}")
            continue
        if key is None:
            # got-tools-v3.8.1: a retail file that kept only data has no function row to anchor a TU
            # unit. Its unit selects data and is named after a file without functions.
            source = PurePosixPath(spec["source"]).name
            if (spec["symbols"] and all(entry["kind"] == "data" for entry in spec["symbols"].values())
                    and all(row["tu"] != source for row in rows.values())
                    and all(any(item.tu == source and item.start <= int(entry["address"], 0) < item.end
                                for item in ranges) for entry in spec["symbols"].values())):
                if data_only.setdefault(source, unit) != unit:
                    errors.append(f"{unit}: {source} already has the unit {data_only[source]}")
                continue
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
            if name.startswith(INITIALIZER_PREFIX):
                problem = initializer_error(rows, name, int(entry["address"], 16), key)
                if problem:
                    errors.append(f"{unit}: static initializer {name}: {problem}")
        for name in spec.get("extra_definitions", []):
            matches = symbols.get(name, [])
            if len(matches) != 1:
                expect(None, f"{len(matches)} retail globals carry this name", f"extra {name}",
                       (unit, name) in exceptions)
                continue
            section, value, size, kind = matches[0]
            if name in spec.get("library_comdats", {}):
                # v3.7.14: never waived by the exception list.
                problem = library_comdat_error(name, spec["library_comdats"], symbols, rows, functions or {},
                                               anchors or {}, key)
                if problem:
                    errors.append(f"{unit}: library COMDAT {name} must be a library function kept from the "
                                  f"unit TU ({problem})")
                continue
            if name in spec.get("weak_statics", []):
                # v3.7.16: never waived by the exception list.
                problem = weak_static_error(name, spec["symbols"], symbols, rows, ranges, bss_locals, key)
                if problem:
                    errors.append(f"{unit}: weak static {name} must be one that the unit TU supplied ({problem})")
                continue
            if kind == STT_FUNC:
                found, reason = code_tu(rows, value)
            else:
                found, reason = data_tu(ranges, section, value, size)
            if name in spec.get("foreign_comdats", {}):
                # v3.7.6: a WEAK COMDAT copy the linker kept from another TU (or a library
                # copy outside the game rows); never waived by the exception list.
                problem = foreign_location_error(rows, ranges, retail_section(section), value, size, kind, key,
                                                 anchors or {})
                if problem:
                    errors.append(f"{unit}: foreign COMDAT {name} must lie outside the unit TU ({problem})")
                continue
            expect(found, reason, f"extra {name}", (unit, name) in exceptions)
        for name in spec.get("open_extras", {}):
            # v3.7.17: never waived by the exception list.
            problem = open_extra_error(name, symbols, rows, selected, key)
            if problem:
                errors.append(f"{unit}: open extra {name} must be an unselected game function of the unit TU "
                              f"({problem})")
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
            if found is None and int(entry["address"], 16) & ~1 not in rows and local_clones is not None:
                # v3.7.6 (F): a stand-in for a LOCAL `.clone.N` inside the unit TU; uncredited.
                problem = clone_location_error(rows, local_clones, entry.get("retail_name", ""),
                                               int(entry["address"], 16), key)
                if problem is None:
                    continue
                reason = f"{reason}; {problem}"
            expect(found, reason, f"local extra {name}", (unit, name) in exceptions)
        for name in spec.get("discarded_definitions", []):
            twin = discarded_twin(name, spec["symbols"])
            if twin is None:
                # got-tools-v3.7.7: a base-object variant (D2/C2) GCC emits beside its selected
                # complete-object sibling (D1/C1), absent from retail (got_generic proves the
                # absence and the sibling); attributed through the sibling's tu.tsv row.
                twin = selected_sibling(name, spec["symbols"])
                if twin is None and selected_sibling(name, spec.get("foreign_comdats", {})):
                    # got-tools-v3.7.8: the D1 is a foreign COMDAT (split-TU destructor family);
                    # the D2 is attributed through the unit's selected D0 of the same class.
                    twin = next(iter(sorted(structor_siblings(name) & set(spec["symbols"]))), None)
                if twin is None or name in symbols:
                    expect(None, "no selected C2/D2 twin or D1/C1 sibling (or it exists in retail)",
                           f"discarded {name}", (unit, name) in exceptions)
                    continue
            found, reason = code_tu(rows, int(spec["symbols"][twin]["address"], 16))
            expect(found, reason, f"discarded {name} (twin {twin})", (unit, name) in exceptions)
        for key_name in ("local_rodata", "jump_tables", "local_data"):
            for section, entry in spec.get(key_name, {}).items():
                if MERGED_SECTION.match(section):
                    continue
                if key_name == "local_rodata" and entry.get("merged_foreign"):
                    # v3.7.6: a string pooled into another TU's or an unowned .rodata run;
                    # never inside the unit's own TU runs (got_generic checks the rest live).
                    if foreign_location_error(rows, ranges, ".rodata", int(entry["address"], 16),
                                              entry["size"], STT_OBJECT, key, {}):
                        errors.append(f"{unit}: merged_foreign {section} lies in the unit's own TU .rodata")
                    continue
                found, reason = data_tu(ranges, retail_section(section), int(entry["address"], 16), entry["size"])
                expect(found, reason, f"{key_name} {section}", (unit, section) in exceptions)
    for key, names in tu_units.items():
        if len(names) > 1:
            errors.append(f"TU {key[0]}#{key[1]} has several units: {', '.join(names)}")
        for unit in names:
            owners[key] = unit
    errors += check_profile_units(units, profile_units, legacy, rows)
    for unit, spec in sorted(units.items()):
        if "tu" in spec or unit in profile_units:
            continue  # v3.7.6: a listed bespoke-profile unit may coexist with its TU unit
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


def residual_growth_errors(line, config, base_config, base_lines, rows):
    """got-tools-v3.7.7: why the coexist line *line*, new against the base, may not be added, or
    None. A line may be added only as `unit<TAB>residual<TAB>reason`, for a unit that
    - is not on the base list at all (not even with another kind or reason),
    - exists on the base config as a legacy unit with exactly the same selections (names and
      addresses), and is still a legacy unit with those selections here,
    - whose selections all lie, per config/tu.tsv, in one TU, and
    - that TU's TU unit is added by this change: it exists here and no unit of the base config
      has that "tu" key.
    Nothing else can add a line; a profile line is never added after the seed."""
    fields = line.split("\t")
    if len(fields) != 3 or fields[1] != "residual":
        return "only a residual line can be added after the seed"
    unit = fields[0]
    if any(old.split("\t")[0] == unit for old in base_lines):
        return f"{unit} is already on the base list"
    base_units, units = (base_config or {}).get("units", {}), config.get("units", {})
    old, new = base_units.get(unit), units.get(unit)
    if old is None or new is None or "tu" in old or "tu" in new:
        return f"{unit} must be a legacy unit both on the base and here"
    selections = lambda spec: {n: int(e["address"], 16) & ~1 for n, e in spec.get("symbols", {}).items()}
    if not selections(old) or selections(old) != selections(new):
        return f"{unit} must keep exactly its base selections"
    keys = {(rows[a]["tu"], rows[a]["file_symbol_index"]) if a in rows and rows[a]["tu"] else None
            for a in selections(new).values()}
    if len(keys) != 1 or None in keys:
        return f"{unit}'s selections do not lie in one resolved TU in config/tu.tsv"
    key = keys.pop()
    if not any(unit_tu(spec) == key for spec in units.values() if "tu" in spec):
        return f"no TU unit for {key[0]}#{key[1]} exists in this change"
    if any(unit_tu(spec) == key for spec in base_units.values() if "tu" in spec):
        return f"the TU unit for {key[0]}#{key[1]} already exists on the base; a residual is added only with it"
    return None


def residual_growth_check(root, config, base_ref):
    """The residual_growth callable of check_lists_against_base for the repository at *root*."""
    base_text = previous_text(root, "config/android-arm.json", base_ref)
    base_config = json.loads(base_text) if base_text is not None else None
    tu_rows = read_tu_rows(Path(root) / "config/tu.tsv")
    return lambda line, base_lines: residual_growth_errors(line, config, base_config, base_lines, tu_rows)


def profile_list_errors(root, config, lines, base_ref):
    """got-tools-v3.7.7.1: the committed coexist list checked by the rules, not compared with the
    seed. Lines may leave PROFILE_SEED (guard retirement); a line outside the seed must be a
    residual line, and the list must pass the shrink-or-residual-growth check against *base_ref*."""
    _, errors = parse_coexist(lines)
    for line in sorted(set(lines) - PROFILE_SEED):
        fields = line.split("\t")
        if len(fields) != 3 or fields[1] != "residual":
            errors.append(f"{PROFILE_LIST}: {fields[0]}: only a residual line may be added beyond the seed")
    return errors + check_lists_against_base(root, base_ref, False, {PROFILE_LIST: lines},
                                             residual_growth_check(root, config, base_ref))


def check_lists_against_base(root, base_ref, bootstrap, current, residual_growth=None):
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
        present = sorted(path for path, text in previous.items() if text is not None and path != PROFILE_LIST)
        return ([f"TU_BOOTSTRAP is only for the commit that first creates the lists; {', '.join(present)} "
                 f"already exist at {base_ref}"] if present else [])
    errors = []
    for path, entries in current.items():
        if path == PROFILE_LIST and residual_growth is not None:
            # v3.7.7: a residual line may be added together with its TU unit (residual_growth_errors).
            base_lines = read_list(previous[path]) if previous[path] is not None else []
            known = set(base_lines) if previous[path] is not None else PROFILE_SEED
            kept = []
            for entry in entries:
                problem = residual_growth(entry, base_lines) if entry not in known else None
                if entry in known or problem is None:
                    continue
                kept.append(entry)
                errors.append(f"{path}: cannot add {entry.split(chr(9))[0]}: {problem}")
            entries = [e for e in entries if e in known or e in kept]
            if kept:
                continue
        if previous[path] is None and path == PROFILE_LIST:
            # v3.7.6: created after the other lists; its first version is bounded by the seed.
            extra = sorted(set(entries) - PROFILE_SEED)
            if extra:
                errors.append(f"{path} is new at this commit and may hold only PROFILE_SEED lines; "
                              f"not in the seed: {', '.join(e.split(chr(9))[0] for e in extra[:10])}")
        elif previous[path] is None:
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
    profile = read_list((root / PROFILE_LIST).read_text(encoding="utf-8"))
    coexist, problems = parse_coexist(profile)
    errors += problems
    errors += check_lists_against_base(root, base_ref, bootstrap,
                                       {LEGACY_LIST: legacy, EXCEPTION_LIST: exception_lines,
                                        PROFILE_LIST: profile},
                                       residual_growth_check(root, config, base_ref))
    exceptions = {tuple(line.split("\t", 1)) for line in exception_lines}
    errors += check_units(config["units"], read_tu_rows(root / "config/tu.tsv"),
                          read_data_ranges(root / "config/tu-data.tsv"), read_symbols(root / "config/symbols.tsv"),
                          set(legacy), exceptions,
                          lambda source: (root / source).read_text(encoding="utf-8"), coexist,
                          read_local_clones(root / "config/symbols.tsv"),
                          read_function_rows(root / "config/functions.tsv"),
                          read_text_anchors(root / "config/symbols.tsv"),
                          read_bss_locals(root / "config/symbols.tsv"))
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
