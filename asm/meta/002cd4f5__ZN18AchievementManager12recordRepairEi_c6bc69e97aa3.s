/* _ZN18AchievementManager12recordRepairEi
 * AchievementManager::recordRepair(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70153
 * Address: 0x002cd4f5  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70153
 * Status: analysis listing
 */

002cd4f4 <_ZN18AchievementManager12recordRepairEi>:
  2cd4f4:	b570      	push	{r4, r5, r6, lr}
  2cd4f6:	1c0d      	adds	r5, r1, #0
  2cd4f8:	1c04      	adds	r4, r0, #0
  2cd4fa:	210d      	movs	r1, #13
  2cd4fc:	2201      	movs	r2, #1
  2cd4fe:	f7ff ff8b 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd502:	1c2a      	adds	r2, r5, #0
  2cd504:	1c20      	adds	r0, r4, #0
  2cd506:	2112      	movs	r1, #18
  2cd508:	f7ff fe76 	bl	2cd1f8 <_ZN18AchievementManager10setMaxStatEii>
  2cd50c:	bd70      	pop	{r4, r5, r6, pc}
