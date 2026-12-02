/* _ZN18AchievementManager20clearTaxiSideMissionEv
 * AchievementManager::clearTaxiSideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57633
 * Address: 0x002cd40d  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57633
 * Status: analysis listing
 */

002cd40c <_ZN18AchievementManager20clearTaxiSideMissionEv>:
  2cd40c:	b510      	push	{r4, lr}
  2cd40e:	212a      	movs	r1, #42
  2cd410:	f7ff ffdc 	bl	2cd3cc <_ZN18AchievementManager9clearStatEi>
  2cd414:	bd10      	pop	{r4, pc}
