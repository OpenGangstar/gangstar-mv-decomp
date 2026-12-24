# Character.cpp near misses measured in the merged translation unit

These forms were compiled inside `src/game/characters/Character.cpp` with the flags of `tu-character`
(GCC 4.4.0). To reproduce, apply `declarations.patch` to that file and append
`CharacterTuNearMisses.cpp`. `declarations-2.patch` adds the declarations for `meleeHit`,
`loadAnimationFiles`, `grabAllInOne`, `dropAllInOne` and `bindAnimation`; it applies to the version
of the file that has `InitAllInOnes`. `declarations-3.patch` adds the declarations for `getProperty`.
Place `getProperty` with its inline helper just before `Character::onEvent`. `declarations-4.patch` adds the
declarations for `pollForCover`, which was compiled just before `Character::leaveCover`. `declarations-5.patch` does the
same for `Update`. Each of the two applies to the selected file, not on top of the other patches. `declarations-6.patch` adds the declarations for
`getClosestVehicleFrom`, `canMoveInCover` and `moveOutOfVehicle`, also on the selected file. `Character.cpp` has since gained `meleeKick()`, the two `playMelee...SFX`
declarations, `b2Body::SetLinearVelocity` and `operator*(float, b2Vec2)`; leave those out of the patches. "Differing" counts non-relocation bytes that differ from retail.

| Function | Address | Size, compiled / retail | Differing | Attempts |
|---|---|---|---|---|
| `rotate(float, float)` | 0x3139d4 | 204 / 204 | 11 | 7, limit exceeded by one |
| `detectIntruder()` | 0x31c514 | 640 / 640 | 232 | 6 |
| `getClosestVehicleFrom(bool) const` | 0x30cdbc | 600 / 588 | 441 | 5 |
| `canMoveInCover(bool) const` | 0x3115e4 | 336 / 336 | 38 | 6 |
| `collisionWithVehicle(Vehicle*, vector3df)` | 0x315f94 | 962 / 962 | see below | 6 |
| `updatePhysic(int)` | 0x3192d8 | 950 / 950 | see below | 6 |
| `onAnimationEnd(Character*, Clip)` | 0x318930 | 1380 / 1384 | see below | 5, three forms identical |
| `setProperty(int, int)` | 0x31d630 | 1412 / 1420 | see below | 5, three forms identical |
| `getAttackableTarget()` | 0x313c78 | 804 / 804 | see below | 6 |
| `aim(bool)` | 0x31783c | 1448 / 1444 | block order | 7 |
| `meleeHit()` | 0x31704c | 840 / 840 | 20 instructions | 6 |
| `loadAnimationFiles()` | 0x31ca7c | 2996 / 2996 | 35, 7 stack slots | 6 |
| `grabAllInOne(const char*)` | 0x314b58 | 324 / 332 | registers | 6 |
| `getProperty(int) const` | 0x31a81c | 6384 / 6392 | order of 5 tail blocks | 6 |
| `pollForCover()` | 0x311734 | 2696 / 2616 | register allocation, block order | 5 |
| `Update(int)` | 0x3199d4 | 3656 / 3656 | block order, registers | 5 |

## Remaining differences

- `rotate`: stack slot assignment only. `rotationAroundZ` stands in for the local clone of
  `quaternion::set(0, 0, z)`. Making `set` noinline and using `quaternion(0, 0, z)` at the callers
  did not make GCC create the clone and broke four functions that match today.
- `detectIntruder`: block placement and the choice of r4 and r5. Retail puts the far-radius path
  first, then the near-radius path, then the common ray test. This source gives the near path first.
  Inverting the condition gives 632 bytes. Replacing the early returns with a null result gives 636
  and a frame that is 8 bytes smaller.
- `getClosestVehicleFrom`: writing the loop filter as nested conditions instead of `continue`
  statements gives the retail loop layout, keeps `this` in r6 and puts the distance and the closest
  distance on the stack, as in retail. The remaining difference is register allocation: retail keeps
  the closest vehicle in sl and spills the offset of `tagger` (0x114); ours spills the closest vehicle.
  The code after the loop differs as a result. Two inline type queries are needed to avoid a range check.
- `canMoveInCover`: see `../Character-canMoveInCover-003115e5/README.md`.
- `roundCorner`: comparing with `vector3df()` through an inline `operator==` and using the shared vector
  operators gives the same bytes as `../CharacterRoundCorner.cpp`. That is its fifth attempt.
- `collisionWithVehicle`: same instructions apart from register choice and one block. Retail keeps
  `this` in r4 and the GOT base in r5 (ours the reverse, and r6/r7 are swapped too) and places the
  `speed >= 50` block before the other out-of-line blocks; ours places it after the `speed < 50` block.
  Marking `speed < 50` unlikely moved the block but not to the retail position.
- `updatePhysic`: block placement only, plus r2 where ours has r3 in two short sequences. Retail puts
  the falling block straight after its test and enters it from the later state test. Reading the state
  through a second member name is needed to stop GCC from skipping the `state == 0` test.
- `onAnimationEnd`: in case 0x93 retail places `fallState = 2` out of line and keeps the flags word
  loaded across it; ours has it inline and loads the flags again (4 bytes shorter). The blocks of
  cases 0x79 and the default case after it are therefore in another order.
- `setProperty`: in case 8 retail falls through to `doorIndex = 1` when `isDriving()` is true and
  places the remaining tests directly after the switch dispatch. Ours does the opposite, which moves
  the shared blocks. Marking `isDriving()` likely gives 1404 bytes and another wrong order.
- `getAttackableTarget`: register choice only. Retail sets r0 to the candidate before it loads the
  `isTargetable` slot, so the slot offsets are reloaded through r2 and r3 where ours uses r0, r2 and
  r3; and the zeroed loop index and best pointer have r6 and r7 exchanged. Dividing in a separate
  statement (`proximity /= ...`) is needed to convert the weapon range before the first call. The
  vector overflow helper stands in for the retail local clone at 0x313c20 and has its size (86).
- `aim(bool)`: block order only. In the test of `stateFlags & 1` retail keeps the `rotate(180, 1)`
  block inline and places the timer block last; ours does the opposite, which also moves the clamp
  blocks. Assigning `turning` from the whole condition gives retail's `tst r3, r6` and its registers.
  Writing the test as `!(stateFlags & 1)` with the two blocks exchanged did not change that (round 21).
- `meleeHit`: two differences. Retail places the `weaponType == 1` block after the `isLocked` test
  and ours before it, and retail holds `meleeHits` in r0 and `meleeCombo + 1` in r2 where ours
  swaps the two. The layout dump suggests that retail gives the weapon test a block frequency near
  2900 of 10000 (ours 2378), so an earlier branch probably has another predicted probability. The
  velocity store matches: `const b2Vec2 velocity = 1000.0f * b2Vec2(front.X, front.Y);` as a
  separate statement, with an implicit `b2Vec2` copy in `SetLinearVelocity`.
- `loadAnimationFiles`: only the stack slots of 12 spilled string addresses differ (sp+0x8 to
  sp+0x34). GCC orders them by register number, the register numbers come from the buckets of the
  expression hash table, and a string is hashed by its label name (`*.LC1`, `*.LC2`, ...). Our first
  label in this function is `.LC1`. A simulation of the hash with the dumped table size gives the
  retail order for 18 as the lowest first label (then 38, 58, 118). Retail emits this function last,
  so 18 other string literals of the unit come before it. The source should therefore be
  right already, and it can match when the unit has all its string literals. Do not add unused
  strings to reach the number. The verifier needs named arrays instead of literals, because the
  linker merged the strings. Such arrays are hashed by their section anchor (`*.LANCHOR3` for our
  first one). The same simulation, checked against 27 dumped buckets, gives 18 as the lowest
  matching number there too (then 38, 66, 88). Without selection the function cannot stay in the
  unit: bindings that only an extra definition uses are refused.
  Functions are emitted in reverse source order, so the definition belongs at the top of the file.
  Count for round 18 (no new attempt): the selected unit now uses 12 anchors (`.LANCHOR0` to `.LANCHOR11`) and one
  string literal (the Character.cpp path), so the first string here would get number 12. The missing six are
  accounted for: "Bip01-node", "shadow-node" and "root-node" from `AllInOneInfo::Construct`, "Bip01_Head-node" from
  `bindAnimation`, the AnimationManager.h path (0x5bd3a4) from the inline `AnimationManager::getInstance`, whose
  copy in this unit the linker dropped, and the Character.cpp path once it is a named array. `Construct` has retail's
  size and could be an open extra (got-tools v3.7.17), but `bindAnimation` is 332 bytes against 328 and cannot be
  one. Both are at their attempt limit, so this function waits for `bindAnimation`. One attempt is left.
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
  Next idea: extend the heap simulation to the tail blocks and look for the one edge that differs. The
  zero block of case 22 is the first candidate.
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
  Next idea: find a form of the height test that does not get the call heuristic. One attempt is left.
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
  One attempt is left.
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
- `throwOutDriver`: 432 / 436, 330 differing. Retail places the path for `!left` first.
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
- `aim`: both arms of `stateFlags & 1` have 50%; on a tie the false arm stays in line (snippet). Form with the arms exchanged proposed (medium).
- `meleeHit`: the order of the cold blocks fits retail if the `!isInMeleeRange()` block has more than 44% (ours 39%: 587 against 666 for the
  `weaponType == 1` block). Without the `return` in that block (an `if / else`) it gets 50% and all five blocks are in retail's order by calculation.
  The exchange of r0 and r2 for `meleeHits` and `meleeCombo + 1` is not explained, so this is an idea, not a proposal.
- `setProperty`, case 8: `isDriving()` gives 39% to `doorIndex = 1` and 61% to the other tests. Retail needs the first at 50% or more. Why the
  other tests follow the switch dispatch directly in retail is open.
- `onAnimationEnd`: retail loads the flags again only in the arm that stores the state (partial redundancy elimination), so in the original the
  compiler could not tell the two members apart either. Ours loads them again after the join. In a snippet with plain members there is no
  second load at all. The shape that triggers the insertion was not found.
- `moveOutOfVehicle`: see `../CharacterMoveOutOfVehicle.md`. Form proposed (high).

## Round 21 diagnosis (r21-d17; only the saved form was recompiled, no attempt added)

The bb-reorder simulator reproduces the layout of the saved forms, apart from one block in `collisionWithVehicle`. Block numbers are not given, because they change with the source.

- `AllInOneInfo::Construct`: a block with one predecessor and one successor stays inline when twice its frequency is at least the frequency of
  the edge to the join, that is from one third and not one half. The `memmove` block has 29%. From 34% on the simulated order is retail's. Form proposed (medium to high).
- `updatePhysic`: retail's order results if the block with the `state == 0` test has a frequency below 100 (ours 125) while the
  test before it stays at 50%. A falling condition stored in a bool, or an inline helper that returns it, could give that through stale frequencies after jump
  threading. The load of the state shared by both entries is not explained. No proposal.
- `collisionWithVehicle`: raising only the frequency of the `speed >= 50` block to 62 or more (ours 25) moves it to retail's place. Giving it
  71% of its test would do that, but then it would also be placed inline. The swaps of r4/r5 and r6/r7 were not explained. No proposal.
- `detectIntruder`: retail's order results in the simulator for a small set of probabilities: 39% or 49% for the near radius, 39% or 50% for the
  far radius and 29% for the vehicle flag test. The `null return` heuristic of the early returns prevents that. A single result converted to
  `LevelObject*` at the end would remove it. This was not worked out, and r4/r5 are not explained. No proposal.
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
| `isTargetInRange(float, float)` | 0x3145c8 | 336 / 336 | 53 | 26, snippets included |
| `aim(bool)` | 0x31783c | 1448 / 1444 | 513, block order | 7 (9 with 2 borderline snippets) |
| `moveTo(vector3d)` | 0x31c45c | 184 / 184 | 28, block order | at least 15, snippets included |

- `bindAnimation`: the loop header is no longer copied. Only the operand order of the loop test at +0x62 differs:
  retail `cmp r8, r4` (end, iterator), ours `cmp r4, r8`. The same iterator gives the retail order in `dropAllInOne`,
  where the loop is written in the function itself and not in an inline helper.
- `isTargetInRange`: the registers now agree (r5, r6). Only the clamp differs, from +0xf6. Retail places the test against
  1.0 after the return and keeps `= -1.0f` in line. `glitch::core::clamp` still gives the opposite here.
- `aim`: exchanging the two blocks and negating the test did not put the `rotate(180, 1)` block in line. The timer block
  is still at +0x31a, and the size is still 1448.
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
`setAnimation2` (0x30f828) was not compiled; see `../CharacterSetAnimation2.md`.

## Round 25: approved extra attempts (r25-x1)

The user allowed one extra compile for each listed function. Three functions of this file were compiled together, once.
`moveTo` (0x31c45c, 184 B, attempts so far: at least 16) and `bindAnimation` (0x311134, 328 B, attempts so far: 8, 10 with 2
borderline snippets) matched and are in `Character.cpp`. Their hunks are gone from `round21-misses.patch`, which now holds only
`aim` and `isTargetInRange`. The 264 functions selected before kept their bytes.

- `moveTo`: `hasFlag(0x400)` instead of the written-out flag test puts the `Stop()` block first, as in retail.
- `bindAnimation`: the child loop written in the function itself, not in an inline helper, gives retail's operand order.
- `setAnimation2` (0x30f828) did not match: 248 / 252. See `../CharacterSetAnimation2.md`.

`Character.cpp` now has the named array `kHeadNodeName` and `bindAnimation`, the last known things that `loadAnimationFiles` waited for.
It was not compiled in this round.

## loadAnimationFiles: label count before the last attempt (r25-x5)

The function was not compiled, so it still has 5 of 6 attempts. The prediction says that it cannot match in the unit as the tools stand.

**The number needed is confirmed.** The hash was calculated again from the retail listing and GCC's rule for symbol names (`h = h * 129 + c`),
with the table size and the constant part of the expression unknown. Exactly one pair, size 293 and constant 106, reproduces both
series given above: 18, 38, 58, 118 for `.LC` and 18, 38, 66, 88 for `.LANCHOR`. "./anim_ingame.bdae" must get number 18, and
"Bip01_Spine" to "r_h_weapon" 19 to 33. "Bip01-node" does not count, because it is first used later and only once. With a lower number the slots
from sp+0x8 to sp+0x20 rotate:

| First number | Strings in sp+0x8 to sp+0x20 |
|---|---|
| 18 (retail) | R_UpperArm, R_Forearm, R_Hand, r_h_weapon, Spine, Spine1, R_Clavicle |
| 17 | R_Forearm, R_Hand, r_h_weapon, Spine, Spine1, R_Clavicle, R_UpperArm |
| 16 | R_Hand, r_h_weapon, Spine, Spine1, R_Clavicle, R_UpperArm, R_Forearm |

The five slots from sp+0x24 to sp+0x34 are right in all three cases.

**The unit has 16.** The unchanged unit uses `.LANCHOR0` to `.LANCHOR15` and the literal `.LC0` (the Character.cpp path). The first string would be
`.LANCHOR16` as a named array and `.LC1` as a literal. Two more anchors have a basis in retail:

1. The Character.cpp path as a named array (`kCharacterFile`, 0x5bd400, 64 bytes, in place of `.rodata.str1.4`). This was built without
   `loadAnimationFiles`: all 266 selected functions stay EXACT. It gives 17, which is not enough, so it was not kept.
2. The path in the inline `AnimationManager::getInstance`. Retail has this string in the unit's own pool (0x5bd3a4), so the unit
   did emit the function. With the definition from `GameObjectManager.cpp` in the class, the assembly uses `.LANCHOR0` to `.LANCHOR17` before
   the last function, so the first string would get 18. The code of the other functions does not change apart from label numbers.

**What is missing.** The verifier refuses the second step. `getInstance` can only be a `foreign_comdats` entry, because retail kept the copy
of `GameObjectManager.cpp`, and it is the only user of three bindings:

```
generic GOT: extra-only bindings are allowed only on legacy units, not in miami_tu_v1: _ZN16AnimationManager4initEv, _ZN16AnimationManager9s_animMgrE, _ZN16AnimationManagerC1Ev (a binding used only by a verified local extra, a library COMDAT or a declared open extra is allowed)
```

`check_extra_only_bindings` accepts such a binding from a library COMDAT, whose bytes are compared with retail. The bytes of a foreign COMDAT are
compared as well, so the same exception would be needed there. Nothing else in the unit gives an honest eighteenth anchor. No other open function of the file refers
to a string that the unit lacks. The only other inline singleton with a path string, `FactionsManager::getInstance`, has the same problem.

One difference from retail remains in step 2. The kept copy names "sources/Game/Gangstar/AnimationManager.h" (0x5b92b4), and the string in this unit's
pool is spelled "sources\\Game\\Gangstar\\/AnimationManager.h". The comparison needs the first spelling, as a `merged_foreign` array.

**Needed for the last attempt, once the tools allow it:**

- Both steps above. Step 2 needs the class size 0x48, `AnimationManager()`, `init()`, `s_animMgr` (GOT slot 0x676e74), a declaration of the
  four-argument `operator new` before the class, and the string at 0x5b92b4. The entries can be copied from `tu-game-object-manager`.
- The body of the saved file, placed before `Character::leaveCombat`, which is emitted last today. It must follow the vector class, the
  `extern template` lines and `InitAllInOnes`.
- Renames: only the string literals become named arrays. "Bip01-node" becomes the existing `kBipNodeName`. The other 26 strings are at 0x5bd4f0 to 0x5bd6b5 in the
  unit's own pool, each with its own `local_rodata` entry.
- New declarations: `static void loadAnimationFiles()` in `Character`, `static getColladaDatabase(int, const char*)` in `SceneAnimationSet`,
  `ISceneNodeAnimator` in `glitch::collada`, `ISceneNodeAnimator* constructAnimator() const` in `CColladaDatabase`, `BoneNames` and
  `CustomSceneNodeAnimatorFilter`. The saved file's own `GameAllocator` and `vector` must be left out. The unit's `vector` is the one
  the saved form was measured with, as far as this function uses it.
- New external functions: `SceneAnimationSet::getColladaDatabase` (0x335a45), `CColladaDatabase::constructAnimator() const` (0x46d645),
  `CustomSceneNodeAnimatorFilter::createFilter` (0x2dcd15) and the copy constructor of `BoneNames` (0x31127d).
- `createFilter` returns a pointer in the saved form and `void` in `CustomSceneNodeAnimator.cpp`. The measured form had the pointer, so keep it.

## Round 26: last attempt of loadAnimationFiles (r26-x1)

`loadAnimationFiles` (0x31ca7c, attempts so far: 6) did not match. The form of the section above was compiled once, in the unit.
`loadAnimationFiles-r26.patch` holds it, source and config; it applies to `Character.cpp` with the two preparatory steps. Those
steps are now in the unit: `kCharacterFile`, and `AnimationManager::getInstance` with `kAnimationManagerFile`.

**Difference.** The size is right (2996). 35 bytes in 35 instructions differ, all of them the offset of a `str` or `ldr` on the stack. The first
is at +0x5e (`str r2, [sp, #24]` in retail, `[sp, #16]` in ours). The slots from sp+0x8 to sp+0x20 hold R_Hand, r_h_weapon, Spine, Spine1, R_Clavicle,
R_UpperArm, R_Forearm. This is the row for first number 16 in the table above; retail has the row for 18. The slots from sp+0x24 to sp+0x34 are right.

**Cause.** Without the function, the assembly uses `.LANCHOR0` to `.LANCHOR17` and no `.LC` label, so the count of 18 for the whole unit was right.
The function was not emitted last, though. The object has it after `InitAllInOnes` and before `lowerWeapon`, `changeWeapon`,
`openVehicleDoor`, `enterVehicle` and `leaveCombat`. `changeWeapon` uses "r_h_weapon-node" and "l_h_weapon-node" for the first time, as
`.LANCHOR16` and `.LANCHOR17`. The statements above that functions are emitted in reverse source order, and that the place before `leaveCombat` makes
this one the last, are wrong.

**What decides the order** (read from `-fdump-ipa-inline` of the unit without the function). GCC walks the list of call graph nodes from the newest
one, takes the callers of each node first, and emits in the reverse order. The newest nodes are the copies made by the late inliner. The
newest copy is `playFullAnimation` in `lowerWeapon`, so `lowerWeapon` and its callers are emitted last. In retail these five functions lie at 0x317395 to
0x3176fd, well before `loadAnimationFiles`.

## Round 26: lowerWeapon no longer hides the order (r26-x1)

`loadAnimationFiles` was not compiled for this part; it still has 6 attempts. A 7th needs the user's approval.

**Order rule, checked.** A simulation of the postorder walk over the node list in the final `inline` dump gives the last 22 functions of the
assembly exactly, for the unit before and after the change. The last group came from the four late copies of
`playFullAnimation` in `lowerWeapon`.

**Two forms of `lowerWeapon`** (0x317395, matched before; two extra forms, both with retail's bytes):

1. `playAnimation(n, 1.0f, false, 6, 125, false)`: not kept. All function bodies stay the same, but GCC makes a constant-propagated copy of `playAnimation` and
   inlines that late, so `lowerWeapon` and its callers are still emitted last. The extra copy also renumbers two local clones, so the unit check
   stops at the declared name `rotateXYByEd....clone.2`.
2. `setAnimation2(n, 1.0f, false, 6, 125, 0)`: kept, and `playFullAnimation` is removed. All 266 functions are EXACT. Other functions of the file call
   `setAnimation2` directly, and retail has no symbol for the helper.

With form 2, `changeWeapon` is the 260th of 280 emitted functions and `meleeAttack` is the last. The relative order `lowerWeapon`, `leaveCombat`,
`changeWeapon`, `openVehicleDoor`, `enterVehicle` is now the order of the retail addresses (0x317395, 0x3174c9, 0x3174dd, 0x317645, 0x3176fd). Before,
`leaveCombat` came last.

**Strings against retail.** The retail functions before 0x31ca7c refer to 15 strings: the SFX manager path, "./p_fire_00.bdae", the Character.cpp path,
"Bip01-node", "shadow-node", "Bip01_Head-node", the four "./char_..." files, "char_", "root-node", the two weapon node names, and the AnimationManager.h path, which
is known only from the pool. The two weapon node names are first used at 0x3174dc, so they do come before `loadAnimationFiles`. Our 18 anchors are these
15 strings and three that are not strings (`vHalf` and two of the `vehicle_trans` arrays). In retail, where the strings are literals, the other three
numbers are not identified. The order of the first uses also differs: the retail pool starts with the SFX manager path, ours has
the static initializer's data and the "./char_..." files first. For the slots only the number of the function's own strings counts, not this order.

**Prediction.** With `loadAnimationFiles-r26.patch` on the current unit the function should equal retail in full.

- The compiled object of attempt 6 has it after `InitAllInOnes`, directly before the old `lowerWeapon` group and after all other functions. Without that
  group it should be last. Both weapon node names are then numbered 16 and 17, and "./anim_ingame.bdae" gets 18.
- The hash model (table size 293, constant 106) was calculated again. For 16 it gives exactly the slots measured in attempt 6, for 18 exactly
  retail's R_UpperArm, R_Forearm, R_Hand, r_h_weapon, Spine, Spine1, R_Clavicle.
- These slots were the only difference of attempt 6.

**Risks.** The place of the function was read from an object that still had the old `lowerWeapon`. The late inliner takes calls from a heap, and calls
of equal cost could come out in another order without the four `playFullAnimation` calls. In the unit without the function, all other functions keep their
relative order. If the function is not last, but still after `changeWeapon`, the number is 18 all the same. The other
selected functions stayed exact in attempt 6, but that must be checked again.
