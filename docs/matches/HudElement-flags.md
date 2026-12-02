# HudElement flag queries

The reference is gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984, src/game/hud/HudElement.cpp,
HudElement.h and the FrameInterfaces.h and TouchInterfaces.h declarations.
License is retained in src/game/rendering/WCH-LICENSE.txt.

Ghidra MCP inspected the pinned Miami library on port 8084. Ghidra's
image base is 0x10000, added to repository instruction addresses.
The three eight-byte Thumb functions are:

| Method | Retail symbol value | Ghidra body start | Tested flag bit |
| --- | --- | --- | --- |
| isVisible() const | 0x2b82fd | 0x2c82fc | 0 |
| isBlinking() const | 0x2b8305 | 0x2c8304 | 4 |
| isUsed() const | 0x2b8339 | 0x2c8338 | 1 |

MCP supplied function boundaries, instructions, memory bytes, decompiler
guidance, incoming references and call graphs. All three read one
32-bit word at this+12. No body instruction has an outgoing reference.
There are no calls, strings, globals, jump tables, literals or stack
accesses in these bodies. Thumb instructions require two-byte alignment.
The data load expects a four-byte-aligned object.

MCP disassembly of both constructors at 0x2ca7ac and 0x2ca7f8 shows
pointer stores at object offsets 0/4/8 and flags initialization at 12.
The symbol table identifies a 124-byte HudElement vtable at retail
0x6434f8, read through MCP at 0x6534f8 with its incoming references.
The related ARM thunk at Ghidra 0x2c8324 subtracts eight from this and
branches to the isUsed body. It is analyzed but earns no credit here.

The source uses a partial storage view with three opaque vtable pointers
and flags. The interface identities follow the reference inheritance.
Complete object size, virtual slots, inheritance details and remaining
fields are not established by these getter matches. The bool return
follows the reference; returning 0 or 1 alone cannot prove the original
source type. Ghidra identifies thiscall members but leaves the signature
return undefined. Confirmed flag observations and uncertainties were
synchronized through MCP EOL comments without assigning inferred types.

GCC 4.4.0 with the configured ARMv5TE Thumb flags verifies each object
body and linked body at its retail address. Objdiff 3.8.1 reports 100.0
percent for all three. Record and build report:

```text
OK _ZNK10HudElement9isVisibleEv: 8 bytes at 0x2b82fd (compiled and linked)
OK _ZNK10HudElement10isBlinkingEv: 8 bytes at 0x2b8305 (compiled and linked)
OK _ZNK10HudElement6isUsedEv: 8 bytes at 0x2b8339 (compiled and linked)
Verified 12/8045 game functions, 62/918742 code bytes, 0/67236 data bytes
```

Existing matches pass. Original assembly remains tracked. This adds
24 body bytes with zero data or full-unit completion credit.
