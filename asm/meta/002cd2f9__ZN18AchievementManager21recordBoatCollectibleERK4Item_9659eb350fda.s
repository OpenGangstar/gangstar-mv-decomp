/* _ZN18AchievementManager21recordBoatCollectibleERK4Item
 * AchievementManager::recordBoatCollectible(Item const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61675
 * Address: 0x002cd2f9  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61675
 * Status: analysis listing
 */

002cd2f8 <_ZN18AchievementManager21recordBoatCollectibleERK4Item>:
  2cd2f8:	b510      	push	{r4, lr}
  2cd2fa:	1c04      	adds	r4, r0, #0
  2cd2fc:	1c08      	adds	r0, r1, #0
  2cd2fe:	f054 fe6d 	bl	321fdc <_ZNK4Item5getIdEv>
  2cd302:	2130      	movs	r1, #48
  2cd304:	1c02      	adds	r2, r0, #0
  2cd306:	1c20      	adds	r0, r4, #0
  2cd308:	f7ff ffd2 	bl	2cd2b0 <_ZN18AchievementManager14updateMaskStatEii>
  2cd30c:	bd10      	pop	{r4, pc}
