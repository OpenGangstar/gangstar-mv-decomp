# ASprite::GetAnimDuration: bounded near match

Status: zero credit. Six meaningful candidates exhausted the initial
budget without exact equality. Retained source is
nonmatching/rendering/ASpriteDuration.cpp; it is not an active src unit.
No shared header, configuration, evidence record or tools were changed.
The coordinator accepted the bounded stop. New independently verified
data-view/type evidence would justify a later revisit.

## Reference and complete actual evidence

Reference implementation: gangstar-wch-decomp
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/rendering/ASprite.cpp around409 and src/game/core/ASpriteData.h.
MIT notice is retained in src/game/rendering/WCH-LICENSE.txt. WCH catalogue
marks its Thumb0x349d81,82byte counterpart matched. Miami's88byte symbol
requires independent proof; correspondence is a source lead, not credit.

Actual MCP retrieved target boundaries, complete disassembly, decompilation,
all88 memory bytes, incoming references, calls and outgoing references at
each instruction. Related context included GetAnim, both GetAFrame forms,
GetAFrameTime, the ASpriteData constructor, Anim::Swap and Application's
GetInstance before the first source candidate. Additional constructor,
_setPtr and AFrame::Swap evidence was retrieved before freezing the final
nonmatching submission. No Ghidra database write was performed.

Local raw evidence:

- build/asprite-duration-mcp-context.json
- build/asprite-duration-application-mcp.json
- build/asprite-duration-layout-mcp.json

The image SHA-256 is
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21.
Target `_ZN7ASprite15GetAnimDurationEi` is Thumb0x3638d5, instruction
extent0x3638d4..0x36392b,88bytes, SHA-256
c967ce6ca9acfce10b6e3aaca28c2b59a22c0af736485f2f4d2a1e804eadaab9.
Ghidra adds0x10000 to retail addresses. Unlike the earlier soft-float
targets, Ghidra lists the full body without a false-noreturn truncation.

The complete target has43 Thumb instructions and one ordinary direct call
to Application::GetInstance at retail0x3638e6 (target+18). It saves
r4/r5/r6/lr,16bytes, and uses no additional stack. There are no literal
pools, strings, globals, indirect calls or jump tables. It has two observed
callers, AnimObject::IsAnimOver at0x36314a and UpdateFrame at0x3632ae,
with no remaining pagination. Dynamic caller coverage is not claimed.

## Observed serialized data and temporal behavior

The function loads the data pointer at this+4, reads its animations-relative
offset at blob+48, and selects a12byte animation record. It computes and
retains that record pointer BEFORE calling Application::GetInstance, even
though the singleton result is unused. The call must not be deleted or
declared pure/const. After the call it reads a signed16bit count from record
bytes0/1. Nonpositive count returns integer zero.

For a positive count, it reloads this+4 AFTER the call, reads that blob's
animationFrames-relative offset at52 and forms the new frame-array base.
It retains the old animation-record pointer for the signed firstFrame at
record bytes2/3. It then sums the unsigned16bit little-endian duration
stored at byte2/3 of each9byte frame record, over count consecutive records.
Thus the pre-call animation pointer and post-call frame blob need not have
the same base. Moving the second data load before the call would lose an
observed behavior. Within the loop there are no calls; compiler hoisting
of stable loads must still be verified against the actual instructions.

Related Miami GetAnim at0x363479 independently establishes blob+48 and
record stride12; GetAFrame at0x363489 establishes blob+52 and stride9;
GetAFrameTime at0x363685 establishes signed firstFrame+2 and duration+2.
ASpriteData's existing verified constructor view supplies seven stored
relative-offset words at28/32/36/40/44/48/52; header names follow WCH and
remain provisional. Its first seven count words are named from the same
reference rather than invented padding.

ASprite constructor at0x363395 writes the primary vptr word0 and clears
data word4. _setPtr at0x363a59 stores its byte-pointer parameter at4 and
conditionally invokes ASpriteData::Swap. These support the retained
two-word ASprite prefix; allocation extent, virtual slots and the rest of
the class are not reconstructed. The separate existing partial classes
would need a common reviewed declaration before runnable C++ integration.

The target explicitly reads animation shorts and duration bytes through
byte loads and assembles little-endian values; signed animation values are
sign-extended, durations are not. Nine-byte frame strides can produce odd
addresses. The final source therefore models Anim as a packed12byte record
and decodes duration explicitly from two unsigned bytes. That is a serialized
format representation supported by observed access widths, not a claim of
original compiler attributes. Natural short alignment, packed-field access
and byte decoding produce materially different GCC loop induction choices.
The full unaccessed animation tail semantics remain provisional.

There are no index/null checks in the target. The candidate adds none.
Valid-buffer ownership, original return declarations and malformed-data
behavior are not proved. The positive signed16bit count bounds the sum of
unsigned16bit durations below INT_MAX for valid iteration counts; the
source's returned int is consistent with the observed integer accumulation.

## Dependency identity and strict verification

The only configured dependency is the external Thumb function
_ZN11Application11GetInstanceEv at0x282409,20bytes, SHA-256
ce8beb9c409e9967378c597eda06a4e83436022ebaa39d73bcd8fb07b1610da7.
Complete actual MCP bytes are
`024b034a7b449b581868704778173f00f4140000`.
Its body accesses singleton storage; this submission supplies no dependency
implementation or additional dependency credit.

Ignored harness build/verify_asprite_duration.py imports current main tools,
redirects ROOT/output to the worker worktree and configures only this symbol.
It pins the full dependency bytes against the retail ELF, generates a retail
reference, and runs normal strict object/linked verification. Proposed
nonactive settings are build/asprite-duration-proof/proposed-unit.json.
The current harness points at the retained nonmatching source. It will
reproduce a rejection, not a verified match. No compiler instruction was
patched and no assembly fallback or absolute call cast was used.

Base GCC4.4.0 flags:

```text
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
```

## Six candidates and preserved differences

1. WCH body with natural Anim shorts and natural unsigned-short duration
   pointer, base flags:74byte symbol. GCC emits aligned halfword accesses
   instead of Miami's byte reads and changes the loop induction.
2. Packed Anim and packed nine-byte AFrame time field, base flags:92bytes.
   Byte reads are present; GCC uses absolute pointer induction and different
   setup registers. Source is saved in the ignored candidate archive.
3. Same packed structs, base plus -mtune=xscale -fno-strict-aliasing:
   rejected on compiled size. Scheduling flags did not establish equality.
4. Packed Anim plus an aligned(1) unsigned-short typedef for duration,
   base plus -mtune=xscale -fno-strict-aliasing:88bytes, strict call metadata
   accepted, linked first mismatch at+0x16. GCC still emits LDRH for frame
   durations despite the requested typedef alignment; this is insufficient
   evidence of safe odd-address behavior and was not accepted.
5. Same aligned-typedef source, base flags:88bytes; first linked mismatch
   also at+0x16. The retained linked ELF is from this rejected candidate.
6. Packed Anim plus explicit little-endian byte duration decode, base flags:
   final retained94byte symbol. It reads bytes safely but changes register
   allocation and induction. Strict verifier rejects its size before linking.

Some early attempts emitted recovered Cygwin child-fork heap warnings.
Later candidate3/4/6 executions were clean terminal source-mismatch failures;
environment diagnostics are not treated as successful comparison evidence.
No seventh candidate was attempted. Saved source forms in the ignored
build/asprite-duration-proof archive are
ASpriteDuration-candidate1.cpp, ASpriteDuration-candidate2-packed.cpp and
ASpriteDuration-candidate4-aligned.cpp. The final candidate is the tracked
nonmatching source. These preserve the substantive natural/packed/bytewise
type differences instead of merely recording percentages.

## Exact artifacts and truthful objdiff

The current base/asprite-duration.o is candidate6,94bytes, with canonical
REL R_ARM_THM_CALL at+18 to undefined GetInstance. Its whole-file SHA-256 is
76fa7428a44e757f27295843e1a5eb22a2588afb137f230020facf530345786b;
symbol SHA-256 is
e910afabc1f8bcc13d752f6f1a08b45eb3f516de4abebcbb85deafccc6640bf6.
This is not a successful object verification because size differs.

candidate5-aligned-linked.elf is deliberately named for the earlier
88byte candidate, not misrepresented as candidate6's linked result.
Its whole-file SHA-256 is
29e9db08cee8caea44ebf5e2fb7db9aacf56dde559bc9d5c1fad3b741ea6a865;
symbol SHA-256 is
937692c410b4f6fa428078683dc5c1d57c095b1ee4f4b0a7b3c77b8cfaa72254.
Its strict call metadata passed but linked bytes differ from retail.
The original base/asprite-duration.elf has the same earlier-candidate
content and must not be paired with the final object as one build.

Objdiff3.8.1 report build/asprite-duration-proof/objdiff-report.json labels
the two comparisons explicitly: candidate6 raw65.60465%, candidate5 linked
66.674416%. They compare different candidates; neither is100% and neither
earns credit. Candidate6 was never linked after size rejection.

The next question is which independently verified serialized record view
and compiler loop-induction settings reproduce Miami's offset-index loop
without imposing aligned halfword accesses. Worker3's related GetAFrame
research may supply new format evidence; no further duration compilation
was attempted within this exhausted first-pass budget. Compiler gate was
released to worker3 and coordinator immediately at the bounded stop.
