# SlideControl::processTouchRelease and its thunk (nonmatching)

Source: [SlideControlProcessTouchRelease.cpp](SlideControlProcessTouchRelease.cpp)
(got-tools-v3.2, usual Thumb flags).

| Symbol | Address | Size | Best result |
| --- | --- | --- | --- |
| `_ZN12SlideControl19processTouchReleaseEv` | 0x2be198 | 148 | 152 B: block layout only |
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

## Folding into tu-slide-control (r3-foldb)

The class view of `src/game/ui/SlideControl.cpp` gives the same difference (156 B):

| Form | Result |
| --- | --- |
| placement-new events, or `raise(EvLeftRightStickReleased(...))` temporaries with inline destructors | 156 B, same bytes |
| reset block first with its own return, raises after it | 176 B |
| both events built, one `raise` through a conditional reference | 140 B, one call instead of two |

The thunk has the retail bytes in each case, but it cannot be selected on its own in
`miami_tu_v1`: a body larger than retail needs `oversize_bounds`, and a smaller one is
refused with `extra-only bindings are allowed only on legacy units`. It stays out until
the body matches.

Checked again on 2026-12-24 (r14-lost) against got-tools v3.7.15, without a compile: nothing changed for
the thunk 0x2be184. The compiler emits it only with a definition of its target. Retail's target has 148
bytes (0x2be198 to 0x2be22c) and the compiled forms have 140, 152, 156 and 176, so none can be an extra
definition. An extra of the right size would still be refused, because only it would use
`EventManager::raise`, `s_eventManager` and the two event vtables. The old unit
`slide-control-process-touch-release` was a legacy unit, where `oversize_bounds` is allowed. The function
has 6 attempts, which is the limit.
