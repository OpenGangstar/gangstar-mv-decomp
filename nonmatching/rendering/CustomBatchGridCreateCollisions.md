# CCustomBatchGridSceneNode::CreateCollisions(void*): near match (6/6 attempts)

Retail `_ZN25CCustomBatchGridSceneNode16CreateCollisionsEPv`, Thumb 0x2d2905,
516 bytes. Zero credit. Source `CustomBatchGridCreateCollisions.cpp`,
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
