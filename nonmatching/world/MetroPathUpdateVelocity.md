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

Status: nonmatching after 6 attempts (limit reached). Candidate: `MetroVelocitySoundPos.patch`,
which adds this function and `Metro::updateSoundPos` to `src/game/world/Metro.cpp` and to
`tu-metro` in the configuration.

Best form (attempt 6): 436 bytes against 424. Every instruction equals retail, but the block that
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
