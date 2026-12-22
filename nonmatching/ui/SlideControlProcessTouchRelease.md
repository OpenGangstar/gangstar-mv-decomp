# SlideControl::processTouchRelease and its thunk (nonmatching)

Source: [SlideControlProcessTouchRelease.cpp](SlideControlProcessTouchRelease.cpp)
(got-tools-v3.2, usual Thumb flags).

| Symbol | Address | Size | Best result |
| --- | --- | --- | --- |
| `_ZN12SlideControl19processTouchReleaseEv` | 0x2be198 | 132 | 152 B: block layout only |
| `_ZThn8_N12SlideControl19processTouchReleaseEv` | 0x2be184 | 20 | emitted; verify once the function matches |

Unit context:
- Selected symbols: the function and its ARM thunk at 0x2be184.
- External: `EventManager::raise`.
- GOT globals:
  - `_ZN12EventManager14s_eventManagerE` (0x67408c)
  - `_ZTV24EvLeftRightStickReleased` (0x675660)
  - `_ZTV21EvUpDownStickReleased` (0x6753bc)

The event constructors must take the id through the `IEvent(int)` base constructor. That gives
retail's store order: eventID, vptr, first, second. The stack events are never destroyed, and
the event classes need a non-inline destructor so that no weak vtable or destructor is emitted.

Remaining difference:
- Retail lays out the reset block (offset = 0, then `releaseTouch` while bit 0 is set) as the
  fall-through, with both event raises out of line, each branching back to it.
- GCC places the horizontal raise as the fall-through and duplicates the reset block after the
  vertical raise (20 bytes larger).
- Same bytes with an early return, a nested `if (isActive())`, and the raise moved into an
  inline member. 3 attempts.

Next hypothesis: the original keeps the raise in a separate non-trivial helper that GCC
predicts as cold.
