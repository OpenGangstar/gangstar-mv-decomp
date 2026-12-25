# Character::throwOutDriver(bool) (0x31084c) research

## Update 2026-12-25: matched

Unit `tu-character`, 436 bytes, exact (round 31, r31-w2, 5 attempts in this visit, 12 in total; the last build only declared `isCop(const Character*)`).
The standalone source was removed. It had the wrong target animation in the `!left` path: retail calls `switchAnimation(set, 160, vehicleSet, 161)`.

The block order needs three redundant null tests. They are inferred; GCC removes them, and they probably come from inline helpers of the original:

- `if (vehicle) vehicle->immobilize();` after the two null tests. The block behind the second test then has no call of its own, so that test gets 89.9% and the main path 8075.
- `if (driver)` in front of `incrementMayhemPoints(7)`. The police block gets 50% (2019) and stays in line. `driver` is dereferenced before, so VRP removes the test.
- `this &&` in front of `hasDoors()`. The `!left` path gets 71%, and its first block comes directly after the `left` test.

Attempts: 1. empty scope objects at the start of the two blocks (444 / 436, no effect: an empty constructor leaves no block); 2. the first two null tests (432 / 436, only the two animation paths change
places); 3. `driver &&` in front of `hasDoors()` (444 / 436, right order, but the test stays, because the dereference of `driver` is conditional); 4. `!left &&` instead (436 / 436, 24 differing:
`isSeatedInVehicle()` block at 482 behind the 606 of the flag block); 5. `this &&`: matched.

## Earlier notes

Character::throwOutDriver(bool) — nonmatching

- Target: `_ZN9Character14throwOutDriverEb`, Miami Thumb 0x31084d, 436 bytes.
- Source: `CharacterThrowOutDriver.cpp` (reconstructed from Miami retail assembly; WCH has only the native label).
- Flags: the standard Miami GCC 4.4.0 set (`-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`).
- Externals: 13 direct callees, bound by symbol (AnimationManager, PhysicAttributes::SetPhysicInfo, GameObjectManager::isCop, WantedLevelManager, Vehicle::immobilize/openDoorFromInside, Character::isCurrentPlayer/isSeatedInVehicle).

## Status

The compiled output is 428 bytes against 436 in retail. Every instruction sequence matches retail, but the basic blocks are placed in a different order:

1. Retail puts the `left` (animation 160, `ejectSide = 1`) path out of line and the `!left` (161, door check) path inline. The compiled output does the opposite.
2. Retail keeps the cop `WantedLevelManager::incrementMayhemPoints(7)` block inline. The compiled output moves it to the tail.

Because retail places more code before the epilogue, its two early-return branches need `bne/b` long-branch pairs. That accounts for the 8-byte size difference.

## Attempts (pool round 2026-12-15, worker audio)

1. `if (!left) { if (!slot77 || !seated) 161 else open } else 160`: 428 bytes, layout as above.
2. `if (left) 160 else if (slot77 && seated) open else 161`: identical object to attempt 1. The kept source uses this form.
3. Merged `if (!left && slot77 && seated) open else { anim = left ? 160 : 161 }`: the paths merge, which is worse.

## Next hypothesis

Both differences look like GCC's guarded-call (PRED_CALL) branch prediction applied to a different CFG. Investigate an inline helper boundary around the AI-reaction block (isCurrentPlayer/aiSetTarget/isCop) and around the two animation paths, which could change when prediction runs relative to inlining. Do not force the layout with `__builtin_expect`.

## Round 21 diagnosis (r21-d1; no new form compiled, attempts unchanged)

Frequencies of the saved form: the block after the two null tests 7041, the police block 1021, the 161 arm 3011 with its inner blocks 1115 and
1760. Main-path blocks have to reach 2000 (second round of bb-reorder). Both differences disappear in the calculation if
- the second null test also has only 10% (block after it about 8080; ours has 21.6%, because the call heuristic applies to the first call), and
- the police block has 50% instead of 29% (about 2020), so it does not get the call heuristic either, and
- the test `hasInsideDoorExit() && isSeatedInVehicle()` leaves no stale frequencies (inner block about 2190).

No source form that removes the call heuristic from both tests was found, so there is no proposal.

Free recheck 2026-12-25 (not counted): `CharacterThrowOutDriver.cpp` in today's `tu-character`: 424/436, 312 differing bytes.

## Round 29 (r29-w2): no new form compiled (total still 7)

One idea, not compiled because no natural source for it was found: the call heuristic looks only at the first block of a branch. An inlined constructor
leaves a label that ends its block (see `Map::draw` and `Character::getCoverPoint`), so a local object with an empty constructor at the start of a
branch would hide the call behind it. That would give the 90% and 50% that the round 21 calculation asks for. It explains the first block
(`immobilize()`) if the function declares a vector there, but nothing similar is known for the police block.

## Round 30 (r30-w2, no attempt used)

The block graph was read again. The 10% for the second null test and the 50% for the police block still have no natural source, so nothing was compiled (total 7).
