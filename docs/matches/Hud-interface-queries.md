# IHud and walking-HUD queries

Reference source is gangstar-wch-decomp revision
69988911f45f44aa0abe5305ed57be7161e1d984. IHud::isVisible and
IHud::isWalkingHud are defined in src/game/hud/CCameraHud.cpp with the
visible member declared in IHud.h. CWalkingHud::isWalkingHud is defined
in src/game/hud/CWalkingHud.cpp. All three reference catalogue entries
are matched. License is retained in src/game/rendering/WCH-LICENSE.txt.

The cross-game report pairs each target with a unique exact-byte and
normalized-symbol candidate.

| Method | WCH Thumb symbol | Miami Thumb symbol | Body bytes |
| --- | --- | --- | ---: |
| IHud::isVisible() const | 0x322c0d | 0x2b48a5 | 4 |
| IHud::isWalkingHud() const | 0x322c11 | 0x2b48a9 | 4 |
| CWalkingHud::isWalkingHud() const | 0x325691 | 0x2b7b15 | 4 |

Ghidra MCP on port 8084 confirms the Miami program SHA-256 is
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21.
Its image base adds 0x10000 to repository instruction addresses. MCP
retrieved complete boundaries, disassembly, four-byte memory reads,
decompiler output, callers/callees, incoming references and instruction
outgoing references for all three functions.

IHud::isVisible reads one byte at this+4. The other bodies return zero
and one respectively. No direct caller or callee was recovered. Incoming
references are external entry points, and no instruction has an outgoing
reference. The bodies have no global/string, jump-table, stack or literal
references. Thumb alignment is two bytes. The visibility byte itself
needs no stronger alignment.

MCP inspected CCameraHud's constructor at Ghidra 0x2c48b8 and CWalkingHud's
constructor at 0x2c7b18. Both write the visibility byte at offset 4 and
store a vtable pointer at offset 0. MCP also read both 32-byte vtable
objects at Ghidra 0x652ee8 (IHud) and 0x652f80 (CWalkingHud) and queried
their incoming references.

The isolated IHud storage view models only that vtable word and visibility
byte. The CWalkingHud declaration is layout-independent. Original return
types follow the reference bool declarations. Ghidra leaves database return
signatures undefined and labels the constant bodies stdcall; those defaults
do not establish the original C++ declaration. Full class sizes, inheritance,
virtual slots and original unwind settings remain unresolved. Missing
direct references do not exclude indirect virtual calls.

The existing ARMv5TE Thumb GCC 4.4.0 flags reproduce all three weak
definitions. Record and build report:

```text
OK _ZNK4IHud9isVisibleEv: 4 bytes at 0x2b48a5 (compiled and linked)
OK _ZNK4IHud12isWalkingHudEv: 4 bytes at 0x2b48a9 (compiled and linked)
OK _ZNK11CWalkingHud12isWalkingHudEv: 4 bytes at 0x2b7b15 (compiled and linked)
```

Objdiff CLI 3.8.1 reports 100.0 percent for all three. The group adds
twelve verified body bytes. No data or complete-unit credit is claimed.
No Ghidra modifications were made by the worker.
