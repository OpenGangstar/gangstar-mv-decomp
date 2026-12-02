/* _ZN18AchievementManager11recordDriftEi
 * AchievementManager::recordDrift(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65636
 * Address: 0x002cd249  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65636
 * Status: analysis listing
 */

002cd248 <_ZN18AchievementManager11recordDriftEi>:
  2cd248:	b510      	push	{r4, lr}
  2cd24a:	1c0a      	adds	r2, r1, #0
  2cd24c:	210f      	movs	r1, #15
  2cd24e:	f7ff ffd3 	bl	2cd1f8 <_ZN18AchievementManager10setMaxStatEii>
  2cd252:	bd10      	pop	{r4, pc}
