# ASprite::PaintAFrame research candidate

Update 2026-12-25: matched. A later saved form is exact in the merged
src/game/rendering/ASprite.cpp (unit tu-asprite). The rest of this page is the
record of the earlier attempts.

Earlier status: unverified near match after six bounded candidates. No game progress
or matched bytes claimed. The complete linked76bytes differ from retail.

## Reference and source

nonmatching/rendering/ASpritePaintAFrame.cpp adapts WCH revision
69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/ASprite.cpp:257
and src/game/core/ASprite.h. MIT notice remains in
src/game/rendering/WCH-LICENSE.txt. WCH config/functions.tsv marks its corresponding function matched
at Thumb0x34a145,64bytes. Miami is76bytes and reads record halfwords through
separate bytes, so WCH's naturally aligned halfword loads cannot be assumed.
The final source retains documented partial packed types and spells the two
little-endian reads as byte expressions, preserving the observed alignment.
It uses one ordinary PaintFrame method call, with no helper implementation,
absolute function-pointer cast, assembly replacement or output patch.

## Actual Miami context before source

Actual Ghidra MCP port8084 retrieved the target's metadata, all37 instructions,
all76 memory bytes, incoming references/callers/callees and outgoing references
from every instruction. build/asprite-paint-aframe-mcp.json contains the full
result plus independent GetAFrame overload contexts and record-method searches.
build/asprite-paint-aframe-related.json retrieves PaintFrame, ASprite constructor,
ASpriteData::AFrame::Swap and Anim::Swap. ELF symbols/bytes/hashes are recorded
in build/asprite-paint-aframe-elf.json. No Ghidra writes were made. Ghidra
addresses add0x10000 to retail addresses.

Selected _ZNK7ASprite11PaintAFrameEiiiii is Thumb0x364825,76bytes, SHA-256
83f2e4d6c07bb777db17fc459ded806469624a4b14750bcad768770bf585130b.
The complete extent0x364824..0x36486f contains instructions throughout,
including its return; there are no literal pools, strings, globals, indirect
calls, branches or jump tables. Its sole incoming direct call is AnimObject::Draw
at0x363248. Its sole outgoing call is PaintFrame at0x364868.

It saves r4-r7/lr and reserves12bytes. The data pointer is loaded at this+4.
Blob+52 is the unsigned32bit animation-frame-table relative offset; blob+48
is the unsigned32bit animation-table relative offset. Animations have12byte
stride. Bytes+2 and+3 form a signed16bit firstFrame, explicitly sign-extended
before adding the supplied frame index. Animation frame records have9byte
stride. Record bytes+0/+1 form an unsigned16bit frame index. Byte+8 supplies
flag bits: `(byte << 4) & 255`, equivalent to `(byte & 15) << 4`, XORed with
the complete incoming flags word. Incoming flags are otherwise preserved.
It forwards this, selected frame, x and y in r0-r3, combined flags on stack.

The unsigned-byte source reads permit unaligned packed records. The final
signed-short cast follows this compiler's two's-complement16bit conversion;
the unsigned selected frame remains0..65535. Source-level signed overflow
and malformed/out-of-range data behavior are not independently proved.
No speculative validation or bounds behavior is added.

GetAFrame(int) const independently computes blob+offset52+index*9.
GetAFrame(int,int) uses12byte animations and signed16bit count/firstFrame,
then unsigned16bit durations at AFrame+2 and the same9byte stride. Their
actual byte loads support the packed record interpretation. Swap decompilers
incorrectly simplify their conditional endian work to no-ops; full instructions
are retained as guidance rather than trusting that simplification. Full
ASprite allocation and unused SpriteData fields remain unrecovered.

The constructor installs a vtable pointer and zeros data at+4. The real ELF
_ZTV7ASprite is16bytes at0x6511a8: two zero words and destructor pointers
Thumb0x363e91/0x363edd. PaintAFrame and PaintFrame are directly called const
methods, confirmed by mangled symbols. The isolated storage view models only
the vtable word and data pointer, not a complete virtual API; ODR reconciliation
with other partial class views is required for runnable integration.

## Pinned dependency and proposed unit

The actual _ZNK7ASprite10PaintFrameEiiii is Thumb0x3647c5,94bytes, SHA-256
1bd241b449ea8db480a33ba6a8b758791d297a1abee53a3606e3521b59a11cc4.
Its retrieved body reads the signed16bit module count in a28byte frame record
and calls PaintFModule for each module, supporting the observed argument ABI.
The dependency has no body in this candidate. Live retail_records pins its
actual symbol identity/extent/hash before linking with a typed absolute Thumb
binding that allocates no bytes. The original source object contains one
canonical R_ARM_THM_CALL REL relocation at offset0x44 to this undefined
GLOBAL method. The linker resolves it, but the caller still differs elsewhere.

Ignored build/asprite-paint-aframe/config.json contains the proposed scoped
single-unit configuration; do not enable it as a matched main unit. The
evidence.json records expected retail bytes, not a successful candidate match.
The ignored harness build/asprite-paint-aframe-verify.py imports main tools
through PYTHONPATH and scopes only its own in-process ROOT/CONFIG. It uses
retail_records and verify(retail=elf); prepare_targets was subsequently run
separately to produce a diagnostic reference after verification failed.

## Six bounded compiler candidates

1. WCH-style body with packed record fields, baseline Miami GCC4.4.0 -O2
   Thumb PIC flags:76byte body, different register allocation from offset0.
2. Add -mtune=xscale:76bytes, still different register allocation.
3. Truncate the shifted flags to unsigned char and use -fno-strict-aliasing:
   74byte symbol, rejected by the size gate.
4. Explicit integer mask255 after flag shift and alternate animation offset
   association with xscale:76bytes, still different register allocation.
5. Disable tree temporary-expression replacement (-fno-tree-ter):76bytes,
   expected r4-r7 save set, but first difference at+8.
6. Express packed reads as explicit high/low byte assembly, expose frame-table
   base and use xscale/no-tree-ter:76bytes, improved final match but different
   offset-load ordering and address register allocation from+8. Preserved.

Final flags:

```
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale -fno-tree-ter
```

Actual validator result:

```
ValueError: _ZNK7ASprite11PaintAFrameEiiiii: linked bytes differ from retail at +0x8: expected 0x65, got 0x26 (expected size 76, actual size 76)
```

Final object SHA-256:
d61f74f7131c54214fefcabaeb50c1f554c1129d4ea645e8a098d2aceada8f70

```
f0b544684f007918266b656b8900891965196418e178a47883b009022143090409148a18d1008a18aa1851781478127a090221431201ff242240099c624000921a1c089bfff7feff03b0f0bd
```

Final linked SHA-256:
24ca3640020c2ab138aebf4feaa8d16ce6e3992414b4dc8407e846178e06af2f

```
f0b544684f007918266b656b8900891965196418e178a47883b009022143090409148a18d1008a18aa1851781478127a090221431201ff242240099c624000921a1c089bfff7acff03b0f0bd
```

Objdiff-cli3.8.1 compares the actual retail reference target/asprite-paint-aframe.o
against the unlinked object at94.27027% and linked ELF at94.4054%. Actual
reports are build/asprite-paint-aframe/objdiff-object.json and objdiff-linked.json.
These are diagnostics and do not establish an exact match or game credit.
Compiler/as/ld processes terminated and the compiler gate was released.
Further work needs new evidence and a fresh bounded attempt, not a verifier
exception or similarity-based promotion.
