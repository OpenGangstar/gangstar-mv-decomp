# PhysicInfo::Reset near match

Miami Thumb 0x2a50c9, 216 bytes. Adapted from WCH PhysicAttributes.cpp:438, with the larger Miami layout taken from retail stores. Externals: Box2DUserInfo::~Box2DUserInfo 0x28e795, Box2DUserInfo::Free 0x28f5b9, b2World::DestroyBody 0x56cb61.

Flags: the usual Thumb set with -mtune=xscale -fno-strict-aliasing.

| Attempt | Change | First diff |
| --- | --- | --- |
| C1 | WCH statement order, int words at +4/+44/+48 | +0x8 (zero constants shared wrongly) |
| C2 | statements in retail store order | +0x8, worse |
| C3 | C1 plus member-wise vector operator= | +0x8 |
| C4 | +4/+44/+48 typed float (shares the float-zero register like retail) | +0x4a |
| C5 (kept) | vector164 and the +200 flag before vector152 | +0x8b |
| C6 | `info` hoisted out of the loop | same as C5 |

C5 matches every byte up to the body loop: all field stores, the literal pool and the loop shape. The only remaining difference is a register swap: retail uses r6 for the loop counter and r5 for the Box2DUserInfo pointer, and C5 has them the other way round (`movs r5, #0` / `mov r8, r5` / `ldr r6, [r1, r7]` ... `adds r5, #1` / `cmp r5, #12`).

Next hypothesis: write the loop as a pointer walk over `bodies` with a separate count, or as a do-while, so the counter pseudo is allocated after the user-info temporary.

## Round 21 (r21-d2)

Cause of the r5/r6 exchange: the allocator goes by weight, and the user info pointer has less weight here (2662) than the loop counter (2845). Writing
`if (bodies[i]->userData) { delete static_cast<Box2DUserInfo*>(bodies[i]->userData); bodies[i]->userData = 0; }` keeps 85% on that arm instead of about
70%, which gives about 2900 and retail's order. It is written down as the round 21 proposal and has not been compiled. Attempts: 8 counted (6 earlier, 2 in round 21). In round 21 two snippets repeated its body loop (test, free, clear, call) with other names, one of them in the proposed `delete` form. Under the stricter snippet rule these count as attempts, although none was compared with retail and the function itself was not compiled in a changed form.
70%, which gives about 2900 and retail's order. It is written down as the round 21 proposal and has not been compiled. Attempts: 6 of 6.

## Attempt 9: `PhysicInfoReset.patch`, object match

Round 21, worker r21-x2; one extra compile allowed by the user. Attempts so far: 9 (six above, two compiler snippets that repeated the loop, and this form).

`delete static_cast<Box2DUserInfo*>(bodies[i]->userData)` inside the test of the same pointer. Result: object match. All
216 bytes agree with retail outside the relocation fields, and the three calls name retail's targets in retail's
order. With only this patch the other selections of the unit stay the same.

It is not selected, so it has no credit. The function is WEAK in retail, and the verifier accepts a WEAK
selection only as a COMDAT that the compiler emits. The approved text defines it out of line, which gives a
GLOBAL symbol ("retail WEAK (COMDAT) selection must be a compiler-emitted COMDAT definition in a section group").
The next form is this one with `inline` on the definition. That changes the source, so it needs the user's
permission; it was not compiled.
