/* _ZN18AchievementManager17recordMissionCashEi
 * AchievementManager::recordMissionCash(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53295
 * Address: 0x002cd585  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53295
 * Status: analysis listing
 */

002cd584 <_ZN18AchievementManager17recordMissionCashEi>:
  2cd584:	b570      	push	{r4, r5, r6, lr}
  2cd586:	1c0c      	adds	r4, r1, #0
  2cd588:	1c05      	adds	r5, r0, #0
  2cd58a:	1c22      	adds	r2, r4, #0
  2cd58c:	2108      	movs	r1, #8
  2cd58e:	f7ff ff43 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd592:	1c28      	adds	r0, r5, #0
  2cd594:	2109      	movs	r1, #9
  2cd596:	1c22      	adds	r2, r4, #0
  2cd598:	f7ff ff3e 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd59c:	bd70      	pop	{r4, r5, r6, pc}
