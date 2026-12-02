/* _ZN18AchievementManager20recordDistanceByBoatEv
 * AchievementManager::recordDistanceByBoat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68317
 * Address: 0x002cd5d5  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68317
 * Status: analysis listing
 */

002cd5d4 <_ZN18AchievementManager20recordDistanceByBoatEv>:
  2cd5d4:	b510      	push	{r4, lr}
  2cd5d6:	211c      	movs	r1, #28
  2cd5d8:	2201      	movs	r2, #1
  2cd5da:	f7ff ff1d 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd5de:	bd10      	pop	{r4, pc}
