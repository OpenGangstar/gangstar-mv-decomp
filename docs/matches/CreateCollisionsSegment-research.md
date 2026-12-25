# CCustomBatchGridSceneNode::CreateCollisions(void*) (0x2d2904, 516 B)

## Update 2026-12-25: matched (r29-w5)

The function is in `src/game/rendering/CCustomBatchGridSceneNode.cpp`, unit `tu-batch-grid`. Attempts: 5 in this visit, 11 in all. Each
form kept the changes of the one before it.

1. `firstVertex` as `int`, and `int` and `unsigned int` conversions of the handle. 512 bytes. The type of `firstVertex` gives retail's
   operand order `index + firstVertex`.
2. `positions` declared before the index buffer is mapped, and the byte offset of a segment in a named local. 512 bytes. The position
   gives retail's copy of `streams` in r7 before the first call; the second scheduler moves only the `+ 20` behind the call.
3. An explicit `if (size > 0)` around the loop, and the source lookup in a derived class. 512 bytes. The test halves the frequency of the
   loop. The mesh buffer then has more weighted references than the handle, so the two stack slots change places, and `vertices`
   gets r8 before the three vector addresses get sl, r9 and fp. The two last cold blocks also change places.
4. The same source written with the classes of the unit. Same code as form 3.
5. The first lookup reads the mesh through a derived class, the second through the base. Exact, 516 bytes.

Form 5 follows from the reload registers. Retail loads the handle twice, into r2 and r4, and then loads the segment array into r2, so the
multiplication comes before that load. While both lookups use the same pointer, FRE shares one load of the array. A value with two uses is
not substituted into the addition, so its load is expanded before the multiplication. Two pointers of different types have different value
numbers, each load has one use, and CSE merges them only after expansion. The class name `CCompiledBatchMesh` is ours; the code
proves only that the two loads are not shared before RTL.

The older notes follow.

Retail `_ZN25CCustomBatchGridSceneNode16CreateCollisionsEPv`, Thumb 0x2d2905,
516 bytes. Zero credit. Former source `nonmatching/rendering/CustomBatchGridCreateCollisions.cpp` (removed, in the Git history),
reconstructed from Miami assembly.

Externals:
- `IBuffer::map(E_BUFFER_READ_MAP_ACCESS) const`
- `IReferenceCounted::drop`
- the static 9-argument `CreateCollisions` overload at 0x2d094d

Verified details:
- Grid pool: `m_grid` at +300, with cells +8, stride +112, ranges +20
  (8-byte entries) and groups +32 (20-byte entries; mesh buffer at +0,
  firstCell u16 at +12).
- Collision info at cell+44: type (short) at +0, bodies vector* at +4, and a
  triangle vector at +8/+12. Each triangle is 10 bytes: u16 indices[4]
  (0xFFFF means none) and a bool at +8.
- The mesh buffer is held in an intrusive_ptr (inline grab; drop without a
  null check, because of VRP). The index buffer is mapped but unused. The
  position stream is `(SVertexStream*)(streams + 1)` on a 20-byte header:
  pointer arithmetic, so the base stays in a register. Vertex stride is the
  u16 at +14.
- vector3d has user copy ctor/operator= (memberwise word copies).
- `IBuffer::unmap` is inline: map count in the low five bits of byte +23
  (masked manually, not a bitfield), virtual unmapImpl at +36 when byte +22
  bit 5 is set, then the byte is cleared.
- The solid flag must come from an accessor (`getType() == 9 ||
  getType() == 10`) to avoid the range-test fold.

Kept version: 250 vs 252 instructions. Remaining:
- Stack slots: the cell id is spilled at sp+36 and the mesh buffer at sp+32
  (ours are swapped).
- Retail reloads the id twice.
- Retail keeps `streams` in r7 as well as sp+40.
- Retail adds `index + firstVertex` in that operand order.

Next hypotheses: declare firstVertex as `int`; convert the void* id
separately at its two uses (cell lookup and range lookup); try a different
declaration order of the mesh-buffer pointer and the id.

Free recheck 2026-12-25 (not counted): `nonmatching/rendering/CustomBatchGridCreateCollisions.cpp` in today's `tu-batch-grid`: 512/516, 443 differing bytes.
