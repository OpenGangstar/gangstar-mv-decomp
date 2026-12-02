/* _ZN18AchievementManager16recordHealthPackERK4Item
 * AchievementManager::recordHealthPack(Item const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48504
 * Address: 0x002cd565  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48504
 * Status: analysis listing
 */

002cd564 <_ZN18AchievementManager16recordHealthPackERK4Item>:
  2cd564:	b570      	push	{r4, r5, r6, lr}
  2cd566:	1c0d      	adds	r5, r1, #0
  2cd568:	2201      	movs	r2, #1
  2cd56a:	2106      	movs	r1, #6
  2cd56c:	1c04      	adds	r4, r0, #0
  2cd56e:	f7ff ff53 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd572:	1c28      	adds	r0, r5, #0
  2cd574:	f054 fd32 	bl	321fdc <_ZNK4Item5getIdEv>
  2cd578:	2127      	movs	r1, #39
  2cd57a:	1c02      	adds	r2, r0, #0
  2cd57c:	1c20      	adds	r0, r4, #0
  2cd57e:	f7ff fe97 	bl	2cd2b0 <_ZN18AchievementManager14updateMaskStatEii>
  2cd582:	bd70      	pop	{r4, r5, r6, pc}
