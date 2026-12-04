# FileManager folder-ID scan research

The selected Thumb export at 0x281a75 covers 136 bytes and 65 instructions.
Fresh Miami Ghidra at 0x291a74 agrees with all pinned retail bytes and every
modeled instruction. The previous ID query ends at the selected start and
the name-prefix query begins at 0x281afc even. The selected span has one Thumb
mapping. It has no literal, GOT access, embedded string, static global access,
register call or in-symbol relocation.

Ghidra identifies the body and three explicit arguments but describes the
return type as undefined and the convention as __stdcall. The exact span
reads r0 as the FileManager receiver, r1 as the prefix pointer and r2 as an
optional destination. The incoming r3 word is never consumed. Its mangled
parameter type is int. WCH declares this member to return an int and both
known first-pass callers save the matching count directly from r0.

## Callers, capacity and strings

MCP reports four direct calls and the external entry xref. The four callsite
slices and complete 912-byte SoundManager C1 and C2 constructor extents agree
with the pinned ELF. In each constructor:

- The first call passes a null output and zero fourth word. It saves r0 in r4
  and receiver +596, allocates related objects using it, then resizes an int
  vector to that count.
- The second call passes the vector begin pointer and uses signed
  (finish - begin) / 4 as the fourth word. This establishes the caller's
  intended destination capacity. The selected callee ignores that word and
  has no stop limit. The fill caller's immediately following operations read
  the populated vector from the saved begin pointer without using returned r0.

Both pairs form their actual folder pointer from the same resolved constant
at retail 0x5fb19c. It points to a NUL byte, confirmed in the caller contexts,
ELF and loaded MCP. This observed empty prefix belongs to these callers.
The selected export accepts any readable NUL-terminated prefix. The
caller-side FileManager singleton GOT entry at 0x676488 was joined to the
R_ARM_RELATIVE relocation and independently to loaded MCP. The selected
function itself accesses only the receiver passed by the caller.

The valid domain requires a live receiver and mapping storage, valid
NUL-terminated nonnull DVD names, and an output buffer with room for all
accepted indexes if output is supplied. Null DVD names are skipped natively.
A null output counts the same matches and makes no writes. Output indexes
are emitted in scan order. The unchanged-input assumption supports a
count-first allocation followed by a fill; the callee does not defend
against inconsistent allocation or file index changes between calls.
Other external callers are outside the observed static list.

## Selected operation and storage

The receiver stores a mapping index pointer at +0. The index holds count at
+0 and the entry array at +4. Records contain two four-byte pointers and the
selected DVD-name pointer is at +0. Both constructor and destructor
variants, the index/name getters and the related string producer corroborate
the widths, stride and consumed fields. The index count is tested as signed.
Only the portion needed by this single body is modeled. The full original
class definition and field names remain uncertain.

The folder length is measured once before loading the index. For each
nonnull DVD name the function calls strncasecmp(name, folder, length).
A match advances past the prefix, consumes exactly one slash when present,
then calls strchr on the remaining suffix. No subsequent slash means the
index is accepted. The native byte load for the leading slash is signed,
and the pointer advance is zero or one. The code also accepts an empty
suffix and it does not require the first character after a matching prefix
to be a slash. The shared latch reads the current signed count through the
cached mapping pointer. The function rereads the receiver’s mapping pointer
only after an actual nonnull output write, before revisiting the latch.
The optional result count increments regardless of whether accepted indexes
were written.

## Three real ARM PLT imports

| Selected offset | ARM PLT address | Import | Retail GOT slot |
| --- | --- | --- | --- |
| +0x14 | 0x27e490 | strlen | 0x673bd0 |
| +0x3a | 0x27e424 | strncasecmp | 0x673bac |
| +0x52 | 0x27f030 | strchr | 0x673fb0 |

The three full 12-byte stubs agree with loaded Ghidra. The default validator
decodes their GOT destinations and joins each uniquely to the retained
R_ARM_JUMP_SLOT and undefined dynamic import. Loaded GOT values and retail
file words are captured separately. There are no local substitutes or helper
payloads.

## Source and compiler trial

WCH marks this exact mangled symbol matched at Thumb 0x2d36d5, 156 bytes.
FileManager.cpp at line 74, FileManager.h, NativeStrings.h, the catalogue
and MIT license are pinned to 69988911f45f44aa0abe5305ed57be7161e1d984.
Live WCH MCP is unavailable. WCH Git and retail ELF establish the reused
core scan. Miami adds the null DVD-name guard and has one shared strchr
call after branchless slash consumption. The WCH source ignores its third
explicit argument, which is independently corroborated in the Miami body.


## Bounded compiler trials

The pass is closed after four source or compiler-option candidates and five
physical invocations. The first C2 invocation ended with a Cygwin
`vfork: Resource temporarily unavailable` failure before producing an
object. The unchanged C2 retry used a separate output destination to
preserve that failed directory, all seven recorded files and the exact
stderr. C1 and the successful C2 retry have empty stderr. C3 and C4 have
605-byte and 1,815-byte stderr records of internal Cygwin fork recovery
and terminal success. All four successful stdout streams are empty.

| Candidate | Selected bytes | Compiled source SHA-256 | Original ELF SHA-256 | Raw objdiff |
| --- | ---: | --- | --- | --- |
| C1 | 142 | `b59b01c8af3348037eff039140e55826144d547c36624c7a446e30c8b8207a11` | `8a429391b785d1ec8fe91680790135f0bdcfbfb64daa5406ee213262241421e2` | 73.0% / 73.0% |
| C2 | 134 | `b59b01c8af3348037eff039140e55826144d547c36624c7a446e30c8b8207a11` | `afe5fc4f73390252ef1fad777c855d4a0fe62b5e9efa89652ef523129e6b02fb` | 91.61539% / 91.61539% |
| C3 | 136 | `b59b01c8af3348037eff039140e55826144d547c36624c7a446e30c8b8207a11` | `a37617b05a539f0cecdd66f7a1b97b02490f9d8eea081f0e877e98ac7e5a1235` | 93.69231% / 93.69231% |
| C4 | 136 | `20a0eeb76c5f720b9dc135674572bbc011569ec1384640aa6df05e19bdcf6916` | `a37617b05a539f0cecdd66f7a1b97b02490f9d8eea081f0e877e98ac7e5a1235` | 93.69231% / 93.69231% |

C1 uses the 11-flag baseline. The C2 experiment adds only
`-fno-builtin-strncasecmp`, retaining the source and restoring the native
save frame and count reload after the string-call paths. The null-name path
still bypasses that reload. C3 adds only `-fsigned-char`, retaining the
source and restoring the signed load and all three native call offsets.
C4 retains all 13 C3 flags and changes only the local prefix length to the
pinned WCH `int` type. It produces the same complete original ELF as C3.
On representable signed 32-bit prefix lengths the call length and pointer
offset are unchanged. The known callers use length zero. The original
Miami character policy, length signedness and shipping flags remain
unproved; oversized offset semantics are not established.

The actual independent raw comparisons score 73.0% for C1, 91.61539% for
the successful C2 retry, and 93.69231% for both C3 and C4 on each objdiff
side. C3 and C4 produced byte-identical original ELFs and raw reports.
The failed C2 invocation produced no object and was excluded from scoring.
C4 keeps the signed length declaration found in the pinned WCH source.

Eighteen nonrelocated bytes remain. They reflect entry setup order, low
scratch register assignments and the null-name path skipping the count
reload. C1 and C2 have a two-byte `c046` outside their selected symbol on
the section. The retail reference has no exterior padding and covers its
complete 136-byte Thumb function. No linked or production proof is
claimed. This inactive archive adds zero credit.

The archived C4 code can be reproduced outside the active build with the
pinned GCC 4.4.0 toolchain on PATH:

```sh
mkdir -p build
arm-eabi-gcc -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -fno-builtin-strncasecmp -fsigned-char -c nonmatching/persistence/FileManagerGetResIdsFromDvdFolder.cpp -o build/file-manager-get-res-ids-from-dvd-folder.o
```

The adaptation retains the [WCH MIT notice](../../src/game/rendering/WCH-LICENSE.txt).
The compiler option experiments reference [GCC 4.4.0 C dialect options](https://gcc.gnu.org/onlinedocs/gcc-4.4.0/gcc/C-Dialect-Options.html)
and the [upstream ARM target default](https://raw.githubusercontent.com/gcc-mirror/gcc/releases/gcc-4.4.0/gcc/config/arm/arm.h).
