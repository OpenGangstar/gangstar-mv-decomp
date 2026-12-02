
# Android retail analysis

## Target

The supported `libGangster2.so` is 9,793,266 bytes. It is a 32-bit
little-endian ARM ELF shared library with EABI5 flags `0x05000002`.
GNU `readelf -A` reports ARMv7-A, ARM ISA, Thumb-1 and VFPv3. The retail
symbol table contains 72,547 entries and 746 source-file markers.
The inventory counts 23,433 distinct sized Thumb extents and 1,553 ARM
extents. The `.comment` section contains 745 GCC 4.4.0 strings and one
GCC 4.2.1 string. Limited DWARF records GCC 4.2.1 for startup code and
an ARM GCC 4.4.0 build path for libgcc. These records do not establish
the original NDK release, exact flags, or a single ABI for all code.

`.text` begins at `0x27f210` and spans 3,375,024 bytes. Selected
file-backed data spans 554,864 bytes. Section addresses, offsets and sizes
are recorded in [the baseline inventory](../config/android-arm-evidence.json).
The image needs `libc.so`, `libGLESv2.so`, `libGLESv1_CM.so`,
`libstdc++.so`, `libm.so`, `libdl.so` and `liblog.so`.

## West Coast Hustle reference

The [reference revision](https://github.com/OpenGangstar/gangstar-wch-decomp/tree/69988911f45f44aa0abe5305ed57be7161e1d984)
uses Python tools and TSV catalogues, source grouped by game subsystem,
assembly fallbacks, GNU ARM binutils, GCC 4.2.1, linker scripts for
selected units and GitHub Actions to publish a ByteMatch artifact.
This repository reuses its MIT-licensed ELF parser and follows its
strict byte comparison and proprietary-input exclusion. Miami Vindication
has its own retail fingerprint, symbol inventory, GCC flags and section
placements. The reference license notice is retained in `LICENSE`.

West Coast Hustle has 4,811 function symbols starting with the
`irr` namespace prefix. Miami Vindication instead has 5,110 starting
with `glitch`. Both contain `gameswf` symbols, and source-file markers
overlap in names such as `Application.cpp` and `GS3DStuff.cpp`. These
names justify comparison but cannot establish source identity. The
libpng version function, PNG signature and `zlibCompileFlags` were
checked against both retail ELFs and have identical bytes at different
addresses. The baseline only credits the two libpng probes rebuilt
from source in this repository.
