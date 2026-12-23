# Helicopter::UpdatePhysic(float) near miss

- Symbol: `_ZN10Helicopter12UpdatePhysicEf`, retail 0x33eeb4 (Thumb), 4240 bytes, unit `tu-helicopter`.
- Source: `HelicopterUpdatePhysic.cpp`, the complete `tu-helicopter` unit with form 3. It is not selected in the unit.
- Result: 4248 bytes; 268 changed lines in a normalised diff, many of them only stack slot or register numbers.
- Attempts: 3 of 6. No credit is claimed.
- With the added types the 36 selected functions of the unit still matched at object level. No linked check was made.

## Where the facts come from

The body was written from the listing. Ghidra's decompilation served as an outline of the control flow only. It
lost several branches (it treats far `bl` jumps as calls), so nothing rests on it alone. Field names follow the Car, Boat
and Moto near matches; `ceiling` at +0x94 of the material record and the meaning of the engine states are inferred
from use.

## Remaining differences

1. Position of the two blocks for the rotor ratio, 0x33fbac (state 3) and 0x33fbdc (state 1). Retail has them after the
   block of `accelerationAmount` (0x33fb8e) and the -1.0 arm (0x33fba8), and before the "no driver" arm (0x33fbec). In
   ours they come before 0x33fb8e. By the block reordering dump, ours have the frequencies 252 and 181 and
   are placed in the second round (threshold 180); the retail position fits 135 to 179 for both, state 3 first. No
   source with these values is known.
   A candidate explanation, calculated and not compiled: a test of the engine state is predicted at 28 percent, and with
   the early return predictor (39 percent) at 19.9 percent. If this applies to both tests, the blocks get 179 and 143, which
   fits. The predictor acts in a helper that is inlined after its own profile was estimated, so `getSpoolRatio` would
   have to be a plain `inline` function. In the present helper `return false` is an early return as well, which
   cancels the effect for the second test (202, too high). The path without a ratio must therefore not lead
   straight to the return of the helper.
2. End of the wheel loop, 0x33f8c6: retail compares `i + 1` with `wheelCount`, ours has the operands reversed.
3. 0x33f72a: retail adds `wheels[i].spin` as the second operand, ours as the first.
4. In the same loop r9 and r10 are exchanged, and the spin is spilled instead of the buoyancy. This may follow from 2 and 3.

Points 2 and 3 depend on SSA version numbers. The partial redundancy pass takes its new names from the list of released
names, and `tree_swap_operands_p` puts the lower version first. In form 3 the value `i + 1` has version 793 and
the load of `wheelCount` 341; the spin has 336 and the sum 425. Retail needs the opposite order in both places. Any
change of the source before that pass moves the list, so solve point 1 first. Form 3 repaired one such operand order
(0x33f208) without a direct change.

## Forms

| Form | Change | Size | Changed lines |
|---|---|---:|---:|
| 1 | first version | 4236 | 813 |
| 2 | the rules of "Settled" without the written-out factor and the `!= 3` test; a local for `i + 1` | 4228 | 621 |
| 3 | the written-out factor and the `!= 3` test; `i + 1` written out | 4248 | 268 |

## Settled

- `front` comes from a temporary quaternion: `quaternion(rotationX, rotationY, 0.0f) * Vector3(0, 0, 1)`.
- `const float lean = -rotorRoll;` keeps the negation separate from the factor 35, and `rotorForce *= 3.0f` does the
  same for `-up.Y`.
- `normal = normal * weight` with a local weight, not `*=`.
- `const bool aboveWater = height > water || type != WATER;` followed by `if (aboveWater)` puts the type test out of line.
  The condition written directly in the `if` keeps it inline.
- The two contact point groups are `switch (i) { case 0: case 2: ... default: ... }`.
- `(1.0f - immersion)` is written out at every use. A named local is moved to the second operand of a product.
- The rotor ratio comes from an inline helper with a `float&` result that returns bool. The result variable then
  gets its SSA name late, and the products have the field first, as in retail. In a conditional expression the
  ratio comes first. The helper tests `!= 3` first; with `== 3` first, the zero is loaded before the branch.

## For Boat, Car and Moto

- Boat::UpdatePhysic has the same field-first products in its propeller block (0x338fcc) and tests state 3 before state
  1. The `float&` helper gives that order here; for Boat it has to be combined with the block layout, which differs:
  there the division block holds the products and the zero arm jumps back.
- The `aboveWater` rule and the written-out factor may apply to the wheel loops and drag factors of the other three.
  Neither was tried there.
