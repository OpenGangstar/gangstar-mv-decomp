# FileManager prefix selection research

The selected retail record is Thumb 0x281afd, 116 bytes, with a single Thumb mapping at offset zero. Fresh Miami Ghidra at loaded 0x291afc agrees with the complete pinned ELF bytes and all 55 instructions. The following _Load symbol begins at Thumb 0x281b71, leaving no gap or selected tail. No internal address, literal, GOT access, or computed call appears. The three call xrefs target verified ARM PLT entries. The only reported entry xref is the exported entry point. No direct caller or independent output capacity contract is observed.

## Storage and ownership

The enclosing receiver’s first word is the mapping index pointer. The index stores a signed count at +0 and a file-entry array pointer at +4. The entry stride is eight bytes. Each entry holds the DVD name pointer at +0 and the queried name pointer at +4. The same offsets appear in the complete Miami _GetMapping, _GetDvdName, and _GetName queries and agree with the already-verified Miami FileManager.cpp partial layout.

Both Miami constructor variants were read over their complete 328-byte ranges. The live model covers the 296 executable bytes; the remainder is the literal region and alignment. In C2 the constructor loads ./Res.array, allocates eight bytes for the mapping index, stores the stream count at index +0, allocates count times eight bytes, and stores that base at index +4. It consumes two ReadAndAllocateString results per entry, storing them at +0 then +4. Both 112-byte destructor variants show the matching stride and field reads, null guards, calls to operator delete[], and clearing of the two pointer fields. They then release the entry array and mapping index. The zero-length stream case returns gEmptyChar, so this evidence does not imply every name is a separate unique allocation. The string producer reads a serialized length, allocates length plus one for the nonzero case and explicitly writes the terminator. It contains no visible clamp to 255.

Init and InitArgMapping allocate twelve bytes for the enclosing object, call the constructor, and populate FileManager::s_mgr. The singleton and the stream empty-character sentinel were separately joined to their R_ARM_RELATIVE GOT slots and relocated MCP reads. Their BSS storage reads are captured as returned, including gaps. Neither global is accessed by the selected function. The selected reconstruction only models the corroborated prefix of the receiver; the full FileManager type remains unestablished.

## Selected operation and inputs

The function uses the first string argument as a null-terminated prefix and measures its length once, before loading the index. It compares each entry name against that prefix with strncasecmp(name, prefix, prefixLength). A zero result copies the full entry name with strcpy to output + matches * 256 and increments the result. The entry index and upper bound use signed comparisons, and the bound is read again each iteration. The index pointer is reread from the receiver immediately after a successful copy, while the miss path retains its existing index pointer. The function returns its match count in r0. This machine-level behavior and WCH’s matched declaration establish the int count reconstruction even though Ghidra currently names the return type undefined. The second argument’s array-of-256 shape is corroborated by its mangling and the shift by eight.

The valid domain requires a live constructed receiver and internally valid index and entries, a readable terminated prefix and names, and a writable output array with one 256-byte row for each match. Each copied string must fit its row including the terminator. Source and destination must satisfy the ordinary strcpy nonoverlap requirement. No null-output test, truncation, capacity check, or safety fallback is present. The absence of known local callers leaves callers’ allocation and maximum-name guarantees unproved.

## Import bindings

| Selected offset | Real ARM PLT address | Import | Retail GOT slot |
| --- | --- | --- | --- |
| +0x14 | 0x27e490 | strlen | 0x673bd0 |
| +0x42 | 0x27e424 | strncasecmp | 0x673bac |
| +0x52 | 0x27ea00 | strcpy | 0x673da0 |

The three full 12-byte PLT stubs agree with live Ghidra memory. The default verifier decodes each stub to its unique R_ARM_JUMP_SLOT record and from that record to its undefined dynamic function import. Loader-managed GOT memory is recorded separately from ELF file words. No local definition, substitute implementation or helper payload is introduced. C1 uses ordinary C declarations and the compiler’s target size type for the string lengths.

WCH's same mangled selector is marked matched at Thumb 0x2d3771 (126 bytes). FileManager.cpp at line 92, FileManager.h and NativeStrings.h were read from pinned WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984. Source and licence are retained by full Git blob and SHA-256. WCH live MCP is unavailable; WCH evidence is pinned Git and ELF.

## Bounded compiler pass

The inactive archive preserves C2, which retains the byte-identical C1 source.
C2 scores 96.163635% on both raw objdiff sides against a separately assembled,
relocation-free reference covering all 116 selected retail bytes. C2 has all
three native call positions and seven differing nonrelocated bytes. No linked
or production verification was attempted. The archive earns zero function,
code, data, dependency and complete-unit credit.

| Candidate | Change | Selected bytes | Raw objdiff left / right |
| --- | --- | ---: | ---: |
| C1 | Standard prefix loop with verified copy-path reload | 120 | 68.163635% / 68.163635% |
| C2 | Same source, with `-fno-builtin-strncasecmp` appended | 116 | 96.163635% / 96.163635% |
| C3 | Explicit entry advancement on each branch, C2 flags unchanged | 108 | 49.272728% / 49.272728% |

C1 held the previous count in a register across strncasecmp and spilled the
output pointer. GCC 4.4.0 classifies the comparison builtin as pure.
Disabling recognition for that name restored the retail miss-path count
reload, 40-byte save frame, output pointer in r11 and all three call offsets.
The remaining seven byte differences lie after strcpy, where C2 sequences
the two independent index increments differently from retail and uses
different scratch registers. C3 moved its success path after the epilogue and
joined it to the miss latch. The actual results establish this compiler
response. The original declaration, language mode and shipping flags remain
unknown. [GCC 4.4.0 builtin definitions](https://raw.githubusercontent.com/gcc-mirror/gcc/releases/gcc-4.4.0/gcc/builtins.def),
[GCC 4.4.0 dialect options](https://gcc.gnu.org/onlinedocs/gcc-4.4.0/gcc/C-Dialect-Options.html).

| Candidate | Compiled source SHA-256 | Original ELF SHA-256 | Selected SHA-256 |
| --- | --- | --- | --- |
| C1 | `9bafd5a839cca6410f01b730809b25a8b8933535467479b812cbde6d5ec247dc` | `2e4003f47ac4564368614d6997dcecaf7a1148db104261c29de7f5e5c0d1e47f` | `9d781042dcb4987f9c351ff25933a3a8389aa3235cb8cccf50cc633b28b050e9` |
| C2 | `9bafd5a839cca6410f01b730809b25a8b8933535467479b812cbde6d5ec247dc` | `6680de281bd7c59e375f1fc0218fa5ada76986934ab277461ffefef446ada1d0` | `e3942f9affe3dcbbb4049b61e263ea74749ca346ef592fdbeef0e57f6090b1cd` |
| C3 | `def550fd966090c1e149c780d0907441871a9cd7b3d6dba0c51f10a51d0565e8` | `1b3df9e2d0387a5cbd875f59a543f8450986d766019563c1059dc51a04b7a79c` | `e1ecc1cdc0c4de78d3a9fdff0236a528a1ac164ca287e0db478ab4c4952787f3` |

The three actual compiler invocations exited zero. Stdout was empty for all
three. C1 and C3 preserved 1,210-byte and 602-byte stderr streams from internal
Cygwin fork recovery, respectively. C2 stderr was empty. The coordinator ran
no external compiler retries. Both C declarations and the receiver view are
for the isolated reproduction; if later integrated the FileManager
declarations should be kept consistent across translation units.

The C2 archive can be compiled outside the active build from the repository
root with the original GCC 4.4.0 toolchain on PATH:

```sh
mkdir -p build
arm-eabi-gcc -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -fno-builtin-strncasecmp -c nonmatching/persistence/FileManagerGetNamesFromPrefix.cpp -o build/file-manager-get-names-from-prefix.o
```

The adaptation retains the [WCH MIT notice](../../src/game/rendering/WCH-LICENSE.txt).
