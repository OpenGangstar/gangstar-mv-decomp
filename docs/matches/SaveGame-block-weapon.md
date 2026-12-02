# SaveGame BlockWeapon serialization pair

Status: first ordinary C++ candidate yields all106 selected linked bytes
exactly. Coordinator integration and independent checks govern progress credit.

Selected symbols are _ZNK8SaveGame11BlockWeapon5WriteEP10DataStream at
Thumb0x2cb5e5,54 bytes, and _ZN8SaveGame11BlockWeapon4ReadEP10DataStream at
Thumb0x2cb61d,52 bytes. Actual catalogue labels are persistence/game/pending.
They are the largest matched-WCH SaveGame serializer siblings: other V3D and
Ammo methods are36 bytes each. No individual SaveGame Block serializer exceeds
54 bytes; this related pair provides106 useful selected bytes.

Pinned WCH69988911f45f44aa0abe5305ed57be7161e1d984 marks both same-symbol
counterparts matched game code in SaveGame.cpp. Source adapts its SaveGame.cpp,
SaveGame.h and Persistence.h with MIT notice retained in
src/game/rendering/WCH-LICENSE.txt. Every Miami field and call is independently
established; WCH names are semantic leads rather than recovered field-name proof.

Actual Ghidra MCP at127.0.0.1:8084 retrieved both full54/52-byte memories,
all21/20 instructions, signatures, decompilation, incoming xrefs, callers and
callees, and outgoing refs from every selected instruction. Fresh helper,
Size and destructor contexts supplement the pair. Captures are
build/savegame-weapon-{mcp,related,vtables}.json and independently pinned
ELF extents/bytes/hashes are build/savegame-weapon-elf.json. Ghidra addresses
add0x10000 to retail even addresses. No Ghidra writes were made.

Both selected methods make six direct calls. Each first calls the qualified
Persistence::Block operation with unchanged this, then processes int fields
at offsets12,20,24,16 in that order and one byte at28. Write uses LDRSB before
WriteByte(int); Read stores only the low byte of ReadByte's integer result.
The source explicitly uses signed char for the observed outgoing sign
extension, independent of the compiler's plain-char default. No float
conversion, conditional branch, caller GOT/global access, local filename or
literal pool occurs in either selected body. There are no identified direct
callers; exported/vtable use prevents inferring that these methods are unused.

Base Read stores integer id4 and payloadSize8. Base Write writes id4 and
obtains the payload size through virtual Size at slot16 minus its base Size.
The observed base prefix is thus vptr0/int4/int8. Actual28-byte base and
BlockWeapon vtables at0x644290 and0x644310 contain two header words, D1,D0,
Read,Write,Size, giving address-point slots0/4/8/12/16. Weapon Size adds17
serialized bytes to base Size, corroborating four ints and one byte without
proving the complete allocated C++ extent. The selected function definitions
are actual GLOBAL FUNC; destructors are weak and remain declaration-only.

The partial declaration supplies the observed virtual order and field offsets;
it emits no vtable/destructor/Size body. The outer SaveGame declaration only
provides the nested-name scope. It does not claim the complete outer class,
inheritance, runtime ownership or combined-program ODR compatibility. External
base/helper declarations are ordinary imports pinned by actual full extents
and hashes in the unit proposal, with no additional helper credit. Existing
base implementation's virtual dispatch is a helper behavior, not reconstructed
by these selected bodies.

Source is src/game/persistence/SaveGameBlockWeapon.cpp. Proposed unit is
build/savegame-weapon-units.json and ignored harness build/savegame-weapon-verify.py.
It imports current coordinator tools through PYTHONPATH and scopes only own
ROOT/CONFIG. First candidate flags are established GCC4.4.0 -O2 ARMv5TE Thumb
PIC/function-data-sections/no exception-unwind and xscale tune. At most six
meaningful candidates per function may follow explicit gate. Full original
object relocation roles, helper fingerprints and complete linked retail-address
bytes must pass before any exact selected-byte claim. Data, padding and helpers
receive no selected credit.

The first candidate completed with terminal exit zero and no retry for both
selected functions. Current strict caller verification accepted all12 canonical
REL Thumb calls and independently pinned dependencies before normal linking.
Actual evidence/config are build/savegame-weapon/evidence.json and config.json.
Original compiler object and linked ELF are in its base directory, named
savegame-block-weapon.o and savegame-block-weapon.elf; the retail reference
object is target/savegame-block-weapon.o. No source/flag iteration was needed.

| Selected body | Complete raw symbol-span SHA-256 | Complete linked/retail SHA-256 | Raw objdiff | Linked objdiff |
|---|---|---|---:|---:|
| Write54 | 560d2a86cbd079bbda65f555fa860ad4011f52f4bbd20ea2e1ef0e0b04dce502 | ff92aab4a27207d2f416e57274bf9f85b5af6170d79ba0c39799dbec1b4c7b20 | 98.57143% | 100% |
| Read52 | d5fcac4e0239a8cf1a3b4416e4d261d36a4d879db1086852f0af13feb36d9c42 | b509fe6376a5aa41d657b8c171593ca1253001decd40031b4354b1bb908821bc | 98.5% | 100% |

The unresolved raw call spans are not retail-exact. Complete original linked
bytes equal the pinned retail bodies at their actual addresses. Objdiff reports
are build/savegame-weapon/object-objdiff.json and linked-objdiff.json; they use
original objects/ELF with no diagnostic rewritten view. The selected54-byte
Write span excludes its two-byte section alignment tail. No helper body,
vtable, destructor, padding, data or adjacent code earns selected-byte credit.


## Coordinator integration

The coordinator independently retrieved complete selected disassembly and
memory through live Ghidra MCP and reviewed the isolated evidence against
the active unit settings. The complete repository retail record verifies
all nine new functions (1,346 bytes) and preserves all 107 previous matches:
116/8,045 game functions and 4,576/918,742 code bytes. There is no game-data
or complete-unit credit. The two preserved main/Module Swap near matches
remain outside active verification units and earn zero credit.

Confirmed selected-function facts were appended through MCP to the original
Ghidra instruction comments without replacing earlier comments, then read
back exactly. The local annotation capture is
build/swap-family-mcp-annotations.json. Source-level partial-layout and ABI
uncertainties remain explicit; no speculative class/type repair was made.
