/* _ZN18AchievementManager15AchievementRuleD1Ev
 * AchievementManager::AchievementRule::~AchievementRule()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58411
 * Address: 0x002cd6d5  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58411
 * Status: analysis listing
 */

002cd6d4 <_ZN18AchievementManager15AchievementRuleD1Ev>:
  2cd6d4:	b510      	push	{r4, lr}
  2cd6d6:	1c04      	adds	r4, r0, #0
  2cd6d8:	6903      	ldr	r3, [r0, #16]
  2cd6da:	6940      	ldr	r0, [r0, #20]
  2cd6dc:	4283      	cmp	r3, r0
  2cd6de:	d001      	beq.n	2cd6e4 <_ZN18AchievementManager15AchievementRuleD1Ev+0x10>
  2cd6e0:	6163      	str	r3, [r4, #20]
  2cd6e2:	1c18      	adds	r0, r3, #0
  2cd6e4:	2800      	cmp	r0, #0
  2cd6e6:	d002      	beq.n	2cd6ee <_ZN18AchievementManager15AchievementRuleD1Ev+0x1a>
  2cd6e8:	2100      	movs	r1, #0
  2cd6ea:	f7b3 fe65 	bl	2813b8 <_Z10CustomFreePvi>
  2cd6ee:	1c20      	adds	r0, r4, #0
  2cd6f0:	bd10      	pop	{r4, pc}
