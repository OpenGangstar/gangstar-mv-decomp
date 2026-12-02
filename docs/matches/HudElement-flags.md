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

## Flag setters

The same WCH reference defines show, setHand(bool) and setUsed(bool).
Before transfer, Ghidra MCP retrieved each exact body, memory bytes,
boundaries, signature, incoming references, call graph, decompiler guidance,
and outgoing references at every instruction. The bodies access the same
word at this+12 and preserve all unrelated bits.

| Method | Retail Thumb symbol | Ghidra start | Bytes | Effect |
| --- | --- | --- | ---: | --- |
| show | 0x2b82f1 | 0x2c82f0 | 10 | Set bit 0 |
| setHand(bool) | 0x2b830d | 0x2c830c | 24 | Set or clear bit 3 |
| setUsed(bool) | 0x2b8341 | 0x2c8340 | 24 | Set or clear bit 1 |

The setters use local conditional branches, with no calls, global or
string references, jump tables, stack accesses or literal pools. The
existing constructor and vtable observations apply to the shared storage
view. Virtual dispatch and the complete object layout remain unmodeled.
The bool parameter is encoded in the mangled setter symbols. The void
return follows the reference. Ghidra identifies thiscall members but
leaves their database return types undefined.

GCC 4.4.0 reproduces the reference source with the existing unit flags.
Record and build verify each object and linked extent. The new results are:

```text
OK _ZN10HudElement4showEv: 10 bytes at 0x2b82f1 (compiled and linked)
OK _ZN10HudElement7setHandEb: 24 bytes at 0x2b830d (compiled and linked)
OK _ZN10HudElement7setUsedEb: 24 bytes at 0x2b8341 (compiled and linked)
Verified 15/8045 game functions, 120/918742 code bytes, 0/67236 data bytes
```

This adds 58 verified body bytes. Existing queries remain matched.
Objdiff 3.8.1 reports 100.0 percent for all six HUD functions. Confirmed
setter observations were synchronized to Ghidra through MCP EOL comments.

## Hide, reset and previous-frame touch state

Ghidra MCP retrieved the complete context for hide (Ghidra 0x2c82e0),
reset (0x2c8ed8), setWasInRegionLastFrame (0x2ca968) and the related
SetElemRegion (0x2ca8cc). Context includes exact instructions and memory,
boundaries, signatures, calls and instruction references.

Hide clears flag bits 0/1 at offset 12 and writes zero to byte offset 40.
The bool setter writes its argument to byte offset 40. Reset clears only
flag bit 1. The WCH reset also zeroes its unknown52 member; Miami's
ten-byte body has no such write, so the transfer omits it.

The partial storage view now includes four coordinate words at 16/20/24/28,
two unresolved words at 32/36, and previous-frame touch state at 40.
SetElemRegion's four stores confirm coordinate-word offsets; the reference
float types and coordinate meanings remain provisional. Prior constructor
observations supply the zero-initialized words. These fields represent
observed storage, without establishing the full class or its virtual layout.
The new functions have no calls, string/global references, jump tables or
stack access. Data alignment remains four bytes and instruction alignment
two bytes. Mangling establishes the setter's bool parameter; void returns
follow the reference.

The same GCC 4.4.0 unit flags verify:

```text
OK _ZN10HudElement4hideEv: 16 bytes at 0x2b82e1 (compiled and linked)
OK _ZN10HudElement5resetEv: 10 bytes at 0x2b8ed9 (compiled and linked)
OK _ZN10HudElement23setWasInRegionLastFrameEb: 6 bytes at 0x2ba969 (compiled and linked)
Verified 18/8045 game functions, 152/918742 code bytes, 0/67236 data bytes
```

This adds 32 bytes. Existing matches remain verified.
