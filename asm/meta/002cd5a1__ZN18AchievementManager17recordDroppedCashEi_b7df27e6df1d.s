/* _ZN18AchievementManager17recordDroppedCashEi
 * AchievementManager::recordDroppedCash(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62423
 * Address: 0x002cd5a1  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62423
 * Status: analysis listing
 */

002cd5a0 <_ZN18AchievementManager17recordDroppedCashEi>:
  2cd5a0:	b570      	push	{r4, r5, r6, lr}
  2cd5a2:	1c0c      	adds	r4, r1, #0
  2cd5a4:	1c05      	adds	r5, r0, #0
  2cd5a6:	1c22      	adds	r2, r4, #0
  2cd5a8:	2108      	movs	r1, #8
  2cd5aa:	f7ff ff35 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd5ae:	1c28      	adds	r0, r5, #0
  2cd5b0:	210a      	movs	r1, #10
  2cd5b2:	1c22      	adds	r2, r4, #0
  2cd5b4:	f7ff ff30 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd5b8:	bd70      	pop	{r4, r5, r6, pc}
