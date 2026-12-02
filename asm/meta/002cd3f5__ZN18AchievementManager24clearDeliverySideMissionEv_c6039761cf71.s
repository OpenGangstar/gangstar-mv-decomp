/* _ZN18AchievementManager24clearDeliverySideMissionEv
 * AchievementManager::clearDeliverySideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59636
 * Address: 0x002cd3f5  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59636
 * Status: analysis listing
 */

002cd3f4 <_ZN18AchievementManager24clearDeliverySideMissionEv>:
  2cd3f4:	b510      	push	{r4, lr}
  2cd3f6:	212c      	movs	r1, #44
  2cd3f8:	f7ff ffe8 	bl	2cd3cc <_ZN18AchievementManager9clearStatEi>
  2cd3fc:	bd10      	pop	{r4, pc}
