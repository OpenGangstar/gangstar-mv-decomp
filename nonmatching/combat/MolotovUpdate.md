# Molotov::Update (matched)

Matched on 2026-12-23 in `src/game/combat/Molotov.cpp` (unit `tu-molotov`), form 5: `distance` holds the X square and
then the sum, so GCC computes the first square before the second GetPosition call.
The rest of this note describes the earlier forms.

- Symbol: `_ZN7Molotov6UpdateEi`
- Address 0x2c45a4, retail size 356 (compiled 360). No WCH counterpart.
- Flags: standard Thumb set.
- Externals: PhysicAttributes::GetHeight and ResetPlaneGrounds,
  Character::onMolotovLaunched, Molotov::explode (bound as external; it is
  matched in unit `grenade-molotov-explode`), plus PLT i2f, fmul, fadd, fdiv,
  fsub, fcmpgt and fcmplt.

## Current source result
Everything matches except the start-distance check. Retail squares
`pos.X - startX` immediately after the first GetPosition call:
`fsub; adds r1, r0; fmul`. GCC defers both squares until after the second
GetPosition call (TER), which adds 4 register moves.

## Attempts (3)
1. `dx = dx * dx;` statements.
2. `dx * dx + dy * dy` in the condition.
3. Named Vector3 locals with `(p.X - sx) * (p.X - sx)`.

All three produced identical output.

## Next hypothesis
Make the first square non-replaceable. Try storing it in a member or array,
reusing it twice, or using a helper such as `getDistanceXYSQ` that GCC
expands differently.
