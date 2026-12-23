# AmbulanceSideMission::dropOff (0x2e2e70, 316 bytes)

Status: nonmatching (block layout). Source is in
AmbulanceSideMissionDropOff.cpp.

Best result: 312 bytes against retail's 316. Every block's instructions are
nearly identical.

Differences:

- **Block order:** retail places the hospital-zone loop block after the
  shared epilogue and branches back to the main path. GCC places the loop
  first, as the fallthrough.
- **Loop index:** retail moves `i` into r2 at the loop end
  (`adds r2,r4,#0`, then `lsls r2,r2,#2`). Ours shifts r4 directly.
- **Registers on the `started` path:** retail keeps 52 in r1 and the byte in
  r3; ours has them the other way round.

Tried:

- `if (!inHospitalZone) { loop }`: 312 bytes
- `__builtin_expect(!inHospitalZone, 0)`: worse, 300 bytes
- an inline `enterHospitalZone` helper: same as the first form

Later attempts (worker r4-ui, 6 of 6 used):

- a signed `int` loop index compared with an unsigned `size()`, and a separate
  `if (inHospitalZone)` after the loop: 316 bytes against 316. The block order and the loop
  index now match. Only the registers on the `started` path are still swapped (52 in r3 and
  the byte in r1; retail has them the other way round). This is the source in the folder.
- the same source without `-fno-strict-aliasing`: further away, so the flag stays.
