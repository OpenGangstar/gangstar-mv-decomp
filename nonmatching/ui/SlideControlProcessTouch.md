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
