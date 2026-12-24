# PhysicAttributes::SetHeightAttributes (`_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo`, 0x2ad584, 820 B)

Status: nonmatching after 6 attempts (round 9, worker audio). GOT generic mode (got-tools-v2).
Census kinds: PLT and RELATIVE-named (the PhysicAttributes statics).

Best (the kept source): 820/820 B, 80 non-reloc diffs.
- Control flow, all float libcalls and the store layout match retail.
- Miami reads the packed heightmap: `s_heightmapPosition` has 3 shorts per vertex, with X and Y scaled by 4. The WCH-style edge tests then select the triangle. Tree-sink reproduces retail's lazy vertex conversions.
- The WCH Vector3 form (non-trivial copy constructor and `operator=`) is required.

Remaining differences:
1. **Spill slots:** `s_heightmapPosition` and `s_heightmapIndex` have swapped slots (retail sp+16/sp+56; ours sp+56/sp+16). The buffer offset, neighbour row and three corner Z/Y spills also land in different slots.
2. **crossProduct operand order:** for n.Y and n.Z, retail calls `fmul(cb.X, -ba.Z)` and `fmul(cb.Y, -ba.X)`. Ours puts the negated operand first. Swapping the source order makes no difference, so this is likely the SSA version order.

Tried:
- Swapped crossProduct operand order: no change.
- `bc.crossProduct(a - b)`: 816 B.
- Loading `indices` before the flag test: 816 B.
- A `positions` local passed to the vertex helper: 102 diffs.
- Declaring ab/bc/ca before pa/pb/pc: 824 B.

## Attempt 8: `PhysicAttributesSetHeightAttributes.patch`

Round 21, worker r21-x2; one extra compile allowed by the user. Attempts so far: 8 (six above, one compiler snippet that repeated the inner loop, and this form).

The unit's nested `packedVertex` helper, and `crossProduct` with a named result. Result: 816 bytes against 820, 403
differ outside relocations, so it is worse than the saved form. The position table is now loaded before the index
table, as in retail, but the vertex loads and the spill slots differ. The selected functions of the unit stay the same
with this patch.
