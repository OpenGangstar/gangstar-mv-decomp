# PhysicAttributes::FillPointsFromZone research

Inactive source for
`_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE`
(0x2aff18, 932 bytes). No credit. Uses the class views of PhysicAttributes.cpp.

The block order, the static material tables, the height clamp, the three inside tests, the
rotation and the park counter follow retail. Open: the evaluation order of the triangle
centre, and the stack slots that depend on it.

## Attempts (5)

1. Vector operators for the centre, unsigned counters, by-value range helper: arms in the
   wrong order, both table pointers walked.
2. Null defaults for the material table instead of an early return: the arm order is right.
   Component sums over references: every load is delayed into its sum.
3. Three heightmapVertex values, direct comparisons joined with `inside &= ...`: the clamp and
   the inside tests agree.
4. **Kept:** signed counters compared with unsigned counts: both loops index as in retail
   (`adds r3, r5` before the back edge). The centre in a helper: loads delayed again.
5. In the unit, `heightmapCenter` built from three GetHeightmapPosition results: all nine
   loads are delayed into their sums (X, Y, Z), body 0x384 against retail's 0x3a0.

## Findings

- Retail converts Y and Z of all three vertices first, then evaluates the whole X sum, the Y
  sum and the Z sum. The X loads are delayed into the X sum while the Y and Z loads are not.
- The vertex index of the second and third corner comes from an unsigned `first + 1`, so the
  helper parameter should be unsigned.
- `const vector3df center` from an inline helper gives retail's `fcmple min, center` order.

- Our frame is 124 bytes and retail's 140. The four extra words are the spilled Y and Z
  values; both frames hold only the 44-byte point and the 16-byte rotation as aggregates, so
  retail has no stack slot for the centre.
- GCC 4.4 delays a load (tree-ssa-ter.c) unless a memory store or a block boundary lies
  between the load and its use. Retail's order therefore needs such a barrier between the X
  sum and the Y sum, with no stack slot left behind. Its source form is not known. The three
  reads of the vertex pointer are only a spilled register reloaded from its home.

## Limits

The unit now declares its static initializer and places its whole .bss (LoadArrays matched),
so the function-local statics would replace the zone*Reserved placeholders in the source.
