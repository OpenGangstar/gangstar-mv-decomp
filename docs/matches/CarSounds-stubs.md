# CarSounds playback stubs

These definitions follow gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/vehicles/CarSounds.cpp and CarSoundCallbacks.h. WCH's matched
catalogue lists IsSoundPlayingStub at 0x34f17d and PlayStub at 0x34f181.
The cross-game report classifies both counterparts as exact with
bytes_and_symbol evidence. The reference license remains in
src/game/rendering/WCH-LICENSE.txt.

Ghidra MCP at port 8084 verified the pinned Miami SHA-256
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21.
Its image base is 0x10000. MCP retrieved boundaries, disassembly, memory,
decompiler guidance, signatures, incoming references, call graphs and
outgoing references for every instruction.

| Function | Retail Thumb symbol | Ghidra body | Size |
| --- | --- | --- | ---: |
| IsSoundPlayingStub(int, int) | 0x36a1f1 | 0x37a1f0 through 0x37a1f3 | 4 |
| PlayStub(int, bool, float, float) | 0x36a1f5 | 0x37a1f4 through 0x37a1f9 | 6 |

The bodies return zero and -1 respectively without reading their
arguments or any storage. There are no calls, strings, globals, structure
offsets, jump tables, stack accesses, vtable accesses, or outgoing
references in either body. Code alignment is two bytes. Ghidra reports
only external entry-point incoming references and no direct callers or
callees. This does not rule out indirect callback use.

The related CarSoundCallbacks constructor was inspected at Ghidra
0x37a208. It initializes five callback-pointer slots through GOT-loaded
values. WCH's callback declarations establish the reference bool and int
returns. Those returns remain provisional for Miami because ordinary
return types are absent from the mangling and these constant bodies
cannot distinguish all integer return types.

Ghidra's database signatures use undefined returns and its generic
__stdcall label. Its PlayStub decompilation suggests ulonglong from
unmodified argument registers. That inference is not adopted. The
float parameters are encoded in the symbol but unused here, so matching
these functions does not establish the full floating-point calling ABI.

The car-sound-stubs unit uses the existing GCC 4.4.0 ARMv5TE Thumb flags.
Both record and build compare object bytes and linked bytes at the
original retail addresses:

```text
OK _Z18IsSoundPlayingStubii: 4 bytes at 0x36a1f1 (compiled and linked)
OK _Z8PlayStubibff: 6 bytes at 0x36a1f5 (compiled and linked)
```

Objdiff CLI 3.8.1 reports 100.0 percent for both functions. This isolated
pair adds ten game-code bytes and grants zero data or full-unit completion
credit. The worktree's base matches remain verified.
