# Character::aim(bool) (0x31783c) research

## Update 2026-12-25: matched

Unit `tu-character`, 1444 bytes, exact (round 30, r30-w2, 6 attempts in this visit; 13 in total, or 15 with two borderline snippets).

The turn test is nested: `if (side < -1.0f || side > 1.0f || angle > 95.0f) { turning = true; if (force) { ... turning = false; } }`. All earlier forms computed `turning`
first and then tested `turning && force`. The nested form changes three things in the estimates and so gives retail's code:

- The `force` test has the full frequency 2669 of the three conditions and `stateFlags & 1` has 1334 (before: 763 and 762). The block order simulation gives retail's order for the
  tail (vehicle arm directly after the turn blocks, `getTime()` arm before the `isCurrentPlayer()` block) when the `getTime()` arm has 31% to 52% of 1334. It has 50%.
- The edge with `turning = 0` reaches the join before the edge with `turning = 1`. The first if-conversion pass (IF-CASE-2 in `ce1`) then moves `turning = 1` in front of the `force`
  test, so that `cse2` can use its register for `stateFlags & 1`. That is retail's `tst r3, r6`; otherwise combine makes `lsls r2, r3, #31`.
- `m_rotateDirection = !m_rotateDirection` stays as it was.

Attempts of this visit:

1. `m_rotateDirection ? false : true` for the toggle, so that the arm starts without a call and gets 71%: 1448, 492 differing.
2. The same with `turning & force`: 1448, 557 differing by position, but every block in retail's order. One `& 1` too many.
3. A second flag `rotateNow`, set to `force` in the turn test: 1444, 3 differing (`lsls`/`bmi` instead of `tst`/`bne`).
4. `if (!turning) force = false; if (force)`: 1440, 755 differing. The separate test is threaded away.
5. As 3 with an explicit `else` arm: the same bytes as 3.
6. The nested form with the plain toggle: exact.

## Earlier notes (from the near-miss README)

| `aim(bool)` | 0x31783c | 1448 / 1444 | block order | 7 |
- `aim(bool)`: block order only. In the test of `stateFlags & 1` retail keeps the `rotate(180, 1)`
  block inline and places the timer block last; ours does the opposite, which also moves the clamp
  blocks. Assigning `turning` from the whole condition gives retail's `tst r3, r6` and its registers.
  Writing the test as `!(stateFlags & 1)` with the two blocks exchanged did not change that (round 21).
- `aim`: both arms of `stateFlags & 1` have 50%; on a tie the false arm stays in line (snippet). Form with the arms exchanged proposed (medium).
| `aim(bool)` | 0x31783c | 1448 / 1444 | 513, block order | 7 (9 with 2 borderline snippets) |
- `aim`: exchanging the two blocks and negating the test did not put the `rotate(180, 1)` block in line. The timer block
  is still at +0x31a, and the size is still 1448.
- Free recheck 2026-12-25 (not counted): `aim(bool)`: `round21-misses.patch` in today's `tu-character`: 1448/1444, 513 differing bytes.
- `aim` (total still 7, or 9 with the borderline snippets): the saved form gives 1448/1444, 508 differing. The simulation reproduces our block order, and gives retail's order when two
  frequencies change: the `rotate(180, 1)` arm needs 71% or more (ours 50%, because both arms begin with a call and the two predictions cancel), and
  the block that sets `m_rotateDirection` after `unknown1660 >= 180` needs a frequency from 2000 to 3049 (ours 884), so that `if (unknown1664)` is about
  71% true and not 29%. The first would follow if the first block of the `rotate(180, 1)` arm has no call. No source reason was found for the second.
