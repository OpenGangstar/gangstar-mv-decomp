# Mission message and state accessors

Reference implementations and prefix fields are in gangstar-wch-decomp
69988911f45f44aa0abe5305ed57be7161e1d984, src/game/missions/Mission.cpp
and Mission.h. The reference license is retained in
src/game/rendering/WCH-LICENSE.txt.

| Function | Miami Thumb symbol | WCH Thumb symbol | Bytes |
| --- | --- | --- | ---: |
| setTextToPrint(int) | 0x2e4c85 | 0x335c11 | 6 |
| getCurrentMessage() const | 0x2e4cb5 | 0x335c49 | 4 |
| getState() const | 0x2e4d51 | 0x335c99 | 4 |

The cross-game report classifies each pair exact with byte and normalized
symbol agreement. Ghidra MCP retrieved full function context before source
changes: exact bytes and disassembly, function bounds, decompiler guidance,
callers/callees, incoming references, and outgoing references for every
instruction. Ghidra addresses add 0x10000 to even retail addresses.

setTextToPrint writes its int argument to this+20 and returns that value.
getCurrentMessage reads the same word. getState reads this+28. These
functions have no calls, global/string references, jump tables, literal
pools or stack accesses. Thumb instruction alignment is two bytes;
word-field accesses require four-byte object alignment.

Both constructors at Ghidra 0x2f5848 and 0x2f58c8 were inspected through
MCP. They initialize every prefix word through offset28 and establish a
vtable pointer at zero. MCP also read the 16-byte Mission vtable and its
incoming references at Ghidra 0x657408 (retail 0x647408).

The submitted class is a partial storage view through state. Prefix field
names follow WCH and remain provisional beyond the directly observed
message/state behavior. Complete class extent, virtual slots and original
return declarations remain unresolved. Int returns follow the reference;
the setter's int argument is encoded by its mangled name.

No Ghidra writes were made by the worker. Proposed coordinator annotations
record the confirmed field offsets, setter return value, exact body
verification and provisional types/layout.

The isolated harness uses the existing pinned retail loader, reference
object generator and object/linked verifier with GCC 4.4.0 and the existing
ARMv5TE Thumb flags. It reports:

```text
OK _ZN7Mission14setTextToPrintEi: 6 bytes at 0x2e4c85 (compiled and linked)
OK _ZNK7Mission17getCurrentMessageEv: 4 bytes at 0x2e4cb5 (compiled and linked)
OK _ZNK7Mission8getStateEv: 4 bytes at 0x2e4d51 (compiled and linked)
```

Objdiff CLI 3.8.1 reports 100.0 percent for each function, 14 total matched
bytes. Raw local evidence is in build/mission-accessors-mcp-context.json,
mission-accessors-mcp-related.json, mission-accessors-verify.log and
mission-accessors-objdiff.json. Coordinator reproduction is required before
game-progress credit.
