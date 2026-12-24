# Vehicle::_handleDestruction(int) near miss

## Update 2026-12-25: matched

The function is byte-exact in `src/game/vehicles/Vehicle.cpp` (unit `tu-vehicle`), after 4 more attempts (10 in all).

| Form | Change | Size | Result |
|---|---|---:|---|
| 7 | water handling returns from inside the loop, all conditions tested directly | 1168 | the water code and the texture check in the wrong places |
| 8 | the matched `_setFire`'s idioms for the sound and the smoke test; `inWater` flag with the water code first | 1176 | block order right except for the lost vehicle; four stack slots exchanged |
| 9 | the same with the water code in the `else` arm and `sunk` as in form 5 | 1176 | block order and slots right |
| 10 | the timeline code written out, `this == Lock::getInstance()->target` | 1168 | exact |

- `secondPooledNode && isDead()` has to be tested directly. The `destroyed` flag of form 5 was threaded and left the
  wrong frequencies behind, which put the texture check before the code that turns the smoke off.
- The sound test is that of `_setFire`: `if (!skidPlaying && !explosionFlag) ... else if (skidPlaying)`.
- Later declarations get the lower stack slots here, so the slots of the temporaries show that the water code comes
  after the main path in the source.
- With the inline helper `startNodeAnim` of `_setFire`, the smoke arm is so rarely executed that the call stays
  out of line. The written-out code is inlined and cross-jumped into the fire arm, as in retail.

The history below is unchanged.

- Symbol: `_ZN7Vehicle18_handleDestructionEi`, retail 0x34f7b8 (Thumb), 1168 bytes, unit `tu-vehicle`.
- Source: `VehicleHandleDestruction.cpp`, form 5: 1176 bytes, 247 changed lines in a normalised diff.
  Attempts: 6 of 6, the limit. No credit is claimed.

## Remaining difference

Block order. Retail places the repair texture check (0x34fac6) after the chain that turns the smoke off; ours
places it directly after the smoke block. The registers and slots that differ follow from this.
In the `bbro` dump the trace of the "smoke off" arm is found later than the one of the texture check
(136 against 158 at the check).

## Forms

| Form | Change | Size | Changed lines |
|---|---|---:|---:|
| 1 | first version, water handling inside the loop | 1168 | 408 |
| 2 | `underWater` flag, handling after the loop; skid sound test turned round | 1160 | 415 |
| 3 | named `sunk` condition | 1176 | 321 |
| 4, 5 | `destroyed` set in a nested `if`; the second run had the same bytes | 1176 | 247 |
| 6 | water handling back inside the loop, with `sunk` | 1176 | 261 |

## Next idea

Make the block frequencies consistent. The `underWater` flag and the `destroyed` flag are threaded, which leaves
50% edges behind. See "Block order" in `docs/matches/Vehicle-updateNPCEngine-research.md`.

## Diagnosis, worker r21-d24 (no attempt used)

Form 5 was rebuilt unchanged in the current `Vehicle.cpp` and gives 1208 bytes, not the 1176 of the table. Shared code of the unit
has changed since the form was saved, so the table can no longer be reproduced directly. The function was not analysed further.

Free recheck 2026-12-25 (not counted): `VehicleHandleDestruction.cpp` in today's `Vehicle.cpp`: 1208/1168, 621 differing bytes.
