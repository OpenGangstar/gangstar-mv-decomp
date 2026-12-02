/* _ZN18AchievementManager18recordMissionEndedEv
 * AchievementManager::recordMissionEnded()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46172
 * Address: 0x002cd441  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46172
 * Status: analysis listing
 */

002cd440 <_ZN18AchievementManager18recordMissionEndedEv>:
  2cd440:	b510      	push	{r4, lr}
  2cd442:	1c04      	adds	r4, r0, #0
  2cd444:	212d      	movs	r1, #45
  2cd446:	2201      	movs	r2, #1
  2cd448:	f7ff ffe6 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd44c:	1c20      	adds	r0, r4, #0
  2cd44e:	f7ff fca7 	bl	2ccda0 <_ZN18AchievementManager18updateProgressStatEv>
  2cd452:	bd10      	pop	{r4, pc}
