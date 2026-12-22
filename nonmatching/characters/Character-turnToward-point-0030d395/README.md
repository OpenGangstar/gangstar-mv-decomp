# Character::turnToward(const vector3d<float>&, bool) (`_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb`, 0x30d394, 276 B)

Status: nonmatching after 6 attempts (round 7, worker audio). Unit `character-turn-toward-point`, GOT generic mode (got-tools-v2). Census kinds: PLT.

Best (the kept source): 276/276 B, **2 non-reloc diffs**.
- The only difference is load order before the second `__subsf3`.
- Retail loads `position.Y` into r1 (`ldr r1, [r6, #4]`) before `target.Y` into r0 (`ldr r0, [r4, #4]`).
- Ours loads them in the opposite order.

What fixed the rest: plain `if (dot == -1.0f) fromAngleAxis else rotationFromTo` with no `__builtin_expect`.
- RTL CSE then follows the fromAngleAxis path and reuses the 1.0f from the quaternion W in r8.
- The FP-equality heuristic then moves that block out of line.
- `__builtin_expect` in either direction loses the CSE (142 diffs).

Tried for the last 2 bytes: `const Vector3 delta = target - position` with an inline `operator-`. No change.

Next ideas, untested:
- `-(position.Y - target.Y)` style operands.
- A `getPosition` result read through a reference.
- Computing `dy` before `dx`.

The same CSE lesson likely applies to Character::resetTurning (0x30d298, see Character-resetTurning-0030d299): its kept source still uses `__builtin_expect`.

Correction (later in round 7): the retail PLT callee at 0x27edcc is `__aeabi_fcmple`, not fcmpeq.
- The source condition is `dot <= -1.0f`.
- The kept source still uses `==`, which emits fcmpeq. The measure ignores reloc fields, so the full GOT run would also differ in that relocation.
- Re-test with `<=`; the block-order heuristics may change with it.
