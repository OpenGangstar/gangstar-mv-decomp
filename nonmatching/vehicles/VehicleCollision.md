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
