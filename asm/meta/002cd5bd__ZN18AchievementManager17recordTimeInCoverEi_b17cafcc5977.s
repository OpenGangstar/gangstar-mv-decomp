/* _ZN18AchievementManager17recordTimeInCoverEi
 * AchievementManager::recordTimeInCover(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46369
 * Address: 0x002cd5bd  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46369
 * Status: analysis listing
 */

002cd5bc <_ZN18AchievementManager17recordTimeInCoverEi>:
  2cd5bc:	b510      	push	{r4, lr}
  2cd5be:	1c0a      	adds	r2, r1, #0
  2cd5c0:	2120      	movs	r1, #32
  2cd5c2:	f7ff ff29 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd5c6:	bd10      	pop	{r4, pc}
