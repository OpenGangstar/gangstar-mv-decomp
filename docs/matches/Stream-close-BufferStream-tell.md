# Stream close and BufferStream position

Reference source is gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/persistence/Stream.cpp, Stream.h, BufferStream.cpp and BufferStream.h.
The cross-game database classifies both assigned functions as exact with
bytes_and_symbol evidence. Reference license remains in
src/game/rendering/WCH-LICENSE.txt.

Ghidra MCP inspected the pinned Miami SHA-256
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21
at image base 0x10000. MCP supplied boundaries, exact disassembly and
memory bytes, decompiler guidance, signatures, calls, incoming references
and outgoing references for every instruction.

| Function | Retail Thumb symbol | Ghidra body | Size |
| --- | --- | --- | ---: |
| Stream::Close() | 0x36a061 | 0x37a060 through 0x37a065 | 6 |
| BufferStream::Tell() const | 0x368fc9 | 0x378fc8 through 0x378fcf | 8 |

Close writes zero to byte offset 4. Tell reads the word at offset 0x418
into r0. Neither body has calls, strings, global references, jump tables,
literal pools, stack accesses or vtable dispatch. Code alignment is two
bytes; Tell expects four-byte object alignment. Incoming references and
call graphs are retained in build/stream-pair-mcp.json for coordinator review.

Related Stream constructor disassembly at Ghidra 0x37a028 writes a vtable
pointer at offset 0 and false at byte 4. BufferStream constructor at
0x379538 initializes its trailing fields including position at 0x418.
Ghidra's constructor instruction-body ranges omit their inline literal
pools, so those ranges are not substituted for ELF symbol extents.
MCP also read the 44-byte Stream and BufferStream vtables at 0x661610
and 0x661550 and their incoming references.

Related BufferStream::Close at Ghidra 0x3790c8 uses an inline-buffer
address this+5 and capacity 1024. The reference declares an actual
1024-byte local buffer. Tail padding from the Stream base can be reused,
so the precise inline-buffer offset requires care in any future full
layout reconstruction. This Tell match establishes only the emitted
position access, not the complete class layout or virtual slots.

The storage views retain the reference Stream base and real local-buffer
and trailing-field declarations. The opaque vtable pointer permits this
isolated compilation without reconstructing virtual dispatch. Field names,
the bool flag interpretation and Tell's int return follow the reference.
The raw word load alone does not prove original signedness or return type.
Ghidra identifies thiscall members but leaves the return signatures undefined.

With existing GCC 4.4.0 ARMv5TE Thumb flags, record and build verify:

```text
OK _ZN6Stream5CloseEv: 6 bytes at 0x36a061 (compiled and linked)
OK _ZNK12BufferStream4TellEv: 8 bytes at 0x368fc9 (compiled and linked)
```

Ghidra reports seventeen direct callers of Stream::Close and no direct
callers of Tell. Its missing indirect references do not rule out virtual
dispatch. Objdiff CLI 3.8.1 reports 100.0 percent for both bodies.

The pair adds fourteen game-code bytes, with zero data or full-unit
completion credit. Original assembly is retained.
