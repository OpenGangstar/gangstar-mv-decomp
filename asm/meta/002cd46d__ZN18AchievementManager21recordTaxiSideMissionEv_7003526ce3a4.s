/* _ZN18AchievementManager21recordTaxiSideMissionEv
 * AchievementManager::recordTaxiSideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53150
 * Address: 0x002cd46d  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53150
 * Status: analysis listing
 */

002cd46c <_ZN18AchievementManager21recordTaxiSideMissionEv>:
  2cd46c:	b510      	push	{r4, lr}
  2cd46e:	212a      	movs	r1, #42
  2cd470:	2201      	movs	r2, #1
  2cd472:	f7ff ffd1 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd476:	bd10      	pop	{r4, pc}
