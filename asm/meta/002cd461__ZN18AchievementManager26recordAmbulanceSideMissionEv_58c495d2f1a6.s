/* _ZN18AchievementManager26recordAmbulanceSideMissionEv
 * AchievementManager::recordAmbulanceSideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57773
 * Address: 0x002cd461  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57773
 * Status: analysis listing
 */

002cd460 <_ZN18AchievementManager26recordAmbulanceSideMissionEv>:
  2cd460:	b510      	push	{r4, lr}
  2cd462:	212b      	movs	r1, #43
  2cd464:	2201      	movs	r2, #1
  2cd466:	f7ff ffd7 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd46a:	bd10      	pop	{r4, pc}
