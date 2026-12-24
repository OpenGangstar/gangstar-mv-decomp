# Vehicle::collision(vector3d, int, Vehicle*) near miss

- Symbol: `_ZN7Vehicle9collisionEN6glitch4core8vector3dIfEEiPS_`, retail 0x34cba0 (Thumb), 1222 bytes, unit
  `tu-vehicle`.
- Source: `VehicleCollision.cpp`, form 5: 1224 bytes, 203 changed lines. The block order is equal.
  Attempts: 6 of 6, the limit. No credit is claimed.

## Remaining differences

1. Operand order of the two player tests, 0x34cd56 and 0x34cd8a: retail has `cmp s_player, driver`.
2. r5 and r7 are exchanged: retail keeps the GOT base in r5.
3. Spill slots. Retail: impact.X sp+32, Y sp+36, Z sp+44; front.X sp+16, Y sp+24, Z sp+28; `slide` sp+20;
   `soft` sp+40.

## Forms

| Form | Change | Size | Changed lines |
|---|---|---:|---:|
| 1 | first version | 1232 | 370 |
| 2 | `soft` as `type == 11 \|\| type == 8`, player operands turned round, `invulnerable` set in both arms | 1220 | 269 |
| 3 | inline `isPlayer(driver)`; speed test nested | 1224 | 203 |
| 4 | `Player::s_player == attacker` with a local | 1224 | 227: right operands, wrong load order |
| 5 | `other->driver == Player::GetPlayer()` | 1224 | 203 |
| 6 | `Player::GetPlayer() == other->driver` | 1220 | 255 |

## Diagnosis, worker r21-d24 (no attempt used)

Form 5 was rebuilt unchanged in the current unit: 1222 of 1222 bytes, with the same instructions apart from registers, slots,
some scheduling and the operands of the two player tests.

- The player tests in retail load `other->driver` first and compare the converted `s_player` with it. The exact functions
  `Boat::playDriveSfx` and `Vehicle::startDriving` get operands in this order from a local that holds the driver, declared
  immediately before the test. Form 4 used a local too and got a wrong load order; its exact text is not saved. An inline
  helper with a parameter, `return s_player == character;`, evaluated separately for each test, should give both orders.
- r5 and r7: the register for the offset 384 of `flags` is coloured just before the GOT base and takes r5. In retail the
  GOT base comes first. The change to the player test does not explain this, nor the spill slots.

This is a low-confidence idea, so there is no proposal.

Free recheck 2026-12-25 (not counted): `VehicleCollision.cpp` in today's `Vehicle.cpp`: 1222/1222, 151 differing bytes.
