/* _ZN18AchievementManager16recordRanOverPedEv
 * AchievementManager::recordRanOverPed()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53418
 * Address: 0x002cd4c5  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53418
 * Status: analysis listing
 */

002cd4c4 <_ZN18AchievementManager16recordRanOverPedEv>:
  2cd4c4:	b510      	push	{r4, lr}
  2cd4c6:	2113      	movs	r1, #19
  2cd4c8:	2201      	movs	r2, #1
  2cd4ca:	f7ff ffa5 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd4ce:	bd10      	pop	{r4, pc}
