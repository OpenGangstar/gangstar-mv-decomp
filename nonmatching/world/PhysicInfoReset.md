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
