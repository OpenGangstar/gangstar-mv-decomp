/* _ZN18AchievementManager16recordShopWeaponEi
 * AchievementManager::recordShopWeapon(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66402
 * Address: 0x002cd2ed  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66402
 * Status: analysis listing
 */

002cd2ec <_ZN18AchievementManager16recordShopWeaponEi>:
  2cd2ec:	b510      	push	{r4, lr}
  2cd2ee:	1c0a      	adds	r2, r1, #0
  2cd2f0:	2125      	movs	r1, #37
  2cd2f2:	f7ff ffdd 	bl	2cd2b0 <_ZN18AchievementManager14updateMaskStatEii>
  2cd2f6:	bd10      	pop	{r4, pc}
