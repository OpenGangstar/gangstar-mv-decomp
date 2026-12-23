# Character.cpp near misses measured in the merged translation unit

These forms were compiled inside `src/game/characters/Character.cpp` with the flags of `tu-character`
(GCC 4.4.0). To reproduce, apply `declarations.patch` to that file and append
`CharacterTuNearMisses.cpp`. "Differing" counts non-relocation bytes that differ from retail.

| Function | Address | Size, compiled / retail | Differing | Attempts |
|---|---|---|---|---|
| `init()` | 0x3102e8 | 760 / 760 | 4 | 6 earlier forms (see `CharacterInit.md`), then this one |
| `rotate(float, float)` | 0x3139d4 | 204 / 204 | 11 | 7, limit exceeded by one |
| `detectIntruder()` | 0x31c514 | 640 / 640 | 232 | 6 |
| `getClosestVehicleFrom(bool) const` | 0x30cdbc | 612 / 588 | 461 | 4 |
| `calculateRotation(float, float)` | 0x313660 | 396 / 412 | 260 | 6 |
| `collisionWithVehicle(Vehicle*, vector3df)` | 0x315f94 | 962 / 962 | see below | 6 |
| `updatePhysic(int)` | 0x3192d8 | 950 / 950 | see below | 6 |
| `onAnimationEnd(Character*, Clip)` | 0x318930 | 1380 / 1384 | see below | 5, three forms identical |
| `setProperty(int, int)` | 0x31d630 | 1412 / 1420 | see below | 5, three forms identical |
| `getAttackableTarget()` | 0x313c78 | 804 / 804 | see below | 6 |
| `aim(bool)` | 0x31783c | 1448 / 1444 | block order | 6 |
| `useWeapon(bool)` | 0x317fe0 | 2388 / 2384 | 6 instructions | 6 |

## Remaining differences

- `init`: at +0x1ae retail stores through `str r1, [r4, r3]` before `lsls r2, r2, #2`. Ours has the
  two instructions in the opposite order.
- `rotate`: stack slot assignment only. `rotationAroundZ` stands in for the local clone of
  `quaternion::set(0, 0, z)`. Making `set` noinline and using `quaternion(0, 0, z)` at the callers
  did not make GCC create the clone and broke four functions that match today.
- `detectIntruder`: block placement and the choice of r4 and r5. Retail puts the far-radius path
  first, then the near-radius path, then the common ray test. This source gives the near path first.
  Inverting the condition gives 632 bytes. Replacing the early returns with a null result gives 636
  and a frame that is 8 bytes smaller.
- `getClosestVehicleFrom`: retail keeps `this` in r6 throughout, the closest vehicle in sl and the
  closest distance on the stack. Ours keeps the distance in r6 and copies `this` to r7 before the loop.
  Testing the two type values in separate `if` statements is needed to avoid a range check.
- `calculateRotation`: written-out cross product components with negated operands. GCC still folds
  `-Y - (-Z * 0)` into a subtraction, where retail negates by adding 0x80000000 and then calls fadd.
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
  Next idea: write the test as `!(stateFlags & 1)` with the two blocks exchanged.
- `useWeapon`: one operand order, inlined twice from `getForwardFromRight`. Retail adds
  `(-right.Z * 0) + right.X` with the product as first operand and loads `right.X` before the
  negation; ours passes `right.X` first. Everything else is equal. Next idea: write the sum as
  `z * 0.0f - x`, with `x = -right.X`.

These functions, except `getAttackableTarget`, use declarations that are already in `Character.cpp`, except that `updatePhysic` needs
`m_fallState` as a second name of `state__f62` in an anonymous union.

## Other results in the merged unit, without a new source here

- `meleeKick`: 516 / 516, 15 differing (order of the velocity store).
- `teleportToNearestTriangle`: 274 / 274, 12 differing; three forms gave identical bytes.
- `moveTo`: 184 / 184, 8 differing (`r0 = 0` is hoisted).
- `aiSetDestination`: 280 / 280, 107 differing (placement of the isDriving block).
- `enterVehicle`: 164 / 164, 45 differing (the getIn block is placed last).
- `parkVehicle`: 200 / 200, 10 differing.
- `throwOutDriver`: 432 / 436, 330 differing. Retail places the path for `!left` first.
- `updateCoverFacing`: 160 / 164. `resetTurning`: 248 or 256 / 252.
- `setAnimation2`: 252 / 252, 157 differing; an older candidate had 110.
- `moveOutOfVehicle`: 204 / 184, worse than the earlier 188.
