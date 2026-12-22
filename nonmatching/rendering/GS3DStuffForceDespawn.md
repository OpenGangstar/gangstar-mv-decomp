# GS3DStuff::forceDespawn (_ZN9GS3DStuff12forceDespawnEi, 0x2900bc, 204 B), nonmatching

Source: `GS3DStuffForceDespawn.cpp`. This would be a GOT unit: `gom`,
`Player::s_player` and `LevelObject::s_type` are reached through GOT slots,
and it calls `GameObjectManager::GetFirst` and `despawn`.

The harness was not run. The best local opcode diff is the current file: 88
instructions against retail's 90, with a 74-line diff. These parts match:
- the flag tests (0x800 when `link` is set, otherwise 0x890);
- the three player-reference checks and the despawn call;
- the loop shape.

The remaining differences are register allocation and hoisting:
- retail keeps the PIC base in r8 and `Player::s_player` in r7, while
  ours swaps them;
- retail hoists the 0x704 offset (a literal) into r9 and spills 0x710
  to the stack (frame of 20 against our 12);
- retail compares `cmp r4, r3` (category first), and ours emits
  `cmp r3, r4`;
- retail loads `next` lazily after the checks, through a copy in r3.

Variants tried:
- a bool flag test (materialises the bool);
- a ternary inside the if (the same);
- if/else assignments of the bool (fixes the flag tests);
- swapped operands on the player-field comparisons (no change);
- the current `for`/`continue` form with `next` preloaded (closest).
