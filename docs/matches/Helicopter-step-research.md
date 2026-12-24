# Helicopter::step (`_ZN10Helicopter4stepEv`, 0x33e704, 700 B)

## Update 2026-12-25: matched (attempt 7, r29-w6)

`src/game/vehicles/Helicopter.cpp`, unit `tu-helicopter`, 700 bytes at 0x33e704. One attempt of round 29, written in the form of the exact
`Boat::step`:

- `if (!isEnabled()) return;` instead of one large `if`.
- `velocity = Vector3(body->linearVelocity.x, body->linearVelocity.y, velocity.Z)` instead of two single stores. This gives retail's order and registers
  for the copies of the old velocity.
- The lifted position is a copy (`Vector3 ground = position; ground.Z = groundOffset + 3.0f;`). X and Y are then stored before the addition.
- The yaw quaternion is declared before the tilt quaternion, which gives retail's stack slots.

The history below is unchanged.

Status: nonmatching after 6 attempts (round 9, worker audio). GOT generic mode. Census kinds: PLT.

Kept source: 700/700 B, 479 non-reloc diffs. An earlier variant (the same source without the `groundNormal` local copy) had fewer diffs, 439, but was 688 B.

What the function does:
- Only while `LevelObject::isEnabled()`.
- Clears control flags 0x180 bits 0..3. Copies velocity (0x134) to previousVelocity (0x128) and takes the Box2D linear velocity.
- Sets yaw (0x78) = -angle * RADTODEG, then calls `_setYaw(yaw * DEGTORAD)`.
- Builds and normalises a wheel-dummy cross product that is never used.
- Places the scene node (0x270) at the position with Z = height (0x26c) + 3.
- Builds the tilt quaternion: `rotationFromTo(groundNormal, +Z)`, or a PI turn about Z when dot(normal, +Z) <= -1. Multiplies it by the yaw quaternion and passes the result to `setRotation` (slot 39).
- Zeroes the wheel contact values (stride 72, +36) and the inputs at 0x178, 0x434, 0x438, 0x18c and 0x190.

Remaining differences:
- **Early return:** retail branches to the shared epilogue; ours duplicates the epilogue. `if (isEnabled()) { ... }` gives identical output.
- **Size compensation:** ours is 10 B shorter elsewhere. The 0x5c/0x68 position-copy order and the quaternion stack slots differ: retail has tilt at sp+0x18 and the yaw quaternion at sp+0x28.

Tried:
- A `b2Vec2` velocity copy: no change.
- A named lifted position: worse.
- Swapping the quaternion declaration order: worse.
- A `groundNormal` local copy: matches the retail frame size (0x9c) and the early normal loads.

Free recheck 2026-12-25 (not counted): `HelicopterStep.cpp` in today's `tu-helicopter`: 700/700, 502 differing bytes.
