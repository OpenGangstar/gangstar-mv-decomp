# SlideControl::processTouch (0x2be240, 668 bytes)

Status: nonmatching after 6 attempts (round 9, ui-1).

`SlideControlProcessTouch.cpp` builds to 668 bytes, the retail size, with
non_reloc_diff 480. Control flow and calls match. Only register allocation
differs:

- Retail keeps xOffset/yOffset apart from x/y, in r9/fp, with copies at each
  branch end. It saves r8-fp and uses a 44-byte frame.
- Ours merges xOffset with x and saves only r8-sl, with a 40-byte frame.
- Retail loads each limit (minimumX..maximumY) straight into the offset
  register.

What fixed earlier differences:

- Declare the scale floats after `Application::GetInstance()`.
- `if (mode == Horizontal) y = 0; else if (mode == Vertical) x = 0;`
- Read the event bool through the other union member (releasedRight /
  releasedUp). This stops GCC from propagating the constant into the raise.
- Test `this->mode` again at the raise. This stops jump threading.

`SlideControlProcessTouchAlt.cpp` (attempt 6) puts each limit in the offset
variable. That gives non_reloc_diff 200 but 696 bytes, so the right pairing
probably sits between the two versions.

The _ZThn8_ thunk (0x2be22c) is EXACT from unit
slide-control-process-touch, which uses the first version's body.

## Diagnosis r21-d18 (no changed form compiled; attempts unchanged: 6)

The base is `SlideControlProcessTouchAlt.cpp`, recompiled unchanged (696 B, 200 different bytes). It matches retail up
to 0xda and has retail's frame. Causes of the rest:

- Size and block order: retail negates the limit before it stores 1.0. Each pair of clamped arms then ends in the same
  five instructions and GCC merges them. The saved form has four copies. With both merges added to the graph of the
  saved form, the simulator gives retail's complete block order; without them it gives the saved form's order.
- Tail registers: the body stands inside `if (flags & 1) { ... }`, as in AnalogStick::processTouch. See
  `Wheel::processTouch`, which matched with this change.
- Extra copy of the fraction in the `x >= 0` arm: one local for the whole function instead of one per arm.
- Operand order of the `y < 0` compare: `-y` is computed before the limit is read.

Open: retail has fraction, xOffset and yOffset in r8, r9 and fp, the saved form in fp, r8 and r9. One shared fraction
raises its priority from 302 to about 354 by estimate, against 368 for xOffset, so this may not be enough. The full text
is in the round 21 proposal 0x2be240 (confidence medium).
