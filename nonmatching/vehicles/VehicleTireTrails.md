# Vehicle::UpdateCarTireTrails research

Inactive source for `_ZN7Vehicle19UpdateCarTireTrailsEii`, Miami retail Thumb
`0x3487d1`, 300 bytes. Adapted from WCH Vehicle.cpp and Trail.h (SetColor).
Not verified; no credit.

Flags: the standard Thumb set (-O2 -march=armv5te -mthumb -fPIC
-ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables
-fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing).
External bindings: `__aeabi_fadd`, `__aeabi_fcmpgt`, `GS3DStuff::GetTrailMgr`,
`TrailMgr::AllocTrail`, `Trail::Update(vector3d&, vector3d&, bool)`.

Layout evidence: virtual gate at vtable +0x138; wheel records (72 bytes) at
Vehicle+0x88, count +0x84; wheel position +0x0c, onGround +0x34, trail +0x44;
skid float +0x264; flags +0x180 bit 1 with int +0x64 == 1; Trail color bytes
+0x40..+0x43 (alpha at +0x43); position gets +3.0f Z; up = (0,0,1).

Attempts (4): continue-based loop with a wheel reference; hoisted
`unsigned char` alpha local; nested-if form; nested-if without the reference.
All produce the same 300-byte function with a 52-byte frame (retail 44).

Remaining diff: GCC keeps the constant 52 (onGround offset) in `sl`, `&up` in
`fp` and spills `&position` to the stack. Retail rematerializes 52 per
iteration, keeps 0.0f in `sl`, `&position` in `fp`, `&up` in `r9`, and its
frame stores 612 (the skid offset) at sp+0, the converted alpha byte at sp+12
and the Y/Z sums at sp+4/sp+8.

Next hypothesis: a different source shape for the onGround/skid predicate
(an inline Wheel accessor or a per-wheel bool computed before the trail
code) that stops the 52 offset from being treated as loop invariant.
