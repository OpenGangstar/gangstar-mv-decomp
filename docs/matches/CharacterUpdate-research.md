# Character::Update

Update 2026-12-25: matched in `tu-character`, 0x3199d4, 3656 bytes, round 32, 2 attempts in that visit (7 in total). The source has no `__builtin_expect`.

| Attempt | Size, compiled / retail | Differing |
| --- | ---: | ---: |
| 5 and earlier (best saved form) | 3656 / 3656 | 2410 |
| 6: conditions written out, `coverLocked` tested twice, fade bounds by reference, constant weapon manager pointer | 3648 / 3656 | 1894 |
| 7: `unknown28` is a pointer, distance limit in one expression, target position is a named copy | 3656 / 3656 | 0 |

The causes were found by simulating bb-reorder on the profile of the saved form until it gave retail's block order, and then looking for source
that gives those estimates. Forms 6 and 7 each changed several things, so the single effects were seen in the dumps but not compiled alone.

- `coverLocked`: the block needs 50% instead of 29%. `if (coverLocked) { if (coverLocked && isReadyToShoot()) ... }` does that. The second test is
  removed after the profile pass and leaves no code. **This is inferred source.**
- The weapon type test (14 or 15) and the shadow tests must be written out. The older note said the opposite (one helper each); that was
  only true together with its other differences. Written out, the shadow tests get 29% instead of 39%.
- Fade value: the bounds 0 and 255 go through `const T&` parameters of an inline template, so `< 0` gets 50% instead of the 27% opcode estimate.
  **The template `limitValue` is inferred source.**
- The member at +0x1c tested in the fade condition is a pointer (the body of the object). The pointer estimate brings the fade block below 500, and retail's
  order of the fade blocks and of the `updateSubAnimation` block follows. A `reinterpret_cast<void*>` in the condition is folded away and has no effect.
- `WeaponManager::s_weaponManager` is a constant pointer, as in `Player.cpp`. This exchanges sl and r6 as in retail.
- The distance limit is `(float)radius + (float)radius * 0.5f` in one expression. `limit += limit * 0.5f` adds in the other order.
- `Vector3 targetPosition = target->GetPosition()` as a named copy gives retail's store order around the two `+= 50.0f`.
  The older note bound a temporary to a const reference to keep the stack slots; the slots are also right with the copy.

## Earlier notes (from the near-miss README)

### Forms 1 to 5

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

### Round 18

- `Update`: besides the points above, retail loads the vtable of `this` before the weapon's position in the first grenade
  offset, has the squared terms of the target distance in another order, and keeps the weapon manager in sl and the
  slot offset in r6 (ours the reverse). The last one may come from declaring `s_weaponManager` as a constant pointer,
  as `Player.cpp` does. Together with a single-case `switch` on `isReadyToShoot()` that is the best basis for the
  last attempt, but neither explains the order of the shadow blocks at the end or the fade test against 254.

### Round 30

- `Update` (total still 5): only the saved source and the notes were read. At least six separate block or register differences are left. The `coverLocked` arm keeps 29% as `&&` and as nested tests.

### Round 31

- `Update`: the saved form was rebuilt unchanged in today's unit with dumps (3656 / 3656, 2410 differing). To apply `declarations-5.patch`, drop its `filterSpeed`, `isCop(const Character*)` and
  `isWeaponUsableFromVehicle` lines. Compared by segments without registers, nearly all code of retail is present. The differences are the points listed above and the order of the blocks after the exit block.
  - `coverLocked`: a folded test of `this` in front of `isReadyToShoot()` gives 50% and 69.8% instead of 29%, but the block then has about 2520, and the main path 7231. The first round of bb-reorder takes only blocks of
    5000 or more, so it should still go on with the main path. This was worked out from the frequencies and not compiled. Either the main path is below 5000 in retail or the block is reached in another way.
  - Fade value: retail prefers the edge for a negative value (0x319a22 block next, the test against 254 far away). The estimate for `< 0` is 27%, so the compiler must not have seen the constant 0
    when it made the estimate. A comparison through a `const T&` would do that, because the load is only resolved later.

### Round 32, first visit

- `Update`: the first part of the existing comparison was read again. The `coverLocked` arm is still out of line in ours, and the argument order of `setAnimation2` differs. The differences are independent of each other, so no single form was justified.
  Not tried: `const int x = boolCall(); if (x > 0)`, which gave the missing estimate in `Weapon::shoot` (`docs/matches/WeaponShoot-research.md`).
