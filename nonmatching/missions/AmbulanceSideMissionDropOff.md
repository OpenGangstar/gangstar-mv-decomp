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
