# Boat::getProperty research

Target: `_ZNK4Boat11getPropertyEi` at 0x335e08 (84 B), GOT row (reads
`PhysicAttributes::MATERIAL_TYPE_WATER` through GOT slot 0x676f2c). Intended
mode: `miami_got_generic_v1`. Reconstructed from Miami retail assembly.

Behaviour: property 149 returns 0 when the metatype is 96 or the vehicle is on
water (material type at physicAttributes(+0x18)->(+0x30)->u16 equals
MATERIAL_TYPE_WATER), otherwise `virtual +0x8c() <= 1.0f`. Every other
property forwards to `Vehicle::getProperty`.

Status: nonmatching after 2 attempts (stopped at the round limit, not
exhausted). The compiled form is 88 B: GCC merges every return value in r4
(`adds r4, r0; adds r0, r4` after the forwarded call, `movs r4, #0` on the
early-out). Retail returns the forwarded result directly, returns 0 through
`movs r0, #0` and only uses r4 for the 0/1 comparison result. Both the
`property != 149` early-return form and the `property == 149` block form gave
the same 88 B shape. Next ideas: a bool helper for the speed test, or the
water test as an out-of-line `isOnWater()` call.

## 2026-12-23: Boat.cpp TU merge (misc-2)

Tried inside the merged `src/game/vehicles/Boat.cpp` (tu-boat view: real
`virtual float getSpeed() const` at +0x8c, `PhysicAttributes::material->type`,
`LevelObject::GetMetatype() const`). Six forms gave one identical 88 B shape
(same 6-line diff as above): the `!= 149` early return, the `== 149` block,
separate `if`s for the metatype and water tests, a `switch`, a
`bool moving = false; if (...) moving = ...;` local, and a `const float speed`
temporary. Stopped by the three-identical-forms rule. The comparison sense is
`getSpeed() > 1.0f` (retail `__aeabi_fcmpgt` with 1.0f; 0/1 kept in r4), not
`<=` as the note above says. The function stays out of tu-boat.
