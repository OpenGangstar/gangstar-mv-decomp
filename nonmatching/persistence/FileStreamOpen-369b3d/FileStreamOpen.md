# FileStream::Open(char const*, int) at `0x369b3d`

Miami's Thumb symbol `_ZN10FileStream4OpenEPKci` spans 192 bytes,
including its literal pool at offset 172. Its SHA-256 is
`05502e4fd5685ad7086a8ac69ec1db775c1ed2dc84c65f7e572ebffd057ca9c3`.
The archived candidate emits 196 bytes and earns zero match credit.
The original-address Open link and Open Objdiff comparison remain
unattempted. [Comparison metadata](Open-comparison.json)

## Source and ABI

The readable source uses the observed Miami flag conversion, two
substring checks and two stream-opening paths. The native GLF path
passes the accumulated mode, reads `glf::Stream::IsOpened()`, stores
the result at outer offset `+4` and clears the alternate stream pointer
at `+0x570`. The other path allocates 44 bytes using the original source
tag and calls `CGlfReadFile::isOpen()` through vtable offset `+60` from
its address point. The class declarations cover the fields and slots
used by the reconstruction. Unrelated declarations remain partial.

The WCH behavioral reference is `src/game/persistence/FileStream.cpp`
at revision `69988911f45f44aa0abe5305ed57be7161e1d984`, Open at line 86
and Exist at line 116. WCH's linked 216-byte Open matches WCH retail
and uses a native file handle and a different path buffer. The archived
translation unit also retains the historical Exist definition so its
original object can be reproduced. This file and its Exist definition
are unregistered. The separate `FileStreamExists.cpp` unit owns the
isolated Exist work. [WCH MIT notice](../../../src/game/rendering/WCH-LICENSE.txt)

## Three completed compiler attempts

| Attempt | Open extent | Literal pool | `strstr` sites |
| --- | ---: | ---: | --- |
| Miami retail | 192 | +172 | +46, +92 |
| Candidate 1 | 196 | +176 | +60, +114, +128 |
| Candidate 2 | 196 | +176 | +60, +112, +126 |
| Candidate 3 | 200 | +180 | +62, +118, +132 |

Each compiler object has 11 selected relocation entries. The extra
`strstr` entry comes from GCC emitting one copy of the first `.sav`
search in each arm of the input bit `0x80` branch. Both failed searches
continue to the same `.preferences` call. Retail performs the mode
updates before its single first search, and both retail searches call
the ARM PLT entry. These call sites were checked against the actual
retail ELF and the retained compiler objects.

Candidate 2 adds only `-fno-short-enums` to candidate 1. It removes
a pair of 16-bit narrowing shifts before the native GLF call, replacing
them with a direct value copy. Its object reports `Tag_ABI_enum_size`
2 where candidate 1 reports 1. Miami's whole linked ELF reports 2.
That aggregate tag cannot establish the original Open translation
unit's flags. The duplicated search survives the flag change.

Candidate 3 uses the same flags as candidate 2 and names the selected
path-mode value before applying a common OR. GCC still duplicates
the search and puts the common mode OR in the native dispatch path.
The selected body grows by four bytes and the function uses `r8` for
the input path. Candidate 2 is the closest retained object because it
removes the argument narrowing and keeps the smaller body.

## Reproduce candidate 2

Run from the repository root with `$gccRoot` set to the Windows
Android NDK r4b `arm-eabi-4.4.0` directory. Use a fresh output beneath
the local `build` directory, with the same source basename so the
compiler's `STT_FILE` identity reproduces.

```powershell
& "$gccRoot/bin/arm-eabi-gcc.exe" `
  "-B$gccRoot/libexec/gcc/arm-eabi/4.4.0/" "-B$gccRoot/arm-eabi/bin/" `
  -O2 -march=armv5te -mthumb -fpic -ffunction-sections -fdata-sections `
  -fno-rtti -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables `
  -mtune=xscale -fno-strict-aliasing -fstack-protector -fno-short-enums -x c++ -c `
  nonmatching/persistence/FileStreamOpen-369b3d/FileStreamOpenExists.cpp `
  -o build/file-stream-open-research.o
```

The retained source has SHA-256
`618a2066f901e32c10798c0b2ca39b887d22e30b43e5bbbafbe2e5c4f7581ff7`.
The retained 2,288-byte object has SHA-256
`d55b9502bfb6398edc0a529892b18ff71143e48e231a60727c5dbb1ef5768f06`.
All three raw objects, compiler streams and receipts stay in the
private research archive.

The three attempts are closed. A future investigation needs evidence
of where GCC first duplicates the shared search or a verified Miami
function with the same mode-selection and call structure. A pinned
pass dump of the candidate 2 source and flags could identify the
transform before changing the source. Observed constructor calls use
both values of bit `0x80` and provide no execution frequencies.
