# Character::pollForCover()

## Update 2026-12-26: matched (round 39, r39-w3, attempts 37 to 39, 39 in total)

`_ZN9Character12pollForCoverEv` (0x311734, 2616 bytes) stands in `src/game/characters/Character.cpp`. The whole unit `tu-character` is
EXACT in a linked run, with no change to the unit's flags. The saved sources and patches of the earlier forms were removed; they are in the
history before this commit. The rest of this file is the old note of the directory `nonmatching/characters/CharacterTuNearMisses`, which also
covers other functions of the unit. They are all matched.

| Attempt | Change | Size | Differing | Equal instructions of 1171 |
| --- | --- | ---: | ---: | ---: |
| 37 | 36 with the reset test of the polygon arm in a named `const bool restart` | 2616 | 203 | 1160 |
| 38 | 37 with `m_type` read once into a local `type` | 2616 | 217 | 1146 |
| 39 | 36 with a fourth empty `trace` call behind the `if` that resets the two flags | 2616 | 0 | 1171 |

- The branch at +0xa0e needs 50% on its edge to the end of the helper. The early return estimate (39%) applies when the failed test leads straight to the
  return block and that block is not the next one. The call puts another block in between while the branches are estimated.
- Attempt 37 is a natural form that gives the same frequencies and the right branch. Its joined flag releases one more SSA name, so the y of the first corner
  gets a recycled low version (461 instead of 837) in the late `sra` pass. The operands of `half.y + first.y` are then exchanged, and
  r7 and sl with them. Attempt 38 was meant to release one name less. It does not: the `vrp1` pass always empties the list of free names before it adds
  its assertions, so names released earlier do not count, and two stack slots were exchanged as well.
- Another natural form was excluded without a compile: the polygon arm in front of the circle arm. The last reload before the end of the
  helper would then be in the circle arm and use r1. The next one, at +0x1c2, would take r2, which is free there. Retail has r0, which follows from
  r3 in the polygon arm.

**What is natural and what is inferred.** The statements, tests, constants and field accesses are retail's. Retail holds no evidence for the following parts, which are
marked in the source:

- `CharacterTrace` with four `trace` calls of an empty function (behind the sensor test, in the else arm of the cover test, in the else arm of `if (bestShape)`, and behind the
  reset of the polygon arm). They leave no code and only steer the branch estimates.
- The extern template `CharacterCover` with `applyCover`, `setEdge` and the struct `Edge`: the code behind `if (bestShape)` as functions that GCC inlines late.
- The names and the split of the inline helpers `canUseAsCover`, `resetCover` and `toVector3d`.

## Character.cpp near misses measured in the merged translation unit

These forms were compiled inside `src/game/characters/Character.cpp` with the flags of `tu-character`
(GCC 4.4.0). To reproduce, apply `declarations.patch` to that file and append
`CharacterTuNearMisses.cpp`. `declarations-4.patch` adds the
declarations for `pollForCover`, which was compiled just before `Character::leaveCover`; it
applies to the selected file, not on top of the other patches. `declarations-6.patch` adds the declarations for
`getClosestVehicleFrom` (now matched), `canMoveInCover` and `moveOutOfVehicle`, also on the selected file. `Character.cpp` has since gained `meleeKick()`, the two `playMelee...SFX`
declarations, `b2Body::SetLinearVelocity` and `operator*(float, b2Vec2)`; leave those out of the patches. "Differing" counts non-relocation bytes that differ from retail.

| Function | Address | Size, compiled / retail | Differing | Attempts |
|---|---|---|---|---|
| `pollForCover()` | 0x311734 | 2612 / 2616 | 38, see round 38 (matched in round 39) | 36 |

## Remaining differences

- `rotate`: matched in round 29, see `docs/matches/CharacterRotate-research.md`.
- `detectIntruder`: matched in round 29, see `docs/matches/CharacterDetectIntruder-research.md`. Leave its declarations out of `declarations.patch`.
- `getClosestVehicleFrom`: matched in round 36, see `docs/matches/Character-getClosestVehicleFrom-research.md`. Leave its declarations out of the patches.
- `canMoveInCover`: matched in round 29, see `docs/matches/Character-canMoveInCover-research.md`. Leave its declarations out of `declarations-6.patch`.
- `roundCorner`: matched in round 34, see `docs/matches/Character-roundCorner-research.md`.
- `collisionWithVehicle`: matched in round 29, see `docs/matches/CharacterCollisionWithVehicle-research.md`. Leave its declarations out of the patches.
- `updatePhysic`: matched in round 29, see `docs/matches/CharacterUpdatePhysic-research.md`. Leave its declarations out of the patches.
- `onAnimationEnd`: matched in round 31, see `docs/matches/CharacterOnAnimationEnd-research.md`.
- `setProperty`: matched in round 31, see `docs/matches/CharacterSetProperty-research.md`.
- `getAttackableTarget`: matched in round 29, see `docs/matches/CharacterGetAttackableTarget-research.md`. Leave its declarations out of the patches.
- `aim`: matched in round 30, see `docs/matches/CharacterAimBool-research.md`. Leave its declarations out of the patches.
- `meleeHit`: matched in round 30, see `docs/matches/CharacterMeleeHit-research.md`. Leave its declarations out of the patches.
- `grabAllInOne`: matched in round 33, see `docs/matches/GrabAllInOne-research.md`.
- `getProperty`: matched in round 32, see `docs/matches/CharacterGetProperty-research.md`.
- `pollForCover`: all calls, constants, stack slots and field accesses have a counterpart in retail. Ignoring
  registers, about 80% of the instruction sequence is the same. Retail keeps the shape count of the query in
  the stack slot sp+0x20 and uses r9 for short-lived values in the loop. Ours keeps the count in a high register
  and spills the short-lived values, which also makes the debug colours longer. Retail also has a second copy of
  the `info->m_owner` load for characters in cover, and falls through from the test of `target` to the
  code that takes the target position. All three point to higher block frequencies inside the loop.
  Findings (the control flow was cross-checked with the Ghidra decompiler; the rest is from the listing and dumps):
  - An explicit constructor call written in the function itself leaves a block boundary in the tree. Expressions
    are not merged across it. The hit position needs `b2Vec2(...) + b2Vec2(...)` followed by
    `vector3d(...) * 100.0f` to give all products first, then the sums, then the scaling.
  - The part after the first test must be an `else if (body)` branch. Only then do the debug segment and
    the query box share one stack slot.
  - `const bool closer = a || b; if (closer)` puts the two distance tests in retail order. A plain `if (a || b)` does not.
  - An `if`/`else if` on the shape type places the polygon case last, as in retail. A `switch` does not.
  - Testing `info->active` in a nested `if` raises the frequency of the code after it from 0.50 to 0.75 of the test.
    The remaining low value comes from the call heuristic (29%) on the height test and on the result of `canUseAsCover`.
  - The helper form of `canUseAsCover` is closer than the same code written in the loop.
  Update 2026-12-25 (attempt 6, saved): the five `continue` tests of the loop became nested positive `if` blocks, the idea
  that had matched `collisionWithVehicle`. 2708/2616 with 1733 differing bytes, against 2696/2616 and 2049 before.
  756 of 1197 retail instructions now have a counterpart in order. The size is 92 bytes too large, so this is
  not the whole cause. To apply the patch to today's unit: keep one `b2Segment`, one `getCoverPoint` and one
  `canMoveInCover` declaration, put the unit's own `operator+` and `operator-` for `b2Vec2` before their first use, and add
  the `GS3DStuff` part by hand. In that copy `getCoverPoint` changed by 3 bytes; which of these edits causes it was not tested.
  Next idea: compare the loop's stack slots again on the new form, above all the slot of the shape count (sp+0x20).
- `Update`: matched in round 32, see `docs/matches/CharacterUpdate-research.md`.
- `bindAnimation`: matched in round 25.

These functions, except `getAttackableTarget`, use declarations that are already in `Character.cpp`, except that `updatePhysic` needs
`m_fallState` as a second name of `state__f62` in an anonymous union.

Round 18 rebuilt the saved form of `pollForCover` unchanged on the then current `Character.cpp`. It still
gave 2696 bytes. No new form was compiled, because no single idea explains all differences:

- `pollForCover`: the profile dump confirms the 29% call prediction on the height test and on `canUseAsCover`. A
  single-case `switch` on those two results would make them even. Whether that also closes the 80 bytes is
  not known.

## Three effects that decided matches in these units

- `hasFlag(mask)` compares `(flags & mask) == mask` after inlining. GCC 4.4 expects such a comparison to be
  false 72% of the time. Together with the 29% for a guarded call, `if (!hasFlag(mask)) call();` gets about 51%, so
  the call stays in the main path. The written-out `flags & mask` gets 29% and moves away. The helper also keeps
  the sign-bit test (`lsls`, `bmi`) when the value was just stored. See `Player::finishedStopDriving`.
- When both sides of a branch are equally likely, or their blocks are, the order of the source branches decides the
  block order. See `Character::nextWaypoint` and `Character::enterVehicle`.
- Reload takes its registers in rotation, in the block order before block reordering. Swapping the two source
  branches therefore changes registers in later code while the final layout stays the same. See `Player::switchContext`.

## Other results in the merged unit, without a new source here

- `teleportToNearestTriangle`: 274 / 274, 12 differing; three forms gave identical bytes.
- `moveTo`: 184 / 184, 8 differing (`r0 = 0` is hoisted); matched in round 25.
- `aiSetDestination`: 280 / 280, 107 differing (placement of the isDriving block).
- `parkVehicle`: 200 / 200, 10 differing.
- `throwOutDriver` (matched in round 31, see `docs/matches/CharacterThrowOutDriver-research.md`): 432 / 436, 330 differing. Retail places the path for `!left` first.
  Four forms were compiled, plus a small test file with three variants of its branch shape, so the
  attempt limit is used up. The block that raises the wanted level is inline in retail, which needs a
  higher predicted probability than a plain `if` gives. A late-inlined helper that ends with that `if`
  would explain it. This was not compiled.
- `setAnimation2`: 252 / 252, 157 differing; an older candidate had 110. See round 25 for the latest form.

## getClosestVehicleFrom: reading of the whole listing (r19-less)

The saved form was recompiled unchanged; still 5 of 6 attempts. The blocks and their order agree up to the end of the
loop. What differs:

- Retail keeps the closest vehicle in sl, 136 in r8, 592 in r7 and 640 in r5, and spills 0x114 at sp+32. Ours
  spills the closest vehicle at sp+28 and keeps 0x114 in r9.
- The GOT base moves from r5 to r9 at the loop entry in retail, from r7 to r8 in ours.
- Retail compares `lastVehicle` and the car in the other operand order (`cmp r4, r3`).
- After the loop retail returns at once when nothing was found (0x30cf36) and branches to the ray test. Ours branches
  to a return after the ray test.

The filter joins calls with `&&` and `||`, so GCC evaluates parts of it through temporaries and jump threading
leaves stale frequencies: the block after the first isDead has 1320, the next one 3177, the distance block 12 and the
compare with the closest vehicle 1122. Nested `if` statements or an inline member for the availability test would
change these, and probably the allocation. Neither accounts for the operand order and the early return as well, so
no form explains every difference and the last attempt is unused. West Coast Hustle has no counterpart.

## Round 21 diagnosis (r21-d1; the saved forms were recompiled unchanged, no proposed form was compiled)

The attempt counts in the table above do not include these corrections:

- 0x317fe0: **Attempts corrected: 13.** 6 by earlier workers. In round 21 r21-d1 compiled seven snippet bodies that repeat the helper getForwardFromRight with two fields. These count as attempts under the snippet rule.
- 0x318930: **Attempts corrected: 11.** 5 by earlier workers. In round 21 r21-d1 compiled six snippet bodies with the flag tests, the state store and the flag update of case 0x93. These count as attempts under the snippet rule.
- 0x31783c: **Attempts corrected: 6 (8 with 2 borderline).** 6 by earlier workers. In round 21 r21-d1 compiled two snippet bodies with an if/else of two calls. These are borderline under the snippet rule.
- 0x3102e8: **Attempts corrected: 7 (9 with 2 borderline).** 7 by earlier workers. In round 21 r21-d1 compiled two snippet bodies with two stores. These are borderline under the snippet rule.

Findings:

- `init`: the class view puts +0x2c to +0x3a8 into one anonymous union (`CharacterAnimator`). The scheduler cannot tell apart two members in
  different structs of one union, so the stores to the two `anim` members get a false dependence, which changes the tie at +0x1ae.
  A snippet confirms the mechanism. With the view flattened, all 270 functions of the unit keep their bytes. Form proposed (high).
- `rotate`: equal-sized stack slots are assigned in the order of the declaration ids. Retail needs the first `rotationAroundZ` temporary, `rotation`, the second
  temporary, then the two products. Ours has `rotation` first and the products in between. An inline `quaternion::operator*=` would explain
  the late products, not the first pair. The first conversion in retail also calls `quaternion::operator=(const CMatrix4&)` (0x2db7a8), not the
  constructor. No complete form.
- `useWeapon`: GCC puts the older SSA name first. `x = -right.X` before the sum makes the read of `right.X` older than the product. With the sum computed
  first, a snippet gives retail's load position and operand order exactly. Form proposed (high).
- `calculateRotation`: see `../Character-calculateRotation-00313661/README.md`. Form proposed (medium).
- `moveOutOfVehicle`: see `../CharacterMoveOutOfVehicle.md`. Form proposed (high).

## Round 21 diagnosis (r21-d17; only the saved form was recompiled, no attempt added)

The bb-reorder simulator reproduces the layout of the saved forms, apart from one block in `collisionWithVehicle`. Block numbers are not given, because they change with the source.

- `AllInOneInfo::Construct`: a block with one predecessor and one successor stays inline when twice its frequency is at least the frequency of
  the edge to the join, that is from one third and not one half. The `memmove` block has 29%. From 34% on the simulated order is retail's. Form proposed (medium to high).

## Round 21: approved extra attempts (r21-x1)

The user allowed one extra compile for each of ten functions of this file. `dropAllInOne`, `calculateRotation`,
`filterSpeed`, `moveOutOfVehicle` and `useWeapon` matched and are in `Character.cpp`. The other five were in
`round21-misses.patch`; `init` has matched since (round 22), and the patch now holds the remaining four and applies to the round 22 version. All ten were compiled together in one
object with the flags of `tu-character`; the 254 other selected functions kept their bytes.
Since then `Character.cpp` has the scene node iterator, `SceneAnimationSet` and the other declarations of
the former `declarations-2.patch` (removed in round 33) in part, so leave those out of the older patches.

| Function | Address | Size, compiled / retail | Differing | Attempts so far |
|---|---|---|---|---|
| `bindAnimation(AnimationInfo&, ISceneNode*, bool)` | 0x311134 | 328 / 328 | 1 | 7 |
| `moveTo(vector3d)` | 0x31c45c | 184 / 184 | 28, block order | at least 15, snippets included |

- `bindAnimation`: the loop header is no longer copied. Only the operand order of the loop test at +0x62 differs:
  retail `cmp r8, r4` (end, iterator), ours `cmp r4, r8`. The same iterator gives the retail order in `dropAllInOne`,
  where the loop is written in the function itself and not in an inline helper.
- `isTargetInRange`: matched in round 31, see `docs/matches/CharacterTargetRange-research.md`. `round21-misses.patch` held only this function and was removed.
- `moveTo`: the vehicle test now has retail's `cmp r0, #0; beq; movs r0, #0; b`, and the argument is right. The block that
  calls `Stop()` and returns true follows the vehicle block at +0xa0, where retail has it first, at +0x8c.

## Round 22: approved extra attempts (r22-x1)

The user allowed one extra compile for each listed function. All four texts were compiled together, once, and matched. They
are in `Character.cpp`, and the 260 functions selected before kept their bytes.

- `resetTurning` (0x30d298, 252 B, attempts so far: 7): `<= -1.0f` without `__builtin_expect`.
- `isUnderVehicle` (0x30dbb4, 432 B, attempts so far: 7): the four differences to the corners are computed before the edges.
- `AllInOneInfo::Construct` (0x3149f0, 360 B, attempts so far: at least 8): `__copy_trivial` tests the size with
  `__builtin_expect(size != 0, 1)`, which keeps the `memmove` block inline. `AllInOneHelper` is gone; its two members are
  `SceneAnimationSet* animationSet` and `AnimatorTreeSelector* treeSelector`.
- `init` (0x3102e8, 760 B, attempts so far: 9, 11 with 2 borderline snippets): the round 21 form with the named array `kFireObjectsFile`,
  which now stands before `init`. The string pool order was the only obstacle.

The names "Bip01-node", "shadow-node" and "root-node" are now named arrays of this unit, so `loadAnimationFiles` waits
only for `bindAnimation`. The declarations of these functions in the older patches must be left out.
`setAnimation2` (0x30f828) was not compiled; see `docs/matches/CharacterSetAnimation2-research.md`.

## Round 25: approved extra attempts (r25-x1)

The user allowed one extra compile for each listed function. Three functions of this file were compiled together, once.
`moveTo` (0x31c45c, 184 B, attempts so far: at least 16) and `bindAnimation` (0x311134, 328 B, attempts so far: 8, 10 with 2
borderline snippets) matched and are in `Character.cpp`. Their hunks are gone from `round21-misses.patch`, which now holds only
`isTargetInRange` (`aim` matched in round 30). The 264 functions selected before kept their bytes.

- `moveTo`: `hasFlag(0x400)` instead of the written-out flag test puts the `Stop()` block first, as in retail.
- `bindAnimation`: the child loop written in the function itself, not in an inline helper, gives retail's operand order.
- `setAnimation2` (0x30f828) did not match: 248 / 252 (matched in round 31). See `docs/matches/CharacterSetAnimation2-research.md`.

`Character.cpp` now has the named array `kHeadNodeName` and `bindAnimation`, the last known things that `loadAnimationFiles` waited for.
It was not compiled in this round.

## Round 26: loadAnimationFiles matched (r26-x1)

`loadAnimationFiles` (0x31ca7c, 2996 B, 7 attempts, the last one allowed by the user) is in `Character.cpp`. The body was right
since round 25. Its last difference was the order of seven stack slots, which depends on the rest of the unit. Findings that apply to other functions:

- GCC spills string addresses in the order of their hash buckets, and a string is hashed by its label name (`*.LANCHOR18`). The number of
  strings and other anchors first used by functions emitted earlier therefore decides the slots. Retail needs number 18 here.
- The unit gave 16. The Character.cpp path became the named array `kCharacterFile`, and `AnimationManager::getInstance`, whose path string lies in
  retail's pool of this unit (0x5bd3a4), became an inline function of the class. Its copy is a `foreign_comdats` entry (got-tools v3.7.18).
- The number is that of the functions emitted before, not that of the whole unit. GCC walks the list of call graph nodes from the newest one, takes the
  callers of each node first and emits in the reverse order. The newest nodes are the copies made by the late inliner, so their callers are emitted last.
  A simulation of this walk over the final `-fdump-ipa-inline` list gives the end of the assembly exactly. The place in the source does not decide it.
- `lowerWeapon` (0x317395) used an inline helper that was inlined late, so it and its callers came after `loadAnimationFiles`. It now calls
  `setAnimation2` directly (two extra forms; the first, through `playAnimation`, kept the wrong order). Retail has no symbol for the helper.

- Free recheck 2026-12-25 (not counted): `rotate`: `CharacterTuNearMisses.cpp` in today's `tu-character`: 204/204, 11 differing bytes.
- Free recheck 2026-12-25 (not counted): `getClosestVehicleFrom`: `CharacterTuNearMisses.cpp` in today's `tu-character`: 600/588, 441 differing bytes.
- Free recheck 2026-12-25 (not counted): `pollForCover`: `CharacterTuNearMisses.cpp` in today's `tu-character`: 2696/2616, 2049 differing bytes.

## Round 29 (r29-w2)


- `getClosestVehicleFrom` (0x30cdbc), attempt 6 of 6: 604 / 588, 448 differing bytes, so the saved form stays. The filter was moved to an inline
  member (`bool canTakeVehicle(Vehicle*, bool) const`, one `return false` for each reason), because the second `isDead()` call in retail hints at a
  separate function, with `car != lastVehicle` and `if (!closest) return closest;` after the loop. The late inliner takes it. Results:
  `cmp r4, r3` has retail's operand order, and the loop blocks keep retail's order. The closest vehicle no longer gets spilled, but now ranks above
  `this` and the 0x250 offset (r6, retail sl). In the saved form its uses in the loop weigh almost nothing (stale frequencies 12 and 0), in this form too
  much (203, 1122 and 758). Retail lies between the two. The return directly after the loop needs a chance of about 50% or less for the ray test part; both forms
  have 86%.


### Round 30: `getClosestVehicleFrom` and `pollForCover` (r30-w2, 0 attempts)

- `getClosestVehicleFrom` (total still 6): the saved form was rebuilt unchanged (600 / 588, 441 differing). `if (closest)` after the loop is estimated at 78.3% (pointer test, call and early return
  together) and has 86% (705 of 819) after the threading of the path without any object. For retail's return directly after the loop it must be about 45% or less before the threading. 39% would do
  (call and early return without the pointer estimate), but retail compares the vehicle itself with 0, so a separate flag does not fit. No form follows.
- `pollForCover` (total still 6): not opened beyond the notes.

## Round 31 (r31-w2)

- `getClosestVehicleFrom`: 2 attempts, total 8. The saved form (600 / 588, 441 differing) stays.
  - A local `found` set to true under `if (closest)` and tested after it, to hide the pointer estimate: 600 / 588, 441 differing, the same code as the saved form.
    The test gets 39% as wanted, but `vrp1` threads both paths through it, and the ray block is merged into the threaded copy, which has the sum of its edges (765).
  - `found` true at the start and cleared under `if (!closest)`, with the filter in the inline member of attempt 6: 612 / 588, 462 differing. The reused join also has 765.
  - So a flag cannot lower the frequency of the ray block: a join with a PHI gives its own frequency to the block behind it. Only a test that GCC folds (an empty block, removed as a forwarder)
    leaves the lower frequency. The block must come below 450 (half of the 900 of the entry). Two folded pointer tests give about 454 to 570, so this needs an unlikely number of them.

### `pollForCover` (total still 6), no attempt

- `pollForCover`: only the notes and the saved source were read. The size differs by 92 bytes and no single form explains it.

## Round 32 (r32-w2)

### `getClosestVehicleFrom` (4 attempts, total 12, parked)

The saved form (600 / 588, 441 differing) is still the best one by bytes. `getClosestVehicleFrom.patch` holds attempt 11, which has retail's block order. It applies to `Character.cpp` directly.

- Attempt 9: `const unsigned int found = reinterpret_cast<unsigned int>(closest); if (found)`: 600 / 588, 441 differing, the same code as the saved form. `found` has one use, so forwprop folds it back to a pointer test before the profile.
- Attempt 10: `closest` is an `unsigned int` in the whole function: 620 / 588, 469 differing. The test after the loop gets 42.8% and the return follows the loop directly, as in retail. But `!closest` inside the loop also loses its pointer estimate, and the distance compare moves out of line.
- Attempt 11 (the patch): `found` is used twice (`if (found)` and the compare with the owner of the shape), and the filter is the inline member `canTakeVehicle`: 600 / 588, 448 differing, 146 of 273 instructions equal (119 before).
  Only the block order was compared with retail; the member and the cast are inferred source.
  - Left over, registers: retail has `this` in r6, the offset 640 in r5, 592 in r7, 136 in r8, the GOT in r9, `closest` in sl and the position address in fp, and spills 0x114. Ours has 136 in r5, 592 in r7, `closest` in r8, 640 in r9, the GOT in sl and 0x114 in fp, and spills the position address.
  - Left over, operand order: `s_player` against `m_driver` (retail `cmp r3, r2`) and the last compare (retail `cmp sl, r3`, ours `cmp r3, r8`).
- Attempt 12: `isVehicle` and `isDead` moved into the member as well: 624 / 588, 474 differing. The loop is laid out differently. Worse.

### `grabAllInOne` (total 7) and `pollForCover` (total 6), no attempt

- `pollForCover`: not opened in this round.

## Round 32, second visit (r32-w9)

### `pollForCover` (6 attempts, total 12, parked)

The saved source and `declarations-4.patch` now hold attempt 9. It is 2620 / 2616 bytes with 1068 differing, and 860 of 1197 retail
instructions have a counterpart in order (before: 2708, 1733 and 756). The helper `getShapeInfo` and the flag `usable` are inferred source.
In all six forms `getCoverPoint` still differs by 3 bytes because of the declarations of the patch. The cause is not known and has to be found before a match can count.

| Attempt | Form | Size | Differing | Equal instructions |
|---|---|---|---|---|
| 7 | info, covered, height and mesh tests in one inline `canUseAsCover(info)` with early returns; `>` and `<` for the height; `body != shape->m_body` | 2704 | 2062 | 559 |
| 8 | sensor test in `getShapeInfo`, `info && (covered or not active)`, height test in the function, `usable` flag, joined segment tests, joined ray test | 2616 | 1528 | 726 |
| 9 (saved) | as 8, with `if (!info) continue;`, `getSegment` returning 0 for index -1, `getType()`, and the nested ray test of the older form | 2620 | 1068 | 860 |
| 10 | as 9, with a direct sensor test and an inline `getCoverInfo` that returns the info or 0 | 2604 | 2013 | 611 |
| 11 | as 9, with `body != shape->GetBody() && !shape->IsSensor()`, `info && (...)`, and the character test of the ray result nested | 2712 | 1364 | 815 |
| 12 | as 9, with a redundant second `info` test, the nested character test, and the reset written in the else branch | 2624 | 2038 | 674 |

Causes, from the dumps. The names stand for frequencies of 10000: C is the block of the first `isCovered()` call in the loop, H is the block of the height test.

- Confirmed: a condition that contains a call (also an inline accessor) goes through a joined bool. The block behind it gets half of the frequency of the place where the
  whole condition starts, whatever the single tests give. This sets H: 4207 in attempt 8, 2938 in 9, 2475 in 11.
- Confirmed: retail spills `count` and keeps the shapes pointer in fp because the values of the height and mesh part rank above both. That happens in attempt 9 (H = 2938).
  With H = 2475 the shapes pointer (priority 625) ranks above the mesh pointer (514) and takes r9. With H = 3576 or 4207 the shapes pointer is spilled as well. From the costs, H must be at least about 2640.
- Confirmed: `this` is in r5 and `i` first in r4 only if the uses of `this` weigh less than those of `i` (4000). The sum is 4136 in attempt 9 (r4, the largest remaining difference), 3899 in 10,
  3406 in 11 (both r5) and 4323 in 12 (r4). It is close to 1375 + C/5 + 0.52 H.
- So the next form needs H between about 2640 and 3500 and a sum below 4000. With H = 2938 that means C below about 5400 (attempt 9 has 5876). No source form that gives this pair is known.
- Confirmed: the character test of the ray result must be nested (`if (blockerInfo && blockerInfo->m_owner) { if (!isCharacter(...)) continue; }`). It makes the second `isCurrentPlayer()` of the debug test
  weigh more than the `isVehicle()` for other characters (128 against 125), and those blocks then have retail's order (attempts 11 and 12). Attempt 9 does not have it (142 against 149). Add it to the next form.
- Confirmed: `getCoverInfo` in attempt 10 makes the owner rank above the info, so the two exchange r4 and sl. A helper that returns the info after the covered test is wrong.
- Not solved: the second `isDebuggingCover()` test at the query box must come after the reset blocks. The simulator gives that order if `if (bestShape)` has 69.8% and not 85%. The idea that the call of
  `resetCover()` causes the 85% is refuted: attempt 12 has the reset in the function and still 85%. The stack slots of the best point and the best normal (72 to 88) may have the same cause. That is not tested.
- Not solved: retail reads the counter of the mesh through r0 (`mov r0, r9; ldr r3, [r0, #4]`), ours through r3; the hit position has its two stack slots (28 and 44) exchanged; the polygon case computes its vertex addresses differently.

A redundant second pointer test does not leave the first one alone: in attempt 12 the first `info` test went from 69.8% to 85%.

### `grabAllInOne` (0 attempts, total 7, parked)

The saved form was rebuilt unchanged with dumps: 324 / 332, 189 differing, 84 of 156 instructions equal, the same block order. Ours colours the info first (r5), then the count (r6), later the start
of the vector (r1), the GOT offset (r0) and the doubled index (ip). Retail's code follows if the allocator gives the doubled index r0, the offset r1 and the start ip. Reload then needs a low
register for the start inside the loop, takes r1 from the offset and moves the offset to r8. Two conditions follow:

- The start must weigh less than about 75, so the copied first round and the loop body together may have at most about 150 of 10000. Ours have 293 and 3035.
- The count must rank above the info. It does (407 against about 285) if the loop body has almost no weight, while the block with the increment and the compare keeps about 3178.

So the loop body must have a stale, almost empty frequency. No source form that gives this was found, and nothing was compiled.

## Round 33 (r33-w2)

### `getClosestVehicleFrom` (6 attempts, total 18, parked, one known difference left)

`getClosestVehicleFrom.patch` now holds attempt 18 and applies to `Character.cpp` directly: 584 / 588, 257 differing by address. The old body was removed from
`CharacterTuNearMisses.cpp`. All allocated registers and all blocks except one are retail's; most of the differing bytes are shifted by 4 bytes. `getType()`, `isLastVehicle()` and the
local `driver` are inferred.

| Attempt | Change | Size | Differing |
| --- | --- | ---: | ---: |
| 13 | attempt 11 with `if (closest)` on the pointer, and after the ray `if (!shape) return 0; if (owner != closest) return 0;` | 604 | 465 |
| 14 | the older `&&` chain, and the end as `if (!shape) return 0; if (owner == closest) return closest; return 0;` | 596 | 455 |
| 15 | end of 14; `isVehicle && !isDead && unknown592 && !isDead` in one condition, the rest in the member `canTakeVehicle` | 588 | 241 |
| 16 | nested `isVehicle` and `isDead` tests, a member for 592, `isDead`, body and types, and a member for the driver tests | 592 | 447 |
| 17 | `isVehicle` outside, the rest up to the body test in one condition, then types, driver and police tests with `continue` | 596 | 448 |
| 18 | as 17, the driver read into a local before the compare with `Player::s_player`, and the police test as nested `if`/`else continue` | 584 | 257 |

What was found:

- **End of the function.** `return 0` directly from the `!shape` test gives the null return estimate to the block that contains the ray test (20.5% for `if (closest)`), so the
  return follows the loop as in retail. The last test has to be `owner == closest` first; with `!=` the wrong one of its two edges stays direct, and the block `closest = 0` moves.
- **Offsets 136, 592, 640 and the GOT.** Retail's registers follow when the first tests have natural frequencies (1319, 921, 461, 392) and the type and driver tests have the
  stale 50% of a joined condition of 1320 (950 and 684). Attempt 17 is the first form with retail's register for every value that lives across the loop.
- **Driver compare.** Retail reads the driver before `s_player` (it needs r0 as another reload register there) and compares `cmp r3, r2`. Reading it into a local first gives both, and
  with it all the reload registers before 0x30ce88.
- **Left over.** `isCop(this)` before the distance block. Retail branches to an out-of-line `isCop(car)` (0x30cfd0, `beq; b`). The nested form of attempt 18 has 50% there, because
  both arms contain calls, so the second call stays inline. The joined condition of attempt 17, `if (isCop(this) && !isCop(car)) continue;`, has 71% and puts the call out of line, but
  ends in `bne` instead of `beq`.

Next form (not compiled): attempt 18 with the police test as the joined condition `if (!GameObjectManager::isCop(this) || GameObjectManager::isCop(static_cast<LevelObject*>(car)))` around
the distance block. It should keep the 71% and test the second call in retail's direction. Check that the distance block keeps more than about 215: below that the 0x114 offset
takes fp from the position address. If it does not, write the same test as an inline helper with `if (!isCop(self)) return true; return isCop(car);`.

### `pollForCover` (0 attempts, total 12, parked)

The saved form was rebuilt with dumps: 2620 / 2616, 1068 differing, and all 102 call targets agree with retail's.

- `declarations-4.patch` was written again for today's `Character.cpp`. With it all other functions of the unit keep their bytes. The 3 bytes in `getCoverPoint` that differed before are gone, so this no longer stands in the way of a match.
- Everything between 0x1a0 and 0x2c0 is retail's code apart from the registers of `this` and `i` (r4 and r5 exchanged) and one reload register for the counter of the mesh.
- With today's numbers the loop starts at 9900. The body test passes 85% (8415), and the `info` test passes 69.8%, because its other side calls `isCovered()`. That gives C = 5876 and H = C / 2 = 2938. For a sum of the uses of `this` below 4000 with H above 2640,
  the `info` test has to pass about 63 to 66%.
- Checked against the estimates that are known:
  - A static level that is never written in front of the height test (47.5%) gives H = 2791 and a sum of about 4060, still too high.
  - The same as a comparison with a constant (72 or 73%) in place of one of the two pointer estimates gives C = 4975 to 6143, never the needed 5280 to 5580.
  - `info` tested without a call behind it (85%) gives 7153. The body test with the call behind it and `info` at 85% gives 5877, the same as now.
  - A late inlined helper with an early return (61%) gives C = 5133 and H below 2640.
- The nested character test, which is needed for the debug blocks, raises the later blocks a little and so does not lower the sum.

No single known form reaches the range, so nothing was compiled.

## Round 34 (r34-w2)

### `getClosestVehicleFrom` (6 attempts, total 24, parked: retail's size and block order, 23 bytes left)

`getClosestVehicleFrom.patch` now holds attempt 24 and applies to `Character.cpp` directly: 588 / 588, 23 bytes differ. Its call targets agree with retail. Form 18 was
rebuilt unchanged first (584, 257). The helpers `mayTakePoliceVehicle` and `isUnusedOrOwn` are inferred, like `getType()`, `isLastVehicle()` and the local `driver`.

| Attempt | Change | Size | Differing |
| --- | --- | ---: | ---: |
| 19 | 18 with the police test as `if (!isCop(this) || isCop(car)) {distance block}` | 596 | 451 |
| 20 | 18 with that test in a helper: `if (!isCop(this)) return true; return isCop(car);` | 596 | 450 |
| 21 | 18 with `vector3df offset; offset = ...;` in front of the distance, to hide the call from the call estimate | 584 | 257 (identical bytes) |
| 22 | 18 with the helper as `if (isCop(this)) { if (isCop(car)) {} else return false; } return true;` | 588 | 32 |
| 23 | 22 with the first conditions as `if (dead or ...) continue;` and separate tests of `isCop(this)` and `ignoreOwn` | 604 | 440 |
| 24 | 22 with `(!m_body or last)` as a helper with `return false` first, and separate tests of `isCop(this)` and `ignoreOwn` | 588 | 23 |

What the dumps show:

- **The `isCop` branch is solved.** A joined test that is threaded keeps its old block for the target of the first incoming edge, with that edge's frequency only. The other target gets a copy
  with the sum. With `return false` first, the distance block gets the sum (402, or 342 with separate tests). Forms 19 and 20 give it 68 and 136, too low for retail's registers. Form 21 fails because the
  constructor's label is the first thing in its block after dead code removal, so the call is still visible.
- **Slot of `ignoreOwn`** (sp+40): the spilled values lie in order of falling frequency from sp+40 on. The two temporaries of the distance (3 references each) must stay below `ignoreOwn`, so the
  distance block needs about 360 or less. Separate tests of `isCop(this)` and `ignoreOwn` give 342.
- **Left over: the block of the first type test** (0x30ce5e). Its frequency decides the slot of the `s_type` offset. Retail has it at sp+52, between the temporaries and the `s_player` offset, so the
  block needs about 80 to 200. It has 59 in form 22 (slot too high), 230 in form 24 (slot too low) and 128 in form 23.
- **Reload registers** at 0x30ce88 to 0x30cf32 and 0x30cfde: retail's rotation is one step ahead there. The type test block uses three reload registers, so it probably stands at the end of the
  instruction chain in retail, as a copy made by jump threading. Form 23 has that.
- **Why form 23 fails:** the leftover block for the rejected vehicles keeps an outgoing probability of 0. The block that GCC splits off for `closest = car` then gets the missing 2116,
  and `closest` takes r5 instead of sl. The other registers follow from that.

Next form (not compiled): form 24 with all four first tests in one inline helper that has a separate `return false` for each and `return true` at the end. The type test block should become the copy with the sum (128).
Check first in the optimized dump that the block with `closest = car` stays near 0. If it has about 2100 again, the rejected path needs one single edge into the joined test.

### `pollForCover` (6 attempts, total 18, parked: retail's size, nearly all instructions)

The saved source now holds attempt 18: 2616 / 2616, 442 differing bytes. With r4 and r5 exchanged, 1091 of 1171 instructions agree in order (attempt 9: 899 of 1171). Attempt 15 has fewer differing
bytes (342), but its block order is wrong. The saved form of attempt 9 was rebuilt unchanged first. `toVector3d`, `getShapeInfo`, the flag `usable` and the early `state` are inferred.

| Attempt | Change | Size | Differing |
| --- | --- | ---: | ---: |
| 13 | 9 with the nested character test, `b2Vec2 half; half = ...`, the scaled normal of the debug line inside the constructor, and the code for `bestShape` in a member `setCover` | 2620 | 1945 |
| 14 | 9 with the nested character test and the `half` of 13, the end of the debug line written per component, and edge, normal, point as the order of the best values | 2608 | 1115 |
| 15 | 14 with an inline `toVector3d(normal)` for the debug line and the two results, and `outward` through `cross(1.0f, half)` | 2616 | 342 |
| 16 | 15 with `if (count > 1 && bestShape)`, and `side = second - first; half(0.5f * side.x, 0.5f * side.y); outward(-half.y, half.x)` | 2616 | 1975 |
| 17 | 16 with the whole search in an inline member that returns 0 or 2 | 400 | not inlined |
| 18 (saved) | 16 with `int state = 0;`, the test of `bestShape` inside `if (count > 1)`, and `if (state == 0) resetCover();` after it | 2616 | 442 |

Solved, seen in the listing:

- The debug line needs `point + toVector3d(normal) * 100.0f`, with an inline function in place of a constructor call. Then there is no block boundary in the expression.
- The polygon code needs a default constructed `side` that is assigned afterwards (both coordinates of the second corner are then read first), and an explicit constructor for `half` (this gives the order of the operands).
- The second `isDebuggingCover()` test at the query box now stands after the reset blocks. `resetCover()` has 37 in form 18 instead of 21; it must have more than 35.

Frequencies that retail needs (of 10000, from the slot table of the allocator and the block order simulator):

- T, the block behind `if (bestShape)`: 78 to 89. Forms 9 to 15 have 116, form 16 has 68 and form 18 has 85. The spill slots follow from it: the shape (81) before the offset of `gDebugPlayerCover` (78), then the y of the best point (77).
- In form 18 the x of the best point and both parts of the best normal have the same weight (57), and the lower pseudo number wins. The numbers run against the order of the declarations. Retail has the point
  first, so **`bestPoint` should be declared after `bestNormal`**. This is not compiled.
- H, the block of the height test: 2580 to 2720. Below that the shapes pointer (514) ranks above the values of the height test (H / 5). Above it the block of the vehicle speed test (+0x9ea in retail, after the polygon code) has more than
  the block of `m_type == 1` with T = 85, and comes too early, as in form 18.
- The uses of `this` weigh 4157 in form 18 and must weigh less than 4000. With H = C / 2 this gives C (the `isCovered()` test) between about 5160 and 5440, or 0.521 to 0.55 of the loop body (now 0.593 = 0.85 * 0.698).
  Products of known estimates in that range: 0.85 * 0.85 * 0.73, 0.73 * 0.73, 0.85 * 0.899 * 0.698 and 0.698 * 0.784 (0.899 and 0.784 are the pointer estimate with the early return estimate). No source form for one of these is known.

Left over besides these: the two slots of the hit position (28 and 44) are exchanged, and some reload registers, which probably follow from r4 and r5.

Next form: form 18 with `bestPoint` declared after `bestNormal`, together with a form of the tests of the body and the info that gives one of the products above.

## Round 35 (r35-w8)

### `getClosestVehicleFrom` (2 attempts, total 26, parked: every register but one pair, one block frequency left)

The saved form (attempt 24, 588 / 588, 23 differing) was rebuilt unchanged first. `getClosestVehicleFrom-26.patch` holds attempt 26. It has more differing bytes (596 / 588, 178) because the
loop end is laid out twice, but only one cause is left in it, so the next visit should start from it. All helpers in it (`isAvailable`, `isOccupied`, `mayTakePoliceVehicle`, `isLastVehicle`, `getType`) are inferred.

| Attempt | Change | Size | Differing |
| --- | --- | ---: | ---: |
| 25 | 24 with the first four tests in one inline helper `isAvailable`, a separate `return false` for each | 604 | 440 |
| 26 | 25 with the body test as two nested `if`s, `if (!isAvailable(car)) continue;`, and the driver test in a helper with separate returns | 596 | 178 |

Attempt 26 has all of retail's stack slots and reload registers. The type test block (128) stands at the end of the instruction chain, as retail's rotation of the reload registers demands.
Left over: `closest` and the offset 136 exchange r8 and sl, and GCC copies the loop end behind `closest = car`. Both have one cause: the block of `closest = car` has frequency 533 and must have less than 90
(simulator: 89 gives retail's order, 95 does not; the register needs about 270 or less).

Where that frequency comes from, checked against the dumps of forms 24 to 26:

- When GCC leaves SSA form, the block of `closest = car` is split off the loop end. It gets 9100 minus the frequencies of all other edges into the loop end. So the rejected vehicles must arrive there with their full weight (about 2512, and at least about 1770).
- The joined test J of the four conditions is threaded completely in vrp1. The old block goes to the target of the first incoming edge and gets only the frequency of that edge. The other target gets a copy at the end of the chain with the sum.
  Retail has the type test in the copy, so the first incoming edge of J is a rejection, and that one edge must carry at least about 1770. In form 26 it is the first `isDead` alone (1320).
- The kept block sends 100% to its target only if the last accepting edge uses up the rest of J's frequency (2639) and the rejection is the first successor of J, as with `if (!isAvailable(car)) continue;`.
  With the other polarity (form 25) or with too much weight before the last edge the probability becomes 0, and the whole weight is missing.
- J must have 2639 and be tested at 50%, because the type and driver tests need 950 and 684. So the first `isDead` belongs to J.

Two shapes satisfy all of this. No source form is known for either:

1. The first three tests (`isDead`, the field at 592, `isDead`) form a joined test of their own inside the helper, and its rejection leads to J. Its copy then carries 2179 into the first slot of J.
   The body test behind it must be entered at 17.4 to 24.1% (460 to 637 of 2639). Estimates in that range: early return with call (20.7%), pointer with early return (21.6%). With 50 or 29% the rest does not add up.
2. One forwarding block collects all four rejections and stays the first edge of J. GCC removes the forwarding block that comes first in the source unless one of its predecessors already has an edge to J with the other value,
   so the block must hold a statement that disappears only after the accepting block has been removed.

Not possible: the first two tests as a joined test of their own (1718, and the loop end is still about 135 short).

### `pollForCover` (5 attempts, total 23, parked: every stack slot is retail's in form 21, retail's frequencies in form 23)

Form 18 was rebuilt unchanged first (2616, 442). The saved source now holds form 21. It has more differing bytes than form 18 (507), but only because more of them follow from the exchange of r4 and r5:
with the two registers exchanged, 1114 of 1171 instructions agree in order, against 1091 in form 18.

| Attempt | Change | Size | Differing |
| --- | --- | ---: | ---: |
| 19 | 18 with the body of the search loop in an inline member with early returns | 1404 | not inlined, like 17 |
| 20 | 18 with `bestPoint` declared after `bestNormal` (then `bestEdge`) | 2616 | 534 (1098 of 1171) |
| 21 (saved) | 18 with the order `bestEdge`, `bestNormal`, `bestPoint` | 2616 | 507 (1114 of 1171) |
| 22 | 21 with the body of the search loop in a file-static function with early returns, `getShapeInfo` kept | 2596 | 1923 |
| 23 (`pollForCover-23.patch`) | 22 with the sensor test as an early return of its own, without `getShapeInfo` | 2592 | 2004 |

- **The order of the declarations is solved.** It decides two things: the pseudo numbers of the scalar parts (the last declaration gets the lowest ones), and the order in which the names released before `vrp1` are used
  again for the new PHI nodes. The second one decides which of x and y gets `0.0` first in front of the loop. That one has the higher weight and the lower stack slot. In form 20 this was x, in retail and in form 21 it is y.
  With the new order the slots 28 and 44 of the hit position and the operand order in `coverDestination` are right as well.
- Left over: r4 and r5 (`this` weighs 4157 and must weigh less than 4000), the place of the vehicle speed test (+0x9ea in retail, +0x8d4 here), and reload registers at +0x254 to +0x2b0, +0x4e2 to +0x504 and +0x79c to +0x810.
- The bounds of round 34 for C (0.521 to 0.55 of the loop body) and H (2580 to 2720) were checked again against the listing. The tests before `isCovered()` are the body, the sensor flag and the info, and nothing else.
  The sensor flag is compared with 0, so it gets no estimate. With the body at 85%, the rest has to give 0.613 to 0.647. The estimate of a joined info test is 69.8% (or 59.6% with an early return), and none of the usual ones fits.
  A block that is reached by both sides of an `||` has 75%, and 0.85 * 0.75 * 0.85 = 0.542 would fit, but no such condition is visible in the listing.

Forms 22 and 23 answer the question about the frequencies:

- **A file-static function with one caller is inlined at any size**, where an `inline` member is not (forms 17 and 19). If its body is above the limit `max-inline-insns-auto`
  ("limit reached" in the `einline2` dump), this happens after the branch estimates, so its early returns count (a smaller one is inlined before them, see `LevelObject::TestRay`, form 18): each test in front of a `return`
  is combined with 61% for not returning. That gives 0.899 for the body, 0.61 for the sensor flag and 0.783 for the info.
- In form 23 C is 4252 and H is 0.899 * 0.61 * 0.783 * 0.61 of the loop body = 2594. Both agree with what retail needs (H 2580 to 2720, C low enough for `this`). This was calculated before the compile.
- One thing breaks the block order: the block that loads `m_owner` has 2126. The simulator gives the block order of form 21 again as soon as it has less than 2000, with nothing else changed. The block is reached from the
  `isCovered()` test and from the `active` test, and keeps the frequency of the first edge only. Without the function the first edge is the one from `active` (half). Inlining sorts the edges by block number,
  and then the one from `isCovered()` comes first. A conditional expression, `&&` instead of `||` or a named bool all leave the `isCovered()` block with the lower number, so none of them was compiled.
- The returns behind the `index` test and in the blocker test raise the blocks behind them (721 against 526), which also changes the stack slots. So the static function probably does not contain that part, or that part
  does not return.

Next step: form 23 with the code from the `usable` test on written without early returns, together with a form of the `isCovered()` test whose edge from `active` stays first after inlining.

## Round 36 (r36-w5)

### `pollForCover` (1 attempt, total 24, parked)

Form 21 was rebuilt unchanged first (2616, 507; 1114 of 1171 instructions with r4 and r5 exchanged).

| Attempt | Change | Size | Differing |
| --- | --- | ---: | ---: |
| 24 | 21 with the tests up to `canUseAsCover` in a file-static `bool isUsableCover(self, shape)` with early returns, the rest of the loop body in the function | 2592 | 1972 |

- The static function was inlined in `einline2`, before the branch estimates, so its early returns count for nothing (C = 2938, H = 1469). The size limit is
  checked against the function before its own callees are inlined. `canUseAsCover` therefore does not count, and the function is too small. Its tests would have to be written in the function itself.
- That would not help either. The caller tests the result of a call once, with 29%, so the code behind it starts at 2871 of 9900. Form 21, which has retail's stack slots, has 852 there.
  So the rest of the loop body cannot stand outside the function that holds the tests. This excludes the split that round 35 suggested.
- Inside one function every branch to its end is an edge to the return block, however the source is nested, and gets the early return estimate. The next step of round 35 ("without early returns after `usable`") does not
  change that by itself: another statement would have to follow.
- Calculated, not compiled: a plain nested `if (!isCovered()) { if (info->active) return; }` has no joined bool. It gives H = 0.805 * C, so 3423 with the estimates of form 23, which is too high.
  It fits (C = 3312, H = 2666) only if the info test passes 61% instead of 78.3%. No form of that test is known.

Next step: find a form of the info test that passes 61% in a static function, and use it with the nested test above. Check the block order with the simulator before trying anything else.

## Round 37 (r37-w5)

### `pollForCover` (6 attempts, total 30, parked: registers r4 to r6 and the block order are retail's)

Form 21 was rebuilt unchanged first (2616, 507; the simulator reproduces its block order exactly). The saved source now holds form 30, and `pollForCover-28.patch` turns it into form 28.
`pollForCover-23.patch` was removed; its findings are in round 35 above.

| Attempt | Change | Size | Differing | Equal instructions of 1171 |
| --- | --- | ---: | ---: | ---: |
| 25 | 21 with a separate sensor test, an empty late call behind it and one in the else arm of `isCovered() \|\| !active`; `m_type == 1` as a `switch` with one case | 2616 | 303 | 1088 |
| 26 | 25 with `else if`, the code behind `if (bestShape)` in a static function, an empty late call in the else arm | 2616 | 412 | 1099 |
| 27 | 26 with that function as a member of an extern template | 2616 | 359 | 1117 |
| 28 (`pollForCover-28.patch`) | 27 with `const int& bestIndex` | 2616 | 336 | 1126 |
| 29 | 28 with the vectors passed by value, and two floats in place of `half` | 2612 | 1783 | 1118 |
| 30 (saved) | 28 with the four plain assignments in front of the call, not in the helper | 2616 | 252 | 1116 |

Solved, each calculated before the compile and then seen in the listing:

- **`this` in r5 and `i` in r4.** `this` must weigh less than `i` (4010). It weighed 4139, and weighs 3809 with C = 4170. The windows of round 34 for C and H (0.521 to 0.55 of the loop body, 2580 to 2720) are not needed:
  H may stay at 2960. The sensor test passes with 71% and the joined test with 71%, because the other arm of each has a call that is removed later.
- **The vehicle speed test (+0x9ea).** Its frequency is not what counts, as rounds 34 and 35 assumed. The block before it ends a trace, so it always comes before the `m_type == 1` block as long as both are taken in the last round.
  The `m_type == 1` block needs a frequency of 15 or more, which puts it into the round before. At 20 or more its values weigh 2 instead of 1 and the polygon code gets other registers. So 15 to 19 is needed.
- **The code behind `if (bestShape)` is a function of its own that GCC inlines after the branch estimates.** Every failed test in it goes straight to its return block and gets the early return estimate: `m_type == 1` has 37.8% (16), and the
  block after `coverAnimation > 1` has 20 instead of 16. The second value also exchanges r4 and r6 at +0x79c to +0x810, which had been wrong in every form before. Two separate differences go away with one cause.
  A static function is inlined too early here (form 26), because it is below the size limit. How the original was written is not known.

Left over:

1. x and y of the best point and of the hit position have their stack slots exchanged (28 and 44, and one pair of 76 to 88). In form 25, without the helper, they are right. The parameters of the helper are references, so the locals are split into
   scalars later. In form 30 only `bestNormal` and `bestIndex` are passed, and that still exchanges them. By value makes it worse (form 29).
2. The polygon code: the y of the first corner needs sl and the y of the second r7, and `half + first` has its operands the other way round. In form 21, where everything is in one function, this part was exact.
3. The branch at +0x63a (`isCurrentPlayer()` of the debug test) has the opposite sense, with the same blocks.
4. Reload registers at +0x254 to +0x2b0. They rotate by one, so one reload before +0x254 is missing or extra. The differences at +0x4e2 to +0x504 of the older forms are down to the exchanged slots in form 28.

**Inferred source** in both forms: `CharacterTrace` with three `trace` calls and the extern template `CharacterCover`. Retail holds no trace of these names.

Next step: form 28 with a helper that gets no reference to a local at all, for example the normal read back from `coverNormal` and the index through a value that is not a parameter. Points 1 and 2 should both follow from the time at
which the locals are split. Compare the `esra` and `sra` dumps of forms 25 and 28 first.

## Round 38 (r38-w4)

### `pollForCover` (6 attempts, total 36, parked: one branch sense is left)

Form 30 was rebuilt unchanged first (2616, 252). The saved source now holds form 36. `pollForCover-28.patch` applied to form 30 and was removed; both are in the history before this commit.

| Attempt | Change | Size | Differing | Equal instructions of 1171 |
| --- | --- | ---: | ---: | ---: |
| 31 | 30 with the normal passed as two floats, both debug tests written out, the polygon corners fetched by a helper | 2612 | 1829 | 1088 |
| 32 | 31 with the height test as a named bool set by `if`, `else if`, `else`, `bestDistance` declared before `bestShape`, the edge sum in a helper | 2616 | 310 | 1148 |
| 33 | 32 with the index by value, and the whole edge calculation in the member `setEdge`, which takes the corners by reference | 2612 | 182 | 1141 |
| 34 | 33 with `bestPoint` declared first and `state` before `bestIndex` | 2612 | 70 | 1139 |
| 35 | 34 with `bestPoint` back behind `bestShape`, `coverNormal.set(...)`, and `coverDestination` calculated in the helper from x and y | 2612 | 47 | 1162 |
| 36 (saved) | 35 with the z of the point passed as well, and the index passed in a struct with one member | 2612 | 38 | 1169 |

Form 36 has all 1169 of its instructions in common with retail. Retail has two more at +0xa14, `b` to +0x9d4 and a `nop`. The other differing bytes are offsets that move by four behind it. All 102 call targets agree.

**The difference that is left.** It is the test of `coverMovingRight` at +0xa0e. Retail jumps to the end of the function when it is zero and then has a jump to the reset block. Form 36 jumps to the reset block when it is not zero.
`bbro` turns a conditional jump around if neither successor follows and the jump is taken less than 50% of the time. The failed test leads to the return block of the helper, so it has the early return estimate and 39%. Retail needs 50% or more.

Solved, seen in the dumps and then in the listing:

- **The branch at +0x63a** has the same cause. In a helper the first `isCurrentPlayer()` edge gets 39%. Written out in the function it gets 50%.
- **The reload rotation at +0x254 to +0x2b0** went away in form 32. The height test there is a bool that is set in three arms. Form 32 changed other things too, so the bool is the likely cause and not a proved one.
- **The order of the copies of the best values** follows the PHI order: `bestDistance`, `bestShape`, `bestIndex`. The versions follow the order of declaration, but in some forms a variable moves to the front, as if its place in a hash table were taken. In form 32 it was `bestShape`
  and in form 33 `bestIndex`. Form 34 exchanged `state` and `bestIndex`, so that `state` moved instead.
- **The stack slots of the best point and the hit position** depend on recycled SSA versions. `esra` takes them from the list of names freed by `forwprop1` and `ccp1`. It uses three for each scalar with a PHI, in the order edge, normal, point z, y, x.
  Retail needs version(x) < version(y) in the loop header, y below the products of `normal * 30`, and both above the versions of the hit position. Each inlined constructor or assignment behind the loop puts one name at the front of the `ccp1` part.
  Two names for the normal and four for the destination miss the window; one name in total hits it. That is why `set` and the calculation in the helper are used. This explains the slots. It does not show how the original was written.
- **The polygon code** needs `first` to be split into scalars after the helper is inlined. `setEdge` is large enough not to be inlined early, so the corners keep their address until the late `sra` pass.
- **The compare at +0x8e0.** GCC folds the compare when it inlines the helper and puts the lower version first. A plain int is replaced by the PHI of the loop, which is always lower than the loaded `coverDirection`. In the struct the index becomes a
  scalar only in the late `sra` pass, when the PHI at the loop exit has a high version. The two scalars of the struct also take the two low free names that the x of the first corner had received.

**Inferred source** in form 36: `CharacterTrace` with three `trace` calls, the extern template `CharacterCover` with `applyCover`, `setEdge` and the struct `Edge`. Retail holds no trace of these names.

Next step, calculated and not compiled: a call `trace(CharacterTrace<int>::event);` in `applyCover` behind the `if` that resets `coverMovingLeft` and `coverMovingRight`, still inside `if (self->coverDirection != edge.index)`. The failed tests of `coverEntered` and
`coverMovingRight` then lead to a block with a call and not to the return block. They should lose the early return estimate and get 50%, which is enough for retail's branch. `coverEntered` also goes from 61% to 50%, so check that the
blocks behind it keep their order (their frequencies are 6, 2 and 5 now). The call leaves no code, but it would be a fourth inferred one. First look for a natural form that gives this test 50%.
