# PhysicAttributes::IntersectSegmentWithHeightMap (PhysicInfo) research

## Update 2026-12-26: matched

Matched in round 38 (r38-w1) in `src/game/world/PhysicAttributes.cpp`, unit `tu-physic-attributes`, 4542 of 4542 bytes, exact after linking, after 20 attempts (4 in this round).

| Attempt | Change | Different bytes |
| --- | --- | ---: |
| 17 | attempt 13 with a null test of `&info` at the end of the last loop's condition | 9 |
| 18 | attempt 13 with a second counter in the last loop, used for the reads of `s_overlapping` | 5 |
| 19 | 18, and in edge 2 `neighbors = s_neighbors[info.region]` before `region` | 8, all of them the slots of `region` and `surface` |
| 20 | 18, and in edge 2 `s_neighbors` read into a local before `region` | 0 |

Why it works:

- Round 36 calculated that one more PHI in the header of the last loop gives the operand order of the edge 2 test. The second counter is such a PHI. GCC's value numbering
  does not see that two counters are equal, so both live until the induction variable pass, which uses one candidate for both. No instruction is left. The late SRA pass then takes
  1751, 6, 5 for `bc.Y` and 1944, 1945, 1946 for `bc.X`, as calculated.
- The last five bytes were reload registers at the start of edge 2. Reload hands them out in rotation in insn order; retail's r0 for the offset of `s_neighbors` and r1 for `region` mean that
  the table is read first. sched2 hides this in the final order of the instructions.
- The test of attempt 17 is folded, but range propagation adds no PHI for the names it asserts, so nothing changes in the loop header.

Inferred, with no direct proof in the binary: the second counter, and the by-value parameters of the `triangle3d` constructor. The second counter is a device that fits the evidence; the
original loop may have carried another value.

The text below is the earlier history. The inactive source it mentions was removed.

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

## Round 29 (r29-w1): attempts 8 and 9, no match

Form 5 rebuilt unchanged in the present unit (its helper renamed `packedVertexB`): 4542 bytes, 161 different; the other
functions of the unit stay exact.

- Attempt 8: the walk written with GetHeight's edge macro (vectors from the stored members, the count in a local, region and
  surface read after `next`, the unit's `packedVertex`, the centre expression in edge 2): 4582 bytes, 2910 different, frame 428.
  Retail reads the count again in every pass of the loops, so the local count is wrong here.
- Attempt 9: form 5 with only one change, the six vectors in the three loops computed from the stored members, as in the matched
  GetHeight: 4542 bytes, 161 different. The operands of `pc.Y * ca.X` now agree with retail. `pb.X * bc.Y` is still reversed and
  `pb.Y * bc.X` is new in the wrong order. This is the form in the patch now.

### Cause, traced through the dumps

The order of the operands follows the SSA versions, and all versions concerned are recycled ones (last released, first used).

- `pb`, `pc` and `ca` are split by the early SRA pass. Their PHI results take names released by forwprop1 (`&info->vertexN`,
  loop comparisons) and ccp1. Attempt 9 changes the number of address temporaries and so gives the retail order for edge 3.
- `bc` is passed to `crossProduct`, which is inlined late here, so it is split only by the late SRA pass (073t.sra). It makes six
  PHI results in the order `bc.Y` header, exit, join, then `bc.X` header, exit, join. They take the names released by
  the loop header copy pass (070t.ch), last released first: in attempt 9 1712 (memory PHI of loop 3), 5 (`i` of loop 3), 1882,
  1883, 1708 (memory PHI of loop 2), 443.
- Retail needs `bc.Y` join lower and `bc.X` join higher than the `pb` names. Exactly one more name released in loop 3 gives this:
  `bc.Y` join becomes 5 and `bc.X` join 1708. So retail probably has one more PHI in the header of loop 3 when the header is
  copied, that is one more value carried around that loop which later passes remove. It was not identified. The other solution,
  `bc.X` created before `bc.Y` in the late SRA pass, needs a first access of `bc` in another order and does not fit the source.

Next: find the value carried around the third loop and add it to the form of attempt 9. Attempts so far: 9.

### Attempt 10 (same round, compiled after parking)

The round 29 rules say not to return to a parked function in the same round. This form was compiled anyway, after
`SetHeightAttributes` had matched, so the rule was broken here. No more forms were compiled.

- Attempt 10: the form of attempt 9 with the unit's present `packedVertex`, which goes through `unpackVertex(const short*)`:
  4542 bytes, 143 different, the closest form so far and now the one in the patch (made against the present unit).
  The products `pb.X * bc.Y`, `pb.Y * bc.X` and `pc.Y * ca.X` still have versions that do not agree with retail in all three
  loops, so the cause described above stays open.

Next: as above, find the value carried around the third loop. Attempts so far: 10.

## Round 32 (r32-w1): attempts 11 to 13, nine bytes left

The patch now holds attempt 13: 4542 bytes against 4542, **9 different** (attempt 10: 143).

- Attempt 11: as 10, the three `classifyPointRelation` tests stored in a `bool` first: the same bytes as attempt 10. The front end already makes
  this variable.
- Attempt 12: as 11 with an `int` variable tested with `> 0`: 4538 bytes, 2868 different. The triangle test becomes too frequent.
- **Attempt 13 (kept):** as 10, the `triangle3d` constructor takes its three points by value. This is also how the public
  Irrlicht source declares it. It is not proved by a symbol.

**Cause of the 134 bytes.** All of them were stack slots. The allocator sorts the slots by the total frequency of the values in them, and two
values are used in the block that builds the triangle: `start`, and the Z of the first vertex. That block had the frequency 432, because jump threading merged
it with a copy of the test. The by-value points are copied by inlined copy constructors before the first store. The labels of these
constructors survive, so the block is not merged and keeps its own frequency of 1200. A simulator of the slot assignment reproduces attempts 10 and 12 exactly. It gave
a window of about 800 to 1200 for the block.

**What is left** (0x724 to 0x732, and the registers at 0x796 to 0x7a0, which probably follow from it): the operands of `pb.Y * bc.X` and `pb.X * bc.Y`
in the test of edge 2 are exchanged. The products in the loops agree now. The cause is the one described in round 29. The versions of `bc` at that place are 1942 (Y) and 443 (X), those of `pb` are
586 (Y) and 682 (X). Retail needs `bc.Y` below 682 and `bc.X` above 586. The late SRA pass takes the names 1748, 5, 1942 for Y and
1943, 1744, 443 for X. One additional name released at the front, by the header copy of loop 3 or later, gives 5 for Y and 1744 for X. Two additional
names do not. The header of loop 3 has two PHIs now (`i` and the memory).

A PHI for `bc` itself in loop 3 would be the one name. It is missing because the stores to `bc` in loop 3 are already dead in `dce1`.

Next: a source reason for `bc`, or one other value, to stay alive around loop 3 until the `ch` pass. Attempts so far: 13 (3 in this visit).

## Round 34 (r34-w6): attempts 14 and 15, parked, 15 in total

Form 13 stays in the patch (4542 bytes, 9 different; only a comment about the by-value constructor was added).

| Attempt | Change to form 13 | Bytes different |
| --- | --- | ---: |
| 14 | `(b - a).crossProduct(c - b)` in place of `ab.crossProduct(bc)`, so `ab` and `bc` are split by the early SRA pass | 11 |
| 15 | the third edge as an `if` block that ends at a `done2` label, like the other two | 9, the same bytes |

- Attempt 14 corrects `pb.X * bc.Y` but not `pb.Y * bc.X`, and one product of the cross product changes, because `ab.Z` is computed again under a
  later name. No order of the declarations of `pb`, `pc`, `bc` and `ca` puts all four products right with the names that are free there, except orders
  with `bc` or `pb` last, for which the needed name is unknown. West Coast Hustle also calls `ab.crossProduct(bc)`. So `ab` and `bc` stay address-taken.
- The late SRA pass takes 1748, 3, 1942 for the PHIs of `bc.Y` and 1943, 1744, 443 for those of `bc.X`; the third of each group is the one that
  decides. 1748 and 3 are the memory and the `i` of loop 3, 1942 and 1943 the dead exit copies of loop 3, 1744 and 443 the memory and `ca.X` of loop 2.
- **New:** the missing value need not be special to loop 3. One more value in the header of *every* loop also gives the right order. The memory symbols of
  this function are one partition (`MPT`) plus 17 symbols outside it: `ab`, `bc` and the local vectors `p0`, `p1`, `p2` and `back`. A local
  vector whose stores in the loops survive `dce1` and disappear in the late SRA pass would be such a value. In form 13 all their stores are dead by then, because
  FRE has forwarded every read. Three more names taken before `bc.Y` would work too.

Next: a source reason for one local vector in the overlapping loops to be read as a whole (a structure copy) instead of by member.

## Round 35 (r35-w6): attempt 16, parked, 16 in total

Form 13 was rebuilt with dumps: 4542 bytes, the same 9 different. The patch is unchanged.

- Attempt 16: the overlapping loops assign the function's own `a`, `b` and `c` instead of block-scoped `p0`, `p1` and `p2`: the same 9 bytes. The stores
  are dead in `dce1` too, because every read of the three vectors has been forwarded. No memory symbol is added to the loop headers.
  In this form the late SRA pass takes 1802, 5, 1996 for `bc.Y` and 1997, 1798, 443 for `bc.X` (`pb`: 586 for Y, 682 for X), so again exactly one name
  in front is missing.
- The memory partition cannot give the missing value. The limit of 500 virtual operands is exceeded even when every global is in the partition
  (709 are left), so a small change of the number of loads does not take a symbol out of it.
- `bc.Z` would be the other natural source of three names, since the pass would create its PHIs before those of `bc.Y`. It has no
  reader after the triangle test, so it gets none.

Tools of the round 35 list that were checked: the Derived* to Base* conversion (the function converts no pointer), a local in front of the loop
(it has one definition, so it gets no PHI in the header), plain `bool` locals and joined tests (attempts 11 and 12), by-value class arguments (already in the form),
late inlining of `crossProduct` (attempt 7). The other tools change block frequencies, and those agree already.

## Round 36, 2026-12-25 (r36-w3): rebuilt with dumps, no attempt used (16 in total), parked

The saved patch applies to the present unit and was rebuilt unchanged: 4542 bytes, the same 9 different (0x724 to 0x732 and 0x797 to 0x7a1). It now also changes 4 bytes of the matched
`GetRandomDestination`, by the shift of declaration numbers. A match has to compensate for that.

The origin of the released names is now known. After the loop headers are copied, the clean-up merges six pairs of blocks, and every merge releases the names of the
PHIs with one argument. The pair of loop 3 is merged last, so its names are on top: `1748, 8, 1942, 1943, 1744, 443, 449, 357, 677, 7`. The late SRA pass takes the first
three for `bc.Y` and the next three for `bc.X`, each in the order header, latch join, exit join. The third of each group decides.

By calculation from this list, each of these would give retail's operand order:

- one more PHI in the header of loop 3, or one PHI name released after the last merge;
- three names taken before `bc.Y`, which means that one component of `ab`, or `bc.Z`, is still alive behind the first loop at that pass;
- PHIs of `bc.X` created before those of `bc.Y`;
- the latch join of loop 3 numbered behind the exit join;
- a third loop whose header is not copied, together with an `i` that is not the first PHI.

Ruled out by the same calculation: a local for the count (retail reads it again), `while (++i < n)` from -1, a block with statements behind loop 3, an additional join block, one or four
names taken before `bc.Y`, and additional reads or stores that the first dead code pass removes. No natural source for one of the fitting cases is known, so nothing was compiled.

## Round 37, 2026-12-26 (r37-w1): rebuilt with dumps, no attempt used (16 in total), parked

The saved patch applies and gives 4542 bytes, the same 9 different. It no longer changes `GetRandomDestination` or any other function of the present unit.

The list of released names in front of the late SRA pass is now `1748, 6, 1942, 1943, 1744, 443, 449, 357, 677, 1, 1971, 1972`. As before, `bc.Y` takes the first three and `bc.X` the
next three, and the third of each group decides. By calculation one more name in front gives retail's order, and so do 3, 5, 6 or 7 names taken before `bc.Y`; 1, 2, 4 and 8 do not. New
are 5 to 7, which stand for one or two components of an earlier vector (such as `ab`) that are still alive behind the first loop.

Ruled out in addition:

- A local for the loop bound: retail reads the count again on every pass, and the number of statements in the condition does not move the deciding names.
- A pointer conversion: it moves the names of `pb`, `pc` and `ca`, but not the position of the released names.
- A loop header PHI with equal arguments left by the first range propagation: this needs a pointer that is first dereferenced inside the loop. `info`, `start`, `end` and the plane
  are all dereferenced at the entry.

Attempts so far: 16.
