# MissionConditionProtectCar constructors near miss

- Symbols:
  - `_ZN26MissionConditionProtectCarC1EP7Vehiclei`, retail 0x2e639c (Thumb), 48 bytes, GLOBAL.
  - `_ZN26MissionConditionProtectCarC2EP7Vehiclei`, retail 0x2e63cc (Thumb), 48 bytes, GLOBAL.
- Source: `MissionConditionProtectCarCtor.cpp`. It is a snapshot of `tu-mission-condition-protect-car` (`src/game/missions/MissionConditionProtectCar.cpp`) with the constructor added.
- Result: the compiled size is 48/48 and every instruction is present. Only the scheduling of two instructions in the prologue differs (8 non-relocation bytes):
  - Retail: `str r2,[r4,#8]; ldr r2,[pc,#32]; add r3,pc; ldr r0,[r3,r0]; ldr r3,[r3,r2]; str r1,[r4,#4]; adds r0,#8`
  - Ours:   `str r2,[r4,#8]; add r3,pc; ldr r2,[pc,#28]; ldr r0,[r3,r0]; str r1,[r4,#4]; ldr r3,[r3,r2]; adds r0,#8`
  - Retail loads the `s_hudManager` GOT slot before it stores `target`. GCC 4.4 stores `target` one instruction earlier, and it loads the literal-pool offset after `add r3,pc`.
- Tried, with no change:
  - initializer list `target(target), failureCause(failureCause)` (the snapshot);
  - body assignments in both orders;
  - `failureCause` in the initializer list and `target` assigned in the body;
  - a local `CHudManager* hud` copy, with and without a renamed parameter.
- Not tried: a non-inline base `IMissionCondition` constructor, or changing the parameter or field types.

One more form (worker r4-ui): `useDriveBadBGInSpyGauge` declared as returning `bool`. No change.
The constructors are at the attempt limit.

Hint: MissionConditionStayBetween's constructors have the same kind of difference and match when
their unit is compiled without `-fno-strict-aliasing`. That has not been tried here. It suggests
that retail's compiler could tell the `target` store and the `s_hudManager` load apart.
