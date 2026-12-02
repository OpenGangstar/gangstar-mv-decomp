/* _ZN18AchievementManager19recordBadgesEscapedEi
 * AchievementManager::recordBadgesEscaped(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71429
 * Address: 0x002cd4d1  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71429
 * Status: analysis listing
 */

002cd4d0 <_ZN18AchievementManager19recordBadgesEscapedEi>:
  2cd4d0:	b510      	push	{r4, lr}
  2cd4d2:	1c0a      	adds	r2, r1, #0
  2cd4d4:	2115      	movs	r1, #21
  2cd4d6:	f7ff ff9f 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd4da:	bd10      	pop	{r4, pc}
