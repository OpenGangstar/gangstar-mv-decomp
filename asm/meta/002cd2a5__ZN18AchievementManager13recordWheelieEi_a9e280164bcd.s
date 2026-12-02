/* _ZN18AchievementManager13recordWheelieEi
 * AchievementManager::recordWheelie(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71787
 * Address: 0x002cd2a5  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71787
 * Status: analysis listing
 */

002cd2a4 <_ZN18AchievementManager13recordWheelieEi>:
  2cd2a4:	b510      	push	{r4, lr}
  2cd2a6:	1c0a      	adds	r2, r1, #0
  2cd2a8:	2119      	movs	r1, #25
  2cd2aa:	f7ff ffa5 	bl	2cd1f8 <_ZN18AchievementManager10setMaxStatEii>
  2cd2ae:	bd10      	pop	{r4, pc}
