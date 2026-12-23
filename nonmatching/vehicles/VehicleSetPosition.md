# Vehicle::SetPosition near miss

- Symbol: `_ZN7Vehicle11SetPositionERKN6glitch4core8vector3dIfEE`, retail 0x3482f0, 160 bytes.
- Source: `VehicleSetPosition.cpp`. Compiled size 160/160.
- Only difference: two instructions are scheduled in a different order before the `b2Body::SetXForm` call.
  - Retail (0x34834a): `mov r1, sp`, then `mov r0, r8`.
  - Ours: `mov r0, r8`, then `mov r1, sp`.
  - An earlier version of this note named the angle load instead. That was wrong for the saved form.
- Tried without effect (8 variants):
  - a named b2Vec2 local
  - a b2Body* local
  - an inline `GetAngle()`
  - an angle local placed before or after the vector
  - `b2Vec2::Set`
  - a const-ref temporary

Attempts: at least 8, over the limit of 6. No new form may be compiled without a ruling.

## Diagnosis r19-diag2 (saved form recompiled unchanged; no new form compiled)

Cause, from the sched2 dependence table: the copies to r0 and r1 are ready together with the same priority (12)
and the same number of dependents (r0: insns 61, 56, 52; r1: 61, 57, 52), so the original order puts r0 first.
Insn 56 is the next copy to r0. If the call itself sets r0, because it returns a value, that dependence belongs
to the call and the r0 copy has only two dependents. The r1 copy then goes first, as in retail. A snippet with
unrelated types showed this change in the dependence table (`void` against `bool` callee).

Box2D 2.0 and the West Coast Hustle header `src/game/core/Physics.h` both declare the function as returning `bool`.

Proposal, not compiled: keep the saved source and change one declaration in `class b2Body`:

```cpp
    bool SetXForm(const b2Vec2& position, float angle);
```

Prediction: this covers the only difference, giving 160/160 bytes. Confidence about 95%.
