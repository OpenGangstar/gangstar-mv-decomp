# Grenade::Update (matched)

Matched on 2026-12-23 in `src/game/combat/Grenade.cpp` (unit `tu-grenade`), form 5: the reflected speed has its own
local, so GCC keeps `bounce` as the first operand of the product.
The rest of this note describes the earlier forms.

- Symbol: `_ZN7Grenade6UpdateEi`
- Address 0x2c3d0c, retail size 432 (compiled 432).
- Flags: standard Thumb set.
- Externals: PhysicAttributes::GetHeight and ResetPlaneGrounds,
  Character::onGrenadeLaunched, Grenade::explode (matched in unit
  `grenade-molotov-explode`), Application::GetInstance, and PLT i2f, fmul,
  fadd, fdiv, fsub and fcmpgt.

## Current source result
Every instruction matches except the bounce reflection
`verticalSpeed = bounce * fabsf(verticalSpeed)` at +0x13c:
- Retail calls `__aeabi_fmul(bounce, |vs|)`.
- GCC canonicalizes the operands to `(|vs|, bounce)` because `bounce` is a
  local decl and the ABS_EXPR is folded in the same expression. It therefore
  loads `|vs|` into r0 and bounce into r1.

## Attempts (4)
1. Two separate getPhysicState calls for the speeds. Fixed in later attempts:
   retail reads both speeds from one call.
2. `fabsf(vs) * bounce`. Same byte diff.
3. Explicit `if (speed < 0) speed = -speed`. Worse: GCC emitted a branch.
4. `(float)fabs((double)vs)`. Same byte diff.

## Next hypothesis
Find a form where neither operand is a plain decl at fold time. For example,
read bounce through an accessor that returns float by value, or make the
reflected speed its own statement whose SSA version comes before bounce.
