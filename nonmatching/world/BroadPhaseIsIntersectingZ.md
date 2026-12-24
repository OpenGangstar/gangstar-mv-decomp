# ManagedBroadPhasePair::isIntersectingZ research

Inactive source for `_ZN21ManagedBroadPhasePair15isIntersectingZEv` (0x2a6fc4, 472 bytes).
No credit. Uses the PhysicAttributes.cpp class views plus:

- `bool isIntersectingZ()` and `float PointCollisionDistance(vector3df point)` on
  `ManagedBroadPhasePair`
- `static CCustomBatchGridSceneNode* GS3DStuff::s_batchSceneNode`, whose batch mesh is an
  `intrusive_ptr<BatchMesh>` at +0x12c, read through `getBatchMesh()`
- `BatchMesh::getSegmentExt` as in CappingArrange.md

Measured diff: 468 code bytes against 468, 167 normalized lines, block layout and one
register. After the second box comparison retail falls through to the shared
`return false`; this source falls through to the distance calculation. The position
pointer is in r7 in retail and r5 here.

Six forms were tried, varying the return expressions, the negated comparisons, the
declaration order of the owner values and the nesting of the flagC test.

Next hypothesis: the box comparisons are inline helpers returning bool, which changes the
predicted probabilities and therefore the layout (the operator helper did this in
PhysicGetHeightClamped.cpp).

## Round 20 diagnosis (r20-layout; the saved form was recompiled unchanged inside the real unit, no new form compiled)

Built in place in a copy of PhysicAttributes.cpp the saved form has retail's 472 bytes with its pool. Remaining differences:
1. the last part of the arm without flagC (height, `PointCollisionDistance`) is inline in ours and the very last block in retail,
   so retail falls through to `return false`, and the first box test then has the opposite branch (`beq` to the return);
2. retail puts the block that adjusts the margin of a vehicle (`boxB.MinEdge.Z < 1500`) before the flagC arm;
3. the pointer to `position` is r7 in retail and r5 here, and `boxA.MinEdge.Z` / `boxB.MaxEdge.Z` move one register down.

Cause of 1, with dump evidence (`040t.profile`): after the second box test both branches have only the early-return heuristic
(39% for `return false`), although a call follows. The call heuristic only looks at the first block after the
test, and the inlined constructor of `vector3df(0.0f, 0.0f, height)` ends that block with a user label (`<L28>`, the label that
ARM constructors get because they return `this`), which GCC never merges. Snippets with other types show the rule: a call that
takes `base + Rgb(0.0f, 0.0f, 1.0f)` gets 39/61, and the same call with the temporary built inside an inline function
(`base + blueOnly(1.0f)`) gets 61/39, because the label is gone when the wrapper is inlined. The flagC arm has the same
temporary. If both arms build the offset (or make the whole `PointCollisionDistance` call) through one inline function, the prediction becomes
61% for `return false` after both second tests. In the block-order simulator, which reproduces our real order, this puts the block
at the end as in retail. The name of that inline function is not known.

2 is not explained. With the two changed probabilities the simulator gives retail's complete order as soon as the margin block runs
more often than the flagC block. Now they have 1229 and 1847. This needs `getPosition()` reached in less than about 28% of all runs
(now 37%), or 61% instead of 39% for passing the first box test. An inline helper for `type == 10` gives about 31% by the
rules measured in a snippet, which is not enough. No source form was found that does it.

3 may follow from the changed block frequencies; not checked.

Verdict: only part of the differences is explained, so an attempt with the inline function alone would leave difference 2.
Attempts: 6, unchanged.

Free recheck 2026-12-25 (not counted): `BroadPhaseIsIntersectingZ.cpp` in today's `tu-physic-attributes`: 472/472 bytes, 301 differing bytes.
