/* _ZN18AchievementManager21recordNumPplBurntStatEv
 * AchievementManager::recordNumPplBurntStat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58136
 * Address: 0x002cd605  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58136
 * Status: analysis listing
 */

002cd604 <_ZN18AchievementManager21recordNumPplBurntStatEv>:
  2cd604:	b510      	push	{r4, lr}
  2cd606:	211b      	movs	r1, #27
  2cd608:	2201      	movs	r2, #1
  2cd60a:	f7ff ff05 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd60e:	bd10      	pop	{r4, pc}
