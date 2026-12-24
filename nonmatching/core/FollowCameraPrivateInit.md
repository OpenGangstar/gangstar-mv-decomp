# FollowCamera::_init (0x3529d0, 680 B), nonmatching

Source: `FollowCameraPrivateInit.cpp`. This would be a GOT unit with a
jump table for modes 0 to 5. The harness was not run.

Local opcode diff: 301 against 301 instructions, 70 lines. About 40 of
those lines are bl/blx PLT forms and literal-pool offsets. The real
difference is about 30 lines, all in mode 5. The prologue, modes 0 to 4,
setPosition and the `followCameraOffset` cross product (the same
expression as in WCH FollowCamera::init) all match.

In mode 5:
- Retail loads heading.Y and computes -heading.X before it tests
  `sideFlag`; ours tests the flag first.
- Retail's Z term is `fadd(-Z, sign*0)`. Ours is `fadd(sign*0, -Z)`: an
  SSA operand-order difference.

The X and Y terms match when the side vector `(h.Y, -h.X, 0) * sign` is
computed before `-heading`.

Variants tried:
- side inline in the sum: 134 lines;
- per-component expressions: 160;
- `back = -heading` first: 78 or 110;
- `direction = -heading; direction = direction + side*sign`: 140;
- `side + -heading`: 70.

## Diagnosis, round 21 (r21-d6, no new attempt)

The saved form was recompiled unchanged.

Retail loads heading.Y and heading.X and negates X before it tests `sideFlag`. That fits an unscaled side vector
built before the sign, then scaled in a second statement:

    const CameraVector side(heading.Y, -heading.X, 0.0f);
    const float sign = target->sideFlag ? -1.0f : 1.0f;
    const CameraVector offset = side * sign;
    direction = -heading + offset;

The order of the Z sum is not explained by this. PRE replaces `sign * 0` by a new PHI, and that PHI takes a recycled
SSA version (80 in the saved form), which is below the version of `-heading.Z` (142) and therefore comes first. Retail
needs it above. Which version it gets cannot be read from the saved form, so this is a low-confidence idea only.

Free recheck 2026-12-25 (not counted): `FollowCameraPrivateInit.cpp` in today's `tu-follow-camera`: 680/680, 45 differing bytes.
