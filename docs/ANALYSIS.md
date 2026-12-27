# Android retail library analysis

This audit covers the complete ELF structure, symbol inventory, dynamic
linkage, relocations, initialization, unwind metadata, compiler evidence
and current subsystem classification of the supplied Android library.
The binary was inspected statically. Function-by-function semantics and
runtime behavior remain unverified.

## Reproduce

Run these commands from the repository root with the configured ARM tools
on PATH and your retail library at the default baselib location. Add
--baselib /path/to/libGangster2.so before the subcommand for another path.

```sh
python -m tools analyze
python -m tools configure
python -m tools build
```

The analysis command writes build/android-arm/analysis.json.
[BINARY-ANALYSIS.json](BINARY-ANALYSIS.json) is the committed metadata
snapshot. It contains no retail instruction bytes or assets. Independent
readelf checks used -h -l -S -A -d -W, -rW, and --debug-dump=info.
Readelf logs remain under the ignored build/analysis directory.

## Binary identity and architecture

The file is libGangster2.so, 9,793,266 bytes, SHA-256
`ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21`.

It is an unstripped, little-endian ELF32 ARM shared object, ET_DYN, with
entry 0x27f210 and flags 0x05000002, indicating EABI5. ARM attributes
identify ARMv7-A, ARM and Thumb-1 ISA support, VFPv3, four-byte wchar_t,
int-sized enums and eight-byte alignment. Tag_ABI_VFP_args is absent.
The attributes and integer probe do not establish all units' floating-point
calling conventions or optimization flags.

## Compiler and debug evidence

The .comment section contains 745 GCC 4.4.0 strings and one GCC 4.2.1
string. Two DWARF compilation units survive.

- GNU C 4.2.1 identifies bionic/libc/bionic/dlmalloc.c, compiled under
  /opt/digit/android/main/cupcake/android.
- GNU AS 2.19 identifies ieee754-sf.S in the ARM GCC 4.4.0 libgcc build,
  with compilation directory /tmp/xbuild/gcc-4.4.0/arm-eabi/libgcc.

The GCC 4.2.1 record belongs to the Bionic allocator. An earlier document
attributed it to startup code; that attribution was unsupported.
The surviving debug information does not provide source-level debug
coverage for the game. The exact NDK release and complete flags remain
unestablished. NDK r4b GCC 4.4.0 reproduces the existing integer libpng
version probe and signature data at their retail addresses.

## Segments and sections

Five program headers describe two LOAD segments, ARM_EXIDX, DYNAMIC and
GNU_STACK. The first LOAD segment starts at file offset and address zero,
has size 0x63bbdc and read/execute permissions. The writable LOAD segment
starts at file offset 0x63bbdc and virtual address 0x63cbdc. Both use
0x1000 alignment. GNU_STACK requests read/write/execute permissions.
There is no GNU_RELRO program header. These are header observations,
without a runtime security assessment.

The ELF has 31 sections. Nine .debug_* sections retain partial debugging
metadata. Important allocated sections are listed below.

| Section | Virtual address | Bytes |
| --- | --- | ---: |
| `.hash` | `0xd4` | 172,192 |
| `.dynsym` | `0x2a174` | 426,160 |
| `.dynstr` | `0x92224` | 1,636,497 |
| `.rel.dyn` | `0x221ab8` | 376,728 |
| `.rel.plt` | `0x27da50` | 2,424 |
| `.plt` | `0x27e3c8` | 3,656 |
| `.text` | `0x27f210` | 3,375,024 |
| `.rodata` | `0x5b71c0` | 289,428 |
| `.ARM.extab` | `0x5fdc54` | 53,992 |
| `.ARM.exidx` | `0x60af3c` | 199,840 |
| `.init_array` | `0x63cbdc` | 1,804 |
| `.data.rel.ro` | `0x63d2e8` | 223,160 |
| `.dynamic` | `0x673aa0` | 232 |
| `.got` | `0x673b88` | 14,000 |
| `.data` | `0x677238` | 40,472 |
| `.bss` | `0x681050` | 4,593,584 |
| `.debug_str` | `0x0` | 1,837 |

The .text section is 3,375,024 bytes. Sized function extents cover
3,362,834 distinct bytes, leaving 12,190 bytes outside those extents.
Those gaps require investigation before treating them as code or padding.
The .bss section reserves 4,593,584 bytes without stored file contents.

## Symbols and instruction modes

The static symbol table has 72,547 entries and 746 STT_FILE markers.
It contains 25,292 function entries, including 305 undefined functions.
There are 24,987 sized defined function entries and 24,986 distinct sized
extents after exact aliases are grouped. All defined function symbols
have nonzero size. Of the distinct extents, 23,433 are Thumb and 1,553 ARM.

These declarations supply precise analysis ranges, but do not prove
original object boundaries, compiler settings, or equivalent source.
Mapping symbols distinguish instruction and embedded data regions.
The game-only classification and its evidence remain reviewable through
the symbol and function catalogues.

## Dynamic linkage and relocation work

The dynamic table has an empty SONAME and DT_SYMBOLIC. It lists seven
dependencies, libc.so, libGLESv2.so, libGLESv1_CM.so, libstdc++.so, libm.so,
libdl.so and liblog.so. Both OpenGL ES API libraries are dependencies.

The dynamic symbol table contains 26,635 entries, 312 distinct named
imports and 26,320 named visible defined entries. The JSON snapshot
records the complete import-name inventory.

All 47,394 relocations use implicit-addend REL entries.

| ARM relocation | Entries |
| --- | ---: |
| R_ARM_ABS32 | 3,507 |
| R_ARM_GLOB_DAT | 7 |
| R_ARM_JUMP_SLOT | 303 |
| R_ARM_RELATIVE | 43,577 |

The relocation targets are .data.rel.ro with 42,521 entries, .got with
3,497, .data with 925 and .init_array with 451. No recorded relocation
targets executable sections. The verifier still rejects symbols touched
by relocations; this audit does not implement loader relocation or
whole-library reconstruction.

## Initialization and unwind metadata

The .init_array contains 451 entries. All point into executable sections,
449 with Thumb markers and two in ARM mode. Each initializer slot has
a relocation. Initialization order and side effects need separate
analysis before any replacement can be loaded.

The .ARM.exidx contains 24,980 eight-byte entries and .ARM.extab holds
53,992 bytes. Unwind coverage is extensive, but does not establish
exception settings for every unit or one unwind entry per function.

## Engine and dependency evidence

The binary has Glitch, gameswf, GLF, Vox, Box2D, FreeType, image-codec,
compression, standard-library and IGP symbol families. Libpng version
strings identify 1.2.32 and zlib strings identify 1.2.3. Suffixed
png_igp and zlib _igp APIs indicate additional IGP-specific copies.
These strings identify included components, with no assertion that
every bundled library matches an unmodified upstream release.

West Coast Hustle uses irr namespaces and GCC 4.2.1, while this image
uses glitch namespaces and predominantly GCC 4.4.0 metadata. Shared
filenames and matching tiny codec probes provide comparison leads.
They do not establish shared game implementations.

## Classified scope

Only Gameloft game code contributes to project progress. The current
game scope is 8,016 functions and 915,850 code bytes. Library, engine,
framework and runtime components remain visible for analysis.

The table below counts distinct symbol extents by rule-based area or
component, and uses byte unions within each category. Labels are
inferences backed by scopes, APIs and source markers. They do not
establish original compilation-unit ownership.

| Area or component | Functions | Code bytes |
| --- | ---: | ---: |
| `ai` | 180 | 19,748 |
| `app` | 263 | 27,768 |
| `audio` | 197 | 24,488 |
| `boost` | 52 | 3,378 |
| `box2d` | 330 | 71,508 |
| `c-runtime` | 14 | 2,478 |
| `characters` | 625 | 135,342 |
| `combat` | 165 | 23,710 |
| `compiler-runtime` | 1 | 84 |
| `core` | 272 | 31,880 |
| `dlmalloc` | 51 | 15,354 |
| `freetype` | 854 | 205,834 |
| `gameswf` | 2,423 | 354,794 |
| `glf` | 398 | 22,318 |
| `glitch` | 8,450 | 1,058,350 |
| `glu-tessellator` | 100 | 22,002 |
| `hud` | 342 | 33,890 |
| `igp` | 521 | 109,170 |
| `input` | 293 | 19,322 |
| `libjpeg` | 260 | 64,318 |
| `libpng` | 544 | 131,046 |
| `meta` | 136 | 11,284 |
| `missions` | 278 | 21,470 |
| `musepack` | 52 | 20,328 |
| `persistence` | 295 | 21,750 |
| `powervr` | 5 | 1,910 |
| `rendering` | 529 | 116,822 |
| `scripting` | 2,746 | 144,144 |
| `stb-vorbis` | 76 | 25,544 |
| `stlport` | 1,929 | 227,172 |
| `ui` | 798 | 78,286 |
| `vehicles` | 389 | 107,950 |
| `vox` | 819 | 69,630 |
| `world` | 508 | 97,996 |
| `zlib` | 91 | 41,766 |

The audit exposed an inherited-source-marker conflict between
__aeabi_f2uiz and __fixunssfsi, which alias the same 84-byte routine.
Explicit compiler-runtime API evidence now overrides the allocator
source hint. Both aliases are excluded from game scope.

At this audit baseline, game data coverage included 67,204 classified file-backed
object bytes. There were 151,873 stored bytes outside all named object
extents in the selected data sections. This includes unnamed data and
possible padding, with ownership unresolved. BSS placement is outside
the stored-data denominator. Game matching was zero. The data catalogue
(config/data.tsv, [DATA.md](DATA.md)) has since settled ownership for every
stored byte and replaces these figures.

## Tooling implications and remaining analysis

- Preserve ARM/Thumb markers, literal-pool mapping symbols, section
  addresses and exact alias grouping in comparisons.
- Recover relocation-aware linking for references, imports, vtables
  and initializer arrays before claiming matches for those objects.
- Establish float/VFP, exception and C++ ABI settings with independent
  representative probes. The existing integer probe proves a narrow case.
- Review source ownership and component rules against additional evidence.
  Account for unnamed data and function-extent gaps before claiming full
  coverage of the game's original layout.
- Inspect initializer dependencies and runtime API behavior separately.
  This static audit supplies no validation of gameplay or rendering.

The libpng calibration source is kept at tests/probes/libpng.c.
It exercises the toolchain and contributes zero game progress.

## Incomplete recovered flow through runtime imports

Some functions have complete retail extents beyond the body or call graph
recovered by Ghidra. For example, `Vehicle::_adjustTraction(b2Body*, float)`
at Thumb `0x345eb1` has 108 bytes and eight direct calls. Its recovered graph
stops after an `__aeabi_fsub` call and lists only six calls; the remaining
multiply, subtract and component stores are present in the original bytes.
This is an analysis limitation, not a shorter function or a byte match.

Retrieve the entire symbol extent through MCP `read_memory`, preserve its
ARM/Thumb mapping, and query instruction references across the full decoded
span. Record where recovered-body references are absent. Independently
decode the pinned ELF bytes and validate every direct call against its real
native or PLT binding. Keep literal pools separate from decoded instructions,
while comparing the complete selected span, including its pool, at the
original address.

The MCP tool inventory inspected during this research exposes prototype
editing but no documented no-return/flow mutation or scripting tool.
A signature update or annotation alone does not prove that the recovered
graph was repaired. Current proofs preserve the incomplete graph, full
memory and per-instruction observations separately; no flow repair is
claimed. Selected-byte match credit still requires the ordinary compiler,
strict relocation validation and complete original-address comparison.
