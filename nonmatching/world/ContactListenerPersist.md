# ContactListener::Persist research

Inactive patch against `src/game/world/PhysicAttributes.cpp` for
`_ZN15ContactListener7PersistEPK14b2ContactPoint` (0x2aab18, 6116 bytes). No credit. The
function is complete.

Measured on the object file, not linked: 6100 bytes against 6116, 4184 bytes different, the
first at +0x22. Most of that count is code that moved: with registers and stack offsets masked,
2638 instructions against 2646 have a similarity of 0.818.

## Facts

- Retail handles, in order: the two rotor contacts, climbing or hurdling a wall as shape 1's
  owner and as shape 2's owner, climbing onto a vehicle, corners, the player contact counter,
  and vehicle collisions.
- A wall can be climbed when it is 40 to 110 units above the player (210 when the player is in
  water), the camera and the player face it, and it is thicker than 0.15. Up to 1.1 thick it is
  hurdled when the ray behind it finds free ground.
- `b2PolygonShape` holds an oriented box at +0x38: rotation, centre, half sizes. The user data
  of a body holds its top height at +8.
- `Vehicle`: +0x280 driver, +0x344 collision data, +0x348 collision mesh.
- `Character`: +0x452 follows walls, +0x455 hurdling, +0x456 climbing, +0x457 high climb,
  +0x45d and +0x6f1 unknown flags, +0x4bc climbed vehicle. `Player`: +0x718 heading in degrees.
- `g_collisionUpperDistance` (125) and `g_collisionFrontDistance` (75) place the two mesh rays.
- Ghidra gave the branches, calls, offsets and constants. It did not resolve the large frame,
  so the vector arguments came from the listing.

## Attempts (6, the limit)

The similarity is the masked one.

1. Complete body, user data read through conditional expressions, limits compared directly:
   6160 bytes, 0.763.
2. User data read inside `if` blocks, box copied to a local, mesh ray results tested in nested `if`s, function
   moved to its place in address order: 6104 bytes, 0.651. The vehicle block moved away because
   of a comma expression in its condition.
3. Vehicle condition in the order data, owner, data, owner: 6088 bytes, 0.776.
4. `b2Mul` written with a local vector and `Set`, results of the mesh rays not `const`: 6100
   bytes, 0.818. This is the form in the patch.
5. Form 4 with the rotor blocks as an else-if chain instead of returns: no measured change (same
   size, difference count, first difference and similarity).
6. Form 4 with the driver field declared as an integer: 6100 bytes, 4183 bytes different, 0.818.

One more compile before form 1 was rejected by the front end (a duplicate class) and produced
no object. Form 4 was compiled again after a change of braces and indentation and gave the same
size, difference count and first difference.

## Remaining differences

- At 0x2aab8a retail continues with the test of the second object and places the type test of
  the first object at 0x2aaff2. The patch has these two blocks the other way round.
- In the vehicle block retail keeps the character in `fp` and loads the constant 0.0f each time.
  The patch keeps 0.0f in `fp` and the character on the stack. Most differences between 0x2aac16
  and 0x2aaec6 follow from this.
- The first rotor call, the counter increment and the vehicle/character collision call are placed
  at other positions.
- Retail reaches `numContacts` at anchor offset 36, after the static buffer of LoadArrays. In the
  patch it is the first object of `.bss`.

## Next hypothesis

The blocks before 0x2aab8a and the first blocks of the vehicle part probably have other estimated
frequencies in retail. Block placement and the choice between the character and the constant for
`fp` both depend on them. Compare the block dumps of form 4 for other ways of writing the wall
conditions (an inline helper for "no owner or type 26" is untested).

Free recheck 2026-12-25 (not counted): `ContactListenerPersist.patch` in today's `tu-physic-attributes`: 6100/6116 bytes, 4184 differing bytes.
