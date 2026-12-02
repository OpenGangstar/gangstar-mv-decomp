# Structs base-object and spawn-point readers

The selected functions are weak Thumb definitions:

| Symbol | Value | Bytes | Retail SHA-256 |
| --- | --- | ---: | --- |
| `_ZN7Structs15GameObjectBasic4ReadER10DataStream` | `0x29db55` | 108 | `a8649fb5b8cb26fc4658ba58cd9be7e7fe56b3f1c522fba4b80f8ba53c9bc267` |
| `_ZN7Structs10SpawnPoint4ReadER10DataStream` | `0x29dd95` | 108 | `9231923def4ad4e00ffa58f5d82a1d8b5cb244b8e9a94e5f2aaddac88f9fd711` |

The pinned Miami image is SHA-256
`ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21`.
The catalogue assigns Structs to core, retaining the conflicting world
source-marker lead GameObjectManager.cpp. This classification does not
prove original translation-unit ownership.

## Reference and independent analysis

West Coast Hustle commit `69988911f45f44aa0abe5305ed57be7161e1d984`
provides matched source leads in `src/game/world/GameObjectManager.cpp`
and `ObjectData.h`. Its function table marks Basic matched at `0x3150f1`,
116 bytes, and SpawnPoint matched at `0x3155c5`, 100 bytes. These are
unique same-symbol leads, not identical Miami bodies. The source retains
the MIT notice in `src/game/rendering/WCH-LICENSE.txt`.

Fresh actual Ghidra MCP supplied program identity, complete selected
memory spans, signatures, disassembly, decompilation, calls, callers and
references for every listed instruction. Basic has 16 direct callers;
SpawnPoint has two. The SVector3 reader, ReadAndAllocateString, CustomAlloc,
ReadInt and the allocation filename were independently inspected. The full
72-byte extents of the latter two allocation-related dependencies were
retrieved, including their omitted pools. CustomAlloc's 885 incoming calls
were paginated. Capture: `build/struct-readers/mcp.json`.

Ghidra gives SpawnPoint a 98-byte instruction body. The retail symbol is
108 bytes and includes the trailing NOP and two literal words. The complete
ELF span and raw memory govern comparison, not that shorter body estimate.
No Ghidra writes were made.

## Layout and behavior

Basic reads type at 0, name pointer at 4, integer words at 8/12/16/20, string
pointers at 24/28, integer at 32, two twelve-byte SVector3 views at 36/48,
then an integer at 60. This is an observed 64-byte prefix, unlike WCH's
72-byte base with three vectors. Names such as flags, list, highlight,
sceneName and nodeName follow the reference and remain provisional; the
last Miami word is deliberately named unknown60. The two initial header
reads are expressed directly because the actual target calls the stream
readers directly, rather than a separate Header::Read helper.

SpawnPoint calls Basic, then reads an integer at 64 and count at 68. It
allocates count times four bytes through CustomAlloc, stores the pointer
at 72, fills the signed-index loop with ReadInt results, and reads trailing
words at 76/80. The source expresses that observed allocation explicitly;
it does not substitute a generic new[] call or an allocator implementation.
Full allocation extent, ownership, cleanup and unrelated field semantics
remain unproved.

The isolated candidates are `src/game/core/StructsGameObjectBasic.cpp`
and `StructsSpawnPoint.cpp`. Selected definitions preserve weak binding.
Imported helper declarations are ordinary undefined-global call views,
as required by the existing strict verifier. This tests the calls against
fixed retail entries; it does not prove original weak preemption behavior
or establish a combined-library class definition. No shared header changed.

## Independently pinned dependencies

| Dependency | Thumb value | Bytes | SHA-256 |
| --- | --- | ---: | --- |
| DataStream::ReadInt | `0x369665` | 62 | `f8f89ac30a827f652a271bb4ffbf49c023bf9193fcc5156956efc796f577d809` |
| DataStream::ReadAndAllocateString | `0x3698d5` | 72 | `273e2d21c9c0cfc68d103119a448d1632362677add2483443c77642b7b6709c8` |
| Structs::SVector3::Read | `0x29db0d` | 32 | `f3542598151bf916f4375e7bc1ff395f19217496933b9590097fde522a94d76c` |
| CustomAlloc(unsigned,const char*,int,int) | `0x281521` | 72 | `93c341945f8d5299c85dfa9a5f7a7b09516b81955bf1ae2f19ea8a19d7d7bdbd` |

Basic contains twelve direct calls to the first three dependencies and
no data/global references. SpawnPoint contains seven direct calls to
Basic, ReadInt and CustomAlloc, plus PIC literal context. Dependency bytes
receive no credit through these submissions; CustomAlloc remains external
allocator context rather than counted game code.

## SpawnPoint literal context proposal

The exact allocation filename is the 76-byte NUL-terminated sequence:

```text
..\..\..\project_vs2008/..\sources/Generated/readstrct_GameplayPrimitives.h
```

It lies at retail `0x5b91cc` in `.rodata`, SHA-256
`c8b53f739d89228141b9959554b31443e9b516f2437b609df48c0fd9af06fa48`.
The other arguments are original diagnostic line 310 and allocation kind 2.
These values are observed call data, not this reconstruction's file/line.

The literal words at target offsets 100/104 are `0x003d5dd2` and
`0xfff45644`. The ADD-PC anchor is `0x29ddb6`; the first resolves to the
retail GOT origin `0x673b88`, and adding the second reaches `0x5b91cc`.
If an ordinary compiler object retains this layout, the predicted roles
are GOTPC/BASE_PREL25 at +100 with implicit addend 66 and GOTOFF32/24 at +104
with implicit addend 0. The object probe below now establishes these facts;
they are not yet accepted verifier capabilities.

This path needs independently pinned complete filename bytes, exact data
placement, import/call identities, complete GOT proof, canonical relocation
roles and final linked bytes. The existing constructor-only GOT profile
does not silently authorize another target or a string-literal relocation.
No partial-slot shortcut, manual pool placement workaround, copied GOT
payload or unsupported byte-credit claim is proposed.

## Basic verification

Basic matched on its first candidate with GCC 4.4.0 and these per-unit flags:

```text
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale
```

The scoped verifier imports current main tools, selects only this unit,
and writes local isolated outputs. Terminal exit status was 0:

```text
OK _ZN7Structs15GameObjectBasic4ReadER10DataStream: 108 bytes at 0x29db55 (object relocations validated; linked bytes exact)
```

The raw object retains twelve canonical REL R_ARM_THM_CALL relocations to
the three independently pinned Thumb helpers. It is not retail-byte exact:
its symbol SHA-256 is
`b90cb87ff8de9e656406793bfda4154fcade260a677dd685cf17e2e691cf84f5`,
and objdiff reports 98.57143%. The linked symbol equals the complete retail
hash in the table above and objdiff reports 100.0%. Both symbol and input
section are 108 bytes. Object/linked flags are 0x05000000, selected binding
is weak, and no relocation remains in the linked image. No code/data
payload or compiler output was patched.

The proposed unit and objdiff entry are
`build/struct-readers/basic-candidate-1/proposed-unit.json` and
`proposed-objdiff-unit.json`. The objdiff base is the linked ELF. That folder
also preserves recorded symbol evidence, actual object/target/linked files,
and both objdiff reports; the compiler log is beside it. The driver printed
a transient fork retry but completed normal compilation and exact linking.
The proposed new game-code credit is 108 bytes; dependency bytes and
full-unit completion receive no additional credit. Coordinator integration
still requires the complete retail build and repository gates.

## SpawnPoint single object diagnostic

One authorized compiler invocation compiled the ordinary source with the
same flags. It produced a weak 108-byte symbol in a 108-byte input section.
The raw symbol hash is
`b6f033719ea8eec2ffa42458336d4bc98865cde5a84a1a01e7673d8e73119640`;
the complete object hash is
`e2901ab8c1a280997638d62fe963d145f02c92cf6cb5de11c189161e90aaad72`.

Actual compiler relocation roles are:

| Offset | REL type | Target / implicit addend |
| ---: | --- | --- |
| 6 | R_ARM_THM_CALL10 | Basic::Read, canonical -4 |
| 12, 20, 64, 82, 90 | R_ARM_THM_CALL10 | DataStream::ReadInt, canonical -4 |
| 42 | R_ARM_THM_CALL10 | CustomAlloc, canonical -4 |
| 100 | R_ARM_GOTPC25 | undefined-global NOTYPE `_GLOBAL_OFFSET_TABLE_`, addend 66 |
| 104 | R_ARM_GOTOFF32/24 | local NOTYPE `.LC0`, addend 0 |

The compiler's `.rodata.str1.4` is exactly 76 bytes and equals the complete
retail filename hash above. This confirms the ordinary-source dependency
and predicted roles without supplying a fake data slot. The probe never
linked this object or invoked an unsupported match path. It awards zero
SpawnPoint code/data credit. Any extension needs the separate strict
whole-context and literal-placement proof described above.

A byte-identical research source is retained at
`nonmatching/core/StructsSpawnPoint.cpp`; it has no active verification unit
or progress entry. The worker-only isolated proposal remains outside the integrated src tree;
the retained nonmatching source preserves the captured implementation.

The exact command, source/object hashes, raw relocation words, emitted
data-section bytes and disassembly are preserved under
`build/struct-readers/spawn-object-diagnostic/`, with terminal log beside
it. The runner is `build/struct-readers/probe_spawn.py`; Basic's runner is
`verify_basic.py`. No shared tool, header or configuration was changed.

## Coordinator integration

The coordinator refreshed live Ghidra MCP context and independently reran the
complete pinned-retail record. All seven selected functions reproduce their
complete extents, adding 392 code bytes and preserving the previous 90 game
matches. Coverage is 97 of 8,045 functions and 1,944 of 918,742 code bytes.
Data and complete-unit credit remain zero. Confirmed comments were appended
through MCP and read back; existing comments were preserved. No speculative
shared types or signatures were installed. Independent review validated the
five reader bodies and dependency pins; the stream writer source retains its
legacy aliasing limitations. SpawnPoint remains an unverified research candidate.

## Later SpawnPoint production verification

The original object-only investigation above has now progressed to the
registered `miami_local_string_v1` path. The same readable C++ body is active
at src/game/core/StructsSpawnPoint.cpp; independent object, complete context,
owned pool/map and linked-byte checks verify all 108 retail bytes. Only that
production result earns credit. The original research source and diagnostic
artifacts remain preserved. See [current SpawnPoint evidence](Structs-SpawnPoint-local-string.md)
for the complete proof and its zero-data/context-credit limits.
