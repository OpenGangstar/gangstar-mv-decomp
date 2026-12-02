# Vehicle reader with an independently registered local-string profile

The selected function is Structs::Vehicle::Read(DataStream&), weak Thumb
0x29df79, instruction address 0x29df78, complete size 464 bytes. Retail SHA-256
is `66fb726e94ff66e87ef700c93e6c59b743182517ab098f8ff28ffe03bccacf1d`. The source is
src/game/core/StructsVehicle.cpp, adapted from WCH commit
69988911f45f44aa0abe5305ed57be7161e1d984, GameObjectManager.cpp and ObjectData.h.
The retained MIT notice is src/game/rendering/WCH-LICENSE.txt.

## Observed implementation and compiler

Fresh actual Ghidra MCP supplied the complete 464-byte span, all 182
instructions and every instruction's outgoing references, full callers,
callees and signatures, related Basic/stream/allocator implementations,
structure offsets and filename consumers before source reconstruction.
Independent memory reads agree with the pinned retail ELF. The coordinator
refreshed complete live MCP and appended/read back confirmed comments.

The 64-byte Basic prefix is followed by the observed scalar/string fields
through offset 232. The count at 100 allocates an integer array at pointer
104. The signed loop and original CustomAlloc arguments are preserved:
count*4, Vehicles-header filename, diagnostic line 194 and kind 2. All 45
calls are ordinary direct calls: Basic once, ReadInt 28 times, ReadFloat
12 times, CustomAlloc once, ReadAndAllocateString twice and ReadBoolean once.
Float results are transported as words without numeric conversion.

The readable body remains unchanged from the single compiler-object probe;
only its promotion comment and relative license reference changed. Field
meanings, full original declarations, return type, whole-library weak/ODR
behavior and invalid-count/allocation/stream policy remain unproved. No
runtime guard or numeric policy is added to obtain a match.

GCC 4.4.0 reproduces the object with these unit-specific flags:

```text
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale
```

The complete compiler object hash is
`c750392985f5171cf877d8ef16035d944befd4ea6f126bc37d17f134417115f6`.
The unresolved 464-byte symbol hash is
`0075a060e81fcb352d69c215ec8aa1203d701a2111bf078064fd60a46727eddb`.
Raw unresolved calls/literals are not retail-exact. The closed object profile
`vehicle_read_local_string_v1` checks the entire template, all 47 ordered
roles, six independently pinned helpers, weak/Thumb identity, imports,
section ownership and exact mapping symbols. Only then does a read-only
same-byte REL-header projection validate the 45 canonical Thumb calls.

## The distinct string and padding extents

The compiler's sole `.rodata.str1.4` section contains 68 bytes. Its first
66 bytes are one NUL-terminated filename, hash
`233e86efdd3ed06b194f37d10c2290f99db9ee2d9401f7b57ef47404b5cb1632`.
Two compiler-emitted zero padding bytes follow. The complete 68-byte hash is
`f2719aaeab02e2aeee2dd645b0a5bd7482879d8763a373acdcaa37a7a499fa5c`.
Both unique retail spans begin at 0x5b9218, have no effective relocation or
overlapping named object, and precede the next string at 0x5b925c.

The registered descriptor independently pins full-pool size/hash, string
size/hash and exact padding size/bytes. Embedded NULs, missing terminator,
changed padding, a duplicated string prefix, or metadata substitutions fail
even when another storage hash is supplied. The descriptor does not inherit
SpawnPoint's 76-byte single-string assumption. Filename and padding are
uncredited context, not invented named retail data objects.

## Relocations, normal link and complete proof

There are 45 canonical R_ARM_THM_CALL relocations with implicit addend -4.
GOTPC25 at +456 targets the undefined global GOT symbol with addend 358;
GOTOFF24 at +460 targets the original local NOTYPE `.LC0`, pool offset zero,
with addend zero. Both full literal words are inside the selected extent.

LDR consumers at +88/+90 use aligned PC offset 92 and reach +456/+460.
ADD-PC at +94 instead uses architectural PC offset 98. For F=0x29df78,
G=0x673b88 and S=0x5b9218, normal GNU ld relocation yields:

```text
GOTPC  = G + 358 - (F + 456) = 0x003d5bae
GOTOFF = S - G               = 0xfff45690 modulo 2^32
(F + 98) + GOTPC = G; G + GOTOFF = S
```

The fixed recipe passes canonical `structs-vehicle-read.o` with its directory
as CWD and exact input-section selectors. It places `.vehicle_read` at
0x29df78 and `.vehicle_filename` at 0x5b9218. The unchanged complete 68-byte
input pool is linked normally; actual GNU ld output retains all 68 bytes.
There is no byte patch, manual filler, replacement helper or fake GOT origin.

The original linked body must match all 464 bytes, size, Thumb value and weak
binding. Full GOT/PLT bytes, all normalized relocation/import/global identities
and EABI5 flags must agree. The pool must have exact readonly PROGBITS flags,
alignment, entry size and bytes, one canonical local STT_SECTION and no
allocated-section/dynamic-relocation overlap. `.LC0` may disappear normally;
a surviving label must have exact local identity. The map separately proves
one full text contribution and one full 68-byte pool contribution by the
canonical object. Additional contributors, fills and adjusted extents fail.

Input, parsed/disk retail, map and output hashes are bound before/after the
normal build. Live generation and retail-free replay have their own fixed
profile, object, source and DSO pins. Constructor and Spawn defaults,
descriptors, manifests, digests and source recipes remain unchanged.

The explicit mode is `miami_vehicle_local_string_v1`; context profile is
`miami-vehicle-local-string-v1`. Versioned record:
config/android-arm-vehicle-local-string-context.json. Its semantic digest is
`55e80275ea23787230898d59c371b5305d0aef63eaa3575634fdb8161695eb64`.
Only its early metadata source pin differs from the prior recipes:
`8d6d69982c81aafe0baaae6b0a3246f29c462da644787431ef0d32560e7f4cc7`.
The other three generated sources retain their existing hashes.

## Reproduction and credit boundaries

The full pinned-retail record verifies 107 game functions and 3,230 code
bytes while preserving all 106 previous game matches. Only this selected
464-byte function is added; the pool, padding outside selected extents,
context, helpers and complete units receive zero extra credit. Reproduce with
`python -m tools record`, catalogue/progress regeneration and
`python -m tools build`. `python -m tools ci` rebuilds solely from recorded
metadata and committed source, without the private retail image.

After original-image proof, the existing byte-preserving selected-symbol
view permits objdiff 3.8.1 to report 100%. That separate zero-based diagnostic
is uncredited and never substitutes for original object/linked verification.
Ignored evidence includes build/vehicle-production-unit.log,
build/vehicle-full-record.log and the selected `.context` directory's map and
provenance. Original research is described in
[Vehicle design](../VEHICLE-LOCAL-STRING-VERIFICATION-DESIGN.md) and
[earlier Weapon/Vehicle evidence](Structs-weapon-vehicle.md).
