# CameraManager::updateFreeLook (0x351048, 668 B), near match

Candidate: `CameraManagerFreeLook.cpp`. It compiles to 688 B against
retail's 668 B, with `non_reloc_diff=418`. Every call, constant and
data flow matches:

1. The debug-camera and HUD/free-look gates, then the up vector
   (0,0,1).
2. The look axis is `getLookAt() - getPosition()`. The
   `vaxis.x--%d...` sprintf goes into a `new char[100]`, freed with
   scalar `delete`.
3. The axis is flattened and normalised, then rotated by an inline
   float `rotateXYBy(90.0)`: cos and sin are folded from double, giving
   the 0x248d3132 constant and the `+0` centre adds.
4. `updatePosition(speed, targetPos, getDistanceFrom, up, axis, 80, 45)`,
   where speed is `dt*0.001f`.
5. On the player camera, `target->vf0x128(up.crossProduct(getFacing()))`.

The remaining difference is register allocation and frame size:

- Retail keeps `deltaTime` in sl and spills `&up` to sp+24, with a
  frame of 108 B.
- The candidate spills `deltaTime` to sp+24 and keeps the HUD pointer in
  fp, with a frame of 116 B.

These variants all produced an identical result: a nested-if body, a
zero-initialised speed, and an explicit centre-less `rotateXYBy`.

## Attempt count: 4 (limit 6)

The kept form and three variants with identical bytes.

## Round 21 (r21-d23)

The saved form was recompiled unchanged: 688 of 668 bytes, as recorded. No changed form was compiled (three identical
variants end the attempts). Compared with the exact functions around it, the saved form is out of date:

- **Cross product.** Retail computes `-f.Y + f.Z * 0`, `-f.Z * 0 + f.X` and `-f.X * 0 + f.Y * 0`, only with additions. This is the
  `crossProduct` of the exact `FollowCamera.cpp` (`-other.Y * Z + other.Z * Y`, and so on). The zeros are
  constants, while this form reloads the `up` that was passed to `updatePosition`. So the vector is a fresh one:
  `vector3df(0.0f, 0.0f, 1.0f).crossProduct(currentCamera->getFacing())`.
- **Vector class.** The unit `CameraManager.cpp` has an empty default constructor and memberwise copy operations. This form has a zeroing
  constructor and implicit copies. That may explain the store order of `axis` and the 8 extra frame bytes.
- **Block order, open.** Retail keeps both `freeLook` tests directly after the `controls[90]` tests. In this form the first
  `controls[90]` test is predicted at 50%, so the `freeLook` block has frequency 4493. The block ordering pass needs 5000 in its first
  round and otherwise places the block at the end. Retail's `controls[90]` is therefore probably predicted false with more than 55%.
  The call heuristic would do that if the block after the test contained the `getLookAt` call. Here the constructor
  of `up` ends that block first.

There is no complete proposal because of the block order. The first two changes belong in any later attempt. Attempts used: 4,
with the stop rule reached.

Free recheck 2026-12-25 (not counted), `CameraManager::updateFreeLook` (0x351048): `CameraManagerFreeLook.cpp` in today's `tu-camera-manager`: 692/668, 443 differing bytes.
