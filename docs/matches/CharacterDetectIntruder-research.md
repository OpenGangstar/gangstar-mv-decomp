# Character::detectIntruder

Update 2026-12-25: matched in `tu-character`, 640 bytes, round 29, 6 attempts in that visit (12 in total). The source has no hints.

What made it match:

- The near path calls the same `isDriving() const` as the far path. The late inliner takes only the call in the near path, because the one in the far
  path is cold. The older source had the flag and vehicle test written out there.
- `intruder` starts at null and has one test after the radius checks. The early `return 0` statements gave the null return heuristic (90%) to
  the far path. The code after the test stays at function level, so `front` and `from` do not share a stack slot (frame 148).
- `isDriving()` itself uses `hasFlag(0x400)`, which is `(movementFlags & flag) == flag`. Its bytes are the same as with `movementFlags & 0x400`,
  but the comparison with a constant other than 0, 1 or -1 gets the opcode heuristic (28%). Together with the call heuristic (29%) the vehicle
  call has 13.7% instead of 29%, which gives retail's block order. This is worth trying in every function with a flag test.

| Attempt | Size | Differing |
| --- | ---: | ---: |
| `isDriving()` in both paths, early returns | 632 | 357 |
| one `Player* result`, nested | 636 | 231 |
| null start value, one test, flat end | 636 | 208 |
| the same, `isDriving()` with two returns (breaks `isDriving` and `aiSetDestination`) | 636 | 208 |
| an inline `Player` member for the choice (both uses are merged) | 604 | 359 |
| third form, `hasFlag(0x400)` in `isDriving()` | 640 | 0 |

## Earlier notes (from the near-miss README)

| `detectIntruder()` | 0x31c514 | 640 / 640 | 232 | 6 |
- `detectIntruder`: block placement and the choice of r4 and r5. Retail puts the far-radius path
  first, then the near-radius path, then the common ray test. This source gives the near path first.
  Inverting the condition gives 632 bytes. Replacing the early returns with a null result gives 636
  and a frame that is 8 bytes smaller.
- `detectIntruder`: retail's order results in the simulator for a small set of probabilities: 39% or 49% for the near radius, 39% or 50% for the
  far radius and 29% for the vehicle flag test. The `null return` heuristic of the early returns prevents that. A single result converted to
  `LevelObject*` at the end would remove it. This was not worked out, and r4/r5 are not explained. No proposal.
- Free recheck 2026-12-25 (not counted): `detectIntruder`: `CharacterTuNearMisses.cpp` in today's `tu-character`: 640/640, 232 differing bytes.
