"""Prove the exact semantically resolved, uncredited Statistics seed paths."""

from collections import Counter
import struct

from .elf import ET_REL
from .project import digest, relocations, select, symbol_bytes
from .statistics_constructor_context import check
from .statistics_constructor_link import file_segment, retail_branch

GLOBAL = 0xb00000
IMPORT = 0xb07d0c
STUB = 0xb081d0
STUB_END = 0xb09004
END = 0xb094c0
GOT = 0x673b88
MAP_NAMES = {"$a", "$d", "$t"}


def _word(raw, offset):
    return struct.unpack_from("<I", raw, offset)[0]


def _mapping_rows(elf, section):
    start, end = section.sh_addr, section.sh_addr + section.sh_size
    rows = [s for s in elf.defined_symbols(".symtab")
            if s.name.split(".", 1)[0] in MAP_NAMES
            and (s.st_shndx == section.index or (elf.e_type != ET_REL and start <= s.st_value < end))]
    check(all(s.name in MAP_NAMES and (s.st_size, s.st_info, s.st_other, s.st_shndx) == (0, 0, 0, section.index)
              and start <= s.st_value < end for s in rows), "Statistics noncanonical seed mapping symbol or ownership")
    return Counter((s.name, s.st_value) for s in rows)


def _verify_maps(elf, seeds, section):
    expected = Counter()
    for name, start in (("global-seed.o", GLOBAL), ("import-seed.o", IMPORT)):
        seed = seeds[name]
        raw = _mapping_rows(seed, seed.section(".text"))
        expected.update({(label, start + value): count for (label, value), count in raw.items()})
    for address in range(STUB, STUB_END, 12):
        expected.update((("$a", address), ("$d", address + 8)))
    check(_mapping_rows(elf, section) == expected, "Statistics complete seed ARM/Thumb/data mapping differs")


def _linked_global(elf, original, context):
    src = select(original, "seed_globals", 1, kind="code")
    linked = select(elf, src.name, GLOBAL | 1, kind="code")
    raw = symbol_bytes(original, src)
    body = symbol_bytes(elf, linked)
    check(len(raw) == len(body) == IMPORT - GLOBAL, "Statistics seed globals extent differs")
    sites = list(relocations(original))
    table = [s for s in original.symbols if s.table == ".symtab"]
    refs = {r["name"]: int(r["slot"], 16) for r in context["global_references"]}
    check(Counter(r.type_id for r in sites) == {25: 1, 26: len(refs)} and len(refs) == 3194,
          "Statistics original global seed relocation inventory differs")
    used = set()
    covered = set()
    for site in sites:
        off = site.location
        target = table[site.symbol_index]
        region = set(range(off, off + 4))
        check(not covered & region and off % 4 == 0 and site.addend is None and site.overlap_width == 4
              and site.target_section == src.st_shndx and site.symbol_table == ".symtab", "Statistics global seed role differs")
        covered.update(region)
        if site.type_id == 25:
            check(target.name == "_GLOBAL_OFFSET_TABLE_" and _word(body, off) == (GOT + _word(raw, off) - (GLOBAL + off)) & 0xffffffff,
                  "Statistics global seed GOTPC origin differs")
        else:
            name = target.name
            check(name in refs and name not in used and _word(raw, off) == 0
                  and GOT + _word(body, off) == refs[name], "Statistics global seed resolves to the wrong ordered slot")
            used.add(name)
    check(used == set(refs) and all(a == b for i, (a, b) in enumerate(zip(raw, body, strict=True)) if i not in covered),
          "Statistics global seed unrelocated byte or symbol coverage differs")
    return {"size": len(body), "sha256": digest(body), "named_global_slot_consumers": len(used)}


def _linked_import(elf, original, context):
    src = select(original, "seed_imports", 1, kind="code")
    linked = select(elf, src.name, IMPORT | 1, kind="code")
    raw = symbol_bytes(original, src)
    body = symbol_bytes(elf, linked)
    sites = list(relocations(original))
    table = [s for s in original.symbols if s.table == ".symtab"]
    check(len(raw) == len(body) == STUB - IMPORT and raw[:4] == body[:4] and raw[1216:] == body[1216:]
          and [r.location for r in sites] == list(range(4, 1216, 4)), "Statistics import seed layout differs")
    items = [s for s in elf.defined_symbols(".symtab") if STUB <= s.st_value < STUB_END]
    veneer_symbols = {s.name: s for s in items if s.is_func}
    maps = {(s.name, s.st_value) for s in items if not s.is_func}
    check(len(items) == 909 and len(veneer_symbols) == 303 and len(maps) == 606, "Statistics import veneer ownership differs")
    section_index = elf.section(".seeds").index
    check(all(s.st_shndx == section_index for s in items), "Statistics import veneer or mapping belongs to a different section")
    destinations = set()
    for r, pinned in zip(sites, context["plt_imports"], strict=True):
        off = r.location
        name = pinned["name"]
        check(r.type_id == 10 and r.addend is None and r.target_section == src.st_shndx and r.symbol_table == ".symtab"
              and table[r.symbol_index].name == name and raw[off:off + 4] == bytes.fromhex("fff7feff"),
              "Statistics original import call relocation differs")
        address = retail_branch(body, off, IMPORT + off, "blx")
        veneer = veneer_symbols["__" + name + "_from_thumb"]
        check((veneer.st_value, veneer.st_size, veneer.st_info, veneer.st_other) == (address, 12, 2, 0)
              and ("$a", address) in maps and ("$d", address + 8) in maps and address not in destinations,
              "Statistics linked import veneer symbol or mapping differs")
        ldr, branch, displacement = struct.unpack("<IIi", elf.read_at(address, 12))
        plt = address + 12 + displacement
        check((ldr, branch, plt) == (0xe59fc000, 0xe08ff00c, int(pinned["address"], 16))
              and digest(elf.read_at(plt, pinned["size"])) == pinned["sha256"], "Statistics import veneer reaches the wrong PLT entry")
        destinations.add(address)
    check(destinations == set(range(STUB, STUB_END, 12)), "Statistics import veneer region has unowned entries")
    return {"size": len(body), "sha256": digest(body), "complete_veneer_paths": len(destinations)}


def verify_linked_seeds(elf, seeds, context):
    section = elf.section(".seeds")
    check((section.sh_addr, section.sh_size, section.sh_flags, section.sh_type, section.sh_addralign) ==
          (GLOBAL, END - GLOBAL, 6, 1, 8) and elf.read_at(STUB_END, END - STUB_END) == bytes(END - STUB_END),
          "Statistics seed allocation or zero tail differs")
    _verify_maps(elf, seeds, section)
    return {"global": _linked_global(elf, seeds["global-seed.o"], context),
            "import": _linked_import(elf, seeds["import-seed.o"], context),
            "segment": file_segment(elf, section, 5), "zero_tail_size": END - STUB_END}
