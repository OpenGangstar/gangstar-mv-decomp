# Vehicle::SetPosition (0x3482f0, 160 bytes): matched

Symbol: `_ZN7Vehicle11SetPositionERKN6glitch4core8vector3dIfEE`, Thumb 0x3482f1. Status: matched with one form beyond
the limit of six, which the user allowed. At least eight forms were compiled before it, so it is at least the ninth.
The source is in `src/game/vehicles/Vehicle.cpp`, unit `tu-vehicle`.

## What decided the match

`b2Body::SetXForm` returns `bool`, as in Box2D 2.0 and the West Coast Hustle header `src/game/core/Physics.h`. The
earlier forms declared it `void`. The body is the one from the last near miss.

The near miss had `mov r0, r8` before `mov r1, sp` ahead of the call; retail has them the other way round. Both
copies were ready together with the same priority and three dependents each, so the original order decided. A call
that returns a value sets r0 itself. The r0 copy then loses its dependence on the next copy to r0, has only two
dependents, and is scheduled after the r1 copy.

Tried earlier without effect: a named b2Vec2 local, a b2Body* local, an inline `GetAngle()`, an angle local placed
before or after the vector, `b2Vec2::Set`, and a const-ref temporary.
