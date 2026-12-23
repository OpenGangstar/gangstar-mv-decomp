# Car::UpdatePhysic(float) near miss

- Symbol: `_ZN3Car12UpdatePhysicEf`, retail 0x33b540 (Thumb), 7012 bytes.
- Source: `CarUpdatePhysic.cpp`, the complete `tu-car` unit with form 4. It is not selected in the unit.
- Result: 7004 bytes. A diff of the disassembly, with relocation targets resolved, gives a ratio of 0.9805
  (2859 of 2915 retail instructions line up with exactly equal operands).
- Attempts: 4 of 6. Sizes and exact ratios: 7044 / 0.912, 7044 / 0.919, 7020 / 0.968, 7004 / 0.981.
- With the added types every selected function of `tu-car` still matched at object level. No linked check was made.

This note also holds the rules that `BoatUpdatePhysic.md` and `MotoUpdatePhysic.md` refer to.

## Remaining differences (retail offset from the function start)

1. 0x1314 and 0x1332: retail places the `_accelerateVelocity` block and the `Stop(); field225 = false` block before
   the block that starts with `GetPosition()` for the driving force (0x1364). Ours places them after it. The profile
   gives these blocks frequencies 131, 130 and 131. The order would follow if the driving block had 130, but its
   value is 450 * 0.29 = 130.5 and rounds up. This is an inference from the dumps, not a tested change.
2. Operand order of commutative multiplications, which follows the SSA version numbers: 0x632 (contact block, x
   component), 0x14bc (`limitSQ / speedSQ * current`, retail has the ratio first), 0x14ea and 0x1530 (`rearImpulse.x`
   with the inverse mass and with the lever arm), 0x1770 (`motion.Y * wall.Y`).
3. 0x1984: `speed < maximum` is emitted as `maximum > speed`. Form 3, which had the comparison in the body inside
   `__builtin_expect`, had the retail order but the wrong position of the `driveForce` arm.
4. Stack slots 0x10 and 0x18 are exchanged from 0x412 on, and the cliff loop uses slot 8 instead of 0x10.

Point 2 comes from the scalar replacement pass: the replaced `b2Vec2` members reuse the SSA versions that earlier
passes released. In form 4 the versions of `rearImpulse.x`/`.y` after the friction are 749/862; retail needs x above
and y below the version of `m_invMass` (1403). Shifting the reuse list by 11 entries would satisfy both the
`rearImpulse` and the `limitSQ` sites. That is a calculation on the dumps only; no source change that causes it is known.

## What is settled

- `getMaterial(i + 1)` as an accessor on PhysicAttributes keeps the separate counter in the cliff loop.
- Contacts: two consecutive `b2Clamp(1.0f - dt * grip * 1.5f, 0.0f, 1.0f)`, then `const b2Vec2 current`.
- Drag: `if (!field1a9 || !(speed > 0.5f)) zero; else compute`.
- `if (driver) { if (driver->isCurrentPlayer()) { ... } }` nested. The `&&` form creates a boolean at profile time,
  raises the arm to 50% and changes the layout of the whole drift and tire part.
- `physics && !physics->isBlocked()` with an inline accessor has the opposite effect and is needed for the health blocks.
- Drift thresholds as named locals (`stopLimit`, `skidLimit`, `slideLimit`) keep the retail comparison operands.
- Steering: both arms compute a positive `angle` including `steeringScale`, and `steeringAngle = -angle` follows the join.
- `getForceBelow(maximum)` with an early return of zero gives the retail position of both force arms.
- `-stiffness * ...` with `const float stiffness = springStiffness * 1000.0f` keeps the negation separate.
- `wheels[3].spin = wheels[1].spin = 0.0f` chained, and the ground height as one conditional expression.
