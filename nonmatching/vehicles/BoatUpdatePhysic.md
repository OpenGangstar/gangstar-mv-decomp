# Boat::UpdatePhysic(float) near miss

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
`!driver->isCurrentPlayer()` has to be predicted at 72 percent or more, not at 50. `MotoUpdatePhysic.md` reaches the same number for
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

Form 6 uses the rules listed in `CarUpdatePhysic.md` (drag, contacts, steering, `isBlocked()`, `getForceBelow()`).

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
- Point 2 depends on the SSA versions of the vector members, as described in `CarUpdatePhysic.md`.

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
