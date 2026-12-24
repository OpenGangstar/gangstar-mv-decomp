# PhysicAttributes::IntersectSegmentWithHeightMap (PhysicInfo) research

Inactive patch against `src/game/world/PhysicAttributes.cpp` for
`_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_`
(0x2b1204, 4542 bytes). No credit. The function is complete.

Measured on the object file, not linked: 4542 bytes against 4542, 161 bytes different, the
first at +0x12. With registers and stack offsets masked, the instruction sequence is the same
as retail from start to end. The frame (436 bytes) and the positions of the 18 aggregate
stack objects agree. No other function of the unit changes.

## Facts

- `PhysicInfo`: region +0, surface +2, vertices +4, +16 and +28, normal +40, active flag +52.
- `s_neighbors[region]` has four rows: one packed link per edge (region in the top three bits,
  triangle in the low 13) and a flag row. 24573 (0x1fff * 3) means no neighbour.
- `s_overlapping[region][triangle]` lists further packed triangles, `s_overlappingCnt` counts
  them.
- The loop over the overlapping triangles is written before the step to the neighbour, and
  the step is reached by a jump, in all three edges. West Coast Hustle's GetHeight has the
  same shape.
- Edge 2 ends with three GetHeightmapPosition calls whose results are not used. They need
  three separate stack objects of function scope. Assigning them to `a`, `b` and `c`
  reproduces the frame; block-scoped constants give 404 bytes.
- Ghidra gave the calls, offsets and constants correctly. It ended the control flow early at
  the shared tails, so the block order had to come from the listing.

## Attempts (6, the limit)

1. Neighbour step nested inside the flag tests: 4656 bytes, masked similarity 0.879.
2. The third edge written with a jump to the neighbour step, line built from an initializer
   list, named results in edge 2: 4554 bytes, 0.982.
3. All three edges written with the jump, results of edge 2 assigned to `a`, `b`, `c`: 4542
   bytes, 175 bytes different.
4. Form 3 with block-scoped constants in edge 2 and `surface` read after the link: 4542 bytes,
   237 bytes different, frame 404.
5. Form 3 with `neighbors = s_neighbors[region]` read before `surface`: 4542 bytes, 161 bytes
   different. This is the form in the patch. It fixes the load order at the start of edge 2.
6. Form 5 with the six difference vectors declared first and assigned afterwards: the same
   size, difference count and first difference as form 5.

One more compile between forms 3 and 4 was rejected by the front end (a jump past an
initialization) and produced no object.

## Remaining differences

- Spill slots between sp+36 and sp+76 and, in the first loop, sp+84 and sp+96. For example
  retail keeps `a.Z` at sp+36 and `start` at sp+56; the patch uses sp+72 and sp+60.
- `r8` and `sl` are exchanged for X and Y of the third vertex in the loop of edge 3.
- Two products have their operands exchanged: `pb.X * bc.Y` in the test of edge 2 (0x2b1932)
  and `pc.Y * ca.X` in the test of edge 3 (0x2b1d0a).

## Next hypothesis

The operand order of the two products follows the SSA version numbers of the merged
vector fields, and ties between spilled values of equal frequency probably follow the same
numbering. In the dumps of form 3 the versions are 507 for `pb.X` and 1592 for `bc.Y`, so
these names are recycled ones, and retail needs the opposite order for both products. A
source change that creates or releases names before the loops, without changing code, is the
likely missing piece.

## Round 21 (r21-d2, no attempt used)

GCC 4.4.0 inlines a function early only if the estimated unit size does not grow. `vector3d::crossProduct` as
`return vector3d<T>(..)` is just inside that limit. Written with a named result (`vector3d<T> result; result.X = ..; return result;`)
it is outside, so the call is still there when the branch probabilities are set, and its values get later SSA versions.
With that change alone all functions now in PhysicAttributes.cpp keep their exact bytes.

The function calls `crossProduct` four times, so this is a change that creates and releases names without changing code. It is proposed
together with the unchanged patch; the effect on the two products is not proven. Attempts: 6 of 6.

## Round 22 (r22-x2, not compiled)

The user allowed one compile of the unchanged patch with the named result in `crossProduct`. It was not used, because the
exact text is not clear any more. `GetHeight` was matched after this patch was saved, and the unit now has its own `packedVertex(int, int)`,
which reads the vertex through a second helper, `unpackVertex`. The patch defines a one-level `packedVertex` with the
same signature, so the unchanged patch is a redefinition error. Dropping the patch's helper or renaming it (and its
nine calls) are two different forms. Attempts so far: 6.

## Attempt 7 (2026-12-24, r23-x1, the form the user allowed): miss

`PhysicIntersectSegmentWithHeightMap-attempt7.patch` is the compiled form. It is form 5 with the unit's own `packedVertex` helper and
the named result in `vector3d::crossProduct`. It was compiled once in `tu-physic-attributes` and compared at object level. The source
and the unit were restored afterwards. Attempts so far: 7.

| Function | Object | Retail | Different bytes outside relocations |
| --- | --- | --- | --- |
| IntersectSegmentWithHeightMap (0x2b1204) | 4404 | 4542 | 2073 of the first 4404, first at +0x0c |
| GetHeight (0x2ad8b8), exact before | 4234 | 4474 | 2091 of the first 4234, first at +0x0e |
| AddDynamicCollisionShapes (0x2b06b8), exact before | 600 | 600 | 42, first at +0x10 |

The other 70 functions selected in the unit kept their bytes. The static initializer was not compared.

`crossProduct` is no longer inlined in this function and in `GetHeight`. GCC emits it once as a weak function, and each of the two
functions calls it once. Retail has no such call. The likely reason is that the calls added by this function make the late inliner
reject the larger body; no inliner dump was made. The frame grew from 436 to 484 bytes. The round 21 test with an unchanged unit could
not show this, because the extra calls were missing there.

The saved form 5 (`PhysicIntersectSegmentWithHeightMap.patch`, 161 bytes different) is still the closest form. It needs the present
unit's `packedVertex` in place of its own, and that combination has not been compiled with the present `crossProduct`. The named
result cannot be used as it stands, because it also breaks two exact functions.

## Round 24 (r24-d2, diagnosis, no attempt used)

Form 5 was rebuilt unchanged on the source of commit 8a033a74: 4542 bytes, 161 different outside relocations, the first at +0x12. The differences are
the ones listed above, and the unit's current source still cannot take the patch as it is (two definitions of `packedVertex`).

The matched `GetHeight` in the same file walks the edges with the same code, but its source differs from form 5 in ways that create and release
SSA names without adding instructions:

- In the loop over the overlapping triangles the vectors are computed from the stored members (`pa = position - info.vertex0`,
  `ab = info.vertex1 - info.vertex0`), not from `p0`, `p1` and `p2`.
- `region` is read after `next`, `surface` is a local in every edge, and the count is a local of the loop.
- `packedVertex` goes through `unpackVertex`.

A form with these three points is the most likely next one, because it follows a matched function and changes exactly what the remaining
differences depend on. Form 4 showed that reading `surface` after the link is worse in edge 2, so that point needs care. The effect on the
stack slots and on the two products could not be derived, so there is no proposal. Attempts so far: 7.

Free recheck 2026-12-25 (not counted): `PhysicIntersectSegmentWithHeightMap.patch` in today's `tu-physic-attributes`: 4542/4542 bytes, 143 differing bytes.
