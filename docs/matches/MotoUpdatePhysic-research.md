# Moto::UpdatePhysic(float) research

## Update 2026-12-26 (Round 38, r38-w7): matched, 8260 bytes

`_ZN4Moto12UpdatePhysicEf` (0x341c20) is byte-exact in `tu-moto`. Attempts: 6 in this visit, 33 in total. The sections below are the history of the
near misses. The old source file is removed; "saved form" there means form 25.

| Form | Change | Bytes | Lines |
|---|---|---:|---:|
| 28 | Form 25 with the names of "Next", contact tests through `getMaterial()`, `!physics->blocked` read directly, a `bool` handbrake helper | 8262 | 74 |
| 29 | `isBlocked()` again, the two products of the wall test as named values, the handbrake as a `float` and then an `int`, `wall.set()`, less `getDriver()` | 8262 | 22 |
| 30 | Form 29 with plain `driver` in the player's friction test | 8260 | 28 |
| 31 | Form 29 with plain `driver` in the steering and the lean | 8260 | 17 |
| 32 | Form 31 with `getMaterial()` for all normals and `previousVelocity = velocity = Vector3(0, 0, 0)` | 8262 | 29 |
| 33 | Form 32 with a reference for each contact surface and `b2Vec2(force.X, force.Y)` in the wall block | 8260 | 0 |

"Lines" are counted as in Round 37. In forms 28 to 32 the number includes up to 13 lines of literals that only differ before relocation; form 33 is given without them.
The code of forms 30 and 31 differed only in the order of operands.

What solved the last points of Round 37:

- 0x1e4a (the zero of the wall stop, the only size difference): a tie in the register allocator. The zero stored in the stop block and the zero of the wheel loop
  had the same weighted frequency (5), and a tie goes to the higher allocno number. The loop block had a frequency of 48; it needs 50 or more. The test
  `a.dotProduct(w) < 0 || b.dotProduct(w) < 0` with inline calls stores its result in a `bool`, which is estimated at 50 percent. With the two products
  in named values there is no `bool`, the arm gets 75 percent, and the loop zero is served first.
- 0x1cde (the inverted branch): GCC threads the test of an inline helper over several passes. A `bool` or an `int` result becomes a plain comparison in `phiopt1`, and the threaded branch
  then has 100 percent. A `float` result that is converted to `int` is not touched by `phiopt1`. `vrp1` threads the outer zero and `dom1` the inner values, and the branch
  keeps the 28 percent of `controlMode == 1`. The helper is inferred.
- 0x1092 (`physics` and the static exchanged): PRE inserts loads in the order of their value numbers. The address of the material has to come from inside an inline call (`getMaterial()`).
- Operand order: `esra` takes the names that `ccp1` and `forwprop1` released, in a fixed order. A sum or product of two names prints the lower name first, and the library call gets the operands in
  that printed order. This corrects the rule in "Rules for the names" below. The second contact block takes its names before the first one.

Names released by some statements, measured from the dumps (early: before the limit of the speed, late: between the wall test and the contacts):

| Statement | Early | Late | New scalars |
|---|---:|---:|---:|
| `getDriver()` | 1 | 0 | 0 |
| `getMaterial(i)` for a normal | 0 | 2 | 0 |
| `getMaterial(i)` directly in a condition | 1 | 2 | 0 |
| the same through a reference local | 0 | 2 | 0 |
| `a = b = Vector3(0, 0, 0)` for two members | 2 | 2 | 3 |
| `b2Vec2(x, y)` as an argument | 0 | 1 | 2 |
| `wall = v` in place of `wall.set(v)` | 0 | 1 | 0 |

Inferred parts, all marked in the source: `getHandbrakeAmount()` and `getHandbrake()`, `getWheel()`, `getDrag()`, the empty `rearWheel`, and the two named products of the wall test. The choice between `driver` and `getDriver()`
and between `material[i]` and `getMaterial(i)` leaves no code of its own; it is only supported by the operand order.

# History: near miss

- Symbol: `_ZN4Moto12UpdatePhysicEf`, retail 0x341c20 (Thumb), 8260 bytes.
- Source: `MotoUpdatePhysic.cpp`, the complete `tu-moto` unit with form 25 (see Round 37). It is not selected in the unit.
- Result of form 25: 8262 bytes, 39 differing lines, the same number of instructions as retail (3489). Form 15: 8248 bytes, 236 lines (see Round 35). Result of form 3: 8240 bytes. A diff of the disassembly, with relocation targets resolved, gives a ratio of 0.8838
  (3015 of 3407 retail instructions line up with exactly equal operands).
- Attempts: 27 (see Rounds 33 to 37). First five: Sizes and exact ratios: 8240 / 0.8754, 8240 / 0.8747, 8240 / 0.8838. Forms 4 and 5 were measured
  with another script, by which form 3 has 0.8687: form 4 has 8232 bytes and 0.8698, form 5 has 8240 bytes and 0.8670.
  Neither is a real improvement, so form 3 is kept.
- With the added types every selected function of `tu-moto` still matched at object level. No linked check was made.

The general rules are in `CarUpdatePhysic-research.md`. The function has no WCH counterpart for the burnout, wheelie and
stoppie parts; these were written from the retail listing. Field names are provisional.

## Remaining differences (retail offset from the function start)

1. Retail places the burnout block (0xcd8, with the revolute joint) and the friction arm of other drivers (0xdb4)
   after the achievement and jump code. Ours places them before the wheelie part (0x7a6 in retail). This is the largest loss.
   The dump of the block reordering pass (193r) shows the reason. Round 1 takes only blocks with frequency 450 or more.
   It stops after the `isCurrentPlayer()` test of the friction, because both ways on to the player's friction arm (586)
   lead through small blocks of frequency 314 (reload of `driver`) and 272 (`driver` is null). Everything after that is
   left to round 2, which starts with the burnout (382) and the other drivers' arm (314). If round 1 reached the
   player's arm, it would go on through the steering part, and the burnout, the zero arm of the drag and the other
   drivers' arm would follow later, as in retail. That needs a frequency of at least 450 for one of the two small
   blocks, for example a probability of 72% instead of 50% for `isCurrentPlayer()`. No source form that gives this is
   known. Car has the same condition but no reload of `driver`, so its round 1 does not stop.
   Form 3 moved the rider animations to an inline helper and form 4 to a static function. GCC inlines both before the
   profile, so the first `if (driver)` stays at 85%.
2. 0x450: retail has the `drag *= dragFactor / length` block inline, ours far away. The two ways to write the drag
   condition gave the same layout. Form 4 computed the condition as a named `bool` first. This gives the arm frequency
   450 in the profile, but the jump is threaded later and the final layout and stack slots do not change.
3. 0x1504 and 0x15c2: the clamps of the rider's lean. Retail keeps the limits and `-lean` in memory and selects a
   pointer; the `?:` on `min_`/`max_` references comes close, but the frame is 8 bytes too small (0x134, retail 0x13c).
   In retail each arm chooses the address of zero, the value or one with two direct comparisons, and both arms share one
   load through the pointer. Form 4 used a helper `value < low ? low : value < high ? value : high` that returns a
   reference. GCC replaced all pointers by values (frame 0x11c). Form 5 bound the conditional expression to a
   `const float&`, which copies the value to a temporary and leaves the code nearly as in form 3.
4. 0x35e, 0x424: exchanged stack slots 0x14 and 0x1c (`drag.y` and `rearImpulse.y`), the same effect as in Car.
5. Positions of the `getBurnoutAnimation` and animation 156 blocks (0x116c, 0x164a), probably a consequence of 1.

## What is settled

- The drift of the bike starts at 0.25f without flag 2 (Car uses 0.5f), with one threshold of `skidThreshold * 175000.0f`.
- `threshold > measure` and a named `slideLimit` give the retail comparison operands.
- The burnout force is `dt * 5000.0f` along the second body axis after `vector2d::rotateBy(+-90 * turnAmount)`.
- The trail restart tests only the rear wheel, unlike Car and Boat.

## Checked against Helicopter::UpdatePhysic

Helicopter form 6 showed three effects: two compares of one local joined with `||` are predicted at 50 percent and tested in reverse
order, a `switch` splits evenly, and a helper with one caller is inlined before the profile. None of them explains the differences
above. Point 1 needs a probability of 72 percent for `isCurrentPlayer()` (or for its counterpart), which is a call result and
already has 50 percent, and points 3 and 4 are about pointers and stack slots.
No form was compiled for this check, so the last attempt is still open.

## Round 21 (r21-d21)

Read again without a compile. The five differences above are not all explained, so the last attempt is still open (5 of 6).

Free recheck 2026-12-25 (not counted): `MotoUpdatePhysic.cpp` in today's `Moto.cpp`: 8240/8260, 5603 differing bytes.

## Round 31 (2026-12-25, r31-w7): nothing compiled as a form, still 5 attempts

Two ideas from other vehicles were checked against the listing and do not apply:

- Helicopter became exact through declarations in front of the unit, which change the declaration numbers. With form 3 in its older unit, 0 to about 8300 extra
  declarations all give 8240 bytes and the same 756 differing lines.
- Boat needed a load of `body` in front of the drag test (`BoatUpdatePhysic.md`, form 13), because its zero drag was compiled as two blocks. In Moto the
  retail code loads `body` only in the computing arm (0x39c), and both tests (0x382, 0x398) branch to one zero block at 0xcce. Ours has one zero block as
  well (0x85c in our listing). Its position follows from point 1.

`MotoUpdatePhysic.cpp` does not compile when it is merged into today's `Moto.cpp`: some declarations are doubled, and `WheelInfo` fields at 0x24, 0x28, 0x38 and 0x3c and
`Character::currentAnimation` are missing. That merge comes first in a next visit.

## Round 32 (2026-12-25, r32-w6): source merged, no attempt used, still 5

`MotoUpdatePhysic.cpp` is now form 3 merged by hand into today's `Moto.cpp` (commit 19a35b03). It compiles, `UpdatePhysic` has the same size and difference as before
(8240 of 8260 bytes, 5603 bytes differ by position), and the 40 other code selections of `tu-moto` are unchanged at object level. The wheel fields now have names
(`groundHeight`, `height`, `previousHeight`, `load`, `suspension`, `springVelocity`), `unknown3d4` is `speed` and the temporary `rotateRight90` stand-in is gone.

Point 1 was worked out again on the new build. The reload of `driver` in front of the player's friction arm has frequency 314 and needs 450 of 900. The `driver`
test gives 69.8% (pointer 85% with the call estimate 29%). A call in the other drivers' arm would give 71% for the player and so a frequency of about 446, just too low.
Only a comparison with a constant other than zero (72%) would be enough (452), and GCC folds that for a `bool`. A second test of the same condition
(which solved `CarSounds::UpdateOnEngineSounds`) does not raise this branch either. No form was compiled.

## Round 33 (2026-12-25, r33-w5): forms 6 to 11, 11 attempts in total

`MotoUpdatePhysic.cpp` now holds form 7. The count below is the number of differing lines in a side by side disassembly
with branch targets left out (form 3 has 756).

| Form | Change | Bytes | Differing lines |
|---|---|---|---|
| 6 | The burnout test, the reset of `unknown450` and the drag test as named `bool` locals | 8248 | 342 |
| 7 | `wantsBurnout()` and `isRolling()` as inline helpers, the reset still as a `bool`, `anchor` as a local, `grip` before `weight`, `limit()` for the lean | 8264 | 342 |
| 8 | Form 7 with `if (engineOn) return speed > 0.5f; return false;`, the handbrake test `(flags & 2) && controlMode == 1` as an inline helper at all four places, `limit()` inside the expression | 8236 | 411 |
| 9 | Form 7 with `getRearDrag(float factor)` for the drag and the burnout resistance, and `getLeanForce(acceleration, lean)` | 8308 | 583 |
| 10 | Form 9 with `const float& factor` and an `else` around the drag | 8308 | 525 |
| 11 | Form 10 with `if (!(engineOn && speed > 0.5f))` and without `getLeanForce` | 8300 | 523 |

Most of the differing lines of form 7 are stack slots that are 4 too high, because `drag.x` is in fp instead of slot 0x10.

### Causes that are now settled

- **Point 1 above was a wrong lead.** The `isCurrentPlayer()` test does not need 72 percent. Retail places every block from the reset
  test on in round 2 of the block reordering. For that, both ways out of the burnout test need a frequency below 450. The joined
  condition (forms 6 and 7) gives this, and the burnout, the friction arm and the zero drag then stand where retail has them.
- The burnout object: `anchor` must be a named `b2Vec2` before `Initialize`. 0xd0a to 0xda6 is then equal.
- The lean limits: `limit()` returns a reference to the value or to a limit, bound to `const float& effort`. Frame 0x13c and all slots of
  the limits are as in retail. `limit()` inside the expression (form 8) loses the memory temporaries (frame 0x124).
- `const float change = lean - m_x444; m_x444 = lean;` before the product gives the retail order of 0x15a4.
- **The drag arm.** With form 11 everything from 0x37a to 0x5d4 is equal apart from the choice of sb or fp, and `drag.x` and `drag.y` get their retail slots
  0x10 and 0x14. The helper is used twice, so it is inlined after the profile and keeps its early return predictions. Each `return` is
  predicted at 39 percent, so the drag arm has 335 and the scaling 204:

```cpp
// Inferred.
inline b2Vec2 Moto::getRearDrag(const float& factor) const
{
    if (!(engineOn && speed > 0.5f))
        return b2Vec2(0.0f, 0.0f);
    b2Vec2 drag = body->GetLinearVelocityFromWorldPoint(
        b2Vec2(wheels[1].wheelPosition.X / 100.0f, wheels[1].wheelPosition.Y / 100.0f));
    const float length = drag.Length();
    if (length == 0.0f)
        return drag;
    drag *= factor / length;
    return drag;
}
```

  `!engineOn ||` compiles to an exclusive or in such a helper, and a by-value factor is loaded before the test.
  The frequency 335 also lies in the range of 304 to 449 that `CarUpdatePhysic-research.md` asks for.

### Open

1. Form 11 exchanges sb and fp (`dt` and a loop value), keeps one more value in memory and so changes the registers of the wheel loop at 0x820. Form 7 has
   the wheel loop right. The difference is the helper or its second use in the burnout (0x1998).
2. 0x14ee and 0x1544: retail keeps `m_x428` in sl across the limits and has the product as first operand. Form 7 loads the field again,
   `getLeanForce` keeps it but exchanges the operands and the slots of the two arms.
3. 0x1432 and 0x1502: retail has the `m_x444` arm out of line and the `-lean` arm inline.
4. 0x1266, 0x12d6 and 0x12f0: for the rear skid node retail does not hoist the load of `driftAmount`, and the `controlMode == 1` test stands at 0x1cda.
   Partial redundancy elimination hoists the load only if one edge that already has the value has a frequency of 10 or more. Ours has 11 (from the
   `speed >= skidSpeed` test). The simulator puts the `controlMode` test at 0x1cda if it has less than 45 percent. Form 8 does neither.
5. The operand order of the sums at 0x5d6, 0x1054, 0x1078 and 0x1092 follows the SSA numbers and changes with the forms.

The simulator `bbro.py` mapped blocks wrongly in this function: the pass numbers blocks in insn chain order. With that corrected it gives the
real order of Moto and Boat. The earlier simulated numbers in this note should not be used.

Tools checked: joined conditions and late inlined helpers (used above), SSA name reuse (point 5, no form found), and profile probabilities (points 1 to 4).

## Round 34 (2026-12-25, r34-w3): forms 12 and 13, 13 attempts in total

`MotoUpdatePhysic.cpp` now holds form 13. Lines are counted here by a sequence alignment of the two listings, so they are not
comparable with the table of Round 33; form 7 is given in both.

| Form | Change | Bytes | Differing lines |
|---|---|---|---|
| 7 | rebuilt unchanged with dumps | 8264 | 373 |
| 12 | Form 7 with `getRearDrag(const float&)` for the drag and the burnout resistance, and the spellings of the matched Boat (`force` with `SetZero()`, a second `GetLinearVelocity()`, `set()`) | 8300 | 544 |
| 13 | Form 7 with Boat's drag statement `if (!engineOn \|\| !(speed > 0.5f)) drag.SetZero(); else { ... }` and the same spellings | 8280 | 287 |

All 505 call targets of form 7 agree with retail.

### Cause of "Open 1"

Read from the dumps of forms 7, 12 and 13. The wheel loop stores `wheel->groundHeight`, clamps `wheel->height` and later tests
`wheel->groundHeight + 1.0f`. Retail and form 7 load the field again for the test. Form 12 keeps the stored value in a register,
which moves `dt` from sb to fp and changes the registers of the loop.

- The lookup in PRE walks back over stores with the same base pointer and stops at any other store. In form 7 the store of
  `-suspensionDown` to the temporary of `clamp` is such a store, so the load stays.
- In form 12 the helper is inlined after the early scalar replacement. `drag` and `resistance` are then split by the late pass
  (073t.sra), which rebuilds the alias information. The temporary no longer has its address taken and becomes a register, and the walk reaches
  the store of `groundHeight`.
- Every helper that returns a `b2Vec2` and is inlined after the profile has this effect. Retail loads the field again, so such a helper is
  unlikely in retail, although it gives the right block frequencies for the drag.

### Differences left in form 13

1. The scaling `drag *= dragFactor / length` stands at 0x115a, retail 0x450. Its block has frequency 112 of 900. The second round of
   the block reordering takes blocks from 180 on. `drag.x` has slot 0x10 as in retail, `drag.y` 0x1c instead of 0x14.
2. The lean part (0x13d6 to 0x15ec), the skid node (0x1266, 0x12d6) and the operand order of the sums (0x5d6, 0x1054): Open 2 to 5
   of Round 33 are unchanged.

### Next

A drag condition that gives the arm 360 to 449 of 900 without a late inlined helper that returns a `b2Vec2`. The compare of `engineOn` must stay plain;
`if (!engineOn) return false;` in a helper compiles to an exclusive or. Then the lean part, where the `m_x444` arm must be the unlikely one.

Tools checked: helpers inlined after the profile (excluded above), probabilities (the named range), SSA name order (point 2, no form found), and
the spellings of the matched Boat (used in form 13).

## Round 35 (2026-12-25, r35-w1): forms 14 to 17, 17 attempts in total

`MotoUpdatePhysic.cpp` now holds form 15. Lines are counted by the round's own alignment script (forms 13 to 17 are comparable with each
other, not with the older tables). Form 13 was rebuilt unchanged with dumps. All 505 call targets of forms 15 and 17 agree with retail.

| Form | Change | Bytes | Differing lines |
|---|---|---|---|
| 13 | rebuilt unchanged | 8280 | 296 |
| 14 | `resting` and `leaning` as named `bool`, `isEngineKept()` and `isHandbraking()` as inline tests, `GetLinearVelocity()` by value, `inertia` | 8292 | not comparable: the blocks move (1156 by displacement) |
| 15 | Form 14 with nested tests for `isEngineKept()`, without `isHandbraking()`, `const float change` before the product, and a local `rearWheel` in the drag arm | 8248 | 236 |
| 16 | Form 15 with `s_dragMarker \|\| resting` (a static null pointer that is never written), for the burnout resistance too | 8272 | 176 |
| 17 | Form 15 with `!s_dragMarker \|\| resting` (a static pointer to an object) and `isCliff()` from Car | 8264 | 301 |

Forms 16 and 17 use an invented static only to move a branch estimate. Retail shows no trace of one. They were tests of the cause below, they did not
lead to a match, and they are not saved, although form 16 has fewer differing lines than form 15.

### Settled in this round

- The lean part (0x1362 to 0x15ec) is right with `leaning`, `change` and `inertia` (Open 2 and 3 of Round 33).
- The block layout of form 15 equals retail everywhere except for the rear skid test, by the simulator and the listing.
  The drag scaling at 0x450 is inline: the constructor label of `rearWheel` keeps the threaded arm at 450.

### Left in form 15

1. `drag.x` gets fp instead of slot 0x10. This moves nearly all other stack slots by 4 and causes most of the 236 lines. The allocator (178r) gives it fp when
   its priority is not below that of the pseudo that should have fp (90):

   | Form | Arm / scaling | Cost of `drag.x` | Priority | Result |
   |---|---|---|---|---|
   | 15 | 450 / 225 | 2200 | 95 | fp |
   | 17 | 382 / 191 | 2080 | 94 | fp |
   | 13 | 225 / 112 | 1824 | 79 | slot |
   | 16 | 67 / 33 | 1568 | 71 | slot |

   The scaling needs about 180 to stay inline. With equal chances for `length != 0` the arm then has 360 or more, and the cost stays too high. So the range
   "360 to 449" given under Round 34 is **not sufficient**. Either the scaling has more than half of the arm (as 335 / 204 in form 11), or
   `drag.x` has fewer uses in retail.
2. The rear skid test (0x1266, 0x12d6, 0x1cda). Retail's layout needs a probability of less than 50 percent from `flags & 2` to `controlMode == 1`, with
   a frequency of 9 or 10 for the `controlMode` block, and the edge from the speed test below 10. A helper
   `if (flags & 2) return controlMode == 1; return false;` that is inlined after the profile would give 39 percent and 10 by calculation. An unrelated
   test file showed that small helpers of this kind are inlined before the profile and then lose the prediction, also with `const int&`
   parameters and two uses. No natural form for a late one is known.
3. Operand order at 0x5d6 and 0x5e2 (`current` first in retail) and 0x1054, 0x1092. `current` needs an SSA name below that of `linearFactor`. The list of
   released names is used up about 30 places before `current` in form 15. `isCliff()` alone does not change this.
4. 0x1e4a: retail keeps the zero of the wall stop in r4, ours in r1 with a copy.

### Next

Look for a drag statement whose scaling has more than half of the arm's frequency, or with fewer uses of `drag.x`, and calculate its cost before compiling.
Only then continue with points 2 and 3; both need a source change that is still unknown.

Tools checked: threaded `bool` conditions (used), constructor labels (used), late inlined helpers (point 2), a never written static (forms 16 and 17),
names released early (point 3), `controlMode` helpers at all places (form 14, worse).

## Round 36 (2026-12-25, r36-w4): forms 18 to 21, 21 attempts in total

Form 15 was rebuilt unchanged with dumps (8248 of 8260 bytes, 236 differing lines, all 505 call targets agree with retail) and stays the saved form.
No other form has fewer lines without an invented static. Lines are comparable with the table of Round 35.

| Form | Change to form 15 | Bytes | Lines | Priority of `drag.x` |
|---|---|---:|---:|---|
| 18 | `standing` and `getHandbrake()` (below); `else if (this)` for the drag arm | 8280 | 307 | 94, fp |
| 19 | `standing` and `getHandbrake()`; `!s_dragMarker \|\| resting` (a static pointer to an object) for the drag | 8276 | 303 | 94, fp |
| 20 | only `standing` and `getHandbrake()` | 8260 | 252 | 95, fp |
| 21 | Form 20 with `getMaterial()`, `isOnWater()` and `isCliff()` in place of all direct uses of `material` | 8260 | 258 | 95, fp |

`standing` is `const bool standing = !engineOn || !(speed > 0.5f);` for the burnout resistance. `getHandbrake()` is an inferred inline member
`if (flags & 2) return controlMode == 1; return 0;` that returns an `int`; the rear skid test uses `getHandbrake() > 0`.

### Settled in this round

- Point 2 of Round 35: with `getHandbrake() > 0` at the rear test only, the blocks around 0x1266, 0x12d6 and 0x12f0 are as in retail. The helper is
  inferred. At 0x1cde the branch is still inverted. With `standing` the zero block of the resistance (0x1e16) has the right place;
  retail has the literal of the next block after the branch, ours before it.
- Form 20 has the retail size, but only by accident. It has more differing lines than form 15, although more blocks are in place, because more stack slots are displaced by 4. If the stack offsets are
  ignored, the counts are 92 for form 15 and 110 for form 20. Take the two changes over once `drag.x` is right.
- The frequency of the zero arm of the drag is bounded too. By the block order simulator retail's order needs 412 to 451 for it. Form 19 has 518, which moves the zero arm in
  front of 0xca8 and the contact block at 0x1030 behind 0x1092. Every condition that lowers the arm (450) raises the zero arm, so the range
  "360 to 419" that the cost alone allows is **excluded**, and with it every extra test in front of the drag, static or not.

### What `drag.x` needs

The allocator divides the cost by the number of remaining conflicts. With A, S and Z for the frequencies of the arm, the scaling and the zero arm
divided by 10, the cost of `drag.x` is `8 * (3A + 2S + 2Z + 6)`. The second Z comes from the first CSE pass, which turns `drag.y = 0.0f` into `drag.y = drag.x`.
In form 15 this is 2200. With 24 conflicts that is 91, and `normal.Z` has 90, so `normal.Z` is given up first and `drag.x` gets fp. One of these is missing:

1. a probability of 40 to 43 percent for `length != 0.0f` with the arm at 450 (S 18 or 19). An early return gives 39 percent, which is 175 and below the
   180 that keeps the scaling inline;
2. one more pseudo that conflicts with `drag.x` but not with `normal.Z` (2200 / 25 = 88);
3. a zero for `drag.x` and `drag.y` that is a pseudo of its own (cost 1840, priority below 80). Retail's `movs r7, #0` and two stores at 0xcce fit that as well.

No natural source for any of the three is known.

### Operand order of the sums (0x5d6, 0x1054, 0x1092)

Form 21 changes the released names as calculated, but not far enough: `current` gets 1830 and 1831 and `linearFactor` has 1560. Retail's order fits
if about 25 more names are released after the contact block than in form 21 (read from the list, not compiled). This is worth an attempt only after `drag.x` is right.

### Next

Find a source for one of the three conditions above, and calculate the priority before compiling. Then add `standing` and `getHandbrake()`, and last the names.

Tools checked: `this` test and static for the arm (forms 18 and 19, zero arm too large; both give the same arm, 382), early returns (39 percent, scaling not inline by calculation), a late inlined helper that returns
a `b2Vec2` (excluded in Round 34), constructor labels (used; no constructor stands between the calculation of `drag.x` and its uses), accessors (form 21, names only).

## Round 37 (2026-12-26, r37-w4): forms 22 to 27, 27 attempts in total

`drag.x` is solved: it has stack slot 0x10, and all other stack slots are as in retail. The saved form is 25. Lines are comparable with the tables above.

| Form | Change | Bytes | Lines |
|---|---|---:|---:|
| 22 | Form 15 with `getRearDrag(bool, const float&, float& x, float& y)` for the drag and the burnout resistance, `standing`, `getHandbrake() > 0` | 8286 | 687 |
| 23 | The test outside; `getDrag(float, float, const float&, float&, float&)` with its `return` last | 8270 | 229 |
| 24 | `static void getDrag(b2Body*, float, float, const float&, float& x, float& y)` with an explicit `return` in the scaling block; `rearWheel = b2Vec2(...)` | 8254 | 278 |
| 25 | Form 24 with `dragY` declared before `dragX`, and `y` before `x` (saved) | 8262 | 39 |
| 26 | Form 25 with the changes for the names listed below, `getHandbrake()` as one `&&` test, and a local `stop` for the zero velocity | 8254 | 260 |
| 27 | Form 26 with the `getHandbrake()` of form 25, no `stop`, nested contact tests, references for the wheelie test | 8270 | 38 |

Form 27 has one line less than form 25, but it is 10 bytes too long, because the wheel references change the wheelie test. It also has more inferred code. So form 25 is kept.

### Settled in this round

- Condition 1 of Round 36 was the right one, but its limit was wrong. The block order simulator keeps the scaling inline from 35 percent (157), not from 180. A helper that
  is inlined after the profile, with an explicit `return` in the scaling block, gives 39 percent (175) and leaves both arms at 450.
- The helper must return the two numbers through references. A returned `b2Vec2` is split too late (Round 34).
- The call must not be in the first block of the arm, or the call estimate lowers the arm to 29 percent. The constructor label of `rearWheel` separates them.
- The helper, the declaration order and `rearWheel` are inferred. The helper and `rearWheel` are marked in the source.
- `playAnimation` returns `bool` (confirmed by the matched `Character.cpp`). With that declaration 0x166e is as in retail (forms 26 and 27).
- `body->ApplyForce(driveForce, rearPoint)` in the wall block, and `force.x -= dragX; force.y -= dragY;` before the last `ApplyForce`, fit the names better than the temporaries.
- In form 27 the operand order is right at 0x5d6, 0x5e2, 0x1078 to 0x108a and 0x1d78 to 0x1d84.

### Left

1. Operand order. Form 25: 0x5d6, 0x5e2, 0x1054, 0x1078 to 0x108a, 0x1d78 to 0x1d84. Form 27: only the first contact block (0x1046 and 0x1054). See "Next".
2. 0x1092: retail loads `physics` into r2 and the static into r3, ours the other way round. Not analysed.
3. 0x1cde: the branch of the rear skid test is inverted, because the probability of `controlMode == 1` is 100 percent after threading. Any value below 100 percent is enough, but the
   block of the speed test must stay at 11 or below. The direct `&&` test gives it 22 (form 26), because an empty block with 22 is merged into it.
   This corrects point 2 of Round 35: the limit is not 50 percent.
4. 0x1e4a: the zero of the wall stop is r4 in retail and r1 with a copy (2 bytes) here. The store zero and the hoisted zero of the loop are two pseudos. The first has cost 40 in the
   allocator and the second 8 outside the loop, so the first is served first and takes r1. Retail fits if the order is reversed or if there is only one pseudo.
   A local `b2Vec2 stop` with `SetZero()` does not change it (form 26). No source is known.

### Rules for the names

- An `if` with `&&` around a call of an inline function stores its result in a `bool` first. The estimate of the arm becomes 50 percent. This moved the wheelie test in form 26.
  For one call in a nested `if` the comparison keeps its 28 percent. One more name is released.
- Each `getDriver()` releases one name. Each `getWheel(i)` releases one early name and two late ones.
- For a sum of two names the library call gets the operands in the printed order only if the name of the motion is above the name of the result. Otherwise they are exchanged.
  This was read from the eight sums of the two contact blocks in forms 25 and 27.

### Next

Calculated with the name lists of form 27 (no violation), not compiled. Take form 25 and

- declare `virtual bool playAnimation(...)`;
- use `driveForce` in the wall block and `force.x -= dragX; force.y -= dragY;`, but keep `wall = physics->material->normal;`;
- write both contact tests as `if (physics->isCliff(physics->material[1])) { if (wheels[0].skidding) {` (and 2, 1), with `isCliff()` as in `Car.cpp`;
- use `getDriver() && getDriver()->isCurrentPlayer()` for the steering, and plain `driver` for the wheelie weakening;
- use `getWheel(0).wheelPosition - getWheel(1).wheelPosition` for `axis`, and direct `wheels[...]` in the wheelie test.

This leaves points 2 to 4. Point 4 is the only one that changes the size, so it needs a source before the function can match.

Tools checked: late helpers and explicit `return` (used), constructor labels (used), names (above), block order simulator (points 1 and 3), allocator priorities (point 4).
