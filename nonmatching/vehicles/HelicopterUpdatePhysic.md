# Helicopter::UpdatePhysic(float) near miss

- Symbol: `_ZN10Helicopter12UpdatePhysicEf`, retail 0x33eeb4 (Thumb), 4240 bytes, unit `tu-helicopter`.
- Source: `HelicopterUpdatePhysic.cpp`, the complete `tu-helicopter` unit with form 6. It is not selected in the unit.
- Result: 4252 bytes. With branch targets, literal offsets and call types left out, 66 instructions differ (forms 3, 4 and 5: 91, 94 and 94
  by the same script, which also leaves out stack slot numbers).
- Attempts: 6 of 6, the limit. No credit is claimed.
- With the added types the 36 selected functions of the unit still matched at object level. No linked check was made.

## Where the facts come from

The body was written from the listing. Ghidra's decompilation served as an outline of the control flow only. It
lost several branches (it treats far `bl` jumps as calls), so nothing rests on it alone. Field names follow the Car, Boat
and Moto near matches; `ceiling` at +0x94 of the material record and the meaning of the engine states are inferred
from use.

## Remaining differences

All blocks are in retail order now, and the compare at the end of the wheel loop (0x33f8c6) and the last addition of the spin
(0x33f72a) have the retail operand order.

1. Wheel loop, 0x33f69a to 0x33fb26: retail keeps the spin of the wheel in r7 and spills the buoyancy (sp+0x20). Ours keeps the
   buoyancy in r7 and spills the spin. Retail also spills the sum `acceleration + buoyancy`. The size difference comes from this.
2. In the same loop r9 and r10 are exchanged: retail has the water height in r10 and the offset of the wheel in r9.
3. 0x33f208: one addition has its operands exchanged. Form 3 had this one right. It depends on the SSA versions, which move
   with every edit.

For point 1, the allocator gives the spin a memory cost of 16084 and the buoyancy 14552, but the spin has the longer live range and
is the one that loses. An idea that was not compiled: `float buoyancy = 0.0f;` before the condition in place of the
`else` arm. The two zero arms would then come from the edges of the condition.

## The block position (solved in form 6)

The two rotor ratio blocks (0x33fbac, 0x33fbdc) need a frequency of 135 to 179. The source that gives it is

```cpp
const int state = engineState;
if (state == 1 || state == 3) {
    float ratio;
    getSpoolRatio(ratio);   // switch (engineState) { case 1: ...; case 3: ...; }
```

- With a local on both sides GCC builds one condition without short circuit (`TRUTH_OR_EXPR`). No predictor applies, so
  the body gets 50 percent, 450 of 900. When the condition is expanded, the two tests come out in reverse order, 3 before 1,
  as in retail.
- The `switch` in the body has no predictor either and gives each of its three edges a third, 150 of 900.
- A later RTL pass sends each test straight to its case, so the compares of the `switch` disappear. The blocks keep their 150.

The earlier explanation, the early return predictor in a plain inline helper, is wrong or at least cannot be reached: GCC
inlines a helper with a single caller before it estimates the profile (forms 4 and 5), whether it is a member or a static function.

## Forms

| Form | Change | Size | Changed lines |
|---|---|---:|---:|
| 1 | first version | 4236 | 813 |
| 2 | the rules of "Settled" without the written-out factor and the `!= 3` test; a local for `i + 1` | 4228 | 621 |
| 3 | the written-out factor and the `!= 3` test; `i + 1` written out | 4248 | 268 |
| 4 | `getSpoolRatio` as a plain inline member, `== 3` first, ratio 1 at the end | 4248 | 94 (new script) |
| 5 | the same as a file-local static function; the same code as form 4 | 4248 | 94 (new script) |
| 6 | the local state, `state == 1 \|\| state == 3`, and the `switch` in the helper | 4252 | 66 (new script) |

The first three counts come from another script and cannot be compared with the last three.

## Settled

- `front` comes from a temporary quaternion: `quaternion(rotationX, rotationY, 0.0f) * Vector3(0, 0, 1)`.
- `const float lean = -rotorRoll;` keeps the negation separate from the factor 35, and `rotorForce *= 3.0f` does the
  same for `-up.Y`.
- `normal = normal * weight` with a local weight, not `*=`.
- `const bool aboveWater = height > water || type != WATER;` followed by `if (aboveWater)` puts the type test out of line.
  The condition written directly in the `if` keeps it inline.
- The two contact point groups are `switch (i) { case 0: case 2: ... default: ... }`.
- `(1.0f - immersion)` is written out at every use. A named local is moved to the second operand of a product.
- The rotor ratio comes from an inline helper with a `float&` result. The result variable then gets its SSA name late, and
  the products have the field first, as in retail. In a conditional expression the ratio comes first.

## For Boat, Car and Moto

- A condition on one local, `x == a || x == b`, is predicted at 50 percent and tests in reverse order. A `switch` splits evenly. Both
  change the block order against `if` chains on a member.
- Boat::UpdatePhysic has the same field-first products in its propeller block (0x338fcc) and tests state 3 before state
  1. The `float&` helper gives that order here; for Boat it has to be combined with the block layout, which differs:
  there the division block holds the products and the zero arm jumps back.
- The `aboveWater` rule and the written-out factor may apply to the wheel loops and drag factors of the other three.
  Neither was tried there.

Free recheck 2026-12-25 (not counted): `HelicopterUpdatePhysic.cpp` in today's `tu-helicopter`: 4252/4240, 2443 differing bytes.
