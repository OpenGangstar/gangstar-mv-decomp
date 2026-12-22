# MetroManager::MetroPath::callibrate research

Inactive source for `_ZN12MetroManager9MetroPath10callibrateEv`
(0x3238fd, 588 bytes). No credit.
Flags: default Miami set. Externals:
- `Path::getWaypoint(int, vector3d&) const`
- `CollisionHelpers::getClosestPoint(const line3d&, const vector3d&)`
- `MetroManager::MetroPath::updateVelocity(const unsigned&, const unsigned&)`
- PLT `__aeabi_fcmpeq`

## Layout and behaviour

- MetroPath +0 `Metro*`, +4 `Path*`, +8 direction, +0x3c index.
- Metro virtuals used:
  - +92 GetPosition
  - +108 setPosition(const&)
  - +124 bool
  - +212 setTarget(vector3d by value)
- Path +0x68 holds the waypoint vector.
- Control flow:
  1. If the closest point equals the segment end and the next index is an endpoint whose waypoint equals the closest point, reverse the direction and return.
  2. Otherwise, a separate second `if (closest == end)` advances. The second test explains retail's re-checks of Z.

## Attempts (6)

1. if / else-if chain: 3 setTarget sites, stack 180 bytes.
2. Combined `||` reverse condition: stack matches.
3. Two `if (closest == end)` blocks plus `closest = getClosestPoint(...)` (assignment, scalarised): same size, 588 bytes.
4. Operand swaps in source: no change (canonicalised).
5. Declaring closest first: no change.
6. **Kept source:** a user `operator=` on vector3d. Only two register-order differences remain:
   - `cmp r2, r3` in the `count - 1 == next` test; ours is `cmp r3, r2`.
   - `adds r3, r3, r1` in the advance `to` computation; ours is `adds r3, r1, r3`.

## Next hypothesis

Revert the attempt-4 source swaps (`next == count - 1`, `from + direction`) now that `operator=` has changed SSA numbering. Or move the `closest` declaration back after `segment`.
