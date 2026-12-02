/* _ZN18AchievementManager15recordCarStolenEi
 * AchievementManager::recordCarStolen(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55740
 * Address: 0x002cd4e9  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55740
 * Status: analysis listing
 */

002cd4e8 <_ZN18AchievementManager15recordCarStolenEi>:
  2cd4e8:	b510      	push	{r4, lr}
  2cd4ea:	2114      	movs	r1, #20
  2cd4ec:	2201      	movs	r2, #1
  2cd4ee:	f7ff ff93 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd4f2:	bd10      	pop	{r4, pc}
