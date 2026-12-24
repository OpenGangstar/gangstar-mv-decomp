# GS3DStuff::checkPickableProximity (_ZN9GS3DStuff22checkPickableProximityEv, 0x2901fc, 320 B), nonmatching

Source: `GS3DStuffCheckPickableProximity.cpp`. This would be a GOT unit
(`GameObjectManager::s_gom`, `LevelObject::s_type`, `Player::s_player`, with
soft-float calls through the PLT).

The harness was not run. The best local opcode diff is 131 against 131
instructions. Apart from bl/blx (PLT) differences, it differs in three
places:
1. The final compare. Retail calls `__aeabi_fcmplt(distanceSq, radiusSq)`;
   GCC canonicalises ours to `__aeabi_fcmpgt(radiusSq, distanceSq)`. The
   operand loads are swapped (3 lines).
2. The `dy` result. Retail stores it to `[sp, #8]` one instruction earlier
   (before loading the height offset).
3. The literal pool. Retail orders the cold-block literals 75 then 10000;
   ours has 10000 then 75.

Already matched: the loop, the class-24 test, the height offset (as a
ternary), the radius selection (vehicle 300^2, flag 0x200 100^2,
otherwise 200^2), both getPosition calls and the distance arithmetic.

Compare forms tried, none of which changed the operand order:
- `d < r` and `r > d`;
- a named `distanceSq` local;
- a named delta vector;
- an irrlicht-style `getDistanceFromSQ`;
- an inline `IsCloser(d, r)` helper.

A default-initialised radius flips a branch, which is worse.

## Diagnosis, round 20 (2026-12-24, r20-regs2): two differences left, one explained; nothing compiled

The attempt count is unchanged (used up). With the flags of `tu-gs3dstuff` the literal pool is already
equal, so difference 3 is gone. 131 against 131 instructions.

1. **The compare.** The tree is `radiusSq_1 > D_63`. The operands follow the SSA versions, and the PHI of
   a user variable in the caller always gets a low one. Retail has the distance first, so the radius has a
   higher version than the distance. That fits a radius that is not a variable of this function, for
   example the result of an inline helper with several returns. The WCH counterpart in GS3DStuff.cpp has
   another algorithm and does not settle it.
2. **The store of dy.** In sched2 the store (insn 96) and the load of the height offset (insn 101) have the
   same priority, 271. The tie is broken by the number of dependents, 3 against 4. Retail has the store
   first, so its load has fewer dependents or its store more. This is not explained.

No complete form can be proposed.

Free recheck 2026-12-25 (not counted), `GS3DStuff::checkPickableProximity` (0x2901fc): `GS3DStuffCheckPickableProximity.cpp` in today's `tu-gs3dstuff`: 324/320, 122 differing bytes.
