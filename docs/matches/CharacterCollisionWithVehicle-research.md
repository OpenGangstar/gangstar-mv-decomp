# Character::collisionWithVehicle

Update 2026-12-25: matched in `tu-character`, 962 bytes, round 29, 3 attempts in that visit (9 in total). The source has no hints.

What made it match:

- The flag tests are `hasFlag(0x20)` and `hasFlag(0x10000)`. The bytes of the tests stay the same, but `(flags & x) == x` gets the opcode heuristic
  (28%), so the main path has frequency 902 instead of 122. That gives `this` r4 and `velocity` r6, and puts the `speed >= 50` block before the other cold blocks.
- The first test is `if (!hasFlag(0x20) && !m_lastVehicle) { ... }` around the rest. As `||` with `return`, the threading makes a new block at the end
  of the chain, and `cprop_hardreg` then does not know that r1 still holds `other`.

| Attempt | Size | Differing |
| --- | ---: | ---: |
| `hasFlag` in the old form | 962 | 2 |
| three separate tests with `return` (main path 256) | 962 | 117 |
| first test positive, around the rest | 962 | 0 |

## Earlier notes (from the near-miss README)

| `collisionWithVehicle(Vehicle*, vector3df)` | 0x315f94 | 962 / 962 | see below | 6 |
- `collisionWithVehicle`: same instructions apart from register choice and one block. Retail keeps
  `this` in r4 and the GOT base in r5 (ours the reverse, and r6/r7 are swapped too) and places the
  `speed >= 50` block before the other out-of-line blocks; ours places it after the `speed < 50` block.
  Marking `speed < 50` unlikely moved the block but not to the retail position.
- `collisionWithVehicle`: raising only the frequency of the `speed >= 50` block to 62 or more (ours 25) moves it to retail's place. Giving it
  71% of its test would do that, but then it would also be placed inline. The swaps of r4/r5 and r6/r7 were not explained. No proposal.
- Free recheck 2026-12-25 (not counted): `collisionWithVehicle`: `CharacterTuNearMisses.cpp` in today's `tu-character`: 962/962, 141 differing bytes.
