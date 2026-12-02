# MenuManager tutorial and state accessors

Reference implementations are in gangstar-wch-decomp
69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuManager.cpp,
with prefix declarations from src/game/hud/MenuManager.h.
The retained reference license is src/game/rendering/WCH-LICENSE.txt.
All four functions have exact byte and normalized-symbol counterparts.

| Method | Miami symbol value | WCH symbol value | Bytes | Behavior |
| --- | --- | --- | ---: | --- |
| setTutorialIds(int,int) | 0x3548d9 | 0x2e3e8d | 6 | Store words at this+72/76 |
| isInGameMenu() const | 0x354985 | 0x2e3f15 | 4 | Return word at this+68 |
| getCharAutoLineFeed() | 0x35499d | 0x2e3f2d | 4 | Return constant 17 |
| getMapMode() const | 0x357b49 | 0x2e65d1 | 4 | Return word at this+60 |

Ghidra MCP retrieved exact disassembly, memory bytes, boundaries,
decompiler guidance, incoming references, call graph and outgoing references
for every instruction before source changes. Ghidra's addresses add
0x10000 to even retail instruction addresses. The functions are Thumb,
have no callees, and access no strings, globals, literal pools, stack
storage or jump tables. Instructions are two-byte aligned and word fields
require four-byte object alignment. The constant getter accesses no object
storage. Decompiler output remains guidance; default return declarations
remain undefined.

The existing repair-cost investigation inspected both MenuManager
constructors at Ghidra 0x365dc4 and 0x365fc0. Both initialize words at
60/68/72/76, confirming the prefix fields used here. The existing partial
storage declaration already represents these offsets, so this extension
adds no storage fields. Full class size and virtual layout remain unresolved.
The int return declarations follow the reference provisionally. The
tutorial setter's two int arguments are encoded by its mangled name.

An isolated harness restricted CONFIG to menu-manager-repair-cost and
called the existing pinned load_retail, retail_records, prepare_targets
and verify functions. GCC 4.4.0 used the existing ARMv5TE Thumb flags.
Results were:

```text
OK _ZN11MenuManager14setTutorialIdsEii: 6 bytes at 0x3548d9 (compiled and linked)
OK _ZNK11MenuManager12isInGameMenuEv: 4 bytes at 0x354985 (compiled and linked)
OK _ZN11MenuManager19getCharAutoLineFeedEv: 4 bytes at 0x35499d (compiled and linked)
OK _ZNK11MenuManager10getMapModeEv: 4 bytes at 0x357b49 (compiled and linked)
```

The prior repair-cost setter/getter also pass. Objdiff CLI 3.8.1 gives all
six functions fuzzy_match_percent 100.0, with 26 matched code bytes in the
unit. New functions contribute 18 bytes after coordinator reproduction.
Raw local evidence is build/menu-state-mcp-context.json,
build/menu-state-verify.log and build/menu-state-objdiff.json.

No Ghidra writes were performed by the worker. Proposed comments record
the confirmed word offsets or constant return, exact body verification,
and provisional return types and complete layout.
