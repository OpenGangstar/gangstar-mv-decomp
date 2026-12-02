# Relocation-aware verification research

Read-only comparison of the current Miami tools and WCH reference tools.
No compiler runs, infrastructure changes or Ghidra writes were performed
for this investigation.

This document records the research baseline at main 02d590c. The first
external Thumb-call stage is now implemented and exercised by AnimObject::Load;
see docs/BUILDING.md and docs/matches/AnimObject-Load.md for its actual
verification contract. ARM PLT import bindings are now also implemented,
with instruction-decoded GOT/import identity and exact linked interworking
checks. The literal-placement and GOT-construction stages below remain
research proposals. The original sections retain their baseline findings.

## Current implementations

Miami tools/build.py verifies every configured symbol directly in its
ET_REL object before linking. It rejects any overlapping object relocation.
The linked ET_EXEC function must then have the configured address, mode,
size and retail hash and have no remaining relocation touching it.
tools/project.py already parses REL/RELA entries with relocation type,
target section, linked symbol-table name/index and implicit/explicit addend.
The ELF parser retains symbol type, binding, section and Thumb bit. These
are sufficient to validate a small linker-binding manifest without
introducing a relocation evaluator or changing compiler output.

WCH tools/build.py links candidate objects before checking functions.
tools/check.py rejects unresolved relocations in the checked linked span,
checks the retail symbol address, and compares its full bytes and size.
Thus WCH accepts ordinary compiler-produced relocations only after GNU ld
has resolved them. Miami currently stops before that stage.

WCH tools/thumb_bindings.py emits absolute Thumb symbol declarations with
.thumb_set. It validates the retail function and rejects a binding that
would replace any definition already supplied by a compiled object.
These declarations contain no function instructions. Linker-script address
assignments alone can lose Thumb metadata and cause wrong interworking.

WCH tools/retail_got.py uses ordinary C++ address references, compiled at
O0, to prime GNU ld's symbol traversal and reproduce global GOT order.
It binds absent retail symbols separately and excludes compiled definitions.
That code assumes WCH's 0x360 global-GOT offset, symbol traversal, compiler
and linker environment. Miami must derive its own layout. Copying the
constant or assuming GCC 4.2.1 and 4.4.0 linker identity is unjustified.

## Smallest useful first capability

Add an opt-in per-unit linked-code verification mode for a strict allowlist
of R_ARM_THM_CALL relocations to named, pinned retail Thumb functions.
Keep the existing relocation-free path as the default.

AnimObject::Load at Thumb 0x363019 is a small real proving target. Its
retail body is eight bytes with a direct Thumb call at 0x36301a to the
already matched AnimObject::Unload at 0x363011. It has no GOT, string,
stackguard or ARM PLT requirement. Its handwritten implementation would
remain ordinary source calling Unload. Selection and full MCP analysis
are still required before implementation. This investigation claims no
Load match.

An explicit manifest could record:

    linked_code: true
    external_functions:
      - name: _ZN10AnimObject6UnloadEv
        address: 0x363011
        isa: thumb

The record command, against the SHA-pinned ELF, must resolve each dependency
by name and original symbol value and capture immutable evidence including
section, extent, mode and hash. CI consumes that evidence and recompiles
the binding object from symbol declarations. Unspecified or ambiguous
dependencies must fail. A binding is external context, with zero code,
data, linking or function credit.

For a linked-code unit:

1. Compile the real C/C++ object unchanged.
2. Validate each selected object's relocation target section, place, type,
   target symbol and addend form. Require an allowlisted relocation and
   an exact declared dependency. Reject unknown relocations.
3. Ensure each external binding is genuinely undefined in every candidate
   and dependency object. Never preempt a reconstructed definition.
4. Assemble typed absolute Thumb declarations, with no executable bytes.
5. Link the selected sections at exact retail addresses with GNU ld.
   Keep selected sections explicitly; eliminate unrelated unselected
   functions rather than supplying dummy implementations for their imports.
6. Reject unresolved imports and unexpected dynamic relocations, overlapping
   placements, unexpected veneers inside selected spans, mode changes and
   code changes. Compare complete selected linked bodies to retail hashes.
7. Report the object as relocation-bearing, not raw-object byte matched.
   Objdiff remains diagnostic for object code. Exact linked verification
   authorizes only the selected reconstructed function bytes.

Do not erase relocations or mask mismatched instructions to pass the check.
An object with a relocated call naturally differs from final retail bytes.
Represent the two verification stages truthfully in evidence and reports.

## Increment toward Shop::UpdateLocalization

The current Miami listing at 0x360e08 contains direct Thumb calls to
StringManager and RenderFX, ARM BLX calls into retail PLT entries
(including 0x27eee0 and 0x27e850), stackguard access through the GOT, and
PC-relative literal words. Implementing only Thumb call bindings cannot
verify this whole function.

Next add explicitly typed ARM function bindings for reviewed retail PLT
entry addresses. Capture import identity, PLT entry range/hash and associated
R_ARM_JUMP_SLOT evidence from the pinned image. Binding an import to its
retail PLT address means referencing existing executable context; it does
not reconstruct or earn credit for the PLT or imported implementation.
Verify the final BL/BLX encoding, address parity and linker-selected
interworking against the target function bytes.

Literal strings require separate ordinary source definitions and exact
link placement. Capture their section, start, expected bytes/hash and
relocation semantics. An absolute address binding can supply read-only
context without data credit, but it cannot replace source whose compiled
literal layout is part of the candidate body. Unnamed constants and
merged suffixes need explicit half-open extents and independent evidence.

GOT support needs its own bounded research step. Derive Miami's GOT base,
slot ownership, local/global partition and dynamic relocations from its
image. Prefer a normal compiled reference harness, as WCH does, if it
reproduces the actual GNU linker layout. Verify every slot used by the
selected function and the expected relocation/import identity. Do not
copy WCH's global offset, fabricate padding, patch GOT values, or count
harness references as reconstructed game data.

Unknown global layouts, TLS, copy relocations, undefined runtime-address
assumptions and unwind/personality dependencies must remain rejected until
explicitly supported. Preserve the existing wider-overlap rejection for
TLS descriptors and copy relocations.

## Fixture invariants

- Synthetic Thumb caller to a typed absolute Thumb callee resolves exactly
  at a nonzero address and retains a Thumb entry bit.
- The same symbol declared ARM produces different interworking or fails;
  it must never be silently accepted by a byte mask.
- Missing, duplicated, wrong-address, wrong-mode or wrong-hash dependency
  evidence fails before progress publication.
- An external binding colliding with any compiled definition fails.
- R_ARM_THM_CALL is accepted only in opted-in selected code; unsupported
  ABS32/GOT/TLS/etc. relocations continue to fail in the first stage.
- An unresolved callee causes a hard link error; no weak-zero or no-op
  implementation is supplied to make a report.
- Moving the caller, callee or local branch changes the final comparison
  as appropriate; stale linked images cannot satisfy a failed build.
- The linked result must have exact extent, ISA, entry address and bytes.
  A veneer or unexpected instruction added inside the selected body fails.
- A supplied external call target gets zero progress even if its named
  address is a game function. Existing reconstructed dependency bytes
  are credited once through their own verification records.
- Existing relocation-free matches and CI hashes remain unchanged.
- Later ARM-PLT, string and GOT fixtures deliberately corrupt one mode,
  address, slot or import identity at a time and require rejection.

## Limits

This is a proposed first capability, not an implemented verifier. No larger
function is newly matched here. The design deliberately leaves Shop and
other GOT-bearing functions blocked until all of their actual dependencies
can be linked and verified without stubs or output rewriting.
