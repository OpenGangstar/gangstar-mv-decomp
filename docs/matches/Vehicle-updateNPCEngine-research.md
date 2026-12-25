# Vehicle::_updateNPCEngine(vector3d const&, int) near miss

## Update 2026-12-25: the clone of play3D is selected (r30-w7, one attempt)

`tu-vehicle` now has `-finline-limit=160`, and GCC itself names the clone `.clone.1`, so the 46 bytes at 0x349454 are a selected
local function instead of a verified local extra. Evidence for the flag:

- Without it the vector growth function is inlined early and play3D gets `.clone.0`. With it GCC makes a clone of the growth
  function first, which takes number 0 and is inlined later. Retail has only `.clone.1`.
- The unchanged source was compiled with limits 72, 80, 90, 100, 120, 130, 140, 160, 200, 300 and 450. Only 160 keeps all other selected
  functions exact and gives `.clone.1`. Below that `_setFire` changes, from 200 on the clone is `.clone.0` again.
- `Vehicle::Load` needs the late inlining too: its growth path then goes out of line, as in retail (see `docs/matches/Vehicle-Load-research.md`).

Sibling units use 72, so the original value may be lower and the source of `_setFire`, `grabSceneNode` and `setupSceneNode` may differ
from ours in what is inline.

## Update 2026-12-25: matched

The function is byte-exact in `src/game/vehicles/Vehicle.cpp` (unit `tu-vehicle`), after 4 more attempts (10 in all).
The clone of `SoundManager::play3D` that it calls (retail `.clone.1`, 0x349454, 46 bytes) is exact as well. The
compiler numbers it `.clone.0` in our unit, so it is declared as a verified local extra and gives no credit.

What each attempt settled:

| Form | Change | Size | Differing bytes |
|---|---|---:|---:|
| 7 | the inline `Character::isDriving()`, `gPhonePerf.npcEngineSounds`, `amount * swing` | 1208 | 632 |
| 8 | the engine code in the `if` arm of the positive condition, the stop code in the `else` arm | 1208 | 87 |
| 9 | `isDriving()` tests its flag through `hasFlag()` | 1208 | 2 (one constant) |
| 10 | `min_` instead of `max_` for the driving amount, and `turn` as 0.65793872 | 1208 | 0 |

- The stop code has to be the `else` arm. With the early `return` the first PHI argument of the threaded condition
  came from the `engineSound2` test, which gave the stop block a frequency of 2016. In the `else` arm the frequency
  is below 2000, and the epilogue follows the first `setVelocity` as in retail.
- `(flags & flag) == flag` through `hasFlag()` moves the branch probability of the driving test. That was the last tie
  in the block order.
- Form 9 looked exact in an object comparison that leaves relocations out. The linked comparison showed that retail
  calls `__aeabi_fcmplt` where the source had `max_`, so the amount is limited to the range and not raised to it.

The history below is unchanged.

- Symbol: `_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi`, retail 0x34c548 (Thumb), 1208 bytes,
  unit `tu-vehicle`.
- Source: `VehicleUpdateNPCEngine.cpp`, form 5: 1200 bytes, 226 changed lines.
  Attempts: 6 of 6, the limit. No credit is claimed.

## Remaining differences

1. Retail has the epilogue inline after the first `setVelocity` (0x34c708), and the stop block (0x34c728) ends in
   a branch back. The trace of the stop block must therefore start later than the main one. Its frequency is
   2016 in ours and must be under 2000.
2. Retail calls `getVehicle` through the Character subobject: r0 is player + 4, slot +0x10c. Form 6 did this with
   `static_cast<Character*>`, and the call sequence was then right.
3. The block `amount * 0.3f / 3` (0x34c924) comes before the not-moving block.
4. 0x34c64e: retail multiplies `amount * swing`, ours `swing * amount`. Only form 1 had the retail order in the source.

## Forms

| Form | Change | Size | Changed lines |
|---|---|---:|---:|
| 1 | first version | 1168 | 461 |
| 2 | `fade` local, `swing` in an `if`/`else`, `swing * amount`, handle tests turned round | 1184 | 336 |
| 3 | `swing` declared earlier | 1184 | 336 |
| 4 | same body; playSiren uses the same inline play3D, which gives the clone its fade argument | 1192 | 282 |
| 5 | the driving test written out in the condition | 1200 | 226 |
| 6 | form 5 with the Character cast and `swing` as a conditional expression | 1176 | 336 |

Form 6 changed two things at once. The conditional expression brought the loss, so the cast alone on top of
form 5 is untested.

## Block order: a rule that solved Update

GCC 4.4 lays blocks out in rounds (`bb-reorder.c`, dump `-fdump-rtl-bbro-details`). A round only takes blocks and edges
above a threshold: 50%, 20%, 5% and then 0 of the entry frequency for blocks, 40%, 20%, 10% and 0 for the
probability of an edge. Whether retail has a block inline or out of line therefore gives bounds for its frequency. A
condition that is stored in a bool or comes from an inline function that returns bool has 50% per edge after
jump threading; the same condition tested directly has the product of its parts. Comparing the frequencies of
`-fdump-tree-profile` with the bounds shows which of the two the original source had. `Vehicle::Update` went from 383
changed lines to an exact match in this way: `const bool fading = a && !b; if (fading)`, the same for the
shadow test, and nested `if`s for the water test.
Scratch registers of bit tests are taken in turn during reload, so an exchanged r1 and r2 in two such tests shows that two
arms of an `if` are in the other order in the source.

## Diagnosis, worker r21-d24 (no attempt used)

Form 5 no longer compiles in the current `Vehicle.cpp`: the member `PhonePerf::farHighRes` is now called `npcEngineSounds`.
The body was not changed or compiled, and the function was not analysed further. The Character cast on top of form 5
is still untested.

Free recheck 2026-12-25 (not counted): `VehicleUpdateNPCEngine.cpp` in today's `Vehicle.cpp`: 1200/1208, 746 differing bytes.
