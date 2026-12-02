/* _ZN18AchievementManager19recordShopCarRentalEi
 * AchievementManager::recordShopCarRental(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72182
 * Address: 0x002cd2e1  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72182
 * Status: analysis listing
 */

002cd2e0 <_ZN18AchievementManager19recordShopCarRentalEi>:
  2cd2e0:	b510      	push	{r4, lr}
  2cd2e2:	1c0a      	adds	r2, r1, #0
  2cd2e4:	2126      	movs	r1, #38
  2cd2e6:	f7ff ffe3 	bl	2cd2b0 <_ZN18AchievementManager14updateMaskStatEii>
  2cd2ea:	bd10      	pop	{r4, pc}
