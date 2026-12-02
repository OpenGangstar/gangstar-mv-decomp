/* _ZN18AchievementManager15recordNbArrestsEv
 * AchievementManager::recordNbArrests()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53027
 * Address: 0x002cd4dd  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53027
 * Status: analysis listing
 */

002cd4dc <_ZN18AchievementManager15recordNbArrestsEv>:
  2cd4dc:	b510      	push	{r4, lr}
  2cd4de:	2121      	movs	r1, #33
  2cd4e0:	2201      	movs	r2, #1
  2cd4e2:	f7ff ff99 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd4e6:	bd10      	pop	{r4, pc}
