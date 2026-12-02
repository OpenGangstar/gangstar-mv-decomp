/* _ZN18AchievementManager17recordFallToDeathEv
 * AchievementManager::recordFallToDeath()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60408
 * Address: 0x002cd5c9  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60408
 * Status: analysis listing
 */

002cd5c8 <_ZN18AchievementManager17recordFallToDeathEv>:
  2cd5c8:	b510      	push	{r4, lr}
  2cd5ca:	212e      	movs	r1, #46
  2cd5cc:	2201      	movs	r2, #1
  2cd5ce:	f7ff ff23 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd5d2:	bd10      	pop	{r4, pc}
