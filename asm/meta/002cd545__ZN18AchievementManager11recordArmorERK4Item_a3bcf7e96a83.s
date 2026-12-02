/* _ZN18AchievementManager11recordArmorERK4Item
 * AchievementManager::recordArmor(Item const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51607
 * Address: 0x002cd545  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51607
 * Status: analysis listing
 */

002cd544 <_ZN18AchievementManager11recordArmorERK4Item>:
  2cd544:	b570      	push	{r4, r5, r6, lr}
  2cd546:	1c0d      	adds	r5, r1, #0
  2cd548:	2201      	movs	r2, #1
  2cd54a:	2107      	movs	r1, #7
  2cd54c:	1c04      	adds	r4, r0, #0
  2cd54e:	f7ff ff63 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd552:	1c28      	adds	r0, r5, #0
  2cd554:	f054 fd42 	bl	321fdc <_ZNK4Item5getIdEv>
  2cd558:	2128      	movs	r1, #40
  2cd55a:	1c02      	adds	r2, r0, #0
  2cd55c:	1c20      	adds	r0, r4, #0
  2cd55e:	f7ff fea7 	bl	2cd2b0 <_ZN18AchievementManager14updateMaskStatEii>
  2cd562:	bd70      	pop	{r4, r5, r6, pc}
