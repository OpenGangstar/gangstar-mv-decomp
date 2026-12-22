# Character::meleeKick (`_ZN9Character9meleeKickEv`, 0x316e48, 516 B)

Status: nonmatching after 5 attempts (round 6, worker audio). Unit `character-melee-kick`, GOT generic mode (got-tools-v2).
The source here is the best version: sizes equal at 516 B, 15 non-reloc diffs, all in the final block that pushes the player.

The structure follows CharacterMeleeAttack.cpp. Two changes were needed:
- A `switch` on `LevelObject::s_type[target->typeIndex]` with `case 8: case 11:`. This gives the retail `ldrb` followed by a sign
  extension and the 8-then-11 compare order. An `if` gives `ldrsb` and compares 11 first.
- `lrand48() % 2 + 38` for the kick animation.

Remaining difference: retail reads `front.X` from the stack after the `fmul` for Y and before the store
`body->linearVelocityY` (it is held in r6, and the body pointer is in r5). Our build loads `front.X` after that store and uses r6 for the body.

Tried without success:
- `GetFront() * 1000.0f`: X is computed first, 520 B.
- Reading `front.X` into a local before the store: the load moves above the libcall, 520 B.

Next idea: a b2Body::SetLinearVelocity-style inline setter, or a b2Vec2 temporary, in a form that computes y first.
