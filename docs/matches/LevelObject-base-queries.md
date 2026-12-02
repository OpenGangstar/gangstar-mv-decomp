# LevelObject base health and mesh queries

Reference source is gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/world/LevelObject.cpp and LevelObject.h. All three reference
catalogue entries are matched, and each cross-game comparison has a unique
exact-byte and normalized-symbol counterpart. License is retained in
src/game/rendering/WCH-LICENSE.txt.

| Method | WCH Thumb symbol | Miami Thumb symbol | Bytes |
| --- | --- | --- | ---: |
| getMaxHealth() const | 0x2f74ed | 0x29f49d | 4 |
| getHealth() const | 0x2f74f1 | 0x29f4a1 | 4 |
| getSkinMesh() | 0x2f74f9 | 0x29f4d1 | 4 |

Before source transfer, Ghidra MCP retrieved boundaries, instructions,
memory bytes, signatures, decompiler guidance, call graphs, incoming
references and outgoing references at both instructions of each body.
Ghidra's image base adds 0x10000 to repository instruction addresses.
All three bodies return zero without accessing this or other memory.
No direct caller or callee was recovered, and incoming references are
external entry points. No instruction has an outgoing reference. There
are no global/string, structure-field, jump-table, stack or literal
references. Thumb instruction alignment is two bytes.

MCP also read the 216-byte LevelObject vtable at Ghidra 0x652d78 and
queried its incoming references. The source uses layout-independent
partial declarations and preserves the weak symbol bindings.
The health int returns and mesh void-pointer return follow the reference.
Constant-zero bodies cannot distinguish the complete original types.
Ghidra leaves database return types undefined and labels the bodies
stdcall; those defaults do not replace the mangled C++ member identity.
Full class hierarchy, virtual slots and original unwind settings remain
unresolved. Missing direct references do not exclude virtual calls.

GCC 4.4.0 with the established ARMv5TE Thumb flags reproduces:

```text
OK _ZNK11LevelObject12getMaxHealthEv: 4 bytes at 0x29f49d (compiled and linked)
OK _ZNK11LevelObject9getHealthEv: 4 bytes at 0x29f4a1 (compiled and linked)
OK _ZN11LevelObject11getSkinMeshEv: 4 bytes at 0x29f4d1 (compiled and linked)
```

Objdiff CLI 3.8.1 reports 100.0 percent for each. This group adds twelve
verified body bytes, with no data or complete-unit credit. The worker
made no Ghidra modifications. Suggested coordinator annotations should
record constant-return behavior and preserve unresolved return types.
