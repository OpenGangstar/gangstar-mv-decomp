/* _ZN18AchievementManager18recordVehicleSpeedEi
 * AchievementManager::recordVehicleSpeed(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48982
 * Address: 0x002cd28d  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48982
 * Status: analysis listing
 */

002cd28c <_ZN18AchievementManager18recordVehicleSpeedEi>:
  2cd28c:	b510      	push	{r4, lr}
  2cd28e:	1c0a      	adds	r2, r1, #0
  2cd290:	210e      	movs	r1, #14
  2cd292:	f7ff ffb1 	bl	2cd1f8 <_ZN18AchievementManager10setMaxStatEii>
  2cd296:	bd10      	pop	{r4, pc}
