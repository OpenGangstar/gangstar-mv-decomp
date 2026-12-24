# Helicopter::handleRotorCollision

- Symbol: `_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape`, retail `0x33ff44`,
  1176 bytes, TU `Helicopter.cpp` (unit `tu-helicopter`).
- Status: near match after 6 compiled forms, so it is at the attempt limit. No credit is claimed.
- Best form (`HelicopterRotorCollision.cpp`, form 3): 1176 bytes, 514 of 514 instructions line up.

## Remaining differences

1. `object` and `&rotor` have swapped registers for the whole function: retail keeps `object` in r5 and
   `&rotor` in r6, ours the other way round. `-fdump-rtl-ira` shows that `&rotor` has the higher spill
   cost (9422 against 5410), so it is coloured first.
2. Circle branch, 0x3402ba: retail loads `crossing.X` through the pointer (`ldr r0, [r2, #0]`) before
   `rotor.X`; ours reads `[sp, #92]` after it.

Everything else, including the block order and the frame, is equal.

## Forms

| Form | Change | Size | Result |
|---|---|---:|---|
| 1 | first full version, `if`/`else if` on the shape type | 1160 | polygon branch before the circle branch |
| 2 | `switch` on the shape type; named `length`; `x -= rotor.X; y -= rotor.Y` | 1176 | block order equal |
| 3 | circle test on `Vector3` copies of `crossing` and `rotor` | 1176 | best |
| 4 | the same with `b2Vec2` copies | 1176 | same bytes as form 3 |
| 5 | damage calls repeated in each branch instead of the `hit` flag; Y read first | 1216 | worse |
| 6 | form 3 with `__builtin_expect(rotorRadius < length, 0)` | 1176 | swaps r5 and r6 as in retail, but moves r7 to r10 |

## Next idea

Form 6 shows that the frequency of the code after the length test decides difference 1. A weaker
prediction than `__builtin_expect` (for example another shape of the early exit) may give retail's
colouring without moving the other registers.

## Diagnosis r21-d22 (form 3 recompiled unchanged; still 6 attempts, no proposal)

- Difference 1: 61 percent of the paths leave at the length test (the early return and call rules combined), so 39 percent continue.
  Form 6 makes it about 99. All uses of `object` are behind this test, but the early uses of `&rotor` are before it, so a
  value between these two might exchange r5 and r6 without moving r7. This was not checked, and no source form with such a value was found.
- Difference 2: in the circle branch the address of `crossing` is computed again in that block, and GCSE then turns the load of X into
  `[sp, #92]`. In the polygon branches the address comes from the call just before, in the same extended block, and the load stays
  `[ptr]`. In retail the circle block probably continues the block of the call too, and reads `crossing.X` directly in the
  subtraction and not through a copy.

Free recheck 2026-12-25 (not counted): `HelicopterRotorCollision.cpp` in today's `tu-helicopter`: 1176/1176, 44 differing bytes.
