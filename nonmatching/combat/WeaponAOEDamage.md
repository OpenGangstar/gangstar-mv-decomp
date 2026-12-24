# Weapon::AOEDamage (nonmatching)

| Symbol | Address | Size | Source |
| --- | --- | --- | --- |
| `_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi` | 0x2c5c40 | 768 | [WeaponAOEDamage.cpp](WeaponAOEDamage.cpp) |

Compiled inside `src/game/combat/Weapon.cpp` with the flags of unit `tu-weapon`. The object has the
retail size and frame, and every instruction, register, branch and literal agrees. Zero match credit.

The only difference is the order of three spill slots (14 instructions):

| Value | Retail | GCC here |
| --- | --- | --- |
| partial dot product, then X distance | sp+0x14 | sp+0x1c |
| address of the first `source->GetPosition()` | sp+0x18 | sp+0x14 |
| address of the normalized difference | sp+0x1c | sp+0x18 |

Forms tried (6): a named direction vector and the `min_`/`max_` clamp; the direction as a temporary
(this fixes the stack layout); a ternary clamp; an assignment clamp; `__builtin_expect` on both the
cone test and the clamp (the cone hint moves `radius` into a register); the hint on the clamp alone
(this file). The type tests must be written 3, 5, 6, 4 to compile to retail's 5, 3, 4, 6.

GCC orders spill slots by the estimated reference frequency, so a form that raises the block after
the cone test slightly, less than `__builtin_expect` does, is the next thing to try.

## Round 21 (r21-d20)

The saved source was read only; no command was run on this function and nothing was compiled. No new lead beyond the frequency of the block after the cone test.
Attempts: 6, unchanged.

Free recheck 2026-12-25 (not counted), `Weapon::AOEDamage` (0x2c5c40): `WeaponAOEDamage.cpp` in today's `tu-weapon`: 768/768, 14 differing bytes.
