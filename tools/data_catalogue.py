"""Generate the data catalogue and its verified match and link status.

``config/data.tsv`` has one row per data object of the retail library: every sized data symbol,
every unnamed range between them (string literals and other anonymous constants), one row per
``.init_array`` entry and every ``.bss`` object. The format and the rules follow West Coast Hustle's
``tools/data_catalogue.py``; every address, owner and status is Miami's own. See docs/DATA.md.

``status``
    ``matched`` when every byte of the row is covered by input sections that a verification link
    placed at the retail address, which came from a unit's own compiled object and passed the
    relocation-aware comparison (``compare_piece``). ``.bss`` rows have no stored bytes: they are
    ``matched`` when a compiled ``NOBITS`` section occupies their retail range.
``link``
    ``linked`` when the row is matched and no unit of the owning source still imports the row: an
    undefined symbol of the unit's compiled object that resolves into the row means that the
    unit's code uses the retail storage instead of a reconstructed definition.
``evidence``
    The verification units whose compiled objects supplied the bytes.

``config/data-units.tsv`` pins what each unit placed: a digest over its verified data pieces, their
bytes and relocations, and the data that it imports. CI builds every unit without the retail library,
recomputes these digests, and derives every ``matched`` and ``linked`` row from the pieces again.
"""

import bisect
from collections import Counter, defaultdict
import csv
from dataclasses import dataclass, field
import hashlib
from pathlib import Path
import re
import struct

from .attribution import AREA_BY_STEM, LIBRARY_BY_STEM, RULES, outer_scope, source_stem
from .elf import (SHN_ABS, SHN_UNDEF, SHT_NOBITS, SHT_REL, STB_LOCAL, STT_FILE, STT_FUNC,
                  STT_SECTION, ElfFile)
from .project import BUILD, CONFIG, ROOT
from .tu_layout import build_anchors, data_ranges

DATA_SECTIONS = (".rodata", ".init_array", ".data.rel.ro", ".data", ".bss")
HEADER = ("address", "size", "section", "kind", "align", "source_file", "origin", "area", "relocs",
          "status", "link", "evidence", "symbol", "aliases")
R_ARM_ABS32, R_ARM_REL32, R_ARM_RELATIVE, R_ARM_TARGET1, R_ARM_PREL31 = 2, 3, 23, 38, 42
# Compiled relocations that become a retail dynamic relocation, and those the static link resolves.
DYNAMIC_TYPES = {R_ARM_ABS32, R_ARM_TARGET1}
STATIC_TYPES = {R_ARM_REL32, R_ARM_PREL31}
# Zero runs shorter than this before an aligned object are padding.
MAX_PADDING = 8
DATA_TABLE = "config/data.tsv"
UNIT_TABLE = "config/data-units.tsv"
UNIT_HEADER = ("unit", "source_file", "pieces", "bytes", "bss_bytes", "imports", "sha256")
VAGUE_KINDS = {"guard", "vtable", "vtt", "typeinfo", "typeinfo_name"}


@dataclass
class DataItem:
    address: int
    size: int
    section: str
    kind: str
    owner: str
    symbol: str = "-"
    aliases: list = field(default_factory=list)
    origin: str = "-"
    area: str = "-"
    relocs: str = "-"
    status: str = "pending"
    link: str = "unlinked"
    evidence: list = field(default_factory=list)
    zero_tail: int = 0          # trailing zero bytes of the retail row (all of it for .bss)
    forced_origin: str = ""     # origin decided by the code that uses the row

    @property
    def end(self):
        return self.address + self.size

    @property
    def counted(self):
        return self.status != "excluded"


def address_alignment(address):
    return next((align for align in (8, 4, 2) if address % align == 0), 1)


def name_kind(name):
    for prefix, kind in (("_ZTV", "vtable"), ("_ZTC", "vtable"), ("_ZTI", "typeinfo"),
                         ("_ZTS", "typeinfo_name"), ("_ZTT", "vtt"), ("_ZGV", "guard")):
        if name.startswith(prefix):
            return kind
    return "object"


def anonymous_kind(data):
    """``string`` for NUL-terminated printable text, ``literal`` otherwise."""
    text = data.rstrip(b"\0")
    if text and data.endswith(b"\0") and all(32 <= c < 127 or c in (9, 10, 13, 0) for c in text):
        return "string"
    return "literal"


def join_wide_characters(data, chunks):
    """Join the characters of 4-byte wide strings: L"ab" is one string, not "a" and "b".

    A character is one printable byte and three NULs. The last one also holds the terminator, so its
    chunk has 8 bytes. A lone 8-byte chunk is a wide string of one character or a short string; both
    are one row already.
    """
    joined, run = [], None
    for begin, end in chunks:
        character = begin % 4 == 0 and 32 <= data[begin] < 127 and not any(data[begin + 1:end])
        if character and end - begin == 4:
            run = begin if run is None else run
            continue
        if run is not None:
            if character and end - begin == 8:
                begin = run
            else:
                joined += [(at, at + 4) for at in range(run, begin, 4)]
        run = None
        joined.append((begin, end))
    if run is not None:
        joined += [(at, at + 4) for at in range(run, len(data), 4)]
    return joined


def split_anonymous(data):
    """Split an unnamed range into (start, end, kind) string literals and binary literals.

    A chunk ends after a run of NULs that is followed by more data. Each NUL-terminated string is a
    row of its own with its alignment padding; adjacent binary chunks stay together.
    """
    chunks, start, index = [], 0, 0
    while index < len(data):
        if data[index]:
            index += 1
            continue
        end = index
        while end < len(data) and not data[end]:
            end += 1
        if end < len(data):
            chunks.append((start, end))
            start = end
        index = end
    chunks.append((start, len(data)))
    chunks = join_wide_characters(data, chunks)
    rows = []
    for begin, end in chunks:
        piece = data[begin:end]
        text_end = len(piece.rstrip(b"\0"))
        cut = text_end
        while cut and 32 <= piece[cut - 1] < 127:
            cut -= 1
        parts = [(begin, end)]
        if (anonymous_kind(piece) == "literal" and text_end - cut >= 4 and cut
                and text_end < len(piece) and (begin + cut) % 4 == 0):
            parts = [(begin, begin + cut), (begin + cut, end)]
        for lo, hi in parts:
            kind = anonymous_kind(data[lo:hi])
            if kind == "literal" and rows and rows[-1][2] == "literal":
                rows[-1] = (rows[-1][0], hi, "literal")
            else:
                rows.append((lo, hi, kind))
    return rows


def retail_relocations(elf):
    """Retail dynamic relocations: address -> (type, symbol name or '')."""
    dynsym = [s for s in elf.symbols if s.table == ".dynsym"]
    section = elf.section(".rel.dyn")
    result = {}
    for offset in range(section.sh_offset, section.sh_offset + section.sh_size, 8):
        location, info = struct.unpack_from("<II", elf.data, offset)
        index = info >> 8
        result[location] = (info & 0xFF, dynsym[index].name if 0 < index < len(dynsym) else "")
    return result


def read_rows(path):
    with (ROOT / path).open(encoding="utf-8", newline="") as stream:
        return list(csv.DictReader(stream, delimiter="\t"))


class Layout:
    """Retail translation units: their data runs, functions, origin and gameplay area."""

    def __init__(self, elf):
        self.runs = sorted(data_ranges(elf), key=lambda item: item.start)
        self.starts = [item.start for item in self.runs]
        symtab = [s for s in elf.symbols if s.table == ".symtab"]
        self.files, sections = build_anchors(symtab)
        text = elf.sections.index(elf.section(".text"))
        self.code_addresses, self.code_anchors = sections[text]
        game = {int(row["address"], 16): row["tu"] for row in read_rows("config/tu.tsv")}
        self.functions = {}     # address -> (size, source, origin, area)
        areas, libraries = defaultdict(Counter), defaultdict(Counter)
        for row in read_rows("config/functions.tsv"):
            start = int(row["address"], 16)
            source = game.get(start) or self.code_owner(start)
            self.functions[start] = (int(row["size"]), source, row["origin"], row["area"])
            if row["origin"] == "game" and start in game and source:
                areas[source][row["area"]] += 1
            elif source and row["origin"] != "game":
                libraries[source][row["origin"]] += 1
        # A file whose functions all belong to libraries is a file of the library with most of them.
        self.library = {name: min(counts.items(), key=lambda item: (-item[1], item[0]))[0]
                        for name, counts in libraries.items() if name not in areas}
        # A file that compiled any game function is a game translation unit.
        self.area = {name: min(counts.items(), key=lambda item: (-item[1], item[0]))[0]
                     for name, counts in areas.items()}
        for file in self.files:
            area = AREA_BY_STEM.get(source_stem(file.name))
            # A file name alone never makes a file whose functions are all library code a game file.
            if area and file.name not in self.library:
                self.area.setdefault(file.name, area)

    def code_owner(self, address):
        index = bisect.bisect_right(self.code_addresses, address) - 1
        if index < 0:
            return ""
        anchor = self.code_anchors[index]
        owners = (anchor.code_owners or anchor.owners) if anchor.address == address else anchor.owners
        return self.files[next(iter(owners))].name if len(owners) == 1 else ""

    def data_owner(self, address):
        index = bisect.bisect_right(self.starts, address) - 1
        return self.runs[index].tu if index >= 0 and address < self.runs[index].end else ""

    def origin(self, source):
        if source in self.area:
            return "game"
        return LIBRARY_BY_STEM.get(source_stem(source)) or self.library.get(source, "unresolved")


def entity(name):
    """The mangled entity that a vtable, typeinfo, guard or local-static name belongs to."""
    for prefix in ("_ZGVZ", "_ZTV", "_ZTC", "_ZTI", "_ZTS", "_ZTT", "_ZGV", "_ZZ"):
        if name.startswith(prefix):
            return "_Z" + name[len(prefix):]
    return name


def library_of(name):
    """The library that a symbol name proves, or None. A class template of a library is library data."""
    scope = outer_scope(entity(name)) or name
    component = RULES["library_scopes"].get(scope)
    return component or next((library for prefix, library in RULES["library_c_prefixes"].items()
                              if scope.startswith(prefix)), None)


def reassign_by_reference(elf, items, layout, relocations):
    """Settle unnamed .rodata rows of game files by the code and the tables that reference them.

    PIC code reaches a literal through a GOT-relative word in its literal pool, pointer tables
    through R_ARM_RELATIVE. A row that a single other source uses is that source's literal. A row
    that only library code uses is library data.
    """
    got, text = elf.section(".got"), elf.section(".text")
    rows = [i for i in items if i.symbol == "-" and i.section == ".rodata" and i.kind != "padding"]
    starts = [i.address for i in rows]
    references, inner = defaultdict(set), defaultdict(set)

    def refer(target, tag):
        index = bisect.bisect_right(starts, target) - 1
        if index >= 0 and target < rows[index].end:
            (references if target == starts[index] else inner)[index].add(tag)

    for start, (size, source, origin, _) in layout.functions.items():
        for address in range(start + 3 & ~3, start + size - 3, 4):
            word, = struct.unpack_from("<I", elf.data, text.file_offset(address))
            refer((got.sh_addr + word) & 0xFFFFFFFF, (source, origin))
    item_starts = [i.address for i in items]
    for address, (kind, _) in relocations.items():
        holder = bisect.bisect_right(item_starts, address) - 1
        if kind != R_ARM_RELATIVE or holder < 0 or address >= items[holder].end:
            continue
        row = items[holder]
        origin = (library_of(row.symbol) if row.symbol != "-" else None) or layout.origin(row.owner)
        refer(struct.unpack("<I", elf.read_at(address, 4))[0], (row.owner, origin))
    # A word that points inside a row is either the tail of a merged string or an integer that only
    # looks like a pointer (a bit mask, for example), so it counts only when nothing uses the start.
    for index, tags in inner.items():
        references.setdefault(index, tags)
    for index, tags in references.items():
        origins = [origin for _, origin in tags]
        if all(origin not in ("game", "unresolved") for origin in origins):
            rows[index].forced_origin = max(sorted(set(origins)), key=origins.count)
        elif "game" in origins:
            # A constant that game code reads is game data even behind a library file's last anchor.
            sources = sorted({source for source, origin in tags if origin == "game" and source})
            if rows[index].owner not in sources:
                if len(sources) == 1:
                    rows[index].owner = sources[0]
                elif layout.origin(rows[index].owner) != "game" and sources:
                    rows[index].owner = sources[0]


def named_ranges(elf, section):
    """Outermost sized data symbols of a section: (start, size) -> names, nested ones as alias+offset."""
    lo, hi = section.sh_addr, section.sh_addr + section.sh_size
    named = defaultdict(list)
    for symbol in elf.symbols:
        if (symbol.table == ".symtab" and symbol.st_size and lo <= symbol.st_value < hi
                and symbol.st_shndx not in (SHN_UNDEF, SHN_ABS)
                and symbol.st_type not in (STT_FUNC, STT_SECTION, STT_FILE)
                and not symbol.name.startswith("$")):
            named[(symbol.st_value, symbol.st_size)].append(symbol.name)
    outer = []
    for start, size in sorted(named, key=lambda item: (item[0], -item[1])):
        if outer and start < sum(outer[-1]):
            parent = outer[-1]
            if start + size > sum(parent):
                raise ValueError(f"partially overlapping data symbols at {start:#x}")
            named[parent].extend(f"{n}+{start - parent[0]:#x}" for n in named[(start, size)])
            continue
        outer.append((start, size))
    return [(start, size, sorted(set(named[(start, size)]), key=lambda n: ("+" in n, n)))
            for start, size in outer]


def section_items(elf, section, layout):
    lo, hi = section.sh_addr, section.sh_addr + section.sh_size
    name, nobits = section.name, section.sh_type == SHT_NOBITS
    items = []
    if name == ".init_array":
        starts = {s.st_value: s.name for s in elf.functions(".symtab")}
        for address in range(lo, hi, 4):
            target, = struct.unpack("<I", elf.read_at(address, 4))
            _, source, _, _ = layout.functions.get(target & ~1, (0, "", "", ""))
            items.append(DataItem(address, 4, name, "init_array", source, starts.get(target, "-")))
        return items
    outer = named_ranges(elf, section)
    for start, size, names in outer:
        items.append(DataItem(start, size, name, "bss" if nobits else name_kind(names[0]),
                              layout.data_owner(start), names[0], names[1:]))
    # Unnamed ranges between them, split where the owning object changes.
    cuts = sorted({lo, hi} | {a for a in layout.starts if lo < a < hi}
                  | {s for s, _, _ in outer} | {s + z for s, z, _ in outer})
    object_starts = {s for s, _, _ in outer}
    covered = [(s, s + z) for s, z, _ in outer]
    for start, stop in zip(cuts, cuts[1:]):
        index = bisect.bisect_right(covered, (start, float("inf"))) - 1
        if index >= 0 and covered[index][0] <= start < covered[index][1]:
            continue
        owner = layout.data_owner(start)
        word_tail = stop - start < 4 and start % 4 and stop % 4 == 0
        if nobits:
            # Every unnamed 4-byte gap of retail's .bss ends at an 8-aligned object: it aligns that object.
            gap = stop - start < 8 and stop % 8 == 0 and stop in object_starts
            items.append(DataItem(start, stop - start, name, "padding" if word_tail or gap else "bss", owner))
            continue
        data = elf.read_at(start, stop - start)
        if not any(data) and (word_tail or stop - start < MAX_PADDING and stop in object_starts):
            items.append(DataItem(start, stop - start, name, "padding", owner))
            continue
        for offset, end, kind in split_anonymous(data):
            a, b = start + offset, start + end
            if not any(data[offset:end]) and b - a < 4 and a % 4 and b % 4 == 0:
                kind = "padding"
            # The word that aligns the next object to 8 bytes is not part of the last string.
            # A wide string's last character and its NUL are 4 bytes each.
            wide = b - a >= 12 and not any(data[offset + 1:offset + 4]) and data[offset + 4]
            text_end = a + len(data[offset:end].rstrip(b"\0")) + (7 if wide else 1)
            if kind == "string" and b in object_starts and b % 8 == 0 and b - (text_end + 3 & ~3) == 4:
                items += [DataItem(a, b - a - 4, name, kind, owner), DataItem(b - 4, 4, name, "padding", owner)]
                continue
            items.append(DataItem(a, b - a, name, kind, owner))
    return items


def collect_items(elf, layout=None):
    """Every catalogued data object of the retail library, with owner, origin and area."""
    layout = layout or Layout(elf)
    relocations = retail_relocations(elf)
    items = []
    for name in DATA_SECTIONS:
        items += section_items(elf, elf.section(name), layout)
    items.sort(key=lambda item: (item.address, item.size))
    # The scope of a class member names the file that defines it; it wins over the anchor.
    manifest = {file.name for file in layout.files}
    for item in items:
        if item.symbol != "-" and item.kind in ("object", "bss"):
            scope = outer_scope(entity(item.symbol))
            if scope and scope + ".cpp" in manifest:
                item.owner = scope + ".cpp"
    for item in items:
        if item.section == ".bss":
            item.zero_tail = item.size
        else:
            data = elf.read_at(item.address, item.size)
            item.zero_tail = len(data) - len(data.rstrip(b"\0"))
    reassign_by_reference(elf, items, layout, relocations)
    labels = {R_ARM_RELATIVE: "RELATIVE", R_ARM_ABS32: "ABS32"}
    for item in items:
        item.origin = item.forced_origin or layout.origin(item.owner)
        if item.origin == "game" and item.symbol != "-" and item.kind != "init_array":
            item.origin = library_of(item.symbol) or "game"
        item.area = layout.area.get(item.owner, "-") if item.origin == "game" else "-"
        kinds = Counter(relocations[a][0] for a in range(item.address, item.end) if a in relocations)
        item.relocs = ",".join(f"{labels.get(k, k)}:{n}" for k, n in sorted(kinds.items())) or "-"
        if item.kind == "padding" or item.origin != "game":
            item.status = item.link = "excluded"
    return items


# -- verification -----------------------------------------------------------

MAP_PIECE = re.compile(r"^ (?P<name>\.[^\s]+)\s*\n?\s+0x(?P<address>[0-9a-f]+)\s+0x(?P<size>[0-9a-f]+)"
                       r"\s+(?P<object>\S+\.o)$", re.M)


@dataclass
class Piece:
    unit: str
    name: str
    address: int
    size: int
    nobits: bool
    reason: str = ""
    sha256: str = ""        # of the linked bytes and the compiled relocations

    @property
    def verified(self):
        return not self.reason


def object_relocations(obj):
    """Compiled relocations by target section index: (offset, type, symbol name, addend)."""
    symbols = [s for s in obj.symbols if s.table == ".symtab"]
    result = defaultdict(list)
    for section in obj.sections:
        if section.sh_type != SHT_REL:
            continue
        target = obj.sections[section.sh_info]
        for offset in range(section.sh_offset, section.sh_offset + section.sh_size, 8):
            location, info = struct.unpack_from("<II", obj.data, offset)
            symbol = symbols[info >> 8]
            name = obj.sections[symbol.st_shndx].name if symbol.st_type == STT_SECTION else symbol.name
            addend = (0 if target.sh_type == SHT_NOBITS else
                      struct.unpack_from("<I", obj.data, target.sh_offset + location)[0])
            result[section.sh_info].append((location, info & 0xFF, name, addend))
    return result


def piece_digest(image, piece, relocs):
    """Digest of what retail comparison depends on, so that a build without retail can repeat it."""
    data = b"" if piece.nobits else image.read_at(piece.address, piece.size)
    # GCC names an initializer after its input path when the file defines no global first. The path
    # depends on the checkout; the linked word already pins the function.
    names = {name: "_GLOBAL__I_" if name.startswith("_GLOBAL__I_") else name for _, _, name, _ in relocs}
    rows = [f"{offset:x} {kind} {names[name] if kind in DYNAMIC_TYPES else '-'} {addend:x}"
            for offset, kind, name, addend in sorted(relocs)]
    return hashlib.sha256(data + b"\0" + "\n".join(rows).encode()).hexdigest()


def compare_piece(retail, image, piece, relocs, retail_relocs):
    """'' when the piece matches its retail range, else the first reason."""
    section = retail.section_for_address(piece.address)
    if section is None or piece.address + piece.size > section.sh_addr + section.sh_size:
        return "outside a retail section"
    if piece.nobits != (section.sh_type == SHT_NOBITS):
        return "storage class differs from retail"
    if piece.nobits:
        return ""
    expected = retail.read_at(piece.address, piece.size)
    actual = image.read_at(piece.address, piece.size)
    compiled = {}
    for offset, kind, name, addend in relocs:
        if kind in STATIC_TYPES:
            continue
        if kind not in DYNAMIC_TYPES:
            return f"unsupported data relocation type {kind} at +{offset:#x}"
        compiled[piece.address + offset] = (name, addend)
    skip = set()
    for address in range(piece.address, piece.address + piece.size):
        if address not in retail_relocs:
            continue
        kind, name = retail_relocs[address]
        if address not in compiled:
            return f"retail relocation at {address:#x} has no compiled relocation"
        if kind == R_ARM_ABS32:
            compiled_name, addend = compiled[address]
            retail_addend, = struct.unpack_from("<I", expected, address - piece.address)
            if compiled_name != name or addend != retail_addend:
                return (f"ABS32 at {address:#x} refers to {compiled_name}+{addend}, "
                        f"retail {name}+{retail_addend}")
            skip.update(range(address, address + 4))
        elif kind != R_ARM_RELATIVE:
            return f"unsupported retail relocation type {kind} at {address:#x}"
    for address in compiled:
        if address not in retail_relocs:
            return f"compiled relocation at {address:#x} has no retail relocation"
    for index in range(piece.size):
        if piece.address + index not in skip and expected[index] != actual[index]:
            return f"bytes differ at {piece.address + index:#x}"
    return ""


def unit_files(build_root, unit):
    """(image, compiled object, linker map) of a unit's verification link; the map can be missing."""
    base = Path(build_root) / "base"
    image, obj = base / f"{unit}.elf", base / f"{unit}.o"
    # All units share this folder, and tu-car is also the start of tu-car-bar.
    maps = sorted(base.glob(f"{unit}.*/**/*.map")) + sorted(base.glob(f"{unit}.map"))
    if not image.is_file() or not obj.is_file():
        raise FileNotFoundError(f"{unit} has no verification image; run python -m tools build")
    return image, obj, maps[0] if len(maps) == 1 else None


def retail_ranges(retail=None):
    """The retail address ranges of the data sections, from the image or from config/data.tsv."""
    if retail is not None:
        return [(s.sh_addr, s.sh_addr + s.sh_size) for s in map(retail.section, DATA_SECTIONS)]
    bounds = {}
    for row in read_rows(DATA_TABLE):
        start, end = int(row["address"], 16), int(row["address"], 16) + int(row["size"])
        low, high = bounds.get(row["section"], (start, end))
        bounds[row["section"]] = min(low, start), max(high, end)
    return sorted(bounds.values())


def unit_pieces(retail, unit, build_root, retail_relocs, ranges=None):
    """The unit's own input sections that its link placed in retail data, and its imports in data.

    Without *retail* the pieces are not compared; their digests must then equal the recorded ones."""
    image_path, obj_path, map_path = unit_files(build_root, unit)
    image, obj = ElfFile.load(str(image_path)), ElfFile.load(str(obj_path))
    ranges = ranges or retail_ranges(retail)
    inside = lambda address: any(lo <= address < hi for lo, hi in ranges)
    relocs = object_relocations(obj)
    by_name = defaultdict(list)
    for index, section in enumerate(obj.sections):
        if section.is_alloc:
            by_name[section.name].append(index)
    placed = []
    if map_path is not None:
        own = {"selected.o", obj_path.name}
        for match in MAP_PIECE.finditer(map_path.read_text(encoding="utf-8", errors="replace")):
            if match["object"].replace("\\", "/").rsplit("/", 1)[-1] in own:
                placed.append((match["name"], int(match["address"], 16), int(match["size"], 16)))
    else:
        # The plain links have one output section per input section, of the same name.
        placed = [(s.name, s.sh_addr, s.sh_size) for s in image.sections if s.is_alloc and s.name in by_name]
    pieces, seen = [], Counter()
    for name, address, size in placed:
        if not size or not inside(address):
            continue
        candidates = by_name.get(name, [])
        position = seen[name]
        seen[name] += 1
        if position >= len(candidates):
            raise ValueError(f"{unit}: {name} is placed more often than it was compiled")
        index = candidates[position]
        nobits = obj.sections[index].sh_type == SHT_NOBITS
        piece = Piece(unit, name, address, size, nobits)
        # Input sections that share a name are linked in object order.
        if retail is not None:
            piece.reason = compare_piece(retail, image, piece, relocs.get(index, []), retail_relocs)
        piece.sha256 = piece_digest(image, piece, relocs.get(index, []))
        pieces.append(piece)
    undefined = {s.name for s in obj.symbols if s.table == ".symtab" and s.st_shndx == SHN_UNDEF and s.name}
    # A binding to a retail local is a hidden absolute symbol, which the link makes local.
    values = {s.name: s.st_value for s in sorted((s for s in image.symbols if s.table == ".symtab"),
                                                 key=lambda s: s.st_bind != STB_LOCAL)}
    imports = sorted((values[name], name) for name in undefined if name in values and inside(values[name]))
    return pieces, imports


def unit_sources(units):
    """Verification unit -> the retail source file that it reconstructs."""
    return {unit: spec["tu"]["name"] if spec.get("tu") else Path(spec["source"]).name
            for unit, spec in units.items()}


def apply_verification(items, pieces, imports, sources, layout):
    """Set status, link, evidence and the ownership of matched unnamed rows from the pieces."""
    verified = sorted((p.address, p.address + p.size, p.unit) for p in pieces if p.verified)
    starts = [v[0] for v in verified]
    union = []
    for lo, hi, _ in verified:
        if union and lo <= union[-1][1]:
            union[-1][1] = max(union[-1][1], hi)
        else:
            union.append([lo, hi])
    union_starts = [u[0] for u in union]
    longest = max((hi - lo for lo, hi, _ in verified), default=0)
    for item in items:
        if not item.counted:
            continue
        cursor = item.address
        index = bisect.bisect_right(union_starts, cursor) - 1
        if index >= 0 and cursor < union[index][1]:
            cursor = min(item.end, union[index][1])
        # A short object can end in up to 3 bytes of zero padding to the next word.
        padded = (item.address < cursor < item.end and item.end - cursor <= item.zero_tail
                  and item.end - cursor < 4 and item.end % 4 == 0)
        if cursor >= item.end or padded:
            first = bisect.bisect_left(starts, item.address - longest)
            last = bisect.bisect_left(starts, item.end)
            item.status = "matched"
            item.evidence = sorted({unit for _, hi, unit in verified[first:last] if hi > item.address})
    by_source = defaultdict(list)
    for unit, source in sources.items():
        by_source[source].append(unit)
    for item in items:
        if item.status != "matched":
            continue
        owners = {sources[unit] for unit in item.evidence}
        if item.symbol == "-" and len(owners) == 1:
            source = next(iter(owners))
            if source != item.owner and source in layout.area:
                item.owner, item.area = source, layout.area[source]
        # Whichever objects use a vague-linkage object emit it, so its emitters decide.
        units = item.evidence if name_kind(item.symbol) in VAGUE_KINDS else by_source.get(item.owner, ())
        retail_backed = any(item.address <= value < item.end
                            for unit in units for value, _ in imports.get(unit, ()))
        item.link = "unlinked" if retail_backed else "linked"


def table(items):
    return [(f"{i.address:#x}", i.size, i.section, i.kind, address_alignment(i.address), i.owner or "-",
             i.origin, i.area, i.relocs, i.status, i.link, ",".join(i.evidence) or "-", i.symbol,
             ",".join(i.aliases) or "-") for i in items]


def unit_row(unit, source, pieces, imports):
    """The config/data-units.tsv row of a unit whose pieces are all verified."""
    lines = [f"{p.name} {p.address:x} {p.size:x} {int(p.nobits)} {p.sha256}"
             for p in sorted(pieces, key=lambda p: (p.address, p.name))]
    lines += [f"import {value:x} {name}" for value, name in imports]
    return (unit, source, len(pieces), sum(p.size for p in pieces if not p.nobits),
            sum(p.size for p in pieces if p.nobits), len(imports),
            hashlib.sha256("\n".join(lines).encode()).hexdigest())


def write_rows(path, header, rows):
    with (ROOT / path).open("w", encoding="utf-8", newline="") as stream:
        writer = csv.writer(stream, delimiter="\t", lineterminator="\n")
        writer.writerow(header)
        writer.writerows(rows)


def collect_units(retail=None, build_root=None):
    """Every unit's pieces and imports; *build_root* maps a unit to the directory of its build."""
    relocs = retail_relocations(retail) if retail is not None else {}
    ranges = retail_ranges(retail)
    return {unit: unit_pieces(retail, unit, build_root(unit) if build_root else BUILD, relocs, ranges)
            for unit in CONFIG["units"]}


def generate(retail, build_root=None):
    """(data.tsv rows, data-units.tsv rows) of the retail library and the finished unit builds."""
    units = collect_units(retail, build_root)
    rejected = [f"{p.unit}: {p.name} at {p.address:#x}: {p.reason}"
                for pieces, _ in units.values() for p in pieces if not p.verified]
    if rejected:
        raise ValueError("placed data differs from retail:\n" + "\n".join(rejected[:50]))
    layout, sources = Layout(retail), unit_sources(CONFIG["units"])
    items = collect_items(retail, layout)
    apply_verification(items, [p for pieces, _ in units.values() for p in pieces],
                       {unit: imports for unit, (_, imports) in units.items()}, sources, layout)
    return table(items), [unit_row(unit, sources[unit], *units[unit]) for unit in sorted(units)]


def check_generated(retail, build_root=None):
    """The committed tables equal the ones that the retail library and the current builds give."""
    for path, header, rows in zip((DATA_TABLE, UNIT_TABLE), (HEADER, UNIT_HEADER), generate(retail, build_root)):
        if [tuple(row.values()) for row in read_rows(path)] != [tuple(map(str, row)) for row in rows]:
            raise ValueError(f"{path} is stale; review it with python -m tools record")


def publish(retail, build_root=None):
    rows, units = generate(retail, build_root)
    write_rows(DATA_TABLE, HEADER, rows)
    write_rows(UNIT_TABLE, UNIT_HEADER, units)
    print(f"Published {DATA_TABLE} ({len(rows)} rows) and {UNIT_TABLE} ({len(units)} units)")
