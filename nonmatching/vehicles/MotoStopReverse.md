# Moto::Stop and Moto::_processReverse research

Inactive source for `_ZN4Moto4StopEv` (Thumb `0x34186d`, 88 bytes) and
`_ZN4Moto15_processReverseEi` (Thumb `0x3414c5`, 76 bytes). Reconstructed
from Miami retail assembly. Not verified; no credit. Standard Thumb flags.
The class view is copied from `src/game/vehicles/Moto.cpp`; that unit's other
16 Moto members match exactly.

Each function plays a rider animation (158 or 159) through the dispatch at
Character+0x188 with `(id, 1.0f, 0, 6, 125, 0)`. The call is skipped when
the rider is null or Character+0x64c is nonzero. `_processReverse` then sets
+0x1ac to the negated float at +0x90. Stop calls `Vehicle::Stop` first,
checks the rider dispatch at +0x88, and finally clears +0x458.

Attempts (3): flat `&&` guards; nested `if (rider) { if (!flag) ... }`; an
inline `playRiderAnimation` helper shared with `_processAccel`.

Remaining diff: retail moves the animation-call block after the function
epilogue and branches back. With flat guards GCC keeps the call inline,
although register use matches. With nested guards Stop gets the right block
layout, but the zero 4th argument is loaded into r2 instead of reusing r3.
`_processReverse` stays inline in every form. `Moto::_processAccel` uses the
same guard and matches exactly with a nested form.

Next hypothesis: give the guard field a different type or source expression
(e.g. a Character accessor, or `rider->unknown64c == 0` against a pointer or
bool) so GCC's branch prediction marks the call block unlikely.
