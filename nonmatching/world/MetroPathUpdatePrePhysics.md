# MetroManager::MetroPath::updatePrePhysics (0x323c6c, 190 bytes)

Status: nonmatching after 6 attempts (round 8, worker `world`). The archived
source is the closest form (attempt 5).

Semantics: if the Metro (+0) is running (vtable +124), fetch waypoints
`current` (+60) and `current + step` (+8) from the Path (+4), take the
closest point on that segment to the Metro position (vtable +92) through
`CollisionHelpers::getClosestPoint(line3d, vector3d)`, call `callibrate()`
when it equals the second waypoint (`__aeabi_fcmpeq`, 0x27e580), then
`updateVelocity(current, next)`.

Attempt 5 matches stack layout (80 bytes), the line copy, call order and
block layout. Remaining differences:
- retail stores the first waypoint's Y/Z zeros before computing `sp+48`
  and loading `current`; ours schedules them after;
- retail loads closest.Y/Z into r7/r6 before the first compare and reuses
  them; ours reloads them from the stack in the out-of-line chain.
A named `closest` local (attempt 6) moves the result to a different slot.
Needed: vector3d with a user copy constructor, `current + step`, and the
`!=` form with an empty then-branch for the block layout.

Re-measured unchanged in `tu-metro` with the unit's flags (r8-app): 190 bytes, the same differences.
The neighbouring `updatePostPhysics` is exact with a named `closest` that is assigned from
`getClosestPoint` through a user `operator=`, and a named `const line3d segment`.
