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
