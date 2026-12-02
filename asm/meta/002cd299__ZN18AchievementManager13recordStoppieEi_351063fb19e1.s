/* _ZN18AchievementManager13recordStoppieEi
 * AchievementManager::recordStoppie(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63901
 * Address: 0x002cd299  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63901
 * Status: analysis listing
 */

002cd298 <_ZN18AchievementManager13recordStoppieEi>:
  2cd298:	b510      	push	{r4, lr}
  2cd29a:	1c0a      	adds	r2, r1, #0
  2cd29c:	211a      	movs	r1, #26
  2cd29e:	f7ff ffab 	bl	2cd1f8 <_ZN18AchievementManager10setMaxStatEii>
  2cd2a2:	bd10      	pop	{r4, pc}
