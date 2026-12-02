# GSGameloftLogo resource cleanup

Reference source is gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/app/GSGameloftLogo.cpp, GSGameloftLogo.h and core/StateBase.h.
Its catalogue labels dtor(const StateMachine*) matched. The cross-game
report pairs the 22-byte Miami body with a unique exact-byte and
normalized-symbol counterpart. License remains in
src/game/rendering/WCH-LICENSE.txt.

Miami Thumb symbol _ZN14GSGameloftLogo4dtorEPK12StateMachine is at
0x29a0f1, with instructions from 0x29a0f0 through 0x29a105.
Ghidra's image base adds 0x10000. MCP retrieved exact memory, complete
boundaries, disassembly, decompiler guidance, call graph and incoming
and instruction-level outgoing references before source transfer.

The body loads the resource pointer from this+4, tests it for null,
conditionally calls its vtable slot at byte displacement 4, then clears
the owner resource pointer unconditionally. It saves r4/lr (eight bytes),
has no local stack data, literal pool, global/string references or jump
table, and requires two-byte instruction and four-byte pointer alignment.
MCP reports no direct callers and one computed indirect call.

Both constructors at Ghidra 0x2aa088 and 0x2aa0a4 store a primary vtable
pointer at offset 0 and zero the resource at offset 4. The resource-creating
ctor hook at 0x2aa12c allocates 0x34 bytes, invokes ASprite::ASprite and
stores the result at offset 4. That hook also performs file-stream virtual
calls and invokes ASprite::MakeImage and GetAnim. These dependencies are
analyzed context, without claiming their code as newly matched.

MCP read the 60-byte owner vtable at 0x6529e0 and 16-byte ASprite vtable
at 0x6611a8 with their incoming references. ASprite's address point has
complete and deleting destructor entries, at Ghidra Thumb addresses
0x373e91 and 0x373edd. MCP inspection of the deleting destructor confirms
it calls the complete destructor followed by operator.delete. Thus ordinary
C++ delete through a virtual ASprite destructor models the observed slot.

The isolated owner declaration models one vtable word and resource pointer.
The reference StateBase has a vtable-only storage prefix. Full inheritance,
all virtual slots and source class extents remain unresolved. The const
StateMachine pointer is encoded in the mangled name and unused by this body.
The void return follows the reference. Ghidra's database currently labels
the function stdcall and misidentifies the incoming object as StateMachine;
that decompiler inference is not adopted.

The WCH Thumb symbol is 0x2e2539. The transferred readable body uses ordinary
delete through the partial ASprite virtual-destructor interface, followed
by a null assignment. GCC 4.4.0 with the established ARMv5TE Thumb flags
matches on the first source candidate. Both record and an independent build
report:

```text
OK _ZN14GSGameloftLogo4dtorEPK12StateMachine: 22 bytes at 0x29a0f1 (compiled and linked)
```

Objdiff CLI 3.8.1 reports 100.0 percent. This adds 22 verified body bytes.
The worker made no Ghidra modifications. Suggested coordinator annotation:
resource at this+4, null-guarded virtual deleting-destructor dispatch,
unconditional pointer clearing afterward, with complete class layout and
original return declaration left provisional.

## Coordinator reproduction

The coordinator independently rebuilt all configured units against the pinned
retail library. All 59 game functions retained exact object and linked bytes.
Objdiff 3.8.1 reports 100 percent for every configured function. Confirmed
observations were synchronized through Ghidra MCP with the uncertainties
above retained. Game coverage is 520 bytes; data and full-unit credit remain zero.

The coordinator attempted the MCP prototype setter, which rejected the
calling-convention syntax and const-qualified StateMachine pointer type.
Readback confirmed no signature change. The confirmed owner-pointer behavior
is retained in disassembly comments; the database prototype remains unresolved.
