# FileStream::Exist

Miami's Thumb symbol `_ZN10FileStream5ExistEPKc` at `0x369dc5` matches
all 108 bytes in the canonical production link. The linked selection has
SHA-256 `93329288d377eb124c21d73493a9be2a4ca987ea26b8b36672e792bffd202f7f`.
The 88-byte instruction range is followed by five four-byte literal
words. The ABI takes a filename in r0 and returns a bool in r0.
The method creates a stack FileStream, opens it with flag 1, closes it
directly on success, and destroys it on either path.

The lifetime follows `src/game/persistence/FileStream.cpp` lines 116–122
from West Coast Hustle commit `69988911f45f44aa0abe5305ed57be7161e1d984`.
The retained original object, map and linked ELF were checked against
WCH retail. The Miami instruction order, stack frame and helper identities
were established independently with live Miami MCP and the pinned
`libGangster2.so` with SHA-256
`ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21`.
WCH MCP was unavailable during the research.
[WCH license](../../src/game/rendering/WCH-LICENSE.txt)

The isolated source models `0x574` bytes of FileStream storage with
four-byte alignment. The embedded GLF file starts at `+8` and includes
the `0x400`-byte path that accounts for ordinary stack protection.
The function allocates a `0x57c` frame and stores the guard at `+0x574`.
The complete class layout and original translation-unit compiler settings
remain uncertain. [Isolated source](../../src/game/persistence/FileStreamExists.cpp)

## Compiler object and production record

The production GCC object is 1,400 bytes with one allocated 108-byte
function section. The object gate checks the full symbol, its `$t` and
`$d` mappings, 80 fixed bytes and seven relocation roles. The ordinary
link places all 108 bytes at the original address, with ownership verified
by the linker map and the complete ELF and loader geometry checked.
The C1, Close and D1 calls resolve to their typed retail addresses.
Open is a pinned 192-byte retail Thumb dependency at `0x369b3d` and
remains unmatched with zero credit. The stack failure call reaches the
`__stack_chk_fail` PLT entry, and the guard uses the undefined
`__stack_chk_guard` GLOB_DAT slot at `0x676a50`. Helpers, guard storage,
GOT, PLT, libraries, typed declarations and synthetic seeds earn zero
additional code or data credit.
[Open research archive](../../nonmatching/persistence/FileStreamOpen-369b3d/FileStreamOpen.md)

| Artifact basename | SHA-256 |
| --- | --- |
| `FileStreamExists.cpp` | `351dd051d42a539c3fa8476dd71a5c877e346263fe071c6268de7f40f0a75fd8` |
| `file-stream-exists.o` | `ec1ec97444f9a1bbad9c0bdb38689d98c759e3458c3b3a3dae6c3229e7bdab3d` |
| `file-stream-exists.elf` | `2038d5775d4afc314aab79c78baeea0350b8ede1a71a675edc1b7934be7f2789` |
| `android-arm-evidence.json` | `a0d4de9b97a7c06f534b08e2277e23a1bda50741789afe7f4b94a33503beb512` |

The completed V8 retail record has 173 configured compiler units and
250 selected verification symbols. Independent preservation verified all
170 prior unit specifications and evidence records and six new game spans
totaling 448 code bytes. The record terminal SHA-256 is
`5fb6893d4a0e6f6e35b78da74a9524d686dd4514263d1db7faabcc0b8c3d2035`,
and the preservation receipt SHA-256 is
`08abff2639253eae953271843ffc7649fa83d31ec8c297877b77a33f20c919ea`.

The first private GCC driver exited 0 after two recovered Cygwin heap-allocation
failures with Win32 error 487. The raw stderr and empty stackdump were
preserved and the initial wrapper stopped on diagnostics. A separate
pure audit verified the retained compiler object. The ordinary linker
also exited 0 and its wrapper stopped on two enum-width diagnostics for
the unchanged global and import seed objects. A separate pure audit of
that same retained ELF confirmed all 108 selected bytes at the original
address, map ownership, both imports, and the full ELF/loader geometry.
All native Jobs were quiescent. The original stopped receipts and emitted
artifacts remain preserved.

The pinned Miami library, the isolated compiler object and its linked
context all advertise AEABI enum-size tag value 2. The synthetic seeds and
the ordinary Stream fixture advertise 1. The selected interface uses a
filename pointer, the int flag passed to Open and a bool return. The
unchanged seed sources take symbol addresses or make zero-argument calls.
The observed warning concerns the combined fixture's file-level metadata.
The production linker exited 0 and retained both enum warnings in the
context's 568-byte `ld.stderr`, SHA-256
`f3b55a2f84156b97739bd070dd58bc80a8a055d4d826edbe75d7ee3ebfc61bb9`.
The profile stores raw streams before checking diagnostics and linked
bytes, including on linker failure. It accepts the exact known warnings
with LF or CRLF line endings and independently gates the full linked bytes.
The retail ELF's aggregate tag cannot determine the original flags for
this translation unit. Complete enum ABI compatibility across the title
remains unverified.

To reproduce the compiler object, use Android NDK r4b ARM GCC 4.4.0,
keep the source basename `FileStreamExists.cpp`, and compile from the
repository root with the recorded flags.

```powershell
arm-eabi-gcc -O2 -march=armv5te -mthumb -fpic -ffunction-sections -fdata-sections `
  -fno-rtti -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables `
  -mtune=xscale -fno-strict-aliasing -fstack-protector -fno-short-enums -x c++ `
  -c src/game/persistence/FileStreamExists.cpp -o build/file-stream-exists.o
```

## Actual Objdiff comparisons

The raw CLI compared the untouched production object with the official
reference, exited 1 on unsupported ARM implicit relocation type 26 for
`__stack_chk_guard` and wrote no JSON. Both raw scores are null. The
official selected linked view scored 100% on each side across the full
108 bytes and 44 rows per side, covering the instructions and all five
literal words. The linked `objdiff-linked.json` is 21,509 bytes with
SHA-256 `1ca36edadfdc5f9feb01405e845685740e9bf407586617be28cc69fe14eb6de3`.
The combined diagnostic review has SHA-256
`3db4e67bd5d5be575275ff83bd099ab7b2418733a7b4caf394bfcced95c3c845`.
Both Objdiff Jobs reached zero active processes. The full linked ELF
was verified by the production record. The CLI comparison used its
official selected view.

The canonical 173-unit retail rebuild passed, preserving the recorded evidence
and producing report SHA-256
`464013c2f6d04c00ce982f1454667eecf9b0f47ddc4fec4ff135dd6e08d08e99`.
The full regression suite passed all 756 tests with zero skips. The independent
rebuild review is `3d8e0b660d74571dae4110a124981617fd8d7770f291b772b0cd1b9fddfe3680`.
The installed replay passed with `retail=None`: all three cohort compiler
objects and ordinary linked images reproduced byte-for-byte. Its terminal
receipt is `f739c219ea1cbf5548b16c941d763db88e2d1da4344f1ecbbb765fec31f65ee1`;
the independent replay review is
`95aee12148b240e40f35a3d4a704c8ecfab6e41fe317dddf4be66b8f8a5c1eab`.
The guard checked Python opens and recognized explicit native path operands;
this does not claim an operating-system filesystem sandbox. Independent clone
and exact-commit CI publication checks remain pending.

A read-back Ghidra end-of-line comment records the confirmed behavior on the
108-byte Miami body. The action changed no signature or type declarations
and makes no project-save claim. The retained annotation receipt hash is
`b0deb95b1f9669581000dfbb6e3c834fd221e49b1af5733b6ab5aab58e25a97c`.
