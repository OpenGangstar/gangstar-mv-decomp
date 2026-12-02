
# Gangstar: Miami Vindication decompilation

Matching decompilation infrastructure for the Android native library,
`libGangster2.so`. The supported build is identified by its SHA-256 in
[`config/android-arm.json`](config/android-arm.json). Supply your own copy of
the library or an APK containing it.

## Setup

Install Python 3.11 or newer and Android NDK r4b's ARM GCC 4.4.0 toolchain.
On x86-64 Debian or Ubuntu, install `curl`, `unzip`, `libc6-i386` and
`lib32stdc++6`, plus the 32-bit zlib package `lib32z1`, then run:

```sh
git clone https://github.com/OpenGangstar/gangstar-mv-decomp.git
cd gangstar-mv-decomp
ndk_bin="$(bash config/toolchain/setup-linux.sh toolchain)"
export PATH="$ndk_bin:$PATH"
```

[Windows setup and toolchain details](docs/BUILDING.md)

## Build and compare

Put the library in `baselib/libGangster2.so`, or pass
`--baselib /path/to/libGangster2.so` or `--baselib /path/to/game.apk` before
the subcommand.

```sh
python -m tools analyze
python -m tools configure
python -m tools disasm-all
python -m tools build
objdiff-cli diff -p . -u libpng-probe -o build/android-arm/diff.json
```

`configure` inventories the retail ELF, splits file-backed sections and
generates local reference objects. `build` also compiles the configured
source, compares each symbol's bytes, links it at its retail address
and checks it again. Open the repository in objdiff 3.8.1 to view the
reference and compiled objects side by side.

The calibration unit uses tests/probes/libpng.c, outside the game source tree. The build does
not produce a playable library. See
[retail analysis](docs/ANALYSIS.md) and [contributing](CONTRIBUTING.md).

## Progress

The progress file tracks classified game code and data only. Engine,
framework, runtime and third-party code are excluded. The libpng probes
verify the toolchain and earn zero game progress. Full-library analysis
remains available through the catalogues and disasm-all --include-vendored.
See the measurement rules in docs/BUILDING.md for attribution limitations.

The game-only annotated listings under asm/ and their functions.tsv index
are versioned. Library and unresolved analysis listings remain local.
