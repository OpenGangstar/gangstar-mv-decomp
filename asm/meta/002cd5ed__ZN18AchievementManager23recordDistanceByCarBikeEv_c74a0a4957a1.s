/* _ZN18AchievementManager23recordDistanceByCarBikeEv
 * AchievementManager::recordDistanceByCarBike()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47627
 * Address: 0x002cd5ed  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47627
 * Status: analysis listing
 */

002cd5ec <_ZN18AchievementManager23recordDistanceByCarBikeEv>:
  2cd5ec:	b510      	push	{r4, lr}
  2cd5ee:	211d      	movs	r1, #29
  2cd5f0:	2201      	movs	r2, #1
  2cd5f2:	f7ff ff11 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd5f6:	bd10      	pop	{r4, pc}
