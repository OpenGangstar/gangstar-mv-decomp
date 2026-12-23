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
