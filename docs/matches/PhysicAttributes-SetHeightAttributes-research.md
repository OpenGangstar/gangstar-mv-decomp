# PhysicAttributes::SetHeightAttributes research

## Update 2026-12-25: matched

Byte-exact (820 bytes, 0x2ad584) in `src/game/world/PhysicAttributes.cpp` without hints; 4 attempts in this visit (9 to 12), 12 in total.

- Attempt 9: the saved form with the unit's nested `packedVertex` read. The unit now has more than 15 calls of `vector3d::crossProduct`, so they are
  inlined late, as retail needs for the operand order; the named result of round 21 is not needed. 816 bytes. The position table
  is loaded before the index table and all operand orders are right. Only the loads of the third vertex differed.
- Attempt 10: `unpackVertex` takes a `const short*`, filled with `&vertex.x`: 828 bytes. The address of the member is a second SSA name for the
  same pointer, and nothing is sunk.
- Attempt 11: the pointer comes from a plain cast of the vertex address: this function is exact. The live range shrinking pass (128t.lrs) of this
  compiler sinks a load only if its base pointer does not stay alive for it. With fields of a struct X and Y of the third
  vertex share one base and both move; with a pointer to shorts Y needs its own address `vertex + 2`, so only X moves, as in retail.
- Attempt 12: attempt 11 broke `GetRandomDestination` (two stores exchanged at +0x1b4). The order of the PHIs of a new loop header there comes from a hash
  table of 127 slots keyed by the declaration number. The short pointer creates three more temporaries, and the number of its
  second `i` wrapped around to slot 1, before `bestDistance`. The three edge tests joined with `||` create fewer labels and move the number back.
  All 78 selected symbols of the unit are exact.

The text below is the earlier history. The inactive source and patch it mentions were removed.

PhysicAttributes::SetHeightAttributes (`_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo`, 0x2ad584, 820 B)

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

## Round 21 (r21-d2)

GCC 4.4.0 inlines a function early only if the estimated unit size does not grow. `vector3d::crossProduct` as
`return vector3d<T>(..)` is just inside that limit. Written with a named result (`vector3d<T> result; result.X = ..; return result;`)
it is outside, so the call is still there when the branch probabilities are set, and its values get later SSA versions.
With that change alone all functions now in PhysicAttributes.cpp keep their exact bytes.

- Slots: retail loads `s_heightmapPosition` before `s_heightmapIndex`. The nested read in `packedVertex` of the unit
  (`s_heightmapPosition[s_heightmapIndex[region][index]]`) does that; the local `indices` row of the saved source does not.
- Operands: the saved source has `cb.X` and `cb.Y` in loop-exit names with high versions (415, 416), above the negations. The late
  `crossProduct` moves the negations after them.

A form with both changes is written down as the round 21 proposal; it has not been compiled. Attempts: 7 counted (6 earlier, 1 in round 21). In round 21 one snippet repeated its inner loop and nested vertex lookup with fewer fields. Under the stricter snippet rule these count as attempts, although none was compared with retail and the function itself was not compiled in a changed form.
A form with both changes is written down as the round 21 proposal; it has not been compiled. Attempts: 6 of 6.

## Attempt 8: `PhysicAttributesSetHeightAttributes.patch`

Round 21, worker r21-x2; one extra compile allowed by the user. Attempts so far: 8 (six above, one compiler snippet that repeated the inner loop, and this form).

The unit's nested `packedVertex` helper, and `crossProduct` with a named result. Result: 816 bytes against 820, 403
differ outside relocations, so it is worse than the saved form. The position table is now loaded before the index
table, as in retail, but the vertex loads and the spill slots differ. The selected functions of the unit stay the same
with this patch.

Free recheck 2026-12-25 (not counted): `PhysicAttributesSetHeightAttributes.cpp` in today's `tu-physic-attributes`: 820/820 bytes, 80 differing bytes.
