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

Status: nonmatching after 4 attempts. The archived form compiles to the same
instruction sequence and size class but differs by:

- prologue scheduling of the two `path` loads around `adds r7, r1, #0`;
- `cmp r7, r2` versus `cmp r2, r7` for the in-loop `from` comparison
  (writing `from == stops[i]` did not change it);
- register allocation of the copied stop point (retail keeps Y in fp and Z in
  sl, the dx/dy products in r7/r8; the compiled form swaps these).

Tried: pointer-walk loop (worse), vector-like `StopList` with `operator[]`
(fixed the index loop), `operator-=` delta (no change), selecting a stop
pointer then copying (worse).
