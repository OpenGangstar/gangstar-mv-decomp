/* _ZN16MissionObjectiveC1EP7ASpriteN11MenuManager5eTextEii
 * MissionObjective::MissionObjective(ASprite*, MenuManager::eText, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71207
 * Address: 0x002bb891  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionObjective; source-marker subsystem differs:ui
 * Source file candidate: Message.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71207
 * Status: analysis listing
 */

002bb890 <_ZN16MissionObjectiveC1EP7ASpriteN11MenuManager5eTextEii>:
  2bb890:	b530      	push	{r4, r5, lr}
  2bb892:	b083      	sub	sp, #12
  2bb894:	1c04      	adds	r4, r0, #0
  2bb896:	9806      	ldr	r0, [sp, #24]
  2bb898:	4d08      	ldr	r5, [pc, #32]	(2bb8bc <_ZN16MissionObjectiveC1EP7ASpriteN11MenuManager5eTextEii+0x2c>)
  2bb89a:	9000      	str	r0, [sp, #0]
  2bb89c:	1c20      	adds	r0, r4, #0
  2bb89e:	f7ff ffb1 	bl	2bb804 <_ZN7MessageC2EP7ASpriteN11MenuManager5eTextEii>
  2bb8a2:	4b07      	ldr	r3, [pc, #28]	(2bb8c0 <_ZN16MissionObjectiveC1EP7ASpriteN11MenuManager5eTextEii+0x30>)
  2bb8a4:	447d      	add	r5, pc
  2bb8a6:	b003      	add	sp, #12
  2bb8a8:	58eb      	ldr	r3, [r5, r3]
  2bb8aa:	1c20      	adds	r0, r4, #0
  2bb8ac:	1c1a      	adds	r2, r3, #0
  2bb8ae:	3208      	adds	r2, #8
  2bb8b0:	6022      	str	r2, [r4, #0]
  2bb8b2:	3374      	adds	r3, #116
  2bb8b4:	3250      	adds	r2, #80
  2bb8b6:	6062      	str	r2, [r4, #4]
  2bb8b8:	60a3      	str	r3, [r4, #8]
  2bb8ba:	bd30      	pop	{r4, r5, pc}
  2bb8bc:	003b82e0 	.word	0x003b82e0
  2bb8c0:	00000e8c 	.word	0x00000e8c
