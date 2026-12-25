# Helicopter::handleRotorCollision

## Update 2026-12-25: matched (form 13)

All 1176 bytes match in `tu-helicopter`, linked at 0x33ff44. Two forms this visit, 13 in total. Both follow from the block frequencies
(bbro dump, entry = 10000), starting from form 7:

| Form | Change against form 7 | Differing bytes | What it did |
|---|---|---:|---|
| 12 | the `object == 0` arm first | 199 | the null test also gets the early return estimate, 85% becomes 90%: all registers right; the plane block (162) is now hotter than the `object == 0` block (154) and is placed before it |
| 13 | form 12, and `hit` is set in every arm instead of returning after the two height tests | 0 | no early return estimate on the height tests, plane block 140, order as in retail |

The assignment `hit = false` in the height arm leaves no code: jump threading sends the arm straight to the end. Its estimates stay behind.

The earlier notes follow. The source file they name was removed because the unit holds the body now.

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

## Round 29 (r29-w6, 2026-12-25): 5 attempts, total 11, parked

The saved source is now form 7 (1176 bytes, 40 differing bytes, all of them difference 1).

| Form | Change | Size | Differing bytes |
|---|---|---:|---:|
| 7 | circle test written twice (after `top`, and in `else if (bottom)`), like the polygon branch | 1176 | 40 |
| 8 | 7 with `Vector3 tip;` before `normalize()` and assigned after it | 1176 | 40, same bytes as 7 |
| 9 | 7 with `const Vector3 up(0, 0, 1)` before `normalize()`, used by both planes | 1176 | 127: r5/r6 right, r9/r10 and the circle block wrong |
| 10 | 7 with the same `up` at the start of `if (object)` | 1176 | all registers right; only the final `applyDamage(1, 2, 0)` block (`object == 0`) stands at 0x3ba instead of 0x2a8 |
| 11 | 7 with `up` at the start of the vehicle branch | 1176 | 318: r5/r6 right, block as in 10, circle and polygon registers wrong |

Difference 2 is solved: the two copies of the circle test are merged after reload, and each copy follows its own call, so the load goes
through the pointer.

Cause of difference 1, from the IRA dump: the last three registers are given out by rising reference frequency. In form 7 `object`
has about 1849 and `&rotor` about 1872 (entry = 1000), so `object` misses by about 24. The live constructor of `up` ends the block before
the next call, which hides the call from the call heuristic and raises the branch: form 10 gives `object` 93% instead of 85%. That is enough
for the registers, but the `object == 0` block falls from 228 to 100 and is then placed after the plane block (153).

Next visit: a form that adds 24 or more to the uses of `object` and keeps the `object == 0` branch above about 10.6%, for example a
more likely `applyDamage(0, 9, driver)` after `intersectsWithSegment` (50% instead of 29% is enough).
