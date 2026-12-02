# Persistence block size and stream assignment

Reference source is gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/persistence/Persistence.cpp and Persistence.h. Its matched
catalogue records Block::Size at 0x3432cd and SetDataStream at 0x343305.
The cross-game report classifies both as exact with bytes_and_symbol
evidence. The reference license is retained in
src/game/rendering/WCH-LICENSE.txt.

Miami's Thumb symbols are _ZNK11Persistence5Block4SizeEv at 0x2ca661
and _ZN11Persistence13SetDataStreamEP10DataStream at 0x2ca6c5.
Each sized extent is four bytes. Ghidra MCP inspected the corresponding
bodies at 0x2da660 and 0x2da6c4, using its 0x10000 image-base adjustment
for the pinned library.

MCP retrieved function boundaries, exact disassembly, memory bytes,
signatures, decompiler output, call graph, incoming references and outgoing
references at every instruction. Block::Size returns the constant eight
without object access. SetDataStream writes its pointer parameter to
this+4. Neither body has callees, global/string references, literals,
jump tables or stack accesses. Eight direct call sites reach Block::Size,
including derived block size methods and serialization functions.
Nine direct call sites reach SetDataStream from save/load/preferences code.
The instruction alignment is two bytes. The stream store uses a
four-byte-aligned pointer field.

Both Persistence constructors were inspected. They initialize the
stream pointer at offset four and store the vtable pointer at offset
zero. MCP also retrieved the 16-byte Persistence vtable and 28-byte
Block vtable with incoming references. The final Block vtable word
points to the Thumb Size method. A related BlockInt::Size body calls
the base method and adds four.

The source uses a partial Persistence storage view with an opaque
vtable pointer and DataStream pointer. Nested Block is only a declaration
for the layout-independent Size body. Complete class and block layouts,
virtual slots and data ownership remain unresolved. Ghidra leaves the
return types undefined; int Size and void SetDataStream follow the
reference provisionally. The DataStream pointer parameter is established
by its mangled symbol. The constant eight is a serialized base-block
size, not a claim that the full polymorphic C++ object occupies eight bytes.

Raw local MCP evidence is in build/persistence-mcp-context.json and
build/persistence-mcp-related.json.

The first candidate matched using GCC 4.4.0 and the existing ARMv5TE
Thumb flags in the isolated persistence-block-stream unit. Both record
and build completed with:

```text
OK _ZNK11Persistence5Block4SizeEv: 4 bytes at 0x2ca661 (compiled and linked)
OK _ZN11Persistence13SetDataStreamEP10DataStream: 4 bytes at 0x2ca6c5 (compiled and linked)
```

Objdiff CLI 3.8.1 reports 100.0 percent for both functions. The pair adds
eight verified game-body bytes, with no data, complete-unit or virtual
layout completion credit. Original assembly remains tracked.
Reproduction output is retained in build/persistence-record.log,
build/persistence-build.log and build/persistence-objdiff.json.

Proposed coordinator comments:

- Ghidra 0x2da660: retail symbol 0x2ca661 is a four-byte Thumb body
  returning eight. The int return follows WCH provisionally. This
  serialized size does not establish full Block object layout.
- Ghidra 0x2da6c4: retail symbol 0x2ca6c5 stores the DataStream pointer
  at this+4. Constructor also initializes this field and stores a
  vtable pointer at this+0. Complete virtual layout remains unresolved.
