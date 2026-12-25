# Vehicle::getCollisionRect research

## Update 2026-12-25: matched

The function is byte-exact in `src/game/vehicles/Vehicle.cpp` (unit `tu-vehicle`), after 4 more attempts (10 in all).

| Form | Change | Size | Result |
|---|---|---:|---|
| 7 | the exact West Coast Hustle form (without its angle store and unused reads) with this unit's real classes | 692 | everything after the loop exact; loop order wrong |
| 8 | `x` and `y` as two locals that are updated in place | 700 | rotation order right; both products worked out before the stores |
| 9 | rotation columns as members of `b2Body`; the point is stored and then scaled in place | 692 | 4 bytes: the two position components loaded in the wrong order |
| 10 | `position.x` read into a local before `y` is updated | 692 | exact |

What decided it:

- GCC does not substitute a value into the statement that redefines the same variable. With `y += ...` and `x += ...`
  the rotated values are therefore worked out first, as in retail.
- Loop-invariant loads are moved before the loop in the order of their first use, and only when the member is read
  directly. The rotation columns read through pointer arithmetic were moved by another pass, in another order.

The history below is unchanged.

Inactive source for `_ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf`,
Miami retail Thumb `0x347f25`, 692 bytes. Adapted from WCH Vehicle.cpp. Not
verified; no credit. Standard Thumb flags. External bindings: `__aeabi_fmul`,
`__aeabi_fadd`, `__aeabi_fsub`, `LevelObject::isEnabled`,
`LevelObject::GetRight`, `LevelObject::GetFront`. The PC literals are only
float constants 100.0f and 3.0f (no GOT use).

Layout evidence: collisionBody +0x250; b2Body xf at +0x04 (position +4/+8,
R.col1 +12/+16, R.col2 +20/+24), shape list +0x64; shape next +0x08; polygon
vertices +0x58.

Retail inner loop order: rot.x = vx*col1.x + vy*col2.x (operands v first),
rot.y = vx*col1.y + vy*col2.y, then rot.y + pos.y, then rot.x + pos.x, then
x*100 stored, then y*100 stored. Spill slots: sp+0 pos.x, sp+4 col2.y,
sp+8 col1.y, sp+12 pos.y, sp+16 col2.x, fp col1.x; frame 100 bytes.

Attempts (6): b2Mul(xf, v) + constructor scaling (closest: same frame,
only the second fmul operand order and the translation-add order differ);
WCH x/y local form; explicit p.y-then-p.x; WCH dead angle-store hack; store
then scale in place (frame grows to 108); b2Mul with v-first operands.
GCC's TER sinks each translation add to its single use, so rot.x + pos.x is
computed before rot.y. The current file is the closest form.

Next hypothesis: give the y translation a second use or a memory round-trip
that blocks TER. The WCH unused member reads, which changed SSA name reuse,
are one example. The post-loop corner code has not been compared yet.

## Diagnosis, worker r21-d24 (no attempt used)

Retail's loop computes `rx`, `ry`, `y = ry + py`, `x = rx + px`, and then stores `x * 100` and `y * 100`. For this order
GCC must not substitute `rx` and `y` into their uses. It refuses to do so when the variable that is defined and the variable that
is substituted have the same root, as in the exact West Coast Hustle form (`float x = r.x; float y = r.y; y += pos.y; ...`).
Attempt 4 already tried a form of this kind, so there is no proposal.

Free recheck 2026-12-25 (not counted): `VehicleCollisionRect.cpp` in today's `Vehicle.cpp`: 696/692, 410 differing bytes.
