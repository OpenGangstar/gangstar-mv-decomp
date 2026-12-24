# AmbulanceSideMission::dropOff (0x2e2e70, 316 bytes)

## Update 2026-12-25: matched

All 316 bytes match with GCC 4.4.0, and the whole unit `tu-ambulance-side-mission` is exact. It took two attempts in round 29, nine
in total.

The result is kept in one variable, the two paths that run a script return at once, and the end of the timer is stored before it is
tested:

```cpp
bool done = false;
if (delivered) {
    ...
            if (pickedUp) { ...; return false; }
            done = pickUpTime <= 0;
            if (done) { ... }
}
return done;
```

Two things follow from this when GCC predicts the branches:

- The comparison has two uses, so it is not folded into the branch and gets no sign heuristic.
- The false edges of `pickUpTime <= 300` and `done` lead to the block that merges the result, not directly to the return. They get
  no early return heuristic. The tests have 50% and 29%.

The last block is then warmer than the block of the started script (43 against 38). The flag, which the last block stores as its zero, comes
before the offset 52 in the allocator and gets r3. The form with `return done` directly after the test (the first attempt of the round)
had the right registers, but the last block was warm enough to be placed in line.

## History before the match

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

## Cause of the r1/r3 exchange (round 21, still 6 of 6 attempts)

The offset weighs 66 and the `started` flag 64, so the offset is allocated first and gets r3. A test `> 0` on the flag's value gives the
block another probability, which makes the weights 62 and 65. The change is written out in the round 21 proposal for `0x2e2e70`
and was not compiled. `AmbulanceSideMissionDropOff.patch` is the saved form as a patch for its unit.

## Attempt 7 (worker r21-x3, 2026-12-24; attempts so far: 7)

The user approved one more form, the text of `rollout/r21/ask-1/0x2e2e70.md`: the saved form with `started` read through
a getter that returns `int` and tested with `> 0`. It was compiled once in unit `tu-ambulance-side-mission`:
`AmbulanceSideMissionDropOff-attempt7.patch`. The class views and member names are those of that text.

It misses: 316 bytes against 316, but it is further from retail than the saved form.

- The registers did not change. Retail has `movs r1,#52; ldrb r3,[r5,r1]; cmp r3,#0` at +0x48, ours has 52 in r3 and
  the flag in r1. The prediction that the sign heuristic swaps them was wrong.
- The last two blocks are now exchanged. Retail has the mobilize block at +0x104 and the `started` block at +0x118.
  Ours has the `started` block at +0x104 and the mobilize block at +0x11c. The branches at +0x4e and +0x52 follow.
- The 13 other functions of the unit were unchanged at object level.
