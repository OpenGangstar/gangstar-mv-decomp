# SpawnPoint reader with compiler-owned local-string context

`Structs::SpawnPoint::Read(DataStream&)` is the first registered local-string
GOT verification target. Its complete weak Thumb symbol is 108 bytes at
`0x29dd95`, instruction address `0x29dd94`, SHA-256
`9231923def4ad4e00ffa58f5d82a1d8b5cb244b8e9a94e5f2aaddac88f9fd711`.
Only this selected extent receives game-code credit. The filename, full
GOT/PLT, generated harnesses, metadata and external helpers earn zero credit.

## Source and complete analysis

The readable source is src/game/core/StructsSpawnPoint.cpp, adapted from WCH
commit 69988911f45f44aa0abe5305ed57be7161e1d984, GameObjectManager.cpp and
ObjectData.h. The retained MIT notice is src/game/rendering/WCH-LICENSE.txt.
The original isolated research source remains in nonmatching/core/.
The source itself is unchanged from the first successful compiler-object
probe; subsequent work established reproducible link/context verification.

Before reconstruction, actual Ghidra MCP supplied complete memory,
disassembly, boundaries/mode/signature, all callers/callees and instruction
references, related Basic/stream/allocator implementations and filename
consumers. Full selected memory equals the independently pinned retail ELF.
The coordinator refreshed live MCP and appended/read back confirmed comments
at Ghidra 0x2add94. Earlier research is in Structs-basic-spawn-readers.md.

Observed Basic storage is a 64-byte prefix. This reader calls Basic::Read,
reads integer at offset 64 and count at offset 68, allocates count*4 bytes into the pointer at offset 72, reads the
signed-count loop's elements, then reads integers at offsets 76/80. CustomAlloc receives
the original filename, diagnostic line 310 and kind 2. Negative counts and
allocation/stream failures are not repaired. Field semantics, original full
class declarations, whole-library weak preemption/ODR behavior, return type
and runtime error policy remain unproved. These are isolated ABI views.

## Compiler and object proof

The unit uses GCC 4.4.0 and these independently established flags:

```text
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale
```

The complete raw object SHA-256 is
`e2901ab8c1a280997638d62fe963d145f02c92cf6cb5de11c189161e90aaad72`.
The raw 108-byte symbol hash is
`b6f033719ea8eec2ffa42458336d4bc98865cde5a84a1a01e7673d8e73119640`.
It contains unresolved calls and literal relocations and is not retail-exact.
The closed object profile `spawnpoint_read_local_string_v1` validates all
original instructions/addends, weak definition, imports, mapping symbols,
section ownership and the complete compiler-emitted filename section.

| Offset | Original REL role | Identity / implicit addend |
| ---: | --- | --- |
| 6 | R_ARM_THM_CALL10 | Basic::Read / -4 |
| 12,20,64,82,90 | R_ARM_THM_CALL10 | DataStream::ReadInt / -4 |
| 42 | R_ARM_THM_CALL10 | CustomAlloc / -4 |
| 100 | R_ARM_GOTPC25 | undefined `_GLOBAL_OFFSET_TABLE_` / 66 |
| 104 | R_ARM_GOTOFF32/24 | local NOTYPE `.LC0`, pool offset0 / 0 |

Only after exhausting all nine original roles does a read-only section-header
projection expose the seven canonical calls to the unchanged Thumb validator.
The original object, symbol/section metadata and bytes remain unchanged.
Unknown profiles, extra payload/definitions/aliases/relocations and malformed
consumer or pool metadata are rejected. This object-stage proof alone grants
no match credit.

## Normal link and literal ownership

The sole `.rodata.str1.4` input is 76 bytes, including its terminal NUL,
SHA-256 `c8b53f739d89228141b9959554b31443e9b516f2437b609df48c0fd9af06fa48`.
It matches the complete anonymous retail filename span at 0x5b91cc. Live
verification independently checks its readonly PROGBITS ownership, unique
occurrence, bounds, bytes and absence of effective dynamic relocations.
No named retail data symbol is invented for the compiler's `.LC0` label.

A fixed ordinary GNU ld 2.19 recipe links the unchanged selected object and
its own literal section with the existing real-DSO seed/metadata context.
It places `.spawn_read` at 0x29dd94 and `.spawn_filename` at 0x5b91cc.
The linker receives the exact canonical object basename with its directory
as CWD; exact basename input selectors prevent the Windows path mismatch
observed in the first research link. There is no byte patch, manual filler,
fake GOT origin, copied GOT payload or replacement helper implementation.

The two LDR-literal instructions at +24/+26 use aligned PC offset 28 and load
words at +100/+104. ADD-PC at +30 uses architectural PC offset 34, not 32.
With F=0x29dd94, G=0x673b88 and S=0x5b91cc, ordinary relocation yields:

```text
GOTPC  = G + 66 - (F + 100) = 0x003d5dd2
GOTOFF = S - G              = 0xfff45644 modulo 2^32
(F + 34) + GOTPC = G; G + GOTOFF = S
```

Linked verification decodes those consumers and the actual allocator BL.
It requires the complete selected code, correct weak symbol, the exact
read-only 76-byte output pool and its unique surviving local STT_SECTION.
GNU ld normally discards `.LC0`; a surviving label must have the exact
local NOTYPE/section/value metadata. The map separately proves the sole
canonical input's complete text and pool contributions. Fills, other
contributors, aliases, adjusted extents and unknown map shapes reject.

## Full context, replay and provenance

The opt-in mode is `miami_local_string_v1`; context profile is
`miami-local-string-v1`. config/android-arm-local-string-context.json contains
26,629 compact metadata rows, no borrowed binary payload, and a closed
`local_strings` descriptor. Its semantic context digest is
`572bf75b58297f056e56a731da6a3b252d6459dcc5c3734c3385c1868286ddd1`.
The old constructor manifest, digest and default recipe remain unchanged.
Only the new early metadata source pin differs:
`fdb99c693783edd53a8bb2c96c98fe89656b61cc346f26cf69578f50358148df`.

Both live builds and retail-free replay check the pinned selected object,
source recipe, seven real API8 DSOs and their order. The link must reproduce
all 14,000 GOT bytes, 3,656 PLT bytes, 3,497 normalized GOT relocations, 310
imports and 3,194 named global references, with EABI5 flags 0x05000002.
No dynamic relocation may touch selected code, literal or PLT. Integer-zero
context credit metadata is mandatory; bool/float substitutions reject.

Per-build provenance records exact commands/CWD, tool versions, parsed retail
SHA, input hashes, map ownership/hash and linked output hash. Disk retail
must agree with the pinned parsed image; APK extraction is checked separately
from its container hash. Inputs, map and output are checked again after
validation. Failure cannot produce successful game progress.

## Verification and reproduction

The complete pinned-retail record and strengthened full rebuild preserve the
previous 105 game matches and verify Spawn's complete 108 bytes. Coverage is
106 of 8,045 functions and2,766 of 918,742 code bytes, with zero data and
complete-unit credit. The exact terminal line is:

```text
OK _ZN7Structs10SpawnPoint4ReadER10DataStream: 108 bytes at 0x29dd95 (GOT object/context validated; linked bytes exact)
```

Objdiff 3.8.1 cannot parse the original GOTPC object/full context. After the
original-image proof succeeds, the existing helper creates a separate
zero-based selected-symbol view with unchanged instruction/literal bytes.
Project objdiff reports 100% for that view; the diagnostic earns no credit
and never replaces the original object/linked image as verification input.

Run `python -m tools record` against the pinned image, regenerate catalogue
and progress, then `python -m tools build`. `python -m tools ci` independently
rebuilds from committed source and recorded context without retail input.
Local evidence is under build/local-string-* and
build/android-arm/base/structs-spawnpoint-read.context/. Retail binaries,
objects, linked images, tools and diagnostic views remain ignored.

Vehicle's later object probe is a separate uncredited research target. Its
66-byte filename and 68-byte compiler section must not inherit Spawn's
76-byte assumptions or production authorization.
