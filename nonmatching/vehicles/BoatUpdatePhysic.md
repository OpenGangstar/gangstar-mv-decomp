# Boat::UpdatePhysic(float) near miss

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

The propeller block has the shape that `HelicopterUpdatePhysic.md` explains under "The block position": retail tests state 3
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
