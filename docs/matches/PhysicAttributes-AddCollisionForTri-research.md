# PhysicAttributes::AddCollisionForTri research

## Update 2026-12-26: matched

Matched in round 41 (r41-w3) in `src/game/world/PhysicAttributes.cpp`, unit `tu-physic-attributes`, 1020 of 1020 bytes, exact after linking, after 16
attempts (1 in this round).

- 16: form 13 with the tail written directly in the function: `wall` is not const, `wall.normalize()` stands directly behind the area test, and the
  slope test returns early. The helper `isFlat`, which took the normal by value, is gone.

Why it works:

- With `isFlat` the inlined copy constructor left a label, so the block behind the area test held only the copy and the call of `normalize` stood in the
  next block. The area test got the early-return estimate alone and returned at 39 percent. With the call directly behind the test the call estimate is
  added, and the test returns at 61 percent.
- The register choice inside p0 follows from this. All three components have the same cost (12368) and the same number of conflicts, so the lowest allocno
  number (Z) was spilled. At 61 percent the Z of the normalized wall costs 4640 instead of 7240 and is pushed before p0. That frees the three
  components of the cross product and then the Y of the second edge. p0.Z loses this conflict, and Y is spilled, as in retail.
- The search was a scan: the push order of the allocator (`col.py`), with spill costs recalculated from changed branch estimates, together with the block order
  simulator. The return chance of the area test was the only single estimate that gave both retail results, for all values tried from 54 to 64 percent.
- The rounds before looked for a lower frequency of the area test itself. Attempt 9 already had this tail, but with the older validity helper and
  the accessor that read the table before the index.

The conditions are retail's. The name `isWallCandidate` and its early return are inferred from the block frequencies.

The text below is the earlier history. The inactive source it mentions was removed.

Inactive source for
`_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt`
(0x2b02bc, 1020 bytes). No credit. Uses the PhysicAttributes.cpp class views plus:

- `static void CCustomBatchGridSceneNode::CreateCollisions(const vector3df&, const vector3df&,
  const vector3df&, bool, void*, std::vector<b2Body*, GameAllocator<b2Body*> >*,
  const vector3df&, int, bool)`

Measured diff of form 6 (the kept form is now attempt 11, see Round 29): 1020 code bytes against 1018, 501 normalized lines. The frame size, the call
sequence and the operand order agree. The differences are the register and spill slot
choice from the first instruction on, and the placement of three blocks: retail moves the
CreateCollisions call and the last comparison of the second vertex test out of line, and
keeps the last comparison of the third test in line; this source does the opposite.

## Attempts (6)

1. All three vertex tests retest both vertices: 1042 bytes, one more saved flag.
2. Each nested test only adds the new vertex: frame size as retail.
3. The CreateCollisions offset passed by reference (its mangled name requires it).
4. Early returns after the area test and the first slope test: same bytes as 3.
5. The slope test as an inline helper returning bool: same bytes as 3.

## Next hypothesis

GCC gives the edge to CreateCollisions 39% (early-return and call heuristics combined). The
block only moves out of line below one third, so retail does not see an early return there.
Look for source in which the blocks after the slope test do not lead straight to the
function's return.

## Round 21 (r21-d2, no attempt used)

GCC 4.4.0 inlines a function early only if the estimated unit size does not grow. `vector3d::crossProduct` as
`return vector3d<T>(..)` is just inside that limit. Written with a named result (`vector3d<T> result; result.X = ..; return result;`)
it is outside, so the call is still there when the branch probabilities are set, and its values get later SSA versions.
With that change alone all functions now in PhysicAttributes.cpp keep their exact bytes.

This function calls `crossProduct` before the area test, so the named form should be part of the next attempt. Its effect on the three
moved blocks was not examined. Attempts: 6 of 6.

## Round 21 (r21-d14, no attempt used)

The saved form was compiled again unchanged in the unit (1022 bytes with its pool against 1020). A profile dump answers the question
above: the late-inlined `crossProduct` does not explain the moved blocks. The call heuristic only applies to a block that is dominated
by the test and starts with the call. The block with `crossProduct` has four predecessors and is not dominated by any of the
early-return tests, so its probabilities stay the same. The named form can still change SSA versions and with them registers.

The edge to CreateCollisions is at 39% because the early-return heuristic (61%) is combined with the call heuristic (29%). Without the
early return it would be 29%, below the third that keeps the block in line. What removes the early return in retail is not known.
Retail also has the third vertex test in line and the second one out of line, which needs different frequencies for the two. One
possibility is that retail tests the first vertex again and GCC threads that test, but this was not shown. Attempts: 6 of 6.

## Round 29 (r29-w1, attempts 7 to 11; 11 counted in total, one of this visit unused)

The saved source is attempt 11: **1020 bytes as in retail, 408 differing bytes** (relocation
targets masked, literal pool words not). Block order, frame size, call order and operand order
equal retail. All remaining differences follow from one register choice, described below.

- 7: a CollisionMesh::Triangle for the three indices, conditions written directly: 992 bytes. The
  front end does not merge `x == a || x == b` when x is a struct field, so retail has scalars.
  The user destructor does not remove the early-return prediction in a void function.
- 8: scalar indices, `isWallCandidate` with `&&`, `isFlat` taking the normal by value and
  normalizing it: 1026 bytes, 628 different, **block order equals retail**.
- 9: `offset` declared before `wall`, normalize called in the function: 1028 bytes. The
  stores of `offset` now stand after those of `wall`, as in retail, but the call heuristic
  moves the tail out of line, because the call is in the block directly after the area test.
- 10: 8 with `offset` before `wall`: 1024 bytes, 591 different. The tail has retail's order.
- 11 (**kept**): 10 with `if (surface == kNoSurface) return false; return region != ...;` in
  `isWallCandidate`.

Causes confirmed by the dumps:

- The third vertex test moves out of line when its conditions are written directly in the `if`.
  An inlined bool helper leaves a merge block at 50 percent; written directly, the path past the
  test gets 64 percent and wins over the block with the last comparison.
- The validity helper must reach its caller through a merge block. Both plain early returns
  give the body a frequency of 4978, which gives the wrong block order. With `&&` in the helper
  jump threading leaves 5184 on the first body block; with the early return in the helper it
  stays at 3898. That moved a, b and normal into r9, r7 and r8, as in retail.
- The zero stores of `offset` are sunk to their first use, the normalize call. The slot order
  shows that `offset` is declared before the copy of the normal. The copy constructor's label
  keeps the call out of the block after the area test.

## The remaining difference

The offset of the second index, `(surface + 1) * 2`, gets sl in our build; retail spills it and
gives sl to p0.Z. IRA picks the lowest `cost / (conflicts + 6)` to spill. When it chooses p0.Z
that is 9336 / 15 = 622 for the offset against 12368 / 20 = 618 for the three components of p0.
Retail needs the opposite order, a difference below one percent. The cost of p0 is
8 * (2 * bb4 + dot1 + dot3 + 2 * area) in units of frequency / 10, so the area block would need
about 3015 instead of 2971, or the first body block at most about 3850 with the other blocks
unchanged. A model of both passes was run over the likely prediction values. None of them met
the register condition and the block order together, so no sixth form was compiled.

Next: find a form that sends slightly more flow to the area test, or that lowers only the
frequency of the first body block. The early-return share of the three dot product tests is the
largest term.

Round 31, 2026-12-25 (r31-w1): the saved form was rebuilt with the profile dump, 1020 bytes and 408 different as before. No attempt
used (11 in total). The findings of this round (order of the successor edges, explicit `return true` and `return false`) do not
change the frequency of the area test, which needs about 3015 instead of 2971.

Round 32, 2026-12-25 (r32-w1): the saved form was rebuilt with the profile dump, 1020 bytes and 408 different as before. No attempt used (11 in
total). In units of the first body block (3898) the condition for retail's register choice is `dot1 + dot3 + 2 * area > 2`. Ours is about
1.97. All terms are fixed ratios of that block, so changing its frequency does not help. Only a lower chance of returning at the
three dot product tests does: about 37 percent instead of 39, by a rough estimate. The known estimates give 39 (early return) or 29 (call). No form is known.

## Round 34, 2026-12-25: one attempt, 12 in total, parked

The saved form 11 was rebuilt unchanged with dumps in the present unit (it goes directly before
`ContactListener::Add`): 1020 bytes, 227 marked lines in the aligned listing.

- 12: form 11 with `vector3d::crossProduct` written with a named result, as round 21 proposed: the same bytes as form 11.
  The late inlining has no effect here, so this proposal is closed.

The allocator dump confirms the choice of rounds 29 and 32 (9336 / 15 against 12368 / 20) and shows a second way to the retail
result besides the frequencies: the number of conflicts. One more pseudo that lives across both values gives 583 against
589, and one conflict less for the components of p0 gives 651; both are retail's order. A conflict less for p0 follows if the
last component of the two edges (cost 7128, 9 conflicts left, priority 792) is pushed before it, which needs 12 conflicts. The operand order
of the cross product, of the squared length and of the edges already agrees with retail, so none of these can be changed.

With the early-return estimate (39 percent) at all three dot product tests, the condition needs a chance of less than 46 percent for the
test of the third vertex; the block order needs about 64. One of the tests at 29 percent would be enough. No source form is known for that.

Tools checked: aligned listing, call targets, profile dump, allocator dump. Next step: a form with one more value that lives from the
index loads to the area test without a stack slot of its own.

## Round 35 (r35-w7): three attempts, 15 in total, parked

`FillPointsFromZone` showed that `GetHeightmapPosition` reads the index into a local before the position table. That changes this function as well.

| Attempt | Change | Bytes | Different | Marked lines |
|---|---|---|---|---|
| 13 (**kept**) | form 11 with the corrected accessor | 1020 | 381 | 105 |
| 14 | form 11 with `packedVertex` instead of the accessor | 1020 | 408 | 112 |
| 15 | as 13, the two edges written directly in the cross product | 1020 | 381 | 105 |

The source file is unchanged; the corrected accessor is in `PhysicUpdateManagedBroadPhase.patch`. 14 gives the bytes of form 11, and 15 those of 13.

The register choice that rounds 29 to 34 describe is solved by 13: the offset of the second index is now spilled, as in retail. What is left is a choice
inside p0. Retail spills p0.Y and keeps X in fp and Z in sl; ours spills Z and keeps X in r9 and Y in fp. The three have the same cost
(12368) and are pushed with the priorities 650 (Z), 687 (Y) and 727 (X). Z has one conflict more, because the Y component of the second edge is born between the
last uses of Y and Z. That component (cost 7128, 9 conflicts, priority 792) is pushed after p0. If it were pushed before p0, Y and Z would be equal.
The instructions and their order agree, apart from the order of a few register moves.

Call targets: 62 of 62. Tools checked: aligned listing, allocator dump. Next step: a form in which the Y component of the second edge has two conflicts more.

## Round 36, 2026-12-25 (r36-w3): rebuilt, no attempt used (15 in total), parked

Form 13 was rebuilt in the present unit with the corrected accessor (index read first): 1020 bytes, 381 different, 62 of 62 calls, no other matched function changed. The
two callers of the accessor with the cliff row use `packedVertex` in that build.

The three components of p0 are pushed with the priorities 650 (Z), 687 (Y) and 727 (X), and the Y component of the second edge with 792 right after them, as in
round 35. That component is born and dies at the same instructions in retail as in ours, so its two missing conflicts cannot come from the order of the
arithmetic. They need another value that is alive at the same time and that leaves no instruction. None was found.

## Round 37, 2026-12-26 (r37-w1): rebuilt with dumps, no attempt used (15 in total), parked

The saved source was rebuilt in the present unit, which now has the corrected accessor: 1020 bytes, 381 different, 119 marked lines, no other function changed. This is form 13. The spill
priorities are the ones of round 35.

The empty late inlined event call that matched the clamped `GetHeight` in this round was checked by hand calculation, because round 34 asked for a test at 29 percent. Two conditions now bound the
frequency of the area test, as a share of the first body block (ours 2971 of 3898, 0.76):

- the Y component of the second edge is spilled before p0 only below about 0.564;
- the offset of the second index stays spilled only above about 0.555.

Events behind the dot product tests raise the chance of returning from 39 to 61 percent. Even at all three tests the share stays at about 0.66 or more. Events in the returning arms move it the other way. So
the device does not reach this window and was not compiled. The next step of round 36 stands. Attempts so far: 15.

## Round 38, 2026-12-26 (r38-w1): rebuilt with dumps, no attempt used (15 in total), parked

The saved source was rebuilt in the present unit: 1020 bytes, 381 different, 119 marked lines, 62 of 62 calls, no other function changed. What is left is still the choice inside p0 (retail spills Y, ours Z).
The new finding of this round (pseudo register numbers follow the list of local declarations, and variables of inlined functions come first) does not help here: the priorities of the
three components differ (650, 687 and 727), so the number is not used to break a tie. The next step of round 36 stands.
