/* _ZN18AchievementManager4StatD1Ev
 * AchievementManager::Stat::~Stat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52534
 * Address: 0x002cd6b5  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52534
 * Status: analysis listing
 */

002cd6b4 <_ZN18AchievementManager4StatD1Ev>:
  2cd6b4:	b510      	push	{r4, lr}
  2cd6b6:	1c04      	adds	r4, r0, #0
  2cd6b8:	6903      	ldr	r3, [r0, #16]
  2cd6ba:	6940      	ldr	r0, [r0, #20]
  2cd6bc:	4283      	cmp	r3, r0
  2cd6be:	d001      	beq.n	2cd6c4 <_ZN18AchievementManager4StatD1Ev+0x10>
  2cd6c0:	6163      	str	r3, [r4, #20]
  2cd6c2:	1c18      	adds	r0, r3, #0
  2cd6c4:	2800      	cmp	r0, #0
  2cd6c6:	d002      	beq.n	2cd6ce <_ZN18AchievementManager4StatD1Ev+0x1a>
  2cd6c8:	2100      	movs	r1, #0
  2cd6ca:	f7b3 fe75 	bl	2813b8 <_Z10CustomFreePvi>
  2cd6ce:	1c20      	adds	r0, r4, #0
  2cd6d0:	bd10      	pop	{r4, pc}
