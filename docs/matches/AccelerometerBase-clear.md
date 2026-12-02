# AccelerometerBase::clear

Transferred from gangstar-wch-decomp
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/input/AccelerometerBase.cpp and AccelerometerBase.h. Reference
license remains in src/game/rendering/WCH-LICENSE.txt. The cross-game
report pairs WCH Thumb symbol 0x34d40d with Miami 0x368615 as exact with
byte and normalized-symbol agreement.

Ghidra MCP retrieved the pinned Miami function's exact disassembly, memory
bytes, boundaries, callers/callees, incoming references, every instruction's
outgoing references and decompiler guidance before source changes.
Ghidra's +0x10000 image base gives body range 0x378614 through 0x378625.
The 18-byte Thumb body copies 32-bit words from object offsets 4/8/12
to 16/20/24, then copies offset12 to offsets40 and28. It has no calls,
stack access, global/string references, literal pools, jumps or jump tables.
Instruction alignment is two bytes; word accesses require four-byte object
alignment.

The reference names these fields x/y/z, baselineX/Y/Z and minX/maxX.
The unusual minX=maxX=z assignment is preserved from both the reference
and Miami's observed instructions. Coordinate meanings remain provisional.

MCP also inspected both constructors at 0x3789a4 and 0x3789d8,
moved at 0x3787cc, _calcAngles at 0x3786d4 and update at 0x378628.
Constructors establish the vtable pointer and zero the sample words.
moved stores its float parameters at 4/8/12, uses floating comparison
helpers on bound words at 28/32/36/40/44/48, and calls _calcAngles.
This supplies float-width evidence beyond clear's bit-preserving copies.
Ghidra's floating-point decompilation has unresolved register arguments,
so source reconstruction uses instruction offsets and the reference types.
MCP read the 24-byte vtable at Ghidra 0x661438 (retail 0x651438) and its
incoming references.

The submitted partial view ends at maxX. minY/minZ provide the observed
intervening bound words; they are not padding. Complete class size,
inheritance, virtual slot meanings and original return declaration remain
provisional. No Ghidra writes were performed by this worker.

The unchanged readable reference source matches on the first compile with
GCC 4.4.0 and the existing isolated ARMv5TE Thumb flags:

```text
OK _ZN17AccelerometerBase5clearEv: 18 bytes at 0x368615 (compiled and linked)
```

Objdiff CLI 3.8.1 reports fuzzy_match_percent 100.0, matched_code 18.
The isolated harness uses the pinned retail loader, reference object
generator and existing object/linked verifier. Local evidence is retained
in build/accelerometer-clear-mcp-context.json,
accelerometer-clear-mcp-related.json, accelerometer-clear-verify.log and
accelerometer-clear-objdiff.json.

Proposed coordinator annotation records the confirmed word copies, float
evidence from moved, exact body verification and complete-layout uncertainty.

## Coordinator reproduction

The coordinator independently rebuilt all configured units against the pinned
retail library. All 59 game functions retained exact object and linked bytes.
Objdiff 3.8.1 reports 100 percent for every configured function. Confirmed
observations were synchronized through Ghidra MCP with the uncertainties
above retained. Game coverage is 520 bytes; data and full-unit credit remain zero.
