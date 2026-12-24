# MetroManager::MetroPath::updateVelocity research

Target: `_ZN12MetroManager9MetroPath14updateVelocityERKjS2_` at 0x323754 (424 B),
GOT-free. Reconstructed from Miami retail assembly; no WCH counterpart.

Behaviour: reads the `from` and `to` waypoints from `Path` (+0x4), normalizes
the 2D direction between them, and scales `speed` (+0xc) when either waypoint
is a stop (unsigned list at +0x28/+0x2c). The scale factor uses squared
distance to the car position / 4,000,000: above 1 it is 1, below 0.1 it is 0
or 0.5 (gated by `stopCounter` +0x38 against `stopDuration >> 2` +0x34, and the
counter is incremented), otherwise it is the distance itself. When there is no
stop the counter is reset. The result is multiplied by 0.01, written to the
car body's linear velocity (+0x40) and angular velocity (+0x48) is cleared.

Status: nonmatching. Attempts so far: 9 (6 before round 21, 2 test snippets in round 21, and 1 the
user allowed on 2026-12-24). Candidate: `MetroPathUpdateVelocity.patch`, which adds the function to
the current `src/game/world/Metro.cpp`. To compile it, also select the symbol in `tu-metro`, drop it
from the unit's external functions and add `b2Vec2::Normalize` (0x29cf05) there.

## Best form (attempt 9)

424 bytes, the retail size. The clamp to 1.0 and the test for 0.1 are two separate `if` statements,
which removes the duplicated block of attempt 6. Outside relocation fields two bytes differ, both
operand orders of compares in the rotated part of the stop loop:

| Offset | Retail | Ours |
| --- | --- | --- |
| +0x88 | `cmp r2, r6` (stop, `to`) | `cmp r6, r2` |
| +0x8c | `cmp r7, r2` (`from`, stop) | `cmp r2, r7` |

The peeled first iteration (+0x76 and +0x7e) has retail's order.

## Attempt 6

The older candidate `MetroVelocitySoundPos.patch` adds this function and `Metro::updateSoundPos`.
Result: 436 bytes against 424. Every instruction equals retail, but the block that
multiplies the speed by the factor (`mov r0,r9; adds r1,r6,#0; __aeabi_fmul; mov r9,r0; b`) is
emitted twice. Retail emits it once, after the `factor = 1.0f` block at 0x3238e0, and the
`stopCounter` path branches to it. The extra copy and one alignment halfword are the 12 bytes.

What fixed the earlier register differences:

- the stop list is the `vector<int>` at +40 and its elements are compared with the unsigned
  parameters, which gives the operand order of both comparisons;
- the position is the unnamed result of `GetPosition()`;
- one variable holds the distance and the factor. With two variables (attempt 5) the result is
  432 bytes with 65 differing bytes.

The copy comes from bb-reorder. Our dump starts a trace at the shared multiply block, joins it to
the `stopCounter` path and duplicates it for the `factor = 1.0f` block. In retail the 1.0 block
and the multiply block are one trace, so the 1.0 block must have a higher estimated frequency than
it has here (39% of the near-stop path, from the early-return heuristic).

Earlier attempts 1 to 4: pointer-walk loop (worse), vector-like `StopList` with `operator[]`,
`operator-=` delta (no change), selecting a stop pointer and copying it afterwards (worse).

## Round 21 diagnosis (r21-d9)

Form 6 was recompiled unchanged (436 bytes). The retail block order needs a 1.0 block that is at least as frequent as the
block of the second test, with both below 20% of the entry frequency. Two separate tests give this:
`if (factor > 1.0f) factor = 1.0f;` and then `if (factor < 0.1f) {...}` instead of `else if`. The clamp is then predicted at
50% (not 39%), and DOM threads the 1.0 edge past the second test, so no instruction is added. The block reordering
simulator gives retail's order for the resulting frequencies. Not compiled; attempts: 6.

## Correction: snippets counted as attempts (r21-d9)

The test snippets `th.cpp` and `th2.cpp` repeat the statement sequence of this function with other names and fewer fields. That is not allowed,
so they are not unrelated snippets, and each compiled file counts as an attempt: 2. Attempts so far: 8 (before round 21: 6).
Each file held several variants. The snippets were compiled on their own, not against retail, and the text for the function itself was not compiled.

## Diagnosis, round 24 (r24-d4, no new attempt; attempts so far: 9)

The saved patch was rebuilt unchanged: 424 bytes, 2 differ (+0x88, +0x8c), as noted above.

The two bytes are the operand order of one compare, which follows the SSA version numbers of the two loaded pointers. GCC gives a new
name the number of the name released last. The saved form releases one name too few after `copyprop2`, so the two loads get their
numbers in the wrong order. Writing the scaling of `direction` as two statements, one for each component, releases one more.

Proposal: round 21 folder, `proposals-4/0x323754.md`, confidence medium to high. Not compiled.
