/* _ZN18AchievementManager15recordCashSpentEi
 * AchievementManager::recordCashSpent(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47129
 * Address: 0x002cd539  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47129
 * Status: analysis listing
 */

002cd538 <_ZN18AchievementManager15recordCashSpentEi>:
  2cd538:	b510      	push	{r4, lr}
  2cd53a:	1c0a      	adds	r2, r1, #0
  2cd53c:	210b      	movs	r1, #11
  2cd53e:	f7ff ff6b 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd542:	bd10      	pop	{r4, pc}
