/* _ZN18AchievementManager20recordDistanceOnFootEv
 * AchievementManager::recordDistanceOnFoot()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51027
 * Address: 0x002cd5f9  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51027
 * Status: analysis listing
 */

002cd5f8 <_ZN18AchievementManager20recordDistanceOnFootEv>:
  2cd5f8:	b510      	push	{r4, lr}
  2cd5fa:	211f      	movs	r1, #31
  2cd5fc:	2201      	movs	r2, #1
  2cd5fe:	f7ff ff0b 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd602:	bd10      	pop	{r4, pc}
