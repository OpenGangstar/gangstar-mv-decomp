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

Attempts: 6 of 6, the limit. The current source is form 6: 300 of 300 bytes, 142 of 142 instructions, 82 changed
lines in the normalised diff. No credit.

Forms 1 to 4: continue-based loop with a wheel reference; hoisted `unsigned char` alpha local; nested-if form;
nested-if without the reference. All had a 52-byte frame, retail has 44.

Form 5 repeats the null test of the trail inside the branch that allocates it and leaves the iteration there. This
raises the frequency of the block that updates the trail (2204 of 9100 before). The register allocator then gives `&position` a
register instead of the constant 52, and frame, stack slots and most register homes agree with retail.

Form 6 moves the conversion of alpha to `unsigned char` from before the loop to the top of the loop body.
The compiler then computes it in the loop preheader, after the test of `wheelCount`, as retail does.

Remaining difference: retail computes the conversion after it has loaded 612 (`movs r0, #153`); ours does it before.
Otherwise the instructions agree, but the scratch registers of the loop are shifted by one step (r0, r1, r2 in
retail, r1, r2, r3 in ours), the alpha register is r5 instead of r7, and the scheduler orders a few
neighbouring instructions differently.

Next step, not compiled because of the limit: the value has to be converted inside the loop when the RTL loop
pass runs, so that this pass moves it out after the constant 612. Declare `const unsigned char shade` in the block that
updates the trail, before `up`, so that its definition and the store in the inlined `SetColor` are in different basic
blocks. In the same block the conversion is merged into the store, as in form 4. That is an inference
from the dumps of form 4 and from the listing.
