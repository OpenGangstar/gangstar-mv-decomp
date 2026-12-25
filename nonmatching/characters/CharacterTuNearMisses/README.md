# Character.cpp near misses measured in the merged translation unit

These forms were compiled inside `src/game/characters/Character.cpp` with the flags of `tu-character`
(GCC 4.4.0). To reproduce, apply `declarations.patch` to that file and append
`CharacterTuNearMisses.cpp`. `declarations-2.patch` adds the declarations for `meleeHit`,
`grabAllInOne`, `dropAllInOne` and `bindAnimation`; it applies to the version
of the file that has `InitAllInOnes`. `declarations-3.patch` adds the declarations for `getProperty`.
Place `getProperty` with its inline helper just before `Character::onEvent`. `declarations-4.patch` adds the
declarations for `pollForCover`, which was compiled just before `Character::leaveCover`. `declarations-5.patch` does the
same for `Update`. Each of the two applies to the selected file, not on top of the other patches. `declarations-6.patch` adds the declarations for
`getClosestVehicleFrom`, `canMoveInCover` and `moveOutOfVehicle`, also on the selected file. `Character.cpp` has since gained `meleeKick()`, the two `playMelee...SFX`
declarations, `b2Body::SetLinearVelocity` and `operator*(float, b2Vec2)`; leave those out of the patches. "Differing" counts non-relocation bytes that differ from retail.

| Function | Address | Size, compiled / retail | Differing | Attempts |
|---|---|---|---|---|
| `getClosestVehicleFrom(bool) const` | 0x30cdbc | 600 / 588 | 441 | 5 |
| `grabAllInOne(const char*)` | 0x314b58 | 324 / 332 | registers | 6 |
| `getProperty(int) const` | 0x31a81c | 6392 / 6392 | 234, order of 2 tail block groups | 16 |
| `pollForCover()` | 0x311734 | 2708 / 2616 | register allocation, block order | 6 |
| `Update(int)` | 0x3199d4 | 3656 / 3656 | block order, registers | 5 |

## Remaining differences

- `rotate`: matched in round 29, see `docs/matches/CharacterRotate-research.md`.
- `detectIntruder`: matched in round 29, see `docs/matches/CharacterDetectIntruder-research.md`. Leave its declarations out of `declarations.patch`.
- `getClosestVehicleFrom`: writing the loop filter as nested conditions instead of `continue`
  statements gives the retail loop layout, keeps `this` in r6 and puts the distance and the closest
  distance on the stack, as in retail. The remaining difference is register allocation: retail keeps
  the closest vehicle in sl and spills the offset of `tagger` (0x114); ours spills the closest vehicle.
  The code after the loop differs as a result. Two inline type queries are needed to avoid a range check.
- `canMoveInCover`: matched in round 29, see `docs/matches/Character-canMoveInCover-research.md`. Leave its declarations out of `declarations-6.patch`.
- `roundCorner`: comparing with `vector3df()` through an inline `operator==` and using the shared vector
  operators gives the same bytes as `../CharacterRoundCorner.cpp`. That is its fifth attempt.
- `collisionWithVehicle`: matched in round 29, see `docs/matches/CharacterCollisionWithVehicle-research.md`. Leave its declarations out of the patches.
- `updatePhysic`: matched in round 29, see `docs/matches/CharacterUpdatePhysic-research.md`. Leave its declarations out of the patches.
- `onAnimationEnd`: matched in round 31, see `docs/matches/CharacterOnAnimationEnd-research.md`.
- `setProperty`: matched in round 31, see `docs/matches/CharacterSetProperty-research.md`.
- `getAttackableTarget`: matched in round 29, see `docs/matches/CharacterGetAttackableTarget-research.md`. Leave its declarations out of the patches.
- `aim`: matched in round 30, see `docs/matches/CharacterAimBool-research.md`. Leave its declarations out of the patches.
- `meleeHit`: matched in round 30, see `docs/matches/CharacterMeleeHit-research.md`. Leave its declarations out of the patches.
- `grabAllInOne`: calls, blocks and frame are equal. Retail keeps the vector start in ip and the GOT
  offset of `gAllInOnes` in r8, with the count in r5 and the info in r6; ours has room for the start
  and the offset in low registers and swaps r5 and r6, which saves 8 bytes. The search written in
  the function itself, without the inline helper, is further away (356 bytes).
- `getProperty`: jump table (0x5bcd3c, 172 entries), all case blocks before case 44 and their order are
  equal. After the case 44 tests retail and ours have the same blocks, but five groups are placed in
  another order: the three tests of case 171, the `isInAVehicle` and `isInDeepWater` calls, the vehicle
  distance blocks of cases 33 and 34, and the zero block of case 22. The changed distances turn
  `beq` + `b` pairs into single branches, which is the size difference of 8 bytes, and shift the scratch
  register (r2 or r3) in the distance blocks of cases 24 and 42. The other 243 selected functions and
  `meleeKick` keep their bytes with this definition in the unit.
  Findings that gave the current form:
  - The order of the blocks comes from the Fibonacci heap in `bb-reorder.c`. All cases have the same key,
    so the order depends only on the sequence of insertions and removals. A simulation of the last
    round, checked against the `-fdump-rtl-bbro-details` log, reproduced the order of all cases. It showed
    that case 31 must not have a zero block of its own. Its helper therefore returns `int`; as `bool` it
    gets a private zero block, and case 48 moves.
  - `value = x ? expr : 0` with an `int` expression shares the common zero block. `value = x && expr`
    gets a private one.
  - Case 36 needs the flag test as `(movementFlags & flag) == flag` in an inline helper. Every form with
    `movementFlags & 0x10000` becomes a shift and `bic` where retail has `and`, `neg`, `adc`.
  - Casting `LevelObject*` directly to `const Character*` selects the non-const `isDriving()`. Case 30
    needs the cast through `Character*`.
  - Calling `currentTime()` here exceeds the inline growth limit of the unit and breaks `meleeKick`.
  Update 2026-12-25 (3 new attempts, 9 in total): 6392/6392, 627 differing bytes, and all 2742 instructions
  have a counterpart; only the place of four block groups differs. `declarations-3.patch` still applies to
  today's unit after dropping its `hasAmmo`, `isUnderVehicle` and `canMoveInCover` lines, which the unit now has.
  - Confirmed cause of the 8 missing bytes: case 171 must not be the last case of the source. GCC 4.4 gives
    the early return prediction (39%) to every edge into a block that leads to the return, except when that
    block is the last one of the function. With case 171 last, its first test had 71/29; with any one-block
    case after it (case 167 in the saved form) it has 61/39, and its tests move to the retail place.
  - Attempt 7: that order, and case 22 as nested `if`/`else` statements with `value = 0` in the last `else`:
    6392/6392, 579 bytes, but wrong code. Case 22 then shares the common zero block, where retail has its own.
  - Attempt 8 (saved): that order with case 22 as before.
  - The simulation of the older form (attempt 6), changed by hand, gives
    the full retail order of all 308 blocks when these frequencies also change. The zero block of case 22 needs 33 to 40 (ours 19).
    Also, the second `isGun()` block of case 22 needs at least 14 (ours 11), or the PRE block of case 57
    needs 7 to 10 (ours 13). Last, the third tests of cases 30, 104 and 44 must have a higher frequency than those of
    cases 18 and 123. Examples: 18 for cases 30 and 104 with 13 for the rest, or 13 for cases 30, 44 and
    104 with 9 for cases 18 and 123. In our form all five have 13. No source form for this was found yet.
  - Attempt 9 (6388/6392, 3995 bytes, not kept): `getWeapon() && isGun()` of case 18, `target && isCharacter(target)` of
    case 123 and the part of case 22 after `getWeapon()` as inline `bool` helpers. A helper that ends with the call raises
    the block after it from 13 to 23 (50% instead of 29%), so it joins the trace of the test, which retail does not have.
    With the helper, the zero block of case 22 rises from 19 to 29, but the results of `canBurst` and `isReady` get a common block that
    retail does not have.
  Next idea: a form of cases 30 and 104 in which the `isCharacter` test gets 39% instead of 29%, and a form of
  case 22 in which the first `getWeapon()` test gets about 49% instead of 70%.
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
- `Update`: the size and the stack frame are the same as in retail, and about 90% of the instruction sequence
  agrees when registers are ignored. The preserved source is the third of five forms.
  What still differs:
  - Retail places the `coverLocked` block (`isReadyToShoot`, `shoot(false)`) in the main path. Ours is far away,
    because the compiler expects a branch to a block with a call to be taken only 29% of the time.
  - In the fade code, retail places the test against 254 far away. Ours follows the test against zero.
  - In the distance test for cover, retail keeps the result of `isCurrentPlayer()` in r6 and also uses it as the
    zero in the block that leaves cover. Ours spills it, because that block has a low estimated frequency.
  - The order of several blocks at the end, the load of `s_weaponManager`, and a few reload registers. Some of these
    follow from the points above. With the r6 allocation in place, the first `setAnimation2` call is identical.
  Findings (the control flow and call arguments were cross-checked with the Ghidra decompiler; offsets, constants,
  stack slots and block order come from the listing, the rest from compiler dumps):
  - The four tests of `0x4000`, `0x2000` and `isInSnipingHUD()` must be one inline helper that returns `bool`.
    The same holds for the two shadow tests and for the weapon types 14 and 15. Written out, the blocks move.
  - The fade value needs `if (alpha < 0) ... else if (alpha >= 255)`. A nested conditional folds to a minimum and loses
    the test. `core::clamp` with literal arguments leaves the literals in memory.
  - The zero vector for `canSeeLevelObject` is a named local in `Update`, and it shares its slot with `position` in the
    cover test. This works only when `targetPosition` is a compiler temporary, here bound to a const reference.
    The original source for that is not known.
  - `__builtin_expect` around the whole `coverLocked && isReadyToShoot()` has no effect. On each operand it moves the block
    into the main path, but the preceding `canSeeLevelObject` block then moves away.
  - `__builtin_expect` on the distance test gives the bool r6 as in retail, but moves the leave block into the main
    path. Retail has it at the end of the function. A likelihood between 29% and 99% seems to be needed for both tests.
  - Limiting the fade value through nested conditionals that return `const T&` was compiled in the fifth form.
    It was not isolated from the other two changes.
  - Not tried here: a `switch` on the bool with a single case. GCC gives switch edges even probabilities, so the call
    heuristic does not apply. `WeaponManager::swapWeapon` matched with `switch (weapon->isDouble())`, which keeps a block
    with a call in the main path without `__builtin_expect`. That is within the 29% to 99% range needed for the
    `coverLocked` and distance tests. It does not explain the block order at the end or the reload registers. The saved
    source was not recompiled to check this.
  One attempt is left. It was not used on 2026-12-25: no form follows from the dumps for the 29% to 99% range above.
- `bindAnimation`: matched in round 25.

These functions, except `getAttackableTarget`, use declarations that are already in `Character.cpp`, except that `updatePhysic` needs
`m_fallState` as a second name of `state__f62` in an anonymous union.

Round 18 rebuilt the saved forms of `Update` and `pollForCover` unchanged on the present `Character.cpp`. They still
give 3656 and 2696 bytes. No new form was compiled, because no single idea explains all differences:

- `Update`: besides the points above, retail loads the vtable of `this` before the weapon's position in the first grenade
  offset, has the squared terms of the target distance in another order, and keeps the weapon manager in sl and the
  slot offset in r6 (ours the reverse). The last one may come from declaring `s_weaponManager` as a constant pointer,
  as `Player.cpp` does. Together with a single-case `switch` on `isReadyToShoot()` that is the best basis for the
  last attempt, but neither explains the order of the shadow blocks at the end or the fade test against 254.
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
- `grabAllInOne`, `getAttackableTarget`, `pollForCover`, `loadAnimationFiles`, `Update`, `getProperty` and `getClosestVehicleFrom`: not reached.
  `loadAnimationFiles` still waits for `Construct` and `bindAnimation`.

## Round 21: approved extra attempts (r21-x1)

The user allowed one extra compile for each of ten functions of this file. `dropAllInOne`, `calculateRotation`,
`filterSpeed`, `moveOutOfVehicle` and `useWeapon` matched and are in `Character.cpp`. The other five were in
`round21-misses.patch`; `init` has matched since (round 22), and the patch now holds the remaining four and applies to the round 22 version. All ten were compiled together in one
object with the flags of `tu-character`; the 254 other selected functions kept their bytes.
Since then `Character.cpp` has the scene node iterator, `SceneAnimationSet` and the other declarations of
`declarations-2.patch` in part, so leave those out of the older patches.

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
- Free recheck 2026-12-25 (not counted): `grabAllInOne`: `CharacterTuNearMisses.cpp` in today's `tu-character`: 324/332, 189 differing bytes.
- Free recheck 2026-12-25 (not counted): `getProperty`: `CharacterTuNearMisses.cpp` in today's `tu-character`: 6384/6392, 1139 differing bytes.
- Free recheck 2026-12-25 (not counted): `pollForCover`: `CharacterTuNearMisses.cpp` in today's `tu-character`: 2696/2616, 2049 differing bytes.
- Free recheck 2026-12-25 (not counted): `Update`: `CharacterTuNearMisses.cpp` in today's `tu-character`: 3656/3656, 2410 differing bytes.

## Round 29 (r29-w2)


- `getClosestVehicleFrom` (0x30cdbc), attempt 6 of 6: 604 / 588, 448 differing bytes, so the saved form stays. The filter was moved to an inline
  member (`bool canTakeVehicle(Vehicle*, bool) const`, one `return false` for each reason), because the second `isDead()` call in retail hints at a
  separate function, with `car != lastVehicle` and `if (!closest) return closest;` after the loop. The late inliner takes it. Results:
  `cmp r4, r3` has retail's operand order, and the loop blocks keep retail's order. The closest vehicle no longer gets spilled, but now ranks above
  `this` and the 0x250 offset (r6, retail sl). In the saved form its uses in the loop weigh almost nothing (stale frequencies 12 and 0), in this form too
  much (203, 1122 and 758). Retail lies between the two. The return directly after the loop needs a chance of about 50% or less for the ray test part; both forms
  have 86%.

- `grabAllInOne` (0x314b58), return visit without a new compile, total still 6. The saved form was rebuilt with dumps: 324 / 332, 188 differing bytes. In today's
  `Character.cpp` it needs `setRenderingLayer` as slot 53 of `ISceneNode`, `AnimatorTreeSelector::reset()`, `treeSelector` for `helperB`, and a `grab()` that
  increments the word at +4 (the class there has the count at +0, because it has no virtual function; that is 3 of the differing instructions).
  Allocation: our search loop has frequency 3035 against 307 before and 157 after it (loop exit heuristic, 4.5%). The vector start is used in the loop, so it gets r1, the GOT offset r0, and
  `index * 2` ip. Retail has `index * 2` in r0, the offset in r8 and the start in ip, so there the loop must weigh less compared with the blocks around it. It
  also ranks the count above the info pointer. No form that predicts this was found. Not compiled: a search in the function that sets `info` and breaks, followed by `if (!info)`.

### Round 30: `grabAllInOne` (r30-w2, 1 attempt, total 7, parked)

- The search was written in the function itself: `info = 0`, a loop that sets `info` and breaks, then `if (!info)` with `resize`, `new` and `Construct`. 328 / 332, 199 differing
  bytes. The loop keeps frequency 3035 against about 300 around it (both exits get the 4.5% loop exit estimate), so the vector start still takes a low register.
  The helper form stays the best one (324 / 332, 189 differing).

### Round 30: `getProperty` (r30-w2, 1 attempt, total 10, parked)

- 10: case 22 as one inline `bool` member with one `return` for each arm (`if (!getWeapon()) return false; if (firesInBursts()) return canBurst(); ...`). 6392 / 6392, 628 differing
  (saved form: 627), again with every instruction present. The first `getWeapon()` test gets 78.3% (early return estimate, because the edge goes directly to the join), the `firesInBursts()` and
  `isProjectile()` tests stay at 50%, and the `isGun()` block gets 13. It needs at least 15 there and 33 for the zero block.
- Simulation, refined: retail's whole order also follows when the third test of cases 18 and 123 has 9 and that of cases 30, 44 and 104 has 13 (9 is 45 * 20.7%), or 13 and 18 (45 * 39%).
  The second tests must keep 45: with 50 (78.3%) in these cases the order gets worse (222 of 308 blocks), so an `if (a && b && c) value = 1; else value = 0;` form is ruled out.
  In case 22 one change is enough if the `isGun()` block has about 19 or more, because its failing edge then also raises the zero block to 33.
- The early return estimate applies only to an edge that goes directly to the join, not to an arm that computes the result with a call.

### Round 30: `getClosestVehicleFrom`, `Update` and `pollForCover` (r30-w2, 0 attempts)

- `getClosestVehicleFrom` (total still 6): the saved form was rebuilt unchanged (600 / 588, 441 differing). `if (closest)` after the loop is estimated at 78.3% (pointer test, call and early return
  together) and has 86% (705 of 819) after the threading of the path without any object. For retail's return directly after the loop it must be about 45% or less before the threading. 39% would do
  (call and early return without the pointer estimate), but retail compares the vehicle itself with 0, so a separate flag does not fit. No form follows.
- `Update` (total still 5): only the saved source and the notes were read. At least six separate block or register differences are left. The `coverLocked` arm keeps 29% as `&&` and as nested tests.
- `pollForCover` (total still 6): not opened beyond the notes.

## Round 31 (r31-w2)

- `getClosestVehicleFrom`: 2 attempts, total 8. The saved form (600 / 588, 441 differing) stays.
  - A local `found` set to true under `if (closest)` and tested after it, to hide the pointer estimate: 600 / 588, 441 differing, the same code as the saved form.
    The test gets 39% as wanted, but `vrp1` threads both paths through it, and the ray block is merged into the threaded copy, which has the sum of its edges (765).
  - `found` true at the start and cleared under `if (!closest)`, with the filter in the inline member of attempt 6: 612 / 588, 462 differing. The reused join also has 765.
  - So a flag cannot lower the frequency of the ray block: a join with a PHI gives its own frequency to the block behind it. Only a test that GCC folds (an empty block, removed as a forwarder)
    leaves the lower frequency. The block must come below 450 (half of the 900 of the entry). Two folded pointer tests give about 454 to 570, so this needs an unlikely number of them.
- `grabAllInOne`: no attempt, total 7. The IRA dump of the best form was read. Ours colours `info` first (r5), then the count (r6), with the start of the vector in r1, the GOT offset in r0 and the doubled
  index in ip. Retail has the count in r5, `info` in r6, the doubled index in r0, the GOT offset in r8 and the start in ip, and uses r1 for nothing across the loop. No source form that predicts this order was found.

### `getProperty` (0x31a81c), 6 attempts, total 16, parked with one precise next form

The saved form is now attempt 12: 6392 / 6392, 234 differing bytes (627 before). It needs `declarations-7.patch`, made against `Character.cpp` of commit 7ce9d613. Every instruction
has a counterpart, and only the zero block of case 22 and the last blocks of case 171 are in another place. Block numbers below are those of the RTL dump. The bb-reorder simulator gives our order exactly for every form.

What the attempts proved:

- Case 18 as an inline member with `if (!getWeapon()) return false;` and a folded test of `this` before `isGun()` has 40 in its second block and 12 in its third. Case 123 as
  `target && (this && isCharacter(target) && ...)` has 38 and 11. With these two, cases 18, 30, 44, 104 and 123 are all in retail's place.
  `target && this && ...` without the brackets does not work, because the front end joins two simple tests into one.
- Case 57 needs less than the `isGun()` block of case 22 in its `isCritter()` block. One folded test of `this` behind `target` gives 11, enough when `isGun()` has 13.
- Case 22 needs 33 to 41 in its zero block. That block is made when GCC leaves SSA form, and its frequency is 65 minus the blocks that assign a call result: `canBurst()`, the
  first `isReady()` and the second `isReady()`. It is not the sum of its edges, as the notes above assumed.
- With one early return for each case (first test 78.3%, `isGun()` 13, second `isReady()` 5) the zero block is 65 - 13 - 5 - `canBurst()`, so the `canBurst()` block has to have 6 to 14.
- The `canBurst()` block stands behind the join of the `isAutomatic() || isInAVehicle()` result. All edges into that join are threaded in `vrp1`. The join is reused for the target of its first
  edge and keeps the frequency of that edge only; the other target gets a copy with the sum. First edge `isAutomatic()` true: 36, zero block 11. First edge "neither": 44, zero block 3.
  First edge `isInAVehicle()` true: 8, zero block 39, and the simulation then gives retail's order for all 308 blocks.

| Attempt | Case 22 | Result | `canBurst()` / zero block |
|---|---|---|---|
| 11 | saved form, `this` before `isGun()`; 123 without brackets | 6416 / 6392, 4196 | 32 / 23 |
| 12 (saved) | saved form, `this` before and inside the conditional; three tests in case 57 | 6392 / 6392, 234 | 27 / 26 |
| 13 | member with early returns; `firesInBursts()` as `if (automatic) return true; if (!vehicle) return false; return true;` | 6392 / 6392, 688 | 36 / 11 |
| 14 | the same, `firesInBursts()` as `if (!automatic) { if (vehicle) return true; return false; } return true;` | 688 | 36 / 11 |
| 15 | in the case itself, `bool bursts = true; if (!automatic) { if (!vehicle) bursts = false; } else { bursts = true; }` | 688 | 44 / 3 |
| 16 | in the case itself, `if (!automatic) { if (vehicle) bursts = true; else bursts = false; } else { bursts = true; }` | 688 | 44 / 3 |

Order of the edges, read from the CFG dumps: in a helper that is inlined, the edges follow the order of the blocks in the helper, so `isAutomatic()` always comes first. In the function itself the `then` branch of the nested
`if` ends in a jump that is resolved later, so its edge comes last, and the edge of the `else` branch comes first. Removing a block that only sets a constant keeps the place of its edge.

Next attempt (17), not compiled because the visit limit of 6 was reached. It is attempt 16 with the inner `if` turned round, so that the `else` branch is `bursts = true`. Expected 0 differing bytes.
Cases 18, 57 (one test of `this`) and 123 are as described above, `firesInBursts()` is not used, and case 22 is:

```cpp
        {
            bool ready = false;
            if (getWeapon()) {
                bool bursts;
                if (!getWeapon()->isAutomatic()) {
                    if (!isInAVehicle())
                        bursts = false;
                    else
                        bursts = true;
                } else {
                    bursts = true;
                }
                if (bursts)
                    ready = canBurst();
                else if (getWeapon()->isProjectile())
                    ready = getWeapon()->isReady(unknown1732 * 0.25f);
                else if (getWeapon()->isGun())
                    ready = getWeapon()->isReady(unknown1732);
            }
            value = ready;
        }
```

```cpp
    case 57:
        value = target
            && (this && ((GameObjectManager::isCharacter(target) && static_cast<Character*>(target)->unknown1452)
                || GameObjectManager::isCritter(target))
            && (!static_cast<Character*>(target)->isCurrentPlayer()
                || (CHudManager::s_hudManager->isInWalkHud()
                    && !Application::GetInstance()->controls->isInTransition())));
```

### `Update` (total still 5) and `pollForCover` (total still 6), no attempt

- `Update`: the saved form was rebuilt unchanged in today's unit with dumps (3656 / 3656, 2410 differing). To apply `declarations-5.patch`, drop its `filterSpeed`, `isCop(const Character*)` and
  `isWeaponUsableFromVehicle` lines. Compared by segments without registers, nearly all code of retail is present. The differences are the points listed above and the order of the blocks after the exit block.
  - `coverLocked`: a folded test of `this` in front of `isReadyToShoot()` gives 50% and 69.8% instead of 29%, but the block then has about 2520, and the main path 7231. The first round of bb-reorder takes only blocks of
    5000 or more, so it should still go on with the main path. This was worked out from the frequencies and not compiled. Either the main path is below 5000 in retail or the block is reached in another way.
  - Fade value: retail prefers the edge for a negative value (0x319a22 block next, the test against 254 far away). The estimate for `< 0` is 27%, so the compiler must not have seen the constant 0
    when it made the estimate. A comparison through a `const T&` would do that, because the load is only resolved later.
- `pollForCover`: only the notes and the saved source were read. The size differs by 92 bytes and no single form explains it.
