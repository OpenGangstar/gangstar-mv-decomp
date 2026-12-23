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
