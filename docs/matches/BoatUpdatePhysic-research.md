# Boat::UpdatePhysic(float) research

## Update 2026-12-25 (r32-w5): matched, 6280 bytes

`_ZN4Boat12UpdatePhysicEf` (0x337f40) is byte-exact in `tu-boat`. Attempts: 2 in this visit, 15 in total.

| Form | Change against form 13 | Size | Differing bytes |
| --- | --- | ---: | ---: |
| 14 | `SetZero()` for the zero drag and force, `set(0, 0, 0)` for both velocities, `normal *= weight` | 6272 | the four sums and products are right, `normal` is read again from memory |
| 15 | as 14, but `normal = normal * weight` again, and the limited velocity reads `body->GetLinearVelocity()` instead of `current` | 6280 | 0 |

The cause named for form 13 was right, and the distance of 11 names was exact. `esra` takes a released name for every scalar it creates. It names the
PHI results first, then the definitions in dominator order. The arms of the first drag come last in that order, so `SetZero()` there does not count.
The 11 names come from:

- `force.SetZero()`: no temporary vector, 2 names fewer.
- `velocity.set(...)` and `previousVelocity.set(...)`: no temporary vectors, 6 names fewer.
- One more call of `GetLinearVelocity()`: its inlined reference leaves three copies that `forwprop1` releases, 3 names more on the stack.

`current` in the contact block then gets names below the one of `linearFactor`, and `motion` in the cliff loop names below those of `push`.
Other sources with the same count would give the same bytes, so these spellings and the pointer `hull` are inferred.

The older notes follow. The file `BoatUpdatePhysic.cpp` they mention was removed after the match.

## Update 2026-12-25 (r31-w8): form 13, 6280 of 6280 bytes, 12 differing

`BoatUpdatePhysic.cpp` now holds form 13. All blocks are at retail's places. Attempts: 6 in this visit, 13 in total. Parked at the limit of the visit.

| Form | Change | Size | Differing bytes |
| --- | --- | ---: | ---: |
| 8 | form 7 with the matrix part of `b2Math.h` in front, as in Helicopter | 6296 | 3730 (form 7: 3775) |
| 9 | 8 with `glitch::core::clamp(1.2f, 0.01f, 2.0f)` in the player's friction arm | 6272 | 4291 |
| 10 | 8 with `const bool otherDriver = driver && !driver->isCurrentPlayer();` | 6296 | 3730, same code as 8 |
| 11 | 8 with `playerDriven = driver ? driver->isCurrentPlayer() : true`, `if (!playerDriven)` | 6320 | 4080 |
| 12 | 11 with the arms exchanged, `if (playerDriven)` | 6312 | 4096 |
| 13 | 8 with `b2Body* const hull = body;` in front of the drag test, used in the computing arm | 6280 | 12 |

### Cause of the block positions (confirmed by form 13)

The probability of `isCurrentPlayer()` was not the cause. The 72 percent of the text below is not needed: 50 percent is right.
The zero drag was compiled as two blocks, because partial redundancy elimination put a load of `body` on the edge from the speed test but not on the
edge from the `field1a9` test. With a load of `body` in front of the test, both edges have the value, the two zero blocks are equal and
are merged, and the merged block has frequency 675 instead of 450. The block order then follows. Retail shows the load: `ldr r5, [r4, r6]` at 0x492,
before the test of `field1a9`, on the path after the call. The pointer `hull` is inferred; the real source may use another expression that reads `body` there.
The same drag statement is in Car and Moto, so this should be tried there first.

### What is left (12 bytes, operand order only)

- 0x868 and 0x874: `linearFactor * current`, retail has the velocity first.
- 0x918 to 0x92c: `push + motion`, retail has the motion first.

GCC puts the operand with the lower SSA version first. Now `linearFactor` is 1397 and `current.x/.y` are 1562/1564, `push.x/.y` are 565/566 and
`motion.x/.y` 1554/1330. The names of `current` and `motion` come from scalar replacement (`esra`), which takes released names from a stack.
`ccp1` pushes 64 names, mostly addresses of locals such as `&force`, and `forwprop1` pushes the negated bools on top.
In the stack of form 13 (index 0 is the first name `ccp1` removes) `current.y/.x` get entries 34 and 33, and `motion.y/.x` get 28 and 27.
The order of retail needs `current` below 1397 and `motion` below 565 at the same time. With the present stack that is true only if the
position is 11 entries higher: 45/44 (673, 674) and 39/38 (545, 532). So about eleven fewer names must be taken before the contact block, or eleven more
released on top.

Next step: `SetZero()` for the zero drag and the zero force (as in Helicopter form 12), which removes temporaries and their scalars. Read the count from
`-fdump-tree-ccp1-details` and `-fdump-tree-esra`. This was not compiled.

The older notes follow.

## Update 2026-12-25: form 7 and the cause of the block positions

`BoatUpdatePhysic.cpp` now holds form 7: 6296 bytes against 6280, 2421 instructions line up (form 6: 2409, by the same script,
which counts literal offsets as differences). Attempts: 1 this visit, 7 in total. The text below describes form 6.

Form 7 combines three changes that Helicopter and Car had shown:

- A local copy of `propellerState`, `state == 1 || state == 3`, and the inline helper `getPropellerRatio(float&)` with a `switch`.
  The propeller block has the retail operand order and position.
- `if (speed < maximum) force = driveForce; else force = b2Vec2(0.0f, 0.0f);` in the body.
- `SetLinearVelocity(push + motion)` in the cliff loop. The stack slot is 0x10 as in retail. The operands of both sums are still exchanged.

### Cause of point 1 (block positions)

The four groups have a common cause, read from the dump of the block reordering pass (193r). Retail continues after the
`isCurrentPlayer()` test (0x3f2) with the friction arm of other drivers (0x3fc), the test of `field1a9`, the zero arm of the
drag and the code after it. The player's arm (0x6e0) comes later and has its own copy of the `field1a9` test. In our build it is
the other way round: the arm of other drivers has frequency 314 of 900, below the 450 that round 1 requires, and the
player's arm has 586.

Retail therefore needs at least 450 for the arm of other drivers. With 628 for `driver != 0` the test
`!driver->isCurrentPlayer()` has to be predicted at 72 percent or more, not at 50. `MotoUpdatePhysic-research.md` reaches the same number for
its friction. A call that is still not inlined at profile time and stands only in the player's arm would give 71 percent on that
test and would also raise `driver != 0` to 85 percent, about 543 in total. This is a calculation; no source for such a call is known
and nothing was compiled for it. A result here should apply to Moto as well.

Other open points: the operand order in the contact block (0x868, 0x874), in the cliff loop (0x918, 0x91e, 0x92a), and the load at 0x1036.

- Symbol: `_ZN4Boat12UpdatePhysicEf`, retail 0x337f40 (Thumb), 6280 bytes.
- Source: `BoatUpdatePhysic.cpp`, the complete `tu-boat` unit with form 6. It is not selected in the unit.
- Result: 6296 bytes. A diff of the disassembly, with relocation targets resolved, gives a ratio of 0.9130
  (2398 of 2624 retail instructions line up with exactly equal operands).
- Attempts: 6 of 6, the limit. Sizes and exact ratios: 6352 / 0.602, 6356 / 0.652, 6304 / 0.885, 6336 / 0.897,
  6308 / 0.895, 6296 / 0.913.
- With the added types every selected function of `tu-boat` still matched at object level. No linked check was made.

Form 6 uses the rules listed in `CarUpdatePhysic-research.md` (drag, contacts, steering, `isBlocked()`, `getForceBelow()`).

## Remaining differences (retail offset from the function start)

1. Most of the loss is the position of four groups of blocks with otherwise similar code: the zero arm of the drag (0x49a), one
   half of the wheel height test (0x67e), the friction arm of the player (0x6e0) and the computing arm of the drag
   (0x77a). Retail has the drag computation inline after the friction arm; ours has it far away.
   Moto shows the same retail layout for the drag, Car the opposite one.
2. 0x868 and 0x874: contact block, retail `x * factor` and `y * factor`, ours has the factor first.
3. 0x916 and 0x92c: the cliff loop uses stack slot 8 instead of 0x10.
4. 0x1036: position of a two-instruction load with its branch.

Form 5 of Car suggests the following for a next form of Boat. None of it was compiled here, because the limit is reached.

- Point 3: replace the two additions through `b2Vec2& motion` by `const b2Vec2 motion = body->GetLinearVelocity();` and
  `body->SetLinearVelocity(push + motion);`. This moved the slot from 8 to 0x10 in Car, but the operand order of the two
  sums may then differ.
- Replace `getForceBelow(maximum)` by `if (speed < maximum) force = driveForce; else force = b2Vec2(0.0f, 0.0f);`. This
  corrected the reversed comparison in Car.
- Point 2 depends on the SSA versions of the vector members, as described in `CarUpdatePhysic-research.md`.

Differences after 0x1048 are in the diff of the preserved source and were not analysed one by one.
Tried without success: a `getPropellerRatio(float&)` helper for the propeller block, `__builtin_expect` on `field1a9`,
and the drag as a zero-initialised vector with a single `if`.

## Idea from Helicopter::UpdatePhysic (not compiled, the limit is reached)

The propeller block has the shape that `docs/matches/HelicopterUpdatePhysic-research.md` explains under "The block position": retail tests state 3
before state 1 and multiplies the field by the ratio. Form 6 reads the member in both tests and picks the ratio in a conditional
expression. In Helicopter the following source gave the retail test order, operand order and block frequencies:
a local copy of the state, `state == 1 || state == 3`, and a `switch` on the state in an inline helper with a `float&` result.
In Boat the zero arm lies at the end of the function (0x3393b8) and jumps back into the division block, and nothing
was calculated for that. The same rule (a condition on one local is predicted at 50 percent, without a predictor) may apply to the other
block groups of point 1.

## Round 21 (2026-12-24, r21-d16)

Form 6 was recompiled unchanged. One detail for point 1: in retail both tests of the drag (`field1a9` and `speed > 0.5f`, at 0x778
and 0x78c) jump to one zero arm at 0x49a. Our build has two zero arms (0x4b0 and 0x5a6 in our listing), and the first also holds a load that
belongs to the code after it. No cause was found, and the function was not analysed further. The same drag question is open in Car
and Moto, so a result there should be tried here first.

Free recheck 2026-12-25 (not counted): `BoatUpdatePhysic.cpp` in today's `tu-boat`: 6296/6280, 3775 differing bytes.

## Round 30 (r30-w3): nothing compiled, still 7 attempts

Read against the listing only. Point 1 still needs a call that is not yet inlined at profile time in the player's friction arm and none that counts in the other arm.
`MiniMap::_calculateXYOffset` form 6 showed one way to get such an imbalance: a call behind an inlined constructor does not count, because the constructor
ends the block. Both friction arms here differ only in the factor (0.5 and 1.2), so there is no evidence for a constructor or a call in just one of them.
