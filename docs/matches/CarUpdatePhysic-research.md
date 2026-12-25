# Car::UpdatePhysic(float) research

## Update 2026-12-25 (r35-w1): matched, 7012 bytes

`_ZN3Car12UpdatePhysicEf` (0x33b540) is byte-exact in `tu-car`. Attempts: 5 in this visit (forms 25 to 29), 29 in total.
The counts are differing instructions, without literals and padding.

| Form | Change | Differing instructions |
| --- | --- | ---: |
| 23 | saved form, rebuilt with dumps | 10 |
| 25 | `b2Body::GetLinearVelocity()` returns by value; in the cliff loop `physics` is read before `push` is declared, `push.Set(normal.X, normal.Y)` and `motion = body->GetLinearVelocity()` | 8 |
| 26 | 25 with the bit at +0x225 as a bit-field, `isOnWater()`, `isCliff()` and `force = b2Vec2(0, 0)` | many (7030 bytes with padding) |
| 27 | 25 with `isEngineKept()`, `force = b2Vec2(0, 0)` and one named velocity for the speed limit | 6 |
| 28 | 25 with `isEngineKept()` and `isOnWater()` | 2 |
| 29 | 25 with `isEngineKept()` and `isCliff()` | 0 |

What each change does:

- **By-value velocity.** `PhysicAttributes.cpp` and `Metro.cpp`, both with exact functions, already declare `GetLinearVelocity()` this way. Each call
  leaves a temporary that `esra` splits, so `motion.X` and `motion.Y` of the wall block get released names. That is what retail's order at 0x1770 needs.
- **Cliff loop.** The label of `b2Vec2 push` must stand behind the first statement of the loop body and in front of the product with 208. Then the first
  block is split (frequency of the `Stop()` block) and the optimizer still sees the offset 208 before 72. `push.x` read in the body itself
  gives slot 0x10.
- **`isEngineKept()` and `isCliff()`.** An inline test that returns `bool` releases more names in `forwprop1` than the same test written out. They leave no
  other trace. The bit-field of form 26 is refuted: retail keeps the value of `& 1` in a register and tests it again at 0x59c.

Inferred, because retail cannot show them: `s_dragMode`, the empty constructor of `rearAxle`, the place of `push`, and the two inline tests. Other
spellings that release the same number of names at the same places would give the same bytes.

### How the names were calculated

The names that `esra` takes can be listed from the dumps: the names missing between `029t.copyrename1`, `030t.ccp1` and `031t.forwprop1`, read
backwards, and the order of the lines "Updating SSA information for statement" in `033t.esra`. With that list every operand order can be calculated before a compile.

- A `bool` helper on another object releases four names if it is tested directly: its comparison, one copy, and two names of the caller. In the list the comparison comes first.
- The same helper on `this` releases one more name, for the conversion to the base class. A negated helper without a comparison releases only the negation.
- `!(flags & 0x20)` on an `int` releases nothing, `x & 1` on an `unsigned char` releases one name, a bit-field none.
- An accessor that returns a reference releases three names (address and two copies). One that returns by value releases none.
- A constructor or member call on a local vector releases one name in `ccp1`.
- An inline test can also change the order in which the dominator tree is walked. `isEngineKept()` moves the contact block to the end of the walk, and
  `isOnWater()` moves the drag in the water in front of the wall block. The calculation did not foresee this; it was seen in the dumps of forms 27 and 28.

The older notes follow. The file `CarUpdatePhysic.cpp` they mention was removed after the match.

## Near miss notes

- Symbol: `_ZN3Car12UpdatePhysicEf`, retail 0x33b540 (Thumb), 7012 bytes.
- Source: `CarUpdatePhysic.cpp`, the complete `tu-car` unit with form 23 (see round 34 at the end). It is not selected in the unit.
- Result of form 23: 7012 bytes, 10 differing instructions. Form 10 had 7004 bytes and 70 differing lines. Form 5 had 7008 bytes in its older unit. Forms 1 to 4 were measured with one diff script and form 5 with another, which also counts
  indirect calls and literals and therefore gives lower values. By the second script form 4 has a ratio of 0.9734 and
  form 5 has 0.9738 (2897 of 2976 lines equal).
- Attempts: 24 in total (forms 19 to 24 in round 34 at the end). Sizes and ratios of forms 1 to 5: 7044 / 0.912, 7044 / 0.919, 7020 / 0.968, 7004 / 0.981, and 7008 for form 5.
- In form 5 the object code of every other function in the unit is identical to form 4. Form 5 was not linked.

This note also holds the rules that `BoatUpdatePhysic.md` and `MotoUpdatePhysic-research.md` refer to.

## Remaining differences (retail offset from the function start)

Form 5 fixed two differences of form 4: the stack slot in the cliff loop (now 0x10) and the comparison at 0x1984.

1. 0x1318 to 0x1344: retail places the `_accelerateVelocity` block and the `Stop(); field225 = false` block before the
   block that starts with `GetPosition()` for the driving force (0x1364). Ours places them after it. The blocks have
   frequencies 131, 130 and 131. A simulation of GCC's frequency calculation gives the driving block
   130.5000012, which rounds up. A relative drop of about 1e-8 would give the retail order. In the simulation extra
   fallthrough blocks and the order of predecessors had no effect. Only a change of the branches or loops before it did.
2. Operand order of commutative operations: 0x632 (contact block, x), 0x6cc and 0x6de (cliff loop, both sums),
   0x14bc (`limitSQ / speedSQ * current`, retail has the ratio first), 0x14ea and 0x1530 (`rearImpulse.x` with the
   inverse mass and with the lever arm), 0x1770 (`motion.Y * wall.Y`).
3. Stack slots 0x10 and 0x18 are exchanged from 0x412 on. Slot 0x10 holds `drag.y` in retail and `rearImpulse.y` in ours.

### Cause of point 2

GCC puts the operand with the lower SSA version first when it folds these statements. The `b2Vec2` members get their
versions in the early scalar replacement pass (dump 033t), which takes them from the list of released names. The list
was read from the dumps of form 5. Moving a site by k places in that list gives the retail order for:

- `rearImpulse` (0x14ea, 0x1530): k = -37, -34, -26, -18, -11, 2, 6, 8, 16
- `current` in the limit (0x14bc): k = -10 to -2, 10, 15 and above, and -43 to -36, -33
- `current` in the contact block (0x632): k = -33, -31, -19, -14, -12, -10, -7, 2, 13, 16, 20

A combination such as -11, -9 or -10, and -10 or -7 would fit about ten more names released late in the function and
one or two more vector members created between the sites. This is a calculation and no source change was tested for it.
Moto has the same exchange in its contact block (0x5e2), so the cause is probably shared.

At 0x1770 the version of `motion.Y` must be above that of `wall.Y` while `motion.X` stays below `wall.X`. Retail loads x
before y there, which a whole `b2Vec2` copy would not give.

### Cause of point 3

IRA gives slots in order of the summed reference frequency: `rearImpulse.x` and `.y` 187 each, `drag.x` 228, `drag.y` 161.
Two things would give the retail slots: `drag.y` at 187 or more, or `previousDrift` (93, retail slot 0x10, ours 0x18) at
187 or more, because it is live together with `rearImpulse`. Moto shows the same exchange (0x14 and 0x1c).

## What is settled

- `getMaterial(i + 1)` as an accessor on PhysicAttributes keeps the separate counter in the cliff loop.
- Contacts: two consecutive `b2Clamp(1.0f - dt * grip * 1.5f, 0.0f, 1.0f)`, then `const b2Vec2 current`.
- Drag: `if (!field1a9 || !(speed > 0.5f)) zero; else compute`.
- `if (driver) { if (driver->isCurrentPlayer()) { ... } }` nested. The `&&` form creates a boolean at profile time,
  raises the arm to 50% and changes the layout of the whole drift and tire part.
- `physics && !physics->isBlocked()` with an inline accessor has the opposite effect and is needed for the health blocks.
- Drift thresholds as named locals (`stopLimit`, `skidLimit`, `slideLimit`) keep the retail comparison operands.
- Steering: both arms compute a positive `angle` including `steeringScale`, and `steeringAngle = -angle` follows the join.
- The force below `maximum` is an `if (speed < maximum) force = driveForce; else force = zero;` in the body. The inline
  helper `getForceBelow()` of form 4 gives the same block positions but reverses the comparison.
- The cliff loop builds `push`, copies the velocity to `motion` and calls `SetLinearVelocity(push + motion)`, as in Moto.
- `-stiffness * ...` with `const float stiffness = springStiffness * 1000.0f` keeps the negation separate.
- `wheels[3].spin = wheels[1].spin = 0.0f` chained, and the ground height as one conditional expression.

## Checked against Helicopter::UpdatePhysic

Helicopter form 6 showed three effects: two compares of one local joined with `||` are predicted at 50 percent and tested in reverse
order, a `switch` splits evenly, and a helper with one caller is inlined before the profile. None of them explains the differences
above. Car has no test of one value against two states, and point 1 needs a change of about 1e-8 in a frequency, not another
probability. Points 2 and 3 depend on SSA versions and reference counts, which any edit moves.
No form was compiled for this check, so the last attempt is still open.

Free recheck 2026-12-25 (not counted): `CarUpdatePhysic.cpp` in today's `Car.cpp`: 7004/7012, 1564 differing bytes.

## Round 29 (2026-12-25, r29-w6)

Read again without a compile, so the last attempt is still open (5 of 6). Helicopter::UpdatePhysic became byte-exact in its older unit with
an inline `isOnWater()` test, `SetZero()` in place of a temporary zero vector, and another order of two declarations. All three
move the SSA names, which is the cause of point 2 here. Which of them applies to Car cannot be read from the dumps, and point 1
is not explained by any of them.

## Round 30 (2026-12-25, r30-w5, last attempt, 6 of 6)

Form 6 takes over what made Helicopter::UpdatePhysic exact: `SetZero()` for the zero drag and the zero force, and an inline `isOnWater()` for the
water test. It was compiled in the older unit of `CarUpdatePhysic.cpp`. Both form 5 and form 6 have 7004 of 7012 bytes with today's flags and 119 differing
instruction lines. The only change is in the contact block: form 6 has the
addition at 0x632 to 0x636 right, which form 5 has wrong, but the operands of the product at 0x626 to 0x62a wrong instead. The three points above are open as before, and form 5 stays the saved form.
The SSA names do move with such edits, which confirms the cause of point 2, but not by the distance that is needed.

## Round 31 (2026-12-25, r31-w7): forms 7 to 9, 9 attempts in total

`CarUpdatePhysic.cpp` is now form 7 on today's `tu-car` unit. The counts are differing instruction lines of one script; form 5 merged into
the same unit has 7004 of 7012 bytes and 85 lines.

| Form | Change against form 5 | Size | Lines |
| --- | --- | ---: | ---: |
| 7 | the limit reads `body->GetLinearVelocity()` directly instead of the local `current`; cliff loop `motion + push` | 7004 | 80 |
| 8 | contact block and cliff loop without named locals | 7012 | 115 |
| 9 | limit as in form 7; cliff loop declares `motion` before `push` | 7004 | 85 |

- Form 7 corrects the operand order at 0x14bc, 0x14c4 and 0x14c8. In the contact block the sum at 0x632 is now right, but the product at 0x626 and
  0x62a is exchanged, as in form 6. `motion + push` gives the same bytes as `push + motion`.
- Form 8 has the retail size by accident; more blocks differ. Form 9 loads the velocity before the normal, which retail does not.
- Open: point 1 (0x1318), the slots 0x10 and 0x18, and the operand order at 0x626, 0x6cc, 0x6de, 0x14ea, 0x1530 and 0x1770.

Two ideas from other vehicles were checked without an attempt and do not apply:

- Helicopter became exact in its unit through declarations in front of the unit, which change the declaration numbers. Car is not sensitive to them:
  0 to about 8300 extra declarations in front of the unit all give 7004 bytes and the same 85 lines.
- Boat needed a load of `body` in front of the drag test (`BoatUpdatePhysic.md`, form 13), because its zero drag was compiled as two blocks. In Car the
  retail code has no such load, both tests (0x424, 0x436) branch to one zero block at 0x43c, and our code from 0x41e to 0x43e is already equal.

## Round 32 (2026-12-25, r32-w10): forms 10 to 12, 12 attempts in total

`CarUpdatePhysic.cpp` is now form 10. The counts are differing instruction lines of the script of round 31. The form 7 build gives 80 again.

| Form | Change against form 7 | Size | Lines |
| --- | --- | ---: | ---: |
| 10 | `const bool dragging = field1a9 && speed > 0.5f; if (!dragging)` for the drag condition | 7004 | 70 |
| 11 | The condition as an inline helper: `if (!enabled) return false; return speed > 0.5f;` | 7020 | 232 |
| 12 | The same helper with two early returns and `return true` | 7012 | 110 |

- **Point 1, half solved.** The named bool changes the frequencies in front of 0x1318. In form 10 the `_accelerateVelocity` block has the retail place.
  The `Stop(); field225 = false` block (frequency 130) is still behind the driving block (131). New in form 10: the block at 0x129c
  (frequency 147) and another block of 147 are exchanged. Form 11 has these two right.
- **Point 2.** The contact block (0x626 to 0x636) is completely right in form 10. Open: 0x6cc, 0x6de, 0x14ea, 0x1530 and 0x1770.
- **Point 3, cause confirmed.** The slots are filled first-fit in order of the reference frequency. `drag.y` has 161 and `rearImpulse.y` 187. In form 11 the drag
  arm has frequency 450, `drag.y` has 230, and every use of the slots 0x10 and 0x18 is as in retail. The other lines of form 11 come from the
  drag arm, which now stands inline at 0x43c, because 450 is the limit of the first round of block reordering. Retail has it out of line at 0x1198.
  So the drag arm needs a frequency from about 304 to 449. The threaded bool gives 225 and the helper of form 11 gives 450.
- Form 12 does not reach that range, since early returns in an inline helper leave both tests at 50 percent. Its by-value argument also loads
  `speed` in front of the first test. The size of 7012 is an accident.

Every other function of the unit has the same bytes with form 10 as with form 7.

Next: a drag condition with about 34 to 49 percent for the drag arm, for example one of the two tests above 60 percent.

## Round 33 (r33-w2): forms 13 to 18, 18 attempts in total, parked

The saved source stays form 10. All 432 call targets of form 10 agree with retail's. Every form below replaces only the drag statement of form 10; the counts are lines of the script of this round, by which form 10 has 63.

| Form | Drag condition | Size | Lines |
| --- | --- | ---: | ---: |
| 13 | `!(vehicle && isRolling(vehicle->field1a9, vehicle->speed))` with `vehicle = this` and an inline helper | 7004 | 789 |
| 14 | `bool dragging = false; if (field1a9) dragging = speed > 0.5f;`, then `!vehicle \|\| !dragging` | 7020 | 267 |
| 15 | `bool resting = true; if (field1a9 && speed > 0.5f) resting = false;`, then `!vehicle \|\| resting` | 7020 | 265 |
| 16 | `const bool resting = !field1a9 \|\| !(speed > 0.5f);`, then `!vehicle \|\| resting` | 7012 | 243 |
| 17 | `resting` as in 16, then `s_dragMode == 1 \|\| resting` with a static int that is never written | 7012 | 122 |
| 18 | as 17, and the drag arm works on a local `b2Vec2 motion;` that is assigned to `drag` at the end | 7012 | 108 |

What the dumps of these forms show:

- **The drag arm can now get 324.** This is within the needed range. In form 18 the arm stands out of line at 0x1198 with 50 / 50 on both edges of the speed test, and the block at 0x129c is back at its retail place (open since form 10).
  Three things are needed together:
  1. `resting` as a named bool in the negated form, so the zero arm is the first incoming edge and takes over the old test block.
  2. A test in front of it that is estimated at 72 percent and folded before the first VRP pass. A static int that is never written, compared with a constant other than zero, does this. A null test of `this`
     (85 percent) is folded only in VRP; the jump is then not threaded before `phiopt`, and the bool stays in the code (form 16).
  3. A label at the start of the drag arm. The threaded block has frequency 225 and otherwise merges with the first block of the arm, which then has 225 again (form 17). An inlined
     constructor leaves such a label, also the empty `b2Vec2()`.
- **Form 14 and 15 are the same code**, because `phiopt` turns form 15 into form 14. The remaining edge from the speed test to the drag arm gets 100 percent, so block reordering puts the arm inline at 0x43c.
- **The slots 0x10 and 0x18 are right in forms 14 and 16** (arm 383). In form 18 `motion` and `drag` are not coalesced, and the extra copies cost more than the slots gain.
- A null test in one condition with a call gives a joined bool with 50 percent (form 13).
- C++ gives no estimate for `goto` in this compiler (checked with a separate probe), so a `goto` around the arm does not help.
- **Still open in all forms:** the `Stop(); field225 = false` block (0x1332) and the operand order at 0x6cc, 0x6de, 0x14ea, 0x1530 and 0x1770.
- The helper of Moto (`getRearDrag`, used twice and inlined late) does not fit: Car's second drag, in the water part, tests `length > 0.0f` and not `length != 0.0f`, and has no speed test.

The condition of form 17 is inferred. Retail cannot show it.

```cpp
const bool resting = !field1a9 || !(speed > 0.5f);
if (s_dragMode == 1 || resting) {              // static int s_dragMode = 0;
    drag = b2Vec2(0.0f, 0.0f);
} else {
    b2Vec2 motion;                             // the constructor's label keeps the arm at 324
    ...
```

Next: form 17 with a label at the start of the arm that needs no copy of `drag`, for example a default constructed local that receives only the rear axle's position. If the slots are right there, points 1 and 2 are the only ones left.

## Round 34 (2026-12-25, r34-w5): forms 19 to 24, 24 attempts in total, parked

`CarUpdatePhysic.cpp` is now form 23. It has retail's 7012 bytes without the padding behind the last literal, every block stands at its retail place, and 10 instructions differ. All 432 call
targets agree, and every other function of the unit has the same code as with form 10. The counts below are lines of the script of this round, by which form 10 has 71; padding and
literals are counted too.

| Form | Change | Lines |
| --- | --- | ---: |
| 19 | form 10 with the condition of form 17; the drag arm starts with a default constructed `b2Vec2 rearAxle` that receives only the axle position | 57 |
| 20 | 19, `body` read into a local before the axle position; cliff loop with `push` from an inline conversion and `motion(velocity.x, velocity.y)` | 33 |
| 21 | 20, `drag` declared before `frontImpulse`; `velocity.set(0, 0, 0)` and `previousVelocity.set(0, 0, 0)` | 28 |
| 22 | 21, `force.SetZero()`; the contact count as `if (onGround) ++contacts; else if (height < 0) ++contacts;` | 21 |
| 23 | 21, `force.SetZero()`; `b2Vec2 push;` declared before the test in the cliff loop | 11 |
| 24 | 19 with `drag` first and `body` first, a local `current` in the wall block, `slot` and `push` declared before `surface`, `VehicleWheel& wheel` in the slope loop | 199 |

Solved in this round:

- **Drag arm and slots 0x10 / 0x18** (point 3): forms 19 and 20.
- **`rearImpulse.x` at 0x14ea and 0x1530**: form 21. See the list of names below.
- **`Stop(); field225 = false` at 0x1332** (point 1): forms 22 and 23. GCC's frequency calculation was repeated with its own 32-bit arithmetic; it gives all block frequencies up to rounding of the
  printed probabilities. The block has 130.49999982 and is rounded to 130. Retail's order needs either 131 here or 130 for the driving block. A split of the first block in the cliff loop
  gives 130.50000048. The earlier statement that extra fallthrough blocks have no effect is true for all other places that were tried.
  The `else if` of form 22 gives 130.50000012, but the second arm becomes a set-condition sequence, which retail does not have.

What still differs in form 23:

1. 0x626 and 0x62a: `linearFactor * current.y`, retail has the factor first. `current.y` needs a name above that of `linearFactor` (about 1525) while `current.x` stays below it.
2. 0x6ca and 0x6e0: `push.x` is in slot 8, retail has 0x10. Slots of equal frequency go by register number, and register numbers go down as declaration numbers go up. `push.x` must
   therefore be read in the body itself (as in form 10) and `motion` must be a vector split by `esra`. Then `motion.x` and `motion.y` need names below those of the normal (about 707) for the operand order.
3. 0x68a, 0x68c, 0x698, 0x69a: the start values and steps of the two offsets 208 and 72 in the cliff loop are exchanged. This comes from the label in the middle of the first block: with it the optimizer
   sees the offset 72 first. The label must stand before the product with 208, but not at the start of the block.
4. 0x1770 and 0x1774: `motion.Y * wall.Y`. A local vector for the velocity (form 24) corrects this order, but loads y before x and exchanges the slots 0x10 and 0x14. It is refuted.

### The list of names, exactly

`esra` takes released names in a fixed order. This was read from the dumps of forms 19 to 24, and it predicted the effect of forms 21 and 24 (24 with an error of one):

- First the PHI results, grouped by scalar in declaration order (y before x) and by block inside a group. So `drag`, declared first, moves `rearImpulse` by its six names.
- Then the definitions in dominator order. The arms of the water drag come after the wall block.
- The list starts with the names `forwprop1` releases, from the end of the function to its start: one for each `!flag` test, each `a > b` in a loop condition, each member passed by reference, and three for
  each call of `GetLinearVelocity()`. Behind them come the names `ccp1` releases (71 in form 19), also from the end to the start: one for each address of a local passed by reference, one for each unused
  copy of `this->body`, and four for each `wheels[i].spin += x` in the slope loop.

For point 1 the contact block needs a position 1, 4 or 6 names earlier than in form 23. For points 1 and 2 together the contact block needs (high, low) and, six places behind it,
`motion` needs two names below 707. In form 19 this is true 16 and 21 places behind the present position of the contact block. Form 24 reached 17.

Tools of the round 34 list: the never written static (form 17) and constructor labels were used; late helpers, `case` labels, accessors compared with zero and early returns do not apply to the
remaining points, because all blocks are in place and only names, slots and the order of two induction variables differ.

Next steps: form 23 with one more released name in or before the cliff loop for point 1 (for example one more member passed by reference there). For points 2 and 3 the reference `wheel` of form 24 is not usable
as it stands, because the loop counter of the cliff loop then no longer stays in a register; test `slot` and `wheel` separately.
