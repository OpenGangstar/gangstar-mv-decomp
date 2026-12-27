# Gangstar: Miami Vindication — decompilation

[![CI](https://github.com/OpenGangstar/gangstar-mv-decomp/actions/workflows/ci.yml/badge.svg)](https://github.com/OpenGangstar/gangstar-mv-decomp/actions/workflows/ci.yml)
[![Code](https://bytematch.dev/OpenGangstar/gangstar-mv-decomp.svg?mode=shield&label=Code&measure=matched_code_percent)](https://bytematch.dev/OpenGangstar/gangstar-mv-decomp)
[![Functions](https://bytematch.dev/OpenGangstar/gangstar-mv-decomp.svg?mode=shield&label=Functions&measure=matched_functions)](https://bytematch.dev/OpenGangstar/gangstar-mv-decomp)

A reverse-engineering research and matching-decompilation project for the
Android native library of **Gangstar: Miami Vindication** (Gameloft).

The project analyzes `libGangster2.so` and verifies selected C/C++
implementations against its retail bytes. Only classified Gameloft game
code contributes to game progress.

## Progress

The current classified scope contains **8,016 game functions** and
**915,850 code bytes** across sixteen gameplay areas. This table reflects
the verification units committed on `main`. Counts and subsystem labels
come from the pinned retail library and the repository's attribution rules.

<!-- progress:start -->
| Area | Functions | Code bytes | Matched |
| --- | ---: | ---: | ---: |
| ai | 180 | 19,748 | 100.00% |
| app | 263 | 27,768 | 100.00% |
| audio | 197 | 24,488 | 100.00% |
| characters | 625 | 135,342 | 100.00% |
| combat | 165 | 23,710 | 100.00% |
| core | 272 | 31,880 | 100.00% |
| hud | 342 | 33,890 | 100.00% |
| input | 293 | 19,322 | 100.00% |
| meta | 136 | 11,284 | 100.00% |
| missions | 278 | 21,470 | 100.00% |
| persistence | 295 | 21,750 | 100.00% |
| rendering | 529 | 116,822 | 100.00% |
| scripting | 2,746 | 144,144 | 100.00% |
| ui | 798 | 78,286 | 100.00% |
| vehicles | 389 | 107,950 | 100.00% |
| world | 508 | 97,996 | 100.00% |
| **total** | **8,016** | **915,850** | **100.00%** |
<!-- progress:end -->

Game data, from `config/data.tsv` (see [docs/DATA.md](docs/DATA.md)):

<!-- data-progress:start -->
| Data section | Objects | Bytes | Matched | Linked |
| --- | ---: | ---: | ---: | ---: |
| `.rodata` | 1,780 | 60,453 | 100.00% | 100.00% |
| `.init_array` | 200 | 800 | 100.00% | 100.00% |
| `.data.rel.ro` | 866 | 58,256 | 100.00% | 100.00% |
| `.data` | 142 | 21,743 | 100.00% | 100.00% |
| **stored data** | **2,988** | **141,252** | **100.00%** | **100.00%** |
| `.bss` (placement only) | 827 | 4,374,629 | 100.00% | 100.00% |
<!-- data-progress:end -->

Generate current results with `python -m tools build`. The
`build/android-arm/progress.json` file records game-only measurements.
The libpng calibration probes earn zero game credit. CI uploads
`build/android-arm/report.json` as the `android-arm_report` artifact for
ByteMatch-compatible consumption. See the [measurement rules](docs/BUILDING.md#progress-and-bytematch).

## What the retail library provides

The supported image is unstripped and retains a substantial symbol table.

| Evidence | Finding |
| --- | --- |
| Architecture | ELF32, little-endian ARM, EABI5 |
| Instruction modes | 23,433 Thumb and 1,553 ARM function extents |
| Function inventory | 24,987 sized definitions, grouped into 24,986 exact extents |
| Source inventory | 746 `STT_FILE` markers |
| Compiler records | 745 GCC 4.4.0 strings and one GCC 4.2.1 string |
| Debug evidence | Limited Bionic allocator and libgcc DWARF records |
| Matching toolchain probe | Android NDK r4b GCC 4.4.0 and binutils 2.19 |

The symbol and file inventories support function boundaries and source
candidates. Original translation-unit ownership, complete compiler settings
and unnamed data need further analysis. The GCC 4.2.1 debug record identifies
Bionic's `dlmalloc.c`. The original game build's exact NDK release remains
unestablished. See the [binary analysis](docs/ANALYSIS.md).

## What the library contains

The game-code scope is listed above. The following component classifications
remain available in the full analysis inventory and are excluded from game
progress. Counts group exact symbol aliases and merge byte spans within
each category. Component labels supply no licensing or upstream-version
guarantee.

| Component | Functions | Code bytes |
| --- | ---: | ---: |
| boost | 52 | 3,378 |
| box2d | 330 | 71,508 |
| c-runtime | 14 | 2,478 |
| compiler-runtime | 1 | 84 |
| dlmalloc | 51 | 15,354 |
| freetype | 854 | 205,834 |
| gameswf | 2,419 | 354,762 |
| glf | 387 | 21,598 |
| glitch | 8,450 | 1,058,350 |
| glu-tessellator | 100 | 22,002 |
| igp | 519 | 109,098 |
| libjpeg | 260 | 64,318 |
| libpng | 544 | 131,046 |
| musepack | 52 | 20,328 |
| stb-vorbis | 76 | 25,544 |
| stlport | 1,929 | 227,172 |
| vox | 812 | 69,472 |
| zlib | 91 | 41,766 |

The engine uses `glitch` namespaces. It also contains gameswf, GLF, Vox,
image and audio codecs, compression libraries, runtime support and IGP
framework code. Version strings identify libpng 1.2.32 and zlib 1.2.3,
including IGP-specific API copies. Classification evidence and precedence
are documented in [Attribution](docs/ATTRIBUTION.md).

## Repository layout

```text
asm/
  functions.tsv          committed game-only listing index
  <area>/*.s             disassembly of functions without a match
config/
  android-arm.json       retail fingerprint and verification units
  android-arm-evidence.json
                         recorded retail hashes and inventory totals
  areas.json             explicit subsystem and component rules
  functions.tsv          full function catalogue with game-only statuses
  files.tsv              original source-file marker inventory
  symbols.tsv            section-backed defined symbol map
  toolchain/             checksum-pinned toolchain installer
docs/                    build, attribution and binary-analysis findings
nonmatching/             preserved research candidates and experiment notes
tests/
  probes/                compiler calibration source
tools/                   ELF analysis, disassembly, build and report tools
baselib/                 user-supplied retail library, Git-ignored
build/android-arm/       local catalogues, section slices, objects and reports
```

Selected C/C++ reconstructions use the convention
`src/game/<area>/<File>.cpp`. The sixteen areas follow the West Coast
Hustle organization. Source-file candidates and area labels are recorded
with evidence. A function's listing is deleted when it matches, and its
index row stays; progress is established by byte verification.

Optional library and unresolved listings stay local. Generate the complete
analysis set, including the listings of matched functions, under an ignored
output directory with:

```sh
python -m tools disasm-all --include-vendored --asm-root build/full-disassembly
```

## Getting started with research

Clone the repository and install Python 3.11 or newer. On x86-64 Debian or
Ubuntu, install the toolchain's host prerequisites:

```sh
git clone https://github.com/OpenGangstar/gangstar-mv-decomp.git
cd gangstar-mv-decomp
sudo apt-get update
sudo apt-get install -y curl unzip libc6-i386 lib32stdc++6 lib32z1
ndk_bin="$(bash config/toolchain/setup-linux.sh toolchain)"
export PATH="$ndk_bin:$PATH"
```

Supply the supported original library:

```sh
mkdir -p baselib
cp /path/to/libGangster2.so baselib/libGangster2.so
python -m tools analyze
python -m tools configure
python -m tools catalogue
python -m tools build
```

The required SHA-256 is:

```text
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21
```

Alternatively, pass `--baselib /path/to/libGangster2.so` or
`--baselib /path/to/game.apk` before the subcommand. APK intake selects
the supported library and verifies its hash.

Inspect the generated symbol, file, function and relocation tables under
`build/android-arm/catalogue/`. Reproduce the structural audit in
`build/android-arm/analysis.json`, then inspect an individual function:

```sh
python -m tools disasm png_access_version_number
python -m tools disasm-all --asm-root build/disasm-preview --limit 10
```

To add an individually selected verification target, record its retail
symbol and address in `config/android-arm.json`, write readable source,
and add its comparison object paths to `objdiff.json`. Run
`python -m tools record` against the retail library, then
`python -m tools catalogue` and `python -m tools progress`. Review source,
evidence and generated metadata together. Rebuild with `python -m tools build`.

## Requirements and comparison

The Python tooling uses the standard library. ARM analysis and verification
require the configured `gcc`, `as`, `ld`, `objcopy`, `objdump`,
`readelf` and `c++filt` tools on `PATH`. Set `ARM_PREFIX` when using
an absolute or alternative executable prefix. Follow
[Windows setup](docs/BUILDING.md#toolchain) for the 32-bit Cygwin runtime.

Use objdiff 3.8.1 to compare configured objects:

```sh
objdiff-cli diff -p . -u libpng-probe -o build/android-arm/diff.json
```

The compiler-calibration source lives in `tests/probes/libpng.c`.
It validates the toolchain independently of game-code progress.
The verifier checks symbol size, ARM/Thumb mode, bytes, relocation freedom
and linked placement. Verification units require distinct sections. The
default path rejects relocations; explicitly configured external Thumb-call
units validate object relocations and require exact linked bytes. See
[external Thumb calls](docs/BUILDING.md#external-thumb-calls).

Deleting a listing under `asm/` earns no match credit. A function
earns credit after its compiler output and linked bytes verify against the
pinned library.

## Running the game

This repository supplies analysis and verification infrastructure.
The current build produces isolated comparison objects and images.
A complete runnable library and launcher integration remain future work.

## Documentation

- [Build and verification](docs/BUILDING.md)
- [Retail-library analysis](docs/ANALYSIS.md)
- [Reproducible metadata snapshot](docs/BINARY-ANALYSIS.json)
- [Gameplay-area attribution](docs/ATTRIBUTION.md)
- [Contribution workflow](CONTRIBUTING.md)
- [Repository layout](docs/LAYOUT.md)
- [Research procedure](DECOMPILATION-AGENT.md)
- [Research order](docs/WORK-ORDER.md)
- [Data catalogue, matching and linking](docs/DATA.md)
- [Agent instructions](AGENTS.md)
- [Function registry](DECOMP_TASKS.md)
- [License](LICENSE)

## Status

The game-only assembly index, analysis tools, classification rules,
compiler calibration, function matching, the data catalogue and CI reporting
are established. Reconstructing the data that is still open in
`config/data.tsv`, whole-library linking and runtime validation remain.

Run the repository gates before committing:

```sh
python -m unittest discover -s tests -v
python -m tools.check_repository
python -m tools progress --check
```

## Related work

- [Gangstar: West Coast Hustle decompilation](https://github.com/OpenGangstar/gangstar-wch-decomp) supplies the project-organization reference.
- [OpenRAC](https://github.com/OpenRAC/rac1-decomp) documents a compile, compare and verify workflow for individually selected functions.
- [objdiff](https://github.com/encounter/objdiff) provides object comparisons and the progress-report schema.

## Legal

The original library, game packages, retail assets and downloaded toolchains
remain user-supplied local inputs. Annotated game-function listings are
versioned for analysis. Project licensing is recorded in [LICENSE](LICENSE).
