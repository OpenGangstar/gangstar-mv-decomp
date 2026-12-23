# CollisionMesh::setMesh research

Inactive source for `_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE`
(0x2a5b6c, 704 bytes). No credit. This source compiles to 700 bytes; the literal pool starts at
0x2b0, against 0x2b4 in retail. Every call, branch and block agrees.

`resizePointsToZero` stands in for the local clone `vector<vector3df>::resize.clone.3`
(0x2a5b44, 40 bytes); it would become a local extra.

## Attempts (3)

1. `std::vector` references cast from the members: the members were reached through a second
   pointer, the division of the index count moved out of line, and the position pointer was
   added up after the bounds were reset.
2. Member templates on GameVector, `switch` for the primitive type, a constructor for
   Triangle and a position reader object: everything agrees up to register numbers except the
   position sum and the triangle loop.
3. **Kept:** the reader stores the sum as a vector pointer, which fixes the position sum.

## Open

Only the triangle loop differs in structure. Retail keeps the index pointer in r9 and steps a
byte offset (`adds r3, r0, r5; ldrh [r3, #2]; ldrh [r0, r5]; ldrh [r3, #4]`), and reloads the
triangle count from the stack. This source steps the pointer itself. The ivopts dump gives
the pointer a cost of 1 per access and the offset 18 to 21, so retail's base cannot have been
loop invariant for that pass. The remaining differences (order of the stack address
registers at the top, r0/r1/r2 choices in reloads) look like results of the extra register
used by that loop.
