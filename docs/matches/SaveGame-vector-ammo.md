# SaveGame vector and ammunition serializers

Status: first ordinary C++ candidate produces all144 selected linked bytes
exactly. Coordinator integration and independent checks govern progress credit.

| Symbol | Retail Thumb | Bytes | Complete retail SHA-256 |
|---|---|---:|---|
| _ZNK8SaveGame8BlockV3D5WriteEP10DataStream | 0x2cb555 | 36 | 71facdbe388d1dc5a0614ee2f60650bc1f5bfacfd07ef38173741c7f021d539d |
| _ZN8SaveGame8BlockV3D4ReadEP10DataStream | 0x2cb579 | 36 | b6239daf53bd112f6e6332119a2a143b1190e6ee611ad8ad8f7836058a0040eb |
| _ZNK8SaveGame9BlockAmmo5WriteEP10DataStream | 0x2cb59d | 36 | 6639925a90cc33515889563e82d65a83c18f42bcd48f669b7036225df2c42217 |
| _ZN8SaveGame9BlockAmmo4ReadEP10DataStream | 0x2cb5c1 | 36 | b01e2264c0576a1f591297390db295fbd7c106b33222419f90841374093a5b02 |

These four remaining sibling methods are actual persistence/game/pending
catalogue entries with GLOBAL FUNC/default-visibility ELF definitions. Pinned
WCH69988911f45f44aa0abe5305ed57be7161e1d984 has unique same-mangled-symbol
counterparts marked matched game in SaveGame.cpp. Source adapts its
persistence/SaveGame.cpp, SaveGame.h and Persistence.h; MIT notice retained in
src/game/rendering/WCH-LICENSE.txt. WCH field names remain provisional leads.

Actual Ghidra MCP at127.0.0.1:8084 freshly retrieved full36-byte memories,
all14 instructions per function, metadata, decompilation, incoming xrefs,
callers/callees and outgoing refs from every instruction. Captures are
build/savegame-v3d-ammo-mcp.json, with Size/destructor contexts in related.json
and actual table reads/xrefs in vtables.json under the same prefix.
Independent full ELF identities/bytes/hashes and decoded table slots are in
build/savegame-v3d-ammo-elf.json. All four MCP memories/instructions equal
their complete ELF spans. Ghidra addresses add0x10000 to retail even addresses.
No Ghidra writes were made.

Each selected method first calls qualified Persistence::Block::Read or const
Write, then makes three direct typed stream calls for word fields12,16,20.
V3D uses ReadFloat/WriteFloat; Ammo uses ReadInt/WriteInt. All16 calls are
ordinary Thumb direct calls. No selected body accesses GOT/global/local
filename data, contains a literal pool, converts numeric types, branches or
dispatches a virtual call. No direct callers are identified, while actual
vtables hold these exported methods; lack of a direct call is not nonuse proof.

The V3D Write decompiler incorrectly prints a chain of floating return values.
Actual instructions load this+12,+16,+20 into r1 immediately before each call,
while r0 is stream. WriteFloat's true mangled float argument and actual helper
instructions corroborate soft-float register bits in r1; ReadFloat returns
raw bits in r0 and the caller stores them unchanged. Ordinary float members
and calls reproduce that ABI without fixed-point conversion or VFP assumptions.
Complete abstract float semantics, host compiler behavior and original field
names remain outside this selected-body proof.

Base Read stores id4/payloadSize8; its vptr is0. Base Write writes id4 and
uses virtual Size at slot16 minus base Size. Actual28-byte V3D/Ammo vtables
at0x6442d0/0x6442f0 have two header words then D1,D0,Read,Write,Size. Fresh
Size contexts add12 serialized bytes to base Size, independently consistent
with three words. The source declares this prefix and virtual order without
defining a destructor, vtable, Size method or helper body. The outer SaveGame
declaration only establishes the nested scope. Partial declarations do not
claim a complete shared runtime header, outer inheritance, allocated extent,
ODR compatibility or original weak-preemption behavior.

Source is src/game/persistence/SaveGameVectorAmmo.cpp; unit proposal is
build/savegame-vector-ammo-units.json. All six helper fingerprints are full
actual retail extents/hashes in that proposal and independent ELF capture.
They cover base Read/Write and stream Read/Write Int/Float. No helper credit.
The ignored harness build/savegame-vector-ammo-verify.py imports current main
tools via PYTHONPATH, scoping own ROOT/CONFIG. Initial flags are established
GCC4.4.0 -O2 ARMv5TE Thumb PIC/sections/no exception-unwind plus xscale tune.
At most six meaningful candidates per function may follow explicit gate;
three materially different identical unmatched outputs stop earlier. Canonical
relocations/helper identities and complete original linked bytes at pinned
addresses must pass before any match claim. Context, helpers, padding and
data remain uncredited.

The first candidate completed with terminal exit zero without a source or flag
change. Current strict validation accepted all16 original canonical Thumb call
relocations and six independently pinned helper identities before GNU ld linked
the ordinary calls. Each complete36-byte linked symbol equals its retail hash
listed above at the original address. No float conversion or helper substitution
was needed. All compiler/as/ld/objdiff processes terminated before gate release.

The raw Write symbol spans both have SHA-256
757cb7fdb33890d15bab2a457d97bd14b317e95e1244a1f2906f7eb189a7c402;
the raw Read spans both have SHA-256
623b98db86616fd1da46abd26e232e241bd6684ca8c7581743bf4242e5ab77f7.
These identical unresolved templates do not establish call-target identity;
their distinct original relocation records and complete linked retail comparison
do. Raw unresolved objects are not retail-byte exact.

Actual config/evidence are build/savegame-vector-ammo/config.json and
evidence.json. Original compiler object and linked ELF are
base/savegame-vector-ammo.o and base/savegame-vector-ammo.elf in that directory;
retail reference is target/savegame-vector-ammo.o. Objdiff reports are
object-objdiff.json and linked-objdiff.json: each raw relocation-aware symbol
scores98.57143%, and each complete original linked symbol scores100%.
No rewritten diagnostic view or parser workaround was required. Only the four
selected144 game-code bytes are proposed; all helper/context/data/padding and
whole-unit completion remain uncredited.


## Coordinator integration

Independent source and original-output reviews passed. The complete retail
record preserves 116 previous verified functions and verifies all thirteen
new selected functions (266 bytes): 129/8,045 game functions and
4,842/918,742 code bytes. Data and complete-unit credit remain zero. Previous
unit settings, existing database rows and preserved zero-credit near matches
remain unchanged. Full repository rebuild and integration gates follow.

The coordinator independently retrieved selected bytes, disassembly,
function metadata and calls through live MCP. Confirmed selected facts were
appended to existing Ghidra instruction comments and read back exactly;
local capture is build/accessors-stat-serializers-mcp-annotations.json.
Partial types and other documented uncertainties were not promoted into
unverified signatures or complete layouts.
