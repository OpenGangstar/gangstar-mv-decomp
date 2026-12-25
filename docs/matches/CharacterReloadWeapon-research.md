# Character::reloadWeapon (0x316b30) research

## Update 2026-12-25: matched

Unit `tu-character`, 576 bytes, exact (round 31, r31-w2, 3 attempts in this visit, 7 in total). The start and the grenade part have the form of the exact `reloadWeaponImmediately()`.

1. That form, with nested tests for the vehicle and for the sub animation: 568 / 576. Registers and all blocks but one agree; the `isSubAnimationEnded()` block stood in line.
2. `this && isInSnipingHUD()`: the call in the block behind the cover test no longer cancels the call heuristic, so the `isSubAnimationEnded()` block gets 29% and goes to the end. 576 / 576, 3 differing
   bytes: the two jumps at the end were in the other order. Neither target follows the last block, so GCC makes the edge with at least 50% the conditional jump; the return had 39%.
3. Matched: the return is behind a second test of `this`. The edge then does not lead straight to the return at prediction time, has no early return estimate and stays at 50%.

The two tests of `this` are inferred. GCC removes them; they probably come from inline helpers. The analysis below that the `isInAVehicle()` test has to run at 1727 or more was not needed: it has 1450 to 2378.

## Earlier notes

Character::reloadWeapon (0x316b30, 576 B): nonmatching

Source: `CharacterReloadWeapon.cpp` (unit `character-reload-weapon`, removed from config).
The best build is 572 B and has the same semantics and calls.

Differences:

- Register choice: retail keeps the animator (this+44) in r6 and the
  getWeapon vtable offset (316) in r5. GCC swaps the two.
- Cold-block order: retail places the blocks as vehicle-reload, exitSniping,
  reloadGrenade, cover checks, then sub-animation check. GCC places them as
  exitSniping, vehicle, cover, sub-animation, then reloadGrenade. Retail's
  `bne; b far` pairs come from range relaxation, which accounts for the
  4-byte size difference.

Tried:
- flat early returns vs nested `if (isInCover() || isSubAnimationEnded()) {...}` (identical);
- swapping the `type == 12` grenade/molotov branches (identical);
- making vt+372 return a pointer (worse).

Notes: the cover test is
`(getWeaponType() != 14 || getWeaponType() != 15)` with two calls, as in
retail. getAnimation receives the animator at +44, so CharacterAnimator
is (or begins with) a Data::AnimationSet. Character vtable: +272 isInCover,
+316 getWeapon, +320 getWeaponInfos, +372 sniping check, +392 playAnimation.
Fields: +0x3d5 reloading, +0x684 throw reload time, +0x6ad cover shot pending.
Application+0x179e4 is CControlManager*.

## Block-frequency analysis (r19-less, saved form recompiled unchanged)

Four forms are used; two remain. No new form was compiled, because the cause
below is only partly explained.

In the saved form `&&` conditions containing calls are evaluated through a
temporary, so jump threading leaves stale frequencies. Working back through
the bb-reorder thresholds (rounds at 5000, 2000, 500 and 0), retail's order
of cold blocks requires all of the following:

- the vehicle block (0x316cae) has a frequency of at least 500, so the
  isInAVehicle test runs at 1727 to 2077. The saved form gives 1452;
- the vehicle test is a nested `if (isInAVehicle()) { if (getWeapon()) ... }`,
  with no temporary (about 83% of the frequency continues, against 61%);
- the grenade test keeps the temporary (`getWeapon() && getWeapon()->isGrenade()`),
  because its body must run at 500 to 693;
- the final test is `if (!isInCover()) { if (!isSubAnimationEnded()) return; }`
  or an equivalent without a temporary, so that isSniping runs above 500.

With those values the computed order is vehicle, exitSniping, reloadGrenade,
cover, sub-animation, as in retail. What raises the isInAVehicle test above
1727 is unexplained: neither the visibility test nor the
isCurrentMainAnimation test gives it in the forms considered. The r5/r6 swap
is expected to depend on the same frequencies, but that is not shown.

A second reading adds the reason why the isInAVehicle test stays at 1452. Both the branch to the block without a
model and the return after isCurrentMainAnimation get 61%, from the call and early return heuristics together.
Without either heuristic on one of the two branches (50%), the test would run at about 1860, inside the range.
In every form considered both branches lead straight to the return, so both keep the early return heuristic. A
helper copied by the late inliner makes it worse: its call adds the call heuristic against the path that needs the
weight. A `model && flags` test in an inline `isVisible` member gives about 1520. So there is still no form to test,
and two attempts remain. West Coast Hustle has only `Weapon::reload(bool)`.

## Round 21 diagnosis (r21-d17; only the saved form was recompiled, no attempt added)

The simulator reproduces the saved form's order. Nothing new was found; four attempts are used, three of them with identical bytes.

Free recheck 2026-12-25 (not counted): `CharacterReloadWeapon.cpp` in today's `tu-character`: 572/576, 259 differing bytes.

## Round 30 (r30-w2, no attempt used)

Read again after the findings of the round. In the merged unit too, both branches in front of the `isInAVehicle()` test lead straight to the return, so its frequency stays below
1727. No form is justified by the dumps; nothing was compiled.
