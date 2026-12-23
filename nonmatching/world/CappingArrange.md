# CappingCollisionManager::arrange research

Inactive source for `_ZN23CappingCollisionManager7arrangeEP7b2ShapeS1_`
(0x2a6794, 188 bytes). No credit. Uses the PhysicAttributes.cpp class views plus:

- `bool SSegmentExt::isCapping() const { return type == 6; }` (`type` is the short at +0)
- `SSegmentExt* BatchMesh::getSegmentExt(int index) const`, which returns
  `*reinterpret_cast<SSegmentExt**>(segments + segmentStride * index + 44)`

Best measured diff: 180 code bytes against 184, 18 normalized lines, block layout only.
Retail puts the join block before the second-segment block, and assigns `first = second`
in a block of its own after the owner null test.

About eight forms were tried: nested and early-return null tests, reversed `||` operands,
one or two returns of the null pair, and the capping test written inline or as a helper.

Next hypothesis: the layout follows GCC's branch predictions, which differ between a
condition written in place and one returned by an inline helper. Try helpers for the
owner tests, and dump `-fdump-tree-profile-details` for each form.
