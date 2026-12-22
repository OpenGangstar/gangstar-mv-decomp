# MissionConditionSneakFrom::evaluate (0x2e65e8, 136 bytes)

Status: nonmatching (block layout). Source is in
MissionConditionSneakFromEvaluate.cpp.

Best result: right size, every relocation matches, 72 non-relocation bytes
different, all from layout.

What already matches:

- the Player-to-Spotter conversion with its null check (Spotter is the base
  at offset 4)
- the target field at +1612
- the `timer > 0` sign trick

The differences:

- **isDead() test:** retail branches on the result first, then does
  `movs r0,#0; pop` in line. GCC sets the 0 return value speculatively
  before the branch (`adds r3,r0; movs r0,#0; cmp r3`).
- **Already-spotted path:** retail branches back to the shared
  `timer > 0` tail. Ours falls through into it, so the blocks are ordered
  differently.

Tried (6 attempts):

- the return order swapped at the end: same bytes
- an int return type for isDead: same bytes
- the body wrapped in `if (!target || !isDead)`: worse
- nested `if (target) { if (isDead) }`: worse, 132 bytes
