/* _ZN18AchievementManager25recordDeliverySideMissionEv
 * AchievementManager::recordDeliverySideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58339
 * Address: 0x002cd455  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58339
 * Status: analysis listing
 */

002cd454 <_ZN18AchievementManager25recordDeliverySideMissionEv>:
  2cd454:	b510      	push	{r4, lr}
  2cd456:	212c      	movs	r1, #44
  2cd458:	2201      	movs	r2, #1
  2cd45a:	f7ff ffdd 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd45e:	bd10      	pop	{r4, pc}
