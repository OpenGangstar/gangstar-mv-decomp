# CarSoundCallbacks assignment

Reference source is gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/vehicles/CarSounds.cpp and CarSoundCallbacks.h. The cross-game
report pairs the Miami symbol at 0x36a289 with the matched WCH symbol
at 0x34f1d5 as exact, with bytes_and_symbol evidence. The source license
is retained in src/game/rendering/WCH-LICENSE.txt.

The assigned symbol is _ZN17CarSoundCallbacksaSERKS_ and has a 22-byte
Thumb extent at repository instruction address 0x36a288.
Ghidra MCP retrieved its exact instructions and bytes, boundaries,
signature, decompiler output, incoming references, caller/callee list
and references from every instruction. Ghidra's corresponding start
is 0x37a288 because its image base adds 0x10000.

The body performs five ordered 32-bit load/store pairs at object offsets
0, 4, 8, 12 and 16. Register r0 remains the destination pointer on return.
There are no outgoing calls, globals, string references, literal pools,
jump tables or stack accesses. The instruction alignment is two bytes
and object words require four-byte alignment.

Both constructors at Ghidra 0x37a208 and 0x37a244 were inspected through
MCP and store callback addresses into those same five words. The related
CarSounds::RegisterCallbacks at Ghidra 0x37a3c0 calls this operator.
The assignment needs no constructor, global definition or relocation.

The five function-pointer signatures and reference return follow WCH
provisionally. The original callback return types and float conventions
are not independently proven by a pointer-only assignment. Ghidra currently
models an undefined return in the function database and prints void in
its decompiler output; the unchanged r0 and reference source support the
chosen reference return without proving the exact original declaration.
The 20-byte copied prefix is established; object extent beyond that
prefix, ownership and constructor semantics remain outside this body match.

Raw local MCP evidence is retained in build/carsoundcallbacks-mcp.json.

The first candidate compiled with GCC 4.4.0 and the existing ARMv5TE
Thumb flags in the isolated car-sound-callback-assignment unit.
Both record and build completed successfully and printed:

```text
OK _ZN17CarSoundCallbacksaSERKS_: 22 bytes at 0x36a289 (compiled and linked)
```

Objdiff CLI 3.8.1 reports 100.0 percent for this 22-byte symbol.
This adds 22 verified game-body bytes and grants zero data or complete-unit
credit. Original assembly remains tracked. Logs and the objdiff result
are in build/carsoundcallbacks-record.log, build/carsoundcallbacks-build.log
and build/carsoundcallbacks-objdiff.json.

Suggested coordinator annotation at Ghidra 0x37a288:

> Retail symbol 0x36a289 copies five consecutive 32-bit callback pointer
> words at offsets0/4/8/12/16. Destination r0 is retained on return.
> Callback signatures and reference return follow WCH provisionally;
> full object extent and original callback ABI remain unresolved.

## Coordinator reproduction

The coordinator independently rebuilt all configured units against the pinned
retail library. All 55 game functions retained exact object and linked bytes,
including the nine pre-existing HUD flag functions under XScale tuning.
Objdiff 3.8.1 reports 100 percent for every configured function. Confirmed
observations were synchronized through Ghidra MCP, with the uncertainties
above retained. Game coverage is 444 bytes; data and full-unit credit remain zero.
