# Character::move(float, float) (0x3137fc, 452 B): nonmatching

Source: `CharacterMove.cpp` (unit `character-move`, removed from config).

Control flow and branch layout now match. The empty `if (actionInterruptible) {} else return;`
form gives the retail `bne/b` sense. The remaining difference is register
allocation: retail keeps the getWeapon vtable offset (316) in r8 inside the
`meleeMode` block, so it saves r8 in the prologue and needs only a 16-byte
frame with the quaternion at sp. GCC spills that constant to [sp,#4]
instead, which gives a 28-byte frame and puts the quaternion at sp+8.

Tried:
- passing calculateRotation() directly to setRotation (worse: r6/r7 swap);
- combining both early-return conditions into one `||` (worse layout);
- splitting the `meleeMode && getWeapon() && isMelee()` test into nested ifs (same bytes).

Field notes: +0x10 scene node (vt+156 setRotation(quaternion)), +0x2c CharacterAnimator,
+0x33c current animation, +0x3b0 camera offset enable, +0x430..0x440 pending action
state (reset to 0/-1), +0x455/+0x456/+0x48c movement blockers, +0x4a9 action
interruptible, +0x584 bit0 moving, +0x674 stopped, +0x684 melee mode.
Character vtable: +272 isInCover?, +316 getWeapon.
