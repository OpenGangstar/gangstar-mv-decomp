# PhysicAttributes::FillPointsFromZone research

## Update 2026-12-25: matched (round 36, r36-w2)

`tu-physic-attributes` is EXACT with this function selected (0x2aff18, 932 bytes linked). The code is attempt 25 of round 35 without a change; no
further attempt was used. It only waited for `numContacts` to stand in front of its static tables in `.bss`. `UpdateManagedBroadPhase` (0x2aa034) now
has retail's size of 2788 bytes (attempt 22, see `nonmatching/world/PhysicUpdateManagedBroadPhase.md`) and stands in the unit as an uncredited open
extra, which gives `numContacts` its place. **A later form of UpdateManagedBroadPhase in the unit must keep 2788 bytes or match.**

The text below is the history of the unmatched forms. The files it names were removed after the match.

**Current state (round 35, 2026-12-25, 25 attempts in total):** the saved source is attempt 25: 932 bytes as in retail and **no byte
different** with relocation fields masked. It is not in the unit yet, because `numContacts` needs a user in front of it. See "Round 35" at the end.

Inactive source for
`_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE`
(0x2aff18, 932 bytes). No credit. Uses the class views of PhysicAttributes.cpp.

The block order, the static material tables, the height clamp, the three inside tests, the
rotation, the park counter and the frame size follow retail. Open: the start value of one
induction variable, the operand order of two sums and the registers.

## Attempts of the first visit (form 6 is no longer the kept source)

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

## Round 29 (attempts 8 to 13; 13 counted in total)

The saved source is now attempt 10: 932 bytes as in retail, 177 differing bytes with relocation
targets masked. Literal pool words and .bss offsets are not masked, so this count includes them.

- 8: three `packedVertex` values and `const vector3df center(sumX, sumY, sumZ)`: 960 bytes. The
  induction variable starts at 2 as in retail, but every load is delayed into its sum.
- 9: `vector3df center;` followed by three component assignments: 928 bytes. Y and Z are
  converted early and X late, as in retail. Compare operands reversed.
- 10 (**kept**): the same inside `heightmapCenter`, with corners from `GetHeightmapPosition`
  and `materialCount` declared before `materials`: the compares and stack slots agree.
- 11: the index is read before the position table and the clamp takes the high limit first:
  928 bytes, 629 different. The vertex helper took an `unsigned short`, which lost the
  induction variable of the third corner. This composition also held a small extra function
  that used numContacts.
- 12: vertex helper `(int region, int index)` with the index in a local: 932 bytes, 345 different.
- 13: a row pointer `s_heightmapIndex[region]` and a helper `(indices, index)`: 932 bytes, 345
  different, apparently the same code as 12.

Causes seen in the dumps and the disassembly:

- Expansion delays every single-use load inside a block. The label left by a directly called
  inline constructor (`vector3df center;`) ends the block, so Y and Z stay early. The live range
  shrinking pass then sinks only X.
- Reading the index first (11 to 13) gives retail's order of the two GOT loads (r9 index table,
  fp position table), and the high-first clamp gives retail's order of the zone limits. The
  saved form has neither. The stack slots of the corner values then change, which costs more
  bytes than the two corrections gain.

Remaining in form 10: the order of the two GOT loads and of the zone limits, the order in which
the rotation components are copied (retail Y, Z, X, W; ours W, Z, Y, X), and registers that
probably follow from these. In our object the function statics also start 4 bytes earlier than
in retail, because numContacts is placed after them; retail has numContacts first. Its
users in retail are UpdateManagedBroadPhase and ContactListener::Persist, neither of which is
in the unit yet, so the offsets may only agree once one of them is matched. Not proved.

Next: find what orders the rotation components after scalar replacement, and which corner value
order gives retail's slots together with the index-first helper. Form 10 with only the high-first
clamp has not been compiled.

## Round 30 (r30-w1): attempt 14, not better

The saved form was rebuilt unchanged in the present unit: 932 bytes, 177 different (the four statics replace the `zone*Reserved` placeholders).

- 14: the saved form with the high-first clamp and memberwise `quaternion` copy members: 932 bytes, 231 different. The zone
  limits are loaded in retail's order (+0x222, +0x224), but the registers move. The memberwise copy changes the exact
  `GetRotationFromTri` (492 bytes against 480), so retail's `quaternion` has the compiler's own copy members. Do not use them again.

Blocker for landing: GCC places the function's statics in .bss when the first function that uses them is compiled. `numContacts` follows them
in our object and precedes them in retail, so all their offsets are 4 too small. No function in the unit refers to `numContacts`; its retail users are
UpdateManagedBroadPhase and ContactListener::Persist, which are compiled earlier. One of them has to be matched first. Attempts so far: 14.

## Round 31 (r31-w1): the place of `numContacts`, no attempt used

A different order of the functions in the file does not settle this by itself.

- GCC gives a static its place in `.bss` when the first function that uses it is written out. In the present unit no function uses
  `numContacts`; only UpdateManagedBroadPhase and ContactListener::Persist do in retail. Until one of these two is matched the variable is
  only kept by its `used` attribute and stands behind the others, and the statics of FillPointsFromZone come 4 bytes too early.
- Retail's place needs this order of output: the static initializer and LoadArrays, then UpdateManagedBroadPhase or Persist, then
  FillPointsFromZone. This is the order of the addresses in retail.
- The order of output is the reversed postorder of the call graph. A small model of it, fed with `-fdump-ipa-cgraph`, gives the section order of our
  object exactly. Functions without calls keep their source order. Functions that call external functions are ordered by the time at which the
  external function first appeared, and the bodies are read from the last function in the file to the first. The last functions of the
  file therefore decide. In retail that is ContactListener::Add (0x2b2610), which calls many of the common external functions.

So the order should come right when ContactListener::Add and the other missing functions are in the unit. This is derived from the model
and was not compiled. FillPointsFromZone cannot be matched before UpdateManagedBroadPhase or Persist.

## Round 34 (r34-w7): attempts 15 to 20, 20 in total, parked at the limit of the visit

The saved form 10 was rebuilt unchanged in the unit together with the saved forms of `UpdateManagedBroadPhase` and
`ContactListener::Add`, with the real function statics in place of the `zone*Reserved` placeholders. The place of the statics is
then right: `numContacts` is at anchor + 36 and the first guard at + 40, as in retail. This settles the open question of the rounds 29 to 31.
"Different" counts bytes with relocation fields masked; "lines" are the marked lines of the aligned listing.

| Attempt | Change against form 10 | Different | Lines |
|---|---|---|---|
| 10, rebuilt | | 160 | 153 |
| 15 | the clamp written as `value > high ? high : (value < low ? low : value)` | 160 | 153 |
| 16 | the clamp takes the high limit before the low one | 160 | 153 |
| 17 (**kept**) | the start value set by `X = Y = Z = W = value` in a constructor | 46 | 79 |
| 18 | a constructor that sets W, X, Y, Z in this order | 47 | 85 |
| 19 | form 10 with a memberwise `quaternion::operator=` (X, Y, Z, W) | 214 | 285 |
| 20 | form 10 with the returned rotation in a local before the assignment | 154 | 151 |

Causes, confirmed by the listings and dumps:

- **Most of the 160 bytes had one cause.** Retail keeps `rotation.W` in r6. The reload pass then does not use r6 as a
  spill register, and its rotation (r1, r2, r3, r7) gives nearly all other registers. In form 10 W is in r0 and r6 joins the rotation.
- W gets r6 when it is the last component that is loaded from the returned rotation, because the base register r6 ends there.
  Scalar replacement copies the components in the reverse order of their first access in the function. Setting W first therefore gives the load order
  X, Y, Z, W.
- The earlier difference in the order of the zone limits was a consequence of the same register, not of the clamp: it is gone in form 17 with
  the old clamp. The live range shrinking pass (`128t.lrs`) runs on this loop and moves the high limit to its first use in every form.
- Retail's registers are X r3, Y ip, Z r0, W r6, and the zero is made in r3, so X is set first there. Form 17 has X r0, Y r2, Z ip, W r6 and the
  zero in r6. Form 19 has X r3, Y ip, W r6 and the zero in r3, all as in retail, and only Z in r2 instead of r0.
- The order of the stores into `info.rotation` in retail is that of form 10 (default copy), the order of the loads is that of form 19
  (memberwise). So the two copies are probably not written in the same way.

Remaining in form 17: the registers of X, Y and Z with the stores that follow from them, and fp and r9 exchanged between the index table and the
position table (13e, 146, 170, 19e).

Next step: a form that sets X, Y, Z, W in this order, loads the returned rotation as X, Y, Z, W and copies `info.rotation` with the default copy, for
example the memberwise copy only for the returned value. Then the two table registers.

Landing: `numContacts` needs `UpdateManagedBroadPhase` or `ContactListener::Persist` in the unit. Under the open extra rule
(docs/BUILDING.md) one of them can be compiled uncredited, but only at its retail size (2788 or 6116 bytes; the saved forms have 2844 and 6108).

## Round 35 (r35-w7): attempts 21 to 25, 25 in total; every byte agrees, landing blocked

All forms were compiled in the unit together with the open form of `UpdateManagedBroadPhase`. Attempt 17 was first rebuilt unchanged.

| Attempt | Change | Different |
|---|---|---|
| 17, rebuilt | | 46 |
| 21 | `quaternion rotation(0, 0, 0, 0)` set in the order X, Y, Z, W, the returned value copied member by member, default copy into the point | 30 |
| 22 | `SpawnPointInfo` as in the matched `SpawnPoint.cpp` (constructor with `memset`), memberwise `quaternion::operator=`, `memcpy` into `info.rotation` | 4 |
| 23 | `GetHeightmapPosition` reads the index into a local first | 0, but `AddDynamicCollisionShapes` changes |
| 24 | the changed accessor as a separate static helper | 200 |
| 25 (**kept**) | as 23, with `packedVertex` in `AddDynamicCollisionShapes` | **0** |

Causes:

- The constructor of the point clears the whole object with `memset`. Dead store elimination then leaves only the stores that retail has.
- The memberwise assignment loads the returned rotation as X, Y, Z, W. The copy into the point is a block copy.
- fp and r9 of the two table addresses follow from the order of the two loads in `GetHeightmapPosition`. Its own copy in the unit stays exact.
  `AddDynamicCollisionShapes` stays exact only when it reads its vertices through `packedVertex`.
- The function must call or inline `GetHeightmapPosition` itself. With a private helper (24) it is written out earlier and its statics move to anchor + 0.
- With attempt 25 and `UpdateManagedBroadPhase` (its attempt 17) in the unit, all other functions of the unit keep their bytes. `pairExist` had one
  exchanged operand with some of the forms in between; this depends only on the number of declarations before it.

Landing: the open extra rule asks for `UpdateManagedBroadPhase` at 2788 bytes (2808 now) or `ContactListener::Persist` at 6116 (6108 now). When one
of them has its size, apply `PhysicUpdateManagedBroadPhase.patch`, add the configuration rows and move this note to docs/matches. No further
attempt on this function is needed. The targets of the literal pool and the call targets (34 of 34) agree by name; the final check of the unit has not been run.
