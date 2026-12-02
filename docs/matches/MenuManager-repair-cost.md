# MenuManager repair cost

Adapted from gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuManager.cpp
and src/game/hud/MenuManager.h. The cross-game database classifies both
counterparts exact with byte and normalized-symbol agreement. WCH's
counterparts occupy four bytes at 0x2e3eb5 and 0x2e3eb9.
The existing reference license is retained in
src/game/rendering/WCH-LICENSE.txt.

Ghidra MCP inspected the pinned Miami library using its +0x10000 image-base
translation. The setter at retail Thumb symbol 0x3548f9 is four bytes at
Ghidra 0x3648f8. The getter at retail 0x3548fd is four bytes at Ghidra
0x3648fc. The setter stores its int argument into this+80; the getter loads
the same word. Ghidra identifies thiscall members with undefined database
return types. The const qualification and int parameter are encoded by
the symbols; the getter's int return follows the reference provisionally.

MCP supplied complete disassembly, memory bytes, function boundaries,
callers/callees, incoming references, outgoing instruction references
and decompiler guidance. The bodies have no calls, stack access, global
or string references, jump tables or literal pools. They require Thumb
two-byte instruction alignment and four-byte object-field alignment.
The setter is called by Shop::trigger. Getter call sites appear in
GSCarRepairMenu::update and GSCarRepairMenu::ctor.

MCP disassembled both MenuManager constructors at 0x365dc4 and 0x365fc0,
and related caller bodies. Constructors initialize this+80 to zero and
establish the zero-offset vtable pointer and the preceding initialized
words. The 16-byte MenuManager vtable was read at Ghidra 0x660290
(retail 0x650290), together with its references.

The source uses the reference's partial prefix layout. Fields and types
before repairCost remain provisional, including unresolved storage at
28..39. Complete class size, virtual dispatch and original unwind settings
remain unresolved. Only the paired offset-80 accessors are submitted.
No Ghidra database writes were made by this worker.

GCC 4.4.0 with the existing isolated ARMv5TE Thumb flags reports:

```text
OK _ZN11MenuManager13setRepairCostEi: 4 bytes at 0x3548f9 (compiled and linked)
OK _ZNK11MenuManager13getRepairCostEv: 4 bytes at 0x3548fd (compiled and linked)
```

Objdiff CLI 3.8.1 reports fuzzy_match_percent 100.0 for both functions,
with eight matched code bytes. Raw MCP results are retained locally in
build/menu-repair-mcp-context.json, menu-repair-mcp-related.json and
menu-repair-mcp-vtable.json. Verifier output and objdiff output are retained
in build/menu-repair-record.log and menu-repair-objdiff.json.

Proposed coordinator annotations: setter stores the int argument into
this+80; getter reads the same 32-bit field. Both four-byte Thumb bodies
match GCC 4.4.0 object and linked retail bytes. Full layout and original
getter return type remain provisional.
