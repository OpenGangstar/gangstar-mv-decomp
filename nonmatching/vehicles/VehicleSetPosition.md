# Vehicle::SetPosition near miss

- Symbol: `_ZN7Vehicle11SetPositionERKN6glitch4core8vector3dIfEE`, retail 0x3482f0, 160 bytes.
- Source: `VehicleSetPosition.cpp`. Compiled size 160/160.
- Only difference: two instructions are scheduled in a different order before the `b2Body::SetXForm` call.
  - Retail: `ldr r2,[r3,#56]` (load the angle), then `mov r1, sp`.
  - Ours: `mov r1, sp`, then the angle load.
- Tried without effect (8 variants):
  - a named b2Vec2 local
  - a b2Body* local
  - an inline `GetAngle()`
  - an angle local placed before or after the vector
  - `b2Vec2::Set`
  - a const-ref temporary

Attempts: at least 8, over the limit of 6. No new form may be compiled without a ruling.
