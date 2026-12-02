# FileManager index queries

Reference source is gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/persistence/FileManager.cpp and FileManager.h. The reference
license is retained in src/game/rendering/WCH-LICENSE.txt.

| Method | Miami Thumb symbol | Ghidra body start | WCH matched symbol | Bytes |
| --- | --- | --- | --- | ---: |
| _GetNumMappings | 0x2818e5 | 0x2918e4 | 0x2d3501 | 6 |
| _GetDvdName(int) | 0x281905 | 0x291904 | 0x2d3521 | 10 |
| _Debug_GetMaxFileCount | 0x2819f5 | 0x2919f4 | 0x2d361d | 6 |

All three cross-game relationships are exact with bytes_and_symbol
evidence in the existing report. Ghidra MCP retrieved exact disassembly,
memory bytes, function boundaries, signatures, decompiler output,
callers/callees, incoming references and outgoing instruction references.
Ghidra's image base is 0x10000, added to repository even addresses.
The pinned retail SHA-256 is
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21.

The count queries dereference the member pointer at this+0 and return
its first 32-bit word. The DVD-name query reads the entry-array pointer
at index+4, scales the signed int argument by eight, and returns the
first pointer in that entry. Related _GetMapping, _GetName and the
constructor were inspected through MCP. The partial source view keeps
the reference MappingIndex and two-pointer FileEntry representation.

The three bodies are Thumb, use aligned 32-bit loads, have no direct
callees, literal pools, global or string references, jump tables, stack
accesses or outgoing static references. No static FileManager::s_mgr
definition is needed. The member accesses introduce no relocations.
Instruction alignment is two bytes; the represented objects and pointers
require four-byte alignment under the tested target ABI.

Ghidra identifies thiscall members but leaves the database return types
undefined. Int counts and const char* DVD-name returns follow the WCH
declarations provisionally. The full FileManager extent, ownership and
lifetime of index/entries, and semantic meaning of all remaining fields
are unresolved. The caller-supplied index retains the original unchecked
access semantics. No virtual layout is introduced by this partial view.

GCC 4.4.0 with the existing ARMv5TE Thumb flags matched the first candidate.
Both record and build completed successfully and printed:

```text
OK _ZN11FileManager15_GetNumMappingsEv: 6 bytes at 0x2818e5 (compiled and linked)
OK _ZN11FileManager11_GetDvdNameEi: 10 bytes at 0x281905 (compiled and linked)
OK _ZN11FileManager22_Debug_GetMaxFileCountEv: 6 bytes at 0x2819f5 (compiled and linked)
```

Objdiff CLI 3.8.1 reports 100.0 percent for all three symbols. The
family adds 22 verified game-body bytes, with zero data or full-unit
completion credit. Original assembly remains tracked.

Raw local evidence is in build/filemanager-mcp-context.json,
build/filemanager-mcp-related.json, build/filemanager-record.log,
build/filemanager-build.log and build/filemanager-objdiff.json.

Proposed coordinator MCP comments:

- 0x2918e4 and 0x2919f4: verified six-byte Thumb body reads this+0
  member pointer, then returns its first 32-bit word. Int count follows
  the WCH reference provisionally. Full index ownership remains unresolved.
- 0x291904: verified ten-byte Thumb body reads the entry pointer at
  *(this+0)+4 and the first pointer of entry id with stride eight.
  Const char* return follows WCH provisionally; full storage is unresolved.
