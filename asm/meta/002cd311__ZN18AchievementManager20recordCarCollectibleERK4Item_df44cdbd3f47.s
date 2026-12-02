/* _ZN18AchievementManager20recordCarCollectibleERK4Item
 * AchievementManager::recordCarCollectible(Item const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63601
 * Address: 0x002cd311  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63601
 * Status: analysis listing
 */

002cd310 <_ZN18AchievementManager20recordCarCollectibleERK4Item>:
  2cd310:	b510      	push	{r4, lr}
  2cd312:	1c04      	adds	r4, r0, #0
  2cd314:	1c08      	adds	r0, r1, #0
  2cd316:	f054 fe61 	bl	321fdc <_ZNK4Item5getIdEv>
  2cd31a:	212f      	movs	r1, #47
  2cd31c:	1c02      	adds	r2, r0, #0
  2cd31e:	1c20      	adds	r0, r4, #0
  2cd320:	f7ff ffc6 	bl	2cd2b0 <_ZN18AchievementManager14updateMaskStatEii>
  2cd324:	bd10      	pop	{r4, pc}
