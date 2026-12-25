# Character::updatePhysic

Update 2026-12-25: matched in `tu-character`, 950 bytes, round 29, 3 attempts in that visit (9 in total). The source has no hints.

What made it match:

- The fall state (+0x48c) is an enum (its names are ours). `state == 1 || state == 2` becomes one unsigned range test. VRP takes a range for the state
  from that test only if the variable is signed. An enum without negative values is unsigned, so the later `state == 0` test is not skipped,
  while PRE can still share the load. PRE puts the load in its own block, and the `state == 0` test keeps the left-over frequency 15, which gives
  retail's block order. The older form used a second member name in a union, which stopped both.
- The main path comes first: `if (!hasFlag(0x10000) && !isInAVehicle()) { ... } else { field665 = false; }`. With the flag case first, the main block
  goes to the end of the insn chain, and reload then gives the animator address r3 instead of r2.

| Attempt | Size | Differing |
| --- | ---: | ---: |
| `isFalling()` helper on the `int` state (the test of the state is skipped) | 952 | 190 |
| enum state | 950 | 4 |
| the same, main path first | 950 | 0 |

## Earlier notes (from the near-miss README)

| `updatePhysic(int)` | 0x3192d8 | 950 / 950 | see below | 6 |
- `updatePhysic`: block placement only, plus r2 where ours has r3 in two short sequences. Retail puts
  the falling block straight after its test and enters it from the later state test. Reading the state
  through a second member name is needed to stop GCC from skipping the `state == 0` test.
- `updatePhysic`: retail's order results if the block with the `state == 0` test has a frequency below 100 (ours 125) while the
  test before it stays at 50%. A falling condition stored in a bool, or an inline helper that returns it, could give that through stale frequencies after jump
  threading. The load of the state shared by both entries is not explained. No proposal.
- Free recheck 2026-12-25 (not counted): `updatePhysic`: `CharacterTuNearMisses.cpp` in today's `tu-character`: 950/950, 143 differing bytes.
