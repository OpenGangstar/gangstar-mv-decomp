/* _ZN18AchievementManager10recordJumpEi
 * AchievementManager::recordJump(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49418
 * Address: 0x002cd23d  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49418
 * Status: analysis listing
 */

002cd23c <_ZN18AchievementManager10recordJumpEi>:
  2cd23c:	b510      	push	{r4, lr}
  2cd23e:	1c0a      	adds	r2, r1, #0
  2cd240:	2110      	movs	r1, #16
  2cd242:	f7ff ffd9 	bl	2cd1f8 <_ZN18AchievementManager10setMaxStatEii>
  2cd246:	bd10      	pop	{r4, pc}
