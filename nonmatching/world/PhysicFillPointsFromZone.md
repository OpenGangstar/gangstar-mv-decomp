# PhysicAttributes::FillPointsFromZone research

Inactive source for
`_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE`
(0x2aff18, 932 bytes). No credit. Uses the class views of PhysicAttributes.cpp.

The block order, the static material tables, the height clamp, the three inside tests, the
rotation, the park counter and the frame size follow retail. Open: the start value of one
induction variable, the operand order of two sums and the registers.

## Attempts (6 of 6, none left)

1. Vector operators for the centre, unsigned counters, by-value range helper: arms in the
   wrong order, both table pointers walked.
2. Null defaults for the material table instead of an early return: the arm order is right.
   Component sums over references: every load is delayed into its sum.
3. Three heightmapVertex values, direct comparisons joined with `inside &= ...`: the clamp and
   the inside tests agree.
4. Signed counters compared with unsigned counts: both loops index as in retail
   (`adds r3, r5` before the back edge). The centre in a helper: loads delayed again.
5. In the unit, `heightmapCenter` built from three GetHeightmapPosition results: all nine
   loads are delayed into their sums (X, Y, Z), body 0x384 against retail's 0x3a0.
6. **Kept:** form 4 with one `HeightmapCorner` per vertex, whose inline constructor takes an
   `int index` and converts Y and Z. The frame is 140 bytes as in retail, Y and Z are
   converted first and X is delayed into its sum. 412 instructions against 410, normalised
   similarity 0.63 against 0.46 for form 4. The unit check stopped at the size comparison.

## Findings

- Retail converts Y and Z of all three vertices first, then evaluates the whole X sum, the Y
  sum and the Z sum. The X loads are delayed into the X sum while the Y and Z loads are not.
- The second and third corners use an induction variable that starts at 2 and grows by 6. It
  needs a signed `first + 1` passed as an `int` parameter. Written inside the subscript, the
  front end distributes the cast to `(unsigned)first + 1`, which GCC cannot analyse here.
- `const vector3df center` from an inline helper gives retail's `fcmple min, center` order.
- The frame of the earlier forms was 124 bytes; retail needs 140. The four extra words are the spilled Y and Z
  values; both frames hold only the 44-byte point and the 16-byte rotation as aggregates, so
  retail has no stack slot for the centre.
- GCC 4.4 delays a load (tree-ssa-ter.c) unless a memory store or a block boundary lies
  between the load and its use. The label that an inlined constructor leaves is such a
  boundary and needs no stack slot. Form 6 gets retail's order that way. The three
  reads of the vertex pointer are only a spilled register reloaded from its home.

## The live range shrinking pass

Pass `128t.lrs` of this compiler moves single-use loads down to their use and reorders sums. It
skips a region whose largest basic block has fewer than 39 statements. In a test with unrelated
loops, 38 statements were skipped and 42 were processed; 39 to 41 were not tested.

- Form 4 has a block of 42 statements. The pass runs, sinks the Y and Z loads into their sums
  and so undoes the order that the source gives.
- In form 6 the constructor labels split that block. The largest one has 26 statements, the
  pass skips the loop, and the retail order survives.

## Remaining differences of form 6

- The induction variable starts at 4 and the second corner reads `index - 2`. Retail starts at
  2 and the third corner reads `index + 2`. Each corner has its own basic block in form 6. The
  third one is probably visited first, so that its candidate wins.
- The Y and Z sums are `c + (a + b)`; retail has `(a + b) + c`, as in the X sum. GCC orders the
  operands by SSA version, and the corner values are numbered before the sums because the
  corners are inlined into `heightmapCenter` first.
- The other register differences were not traced separately.

## Next hypothesis (needs a seventh attempt, which only the user can grant)

Put the corners and the sums directly in the loop body instead of in `heightmapCenter`, so that
the inlined corner values are numbered after the sums. Keep the second and third corner in one
basic block, for example with plain inline functions that take an `int index`, and keep a
constructor label between the first and second corner and before the X sum. Without the first
label the block would have about 39 statements, which is at the limit of the pass.

## Limits

The unit now declares its static initializer and places its whole .bss (LoadArrays matched),
so the function-local statics would replace the zone*Reserved placeholders in the source. The
placement of the real statics has not been verified, because form 6 failed before that check.

## Round 21 (r21-d2)

No new form. One more way to number the corner values after the sums: GCC 4.4.0 inlines a helper early only if the estimated unit size does
not grow. A corner helper that is above that limit is inlined after the early passes and then gets later versions than the sums.
Whether the helper here is near the limit was not measured. Attempts: 7 counted (6 earlier, 1 in round 21). In round 21 one snippet repeated its triangle loop and nested vertex lookup with fewer fields. Under the stricter snippet rule these count as attempts, although none was compared with retail and the function itself was not compiled in a changed form.
