# PhysicAttributes::ComputeShortestPath research

Inactive patch against `src/game/world/PhysicAttributes.cpp` for
`_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f`
(0x2af084, 1984 bytes). No credit. The function is complete: every call, field offset,
constant and branch of the retail listing has a counterpart.

Measured on the object file, not linked: 1960 bytes against 1984, 903 instructions against
913, opcode similarity 0.660. The frame size (484) agrees.

## Facts

- A* over the triangle neighbour tables. Tables 0 to 2 hold the neighbour of each edge, 3 to
  5 its region, 6 the search status: `m_AStarStatusIncrement + 1` is open, `+ 2` is closed,
  and the counter grows by 3 per search.
- `AStarNode` (24 bytes): surface, region, parent surface, parent region (ushort), cost
  (float, +8), path cost (float, +12), three ushorts at +16 to +20, the last one 0xffff.
- Its equality is `surface == && region ==`; GCC folds the two ushort compares into one word
  compare. A hand-written word compare gives different induction variables.
- The goal is a default `PhysicInfo`, not one made from `target`, and the path walk reads
  `closed[-1]`. Both are retail behaviour, so the function never finds a real path.
- The last float argument is unused.
- Library callees: the clones at 0x2a6048 (`_M_insert_overflow_aux`, fill count 1) and
  0x2a6620 (`_M_fill_insert_aux`, count 1), and `stlp_priv::__copy` at 0x2a5508. The patch only
  declares them. A linked match needs verified stand-ins.
- Ghidra gave the control flow, the calls and the constants correctly. It shifted the
  arguments of the calls that return a structure through a hidden pointer.

## Attempts (5)

1. List operations written out by hand: 2092 bytes, similarity 0.23.
2. Named search keys and a loop with break: 1922 bytes, 0.495, frame as retail.
3. Signed index compared as unsigned: 1952 bytes, 0.502.
4. Field-by-field `operator==`: 1956 bytes, 0.560. The open-list search inside the edge loop
   then agrees.
5. `while (found == -1 && open.size() != 0)`: 1960 bytes, 0.660.

## Remaining differences

- The registers of `this`, the index, zero and the closed list from the prologue on.
- Retail indexes the goal search and the parent search with a byte offset (`[base + offset]`,
  offset += 24). This source gets a moving pointer: the offset candidate costs more in the
  ivopts dump.
- Retail places the goal search loop out of line at the end of the function.
- Forms 2 to 5 also change 109 bytes of `CollisionMesh::intersectLine`, which is exact
  without the patch. That has to be solved before the function can be selected.

## Next hypothesis

One more use of `i * 24` in the two searches (for example `list[i]` through `operator[]` after
the search, or an iterator difference) would make the byte offset the cheaper candidate.
