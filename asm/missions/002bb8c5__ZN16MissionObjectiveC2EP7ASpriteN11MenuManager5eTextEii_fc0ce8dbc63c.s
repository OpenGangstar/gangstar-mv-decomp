/* _ZN16MissionObjectiveC2EP7ASpriteN11MenuManager5eTextEii
 * MissionObjective::MissionObjective(ASprite*, MenuManager::eText, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70140
 * Address: 0x002bb8c5  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionObjective; source-marker subsystem differs:ui
 * Source file candidate: Message.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70140
 * Status: analysis listing
 */

002bb8c4 <_ZN16MissionObjectiveC2EP7ASpriteN11MenuManager5eTextEii>:
  2bb8c4:	b530      	push	{r4, r5, lr}
  2bb8c6:	b083      	sub	sp, #12
  2bb8c8:	1c04      	adds	r4, r0, #0
  2bb8ca:	9806      	ldr	r0, [sp, #24]
  2bb8cc:	4d08      	ldr	r5, [pc, #32]	(2bb8f0 <_ZN16MissionObjectiveC2EP7ASpriteN11MenuManager5eTextEii+0x2c>)
  2bb8ce:	9000      	str	r0, [sp, #0]
  2bb8d0:	1c20      	adds	r0, r4, #0
  2bb8d2:	f7ff ff97 	bl	2bb804 <_ZN7MessageC2EP7ASpriteN11MenuManager5eTextEii>
  2bb8d6:	4b07      	ldr	r3, [pc, #28]	(2bb8f4 <_ZN16MissionObjectiveC2EP7ASpriteN11MenuManager5eTextEii+0x30>)
  2bb8d8:	447d      	add	r5, pc
  2bb8da:	b003      	add	sp, #12
  2bb8dc:	58eb      	ldr	r3, [r5, r3]
  2bb8de:	1c20      	adds	r0, r4, #0
  2bb8e0:	1c1a      	adds	r2, r3, #0
  2bb8e2:	3208      	adds	r2, #8
  2bb8e4:	6022      	str	r2, [r4, #0]
  2bb8e6:	3374      	adds	r3, #116
  2bb8e8:	3250      	adds	r2, #80
  2bb8ea:	6062      	str	r2, [r4, #4]
  2bb8ec:	60a3      	str	r3, [r4, #8]
  2bb8ee:	bd30      	pop	{r4, r5, pc}
  2bb8f0:	003b82ac 	.word	0x003b82ac
  2bb8f4:	00000e8c 	.word	0x00000e8c
