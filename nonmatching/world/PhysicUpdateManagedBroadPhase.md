# PhysicAttributes::UpdateManagedBroadPhase research

**Current state (round 32, 2026-12-25, 11 attempts in total):** the best form is now
`PhysicUpdateManagedBroadPhase.patch` (attempt 11): 2844 bytes against 2788, 2132 differing at equal
offsets, 699 lines of the aligned diff against 854 for the former best form. The section "Round 32"
at the end replaces the open points about the erase edge and the null check. The text up to there
describes the older forms.

Inactive source for `_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv` (0x2aa034, 2788 bytes).
No credit. The body is complete. The saved form compiles to 2828 bytes: 1284 listing lines
against 1265, of which 907 lines of the normalised diff differ (attempt 3: 1099). The frame has
retail's size (292) and nearly every block of the pair loop has a retail counterpart with the
same instructions.

## Attempts (6 of 6, at the limit)

1. Whole body with a shared helper for the "rests on the ground" test: the helper stayed out
   of line, and calls on a Character member object were devirtualised.
2. The test written out at both places, Player with Character as its second base, the three
   corners as b2Vec2 values before the stores: call sets agree.
3. STLport iterator comparison with a by-value `const_iterator`: slightly smaller.
4. Polymorphic first base of Player (Character at +4), `signed char` type, separate identity
   stores, `j + 1` in a local, nested refilter tests, the erase path written first: 1103 lines.
5. The inverted car height test corrected, ground branch before ceiling branch before water
   branch (the stack slots of the temporaries give this order), `if (intersecting) continue`
   instead of a negated bool: 1045 lines.
6. **Kept:** as 5, with a null check before the destructor call in `list::erase`: 907 lines.
   The check is a probe, not a finding: retail has no such test (two extra instructions here).

One further run stopped at a missing memset declaration, and one at errors in the rebuilt
class views; neither produced an object.

## Findings

- The first margin test differs from ContactFilter::ShouldCollide: here `distance >= 0`, there
  `margin + distance >= 0`.
- One `isVehicle` result in the per-wheel loop is unused in retail, and one `getBody` result in
  the car roof part.
- A car height other than -999999 is stored in the slot; -999999 releases the roof flags and
  refilters the player's shapes. Forms 1 to 4 had this the wrong way round.
- The height loop keeps its test at the top because `j + 1` is computed once at the start of
  the body, which leaves the latch empty.
- **Block order of the pair loop.** Retail places the erase path in front of the loop test.
  GCC does that when the edge from `isIntersecting2D` is not predicted towards the body. The
  call heuristic gives the erase edge 29% in forms 3 to 5, because only that successor starts
  with a call. Form 6 makes it 50% and the erase path, the test and the stack slots of the GOT
  base (20) and the pair (24) fall into place. In retail the body probably starts with a call
  that is inlined only after the profile pass, or the erase path does not start with one.

## Open

- What gives retail the 50% edge without the extra null check.
- In the vehicle loops ours hoists the address of the GOT entry of `s_vehicles` and
  `s_batchSceneNode`; retail loads it as base plus offset each time. The car roof part differs
  mainly in registers for this reason.
- **`numContacts` is at anchor + 36 in retail and at anchor + 0 here.** GCC places a static in
  the .bss block when a function that uses it is expanded, and this function is expanded before
  `_GLOBAL__I_` and `LoadArrays` in the current source order. Retail expanded both of them
  first. Even a form with identical code cannot be selected until the order of the definitions
  in PhysicAttributes.cpp is changed; moving this function alone does not do it.

Free recheck 2026-12-25 (not counted): the former `PhysicUpdateManagedBroadPhase.cpp` in today's `tu-physic-attributes`: 2828/2788 bytes, 2263 differing bytes.

Round 29, 2026-12-25: not compiled (0 new attempts, 6 in total). The place of `numContacts` still depends on
the order of the definitions in the unit, and no form is predicted to explain the 907 lines. Parked.

Round 30, 2026-12-25: no attempt used (6 in total). The saved form was merged into today's source in a scratch
copy and rebuilt unchanged: 2828 bytes, 2263 differing. Retail has 50 % at the null check of the erase edge. Ours
gets the 29 % call prediction there, because the small `segmentOf` helper is inlined early and leaves a
block with a call as the first one after the test. The function is also blocked by the place of
`numContacts` in .bss (retail anchor + 36). No form follows from the dumps.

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

## Round 32 (r32-w12): five attempts, 7 to 11

The patch applies to `src/game/world/PhysicAttributes.cpp` at commit f1803f1a. It also contains
ContactListener::Add and the class views for ContactFilter::ShouldCollide, because the function was tested
in the unit with them. The older form had the members of Character 392 bytes too high, since LevelObject
has grown in the unit; this is corrected. "Lines" are the lines of the aligned diff.

| Attempt | Change | Bytes | Differing | Lines |
|---|---|---|---|---|
| 6, rebuilt | saved form, offsets corrected | 2828 | 2263 | 854 |
| 7 | `erase(it++)`, no null check in `list::erase` | 2828 | 2297 | 927 |
| 8 | `next = it; ++next; erase(it); it = next;`, no null check | 2824 | 2158 | 867 |
| 9 | as 8, water test in a small inline helper `isWater()` | 2840 | 2157 | 820 |
| 10 | as 9, the height block of the pair as a static helper called once | 2844 | 2235 | 788 |
| 11 | as 9, `if (!pair.flagB) { if (!isWater(segment)) { ... } }` instead of `&&` | 2844 | 2132 | 699 |

Causes that the listings confirm:

- The copy of the iterator and the `++next` before `erase` give the erase edge its 50 %. The labels at the
  end of the iterator constructors keep the call out of the first block. The null check is not needed.
- The water test is a condition with an inlined call. GCC evaluates it into a flag first.
- The two tests around the first height block are nested. The block then gets the frequency 77 instead of 154 (block before both tests: 529),
  bbro places the ceiling part inline as in retail, and the registers up to 0x12c agree.

Remaining differences, in the order of the function:

1. Retail keeps the second half of the ceiling test (0x12e to 0x14c) inline; ours is placed late (its
   frequency rounds to 2).
2. The flow into the ground part of the wheel loop is too high. Retail places the blocks at 0x70a and 0x71e after
   the loops, so each has less than 52 (half of the entry block frequency of 105); ours have 207 and 119. The
   ground part as a whole (ours 1900) must be between about 180 and 478. Two 29 % edges in a row, at `TestPoint` and
   at the water test, would give 450. No natural form for this is known: the water branch starts with a call as well,
   which cancels the prediction.
3. Water branch: after `isCharacter` retail falls through into the vehicle part, ours into the character part.
4. `infos` is copied into the register of the slot before the unused `isVehicle` call (0x20c), ours after it.
5. The stack slots 36 and 40 of the corner coordinates are exchanged.
6. The vehicle loops load the address of the GOT entries of `s_vehicles` and `s_batchSceneNode` differently, and
   the car roof part has the box edges in other registers. Retail reads the box of the scene node completely before the `getAABB` call.

Next step: find what lowers the flow in point 2, then points 3 to 5 in the same form.

Call targets (round 32, `callees.py` on the saved form): 94 in retail, 95 here. `GameObjectManager::isProjectile` is called 3 times in retail and
4 times here. That is a duplicated block, not a wrong function.

## Round 34 (r34-w7): no attempt used, 11 in total, parked

Attempt 11 was rebuilt unchanged with dumps: 2844 bytes against 2788. The patch applies to commit `d1292551`, not to the present source,
because `ContactListener::Add` and the class views it shares with this patch are now in the unit. Take only the function, its helpers and
the views that are still missing.

- **`numContacts` is in the right place** when this function is in the unit: anchor + 36, and the statics of `FillPointsFromZone` start at + 40, as
  in retail. The function need not match for that. As an uncredited open extra (docs/BUILDING.md) it would release `FillPointsFromZone`, but the
  rule asks for the retail size, 2788 bytes; this form is 56 bytes too long.
- The final dump gives the edge from `TestPoint` to the segment test 50 percent (5353 to 2676), because the segment test contains no call. A call at that point
  would give 29 percent, as point 2 of round 32 asks. The water test as a helper that is still a call when the branches are predicted would do it.
  The present `isWater` is inlined before that pass. Its three uses here do not keep it out of line, and no larger natural body is known.

Tools checked: aligned listing, call targets, block frequencies of the final dump. No form follows from them. Next step: look for the body of the water test
in the other functions that contain it (`isIntersectingZ`, `ShouldCollide`), where the same late inlining is suspected.
