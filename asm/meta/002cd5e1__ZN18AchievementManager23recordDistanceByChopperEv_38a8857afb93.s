/* _ZN18AchievementManager23recordDistanceByChopperEv
 * AchievementManager::recordDistanceByChopper()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67641
 * Address: 0x002cd5e1  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67641
 * Status: analysis listing
 */

002cd5e0 <_ZN18AchievementManager23recordDistanceByChopperEv>:
  2cd5e0:	b510      	push	{r4, lr}
  2cd5e2:	211e      	movs	r1, #30
  2cd5e4:	2201      	movs	r2, #1
  2cd5e6:	f7ff ff17 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd5ea:	bd10      	pop	{r4, pc}
