/* _ZN18AchievementManager25clearAmbulanceSideMissionEv
 * AchievementManager::clearAmbulanceSideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46808
 * Address: 0x002cd401  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46808
 * Status: analysis listing
 */

002cd400 <_ZN18AchievementManager25clearAmbulanceSideMissionEv>:
  2cd400:	b510      	push	{r4, lr}
  2cd402:	212b      	movs	r1, #43
  2cd404:	f7ff ffe2 	bl	2cd3cc <_ZN18AchievementManager9clearStatEi>
  2cd408:	bd10      	pop	{r4, pc}
