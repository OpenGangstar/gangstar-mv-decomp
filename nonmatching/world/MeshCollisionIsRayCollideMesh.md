# MeshCollision::isRayCollideMesh research

Inactive source for `_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE`
(0x2a29bd, 1228 bytes). No credit. Adapted from WCH MeshCollision.cpp; the
Miami mesh loop is reconstructed from assembly.

Externals: `CMatrix4<float>::getInverse` (0x28499d), `vector3d<float>::normalize`
(0x28fe79), `MeshCollision::checkCollision` (0x2a27c1, declared without
`weak`), `IBuffer::map(E_BUFFER_READ_MAP_ACCESS) const` (0x42b5c5),
`IReferenceCounted::drop` (0x2820ed), PLT `memset` (plt_got 0x673d68),
`__aeabi_fmul/fadd/fsub/fcmplt`.

Verified Miami facts:
- `matrix4 inverse;`: memset of the 64 bytes, four separate identity stores
  (M[0], M[5], M[10], M[15] as separate statements give the retail order),
  then the flag byte at +64. `getAbsoluteTransformation` is virtual slot +56.
- Members: node +0, mesh +4 (`getMeshBufferCount` +16, `getMeshBuffer` +20,
  which returns an intrusive_ptr by value), bounds +8..+28, lengthSquared +32,
  rayDirection +36.
- After the count call, a local intrusive_ptr copy of the mesh is taken; each
  buffer is held in an intrusive_ptr built by conversion from the returned
  temporary (grab, then the temporary is dropped).
- Mesh buffer: vertex streams +8, index buffer +12, index offset +16,
  vertex count +20. The index buffer is mapped but unused. The loop reads
  vertices i+2, i+1, i directly from the position stream (streams+20; stride u16 +14)
  with no index lookup.
- Inline `IBuffer::unmap` model as in CustomBatchGridCreateCollisions.

Kept version: 552 vs 551 instructions, same call sequence and block layout.
Remaining (286 normalized lines) is register allocation and scheduling:
- Line-copy and matrix loads come in a different order.
- Reload uses r0..r3 round-robin for `this` in retail, but only r1..r3 here.
- In the inner loop retail computes the `i * stride` address before `(i+1) * stride`, using a copy of i.
- On the return path, the buffer sits in a low register in retail but in sl here.

## Attempts (4 of 6; stopped, no concrete hypothesis left)

1. Direct triangle3d construction from three stream reads: 545 vs 551.
2. Copy the three vertices into const locals first: retail load/store pattern, 552 vs 551.
3. `positions->Stride * i` for the third vertex: no change.
4. **Kept:** separate identity-element statements in the matrix ctor: prologue store order matches.
