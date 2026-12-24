# PhysicAttributes::IntersectRayTriangle research

Inactive source for
`_ZN16PhysicAttributes20IntersectRayTriangleERKN6glitch4core8vector3dIfEES5_S5_S5_S5_PfPS3_`
(0x2a91c4, 1036 bytes). No credit. Uses the class views of PhysicAttributes.cpp.

Measured diff of the kept source: 1032 bytes against 1036, 39 normalized lines, all of
them register choices inside the two u/v blocks (retail keeps the u product in r5 and
offset.Z in r9; this source swaps them). The prologue, the block order, the call sequence and
every stack slot agree.

## Attempts (6)

1. Explicit component constructors for edges and offset, `__builtin_expect(u > det, 1)` in the
   positive branch: same size, 30 lines, only two pairs of stack slots swapped.
2. The test in an always_inline helper without expect: u operands swapped, the shared
   `return false` block follows the first test instead of the second (507 lines).
3. `operator-` for the edges, expect 0 on both negative-branch u tests: 1044 bytes, 425 lines.
4. As 3 with component constructors for the edges: 1044 bytes, 400 lines.
5. `operator-` edges, expect 0 on `u > 0` only: all slots right, det in r6 instead of r10
   (1040 bytes, 220 lines).
6. **Kept:** expect 0 on `u < det` only: 1032 bytes, 39 lines.

## Findings

- Building `offset` with the component constructor, not `operator-`, gives retail's
  `offset.c * p.c` operand order. The same change should apply to the free
  `intersectRayTriangle` (0x2a8dc8) and to `CollisionMesh::intersectRayTriangle` (0x2a9a58),
  whose notes list that operand order as open.
- `operator-` for edge2 gives retail's ascending stack slots.
- The expect hints only shift block frequencies. Retail's frequencies lie between those of
  forms 1 and 6.

## Next hypothesis

Find the unhinted form whose positive second test prefers the shared `return false` block;
its natural frequencies should then also fix the registers.

## Attempt 9: `RayTriangleNamedCrossProduct.patch`

Round 21, worker r21-x2; one extra compile allowed by the user.
Attempts so far: 9. A miss, worse than the saved form. The result is in `IntersectRayTriangle.md`.
