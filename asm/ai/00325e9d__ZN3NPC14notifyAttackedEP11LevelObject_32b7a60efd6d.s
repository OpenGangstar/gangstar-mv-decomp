/* _ZN3NPC14notifyAttackedEP11LevelObject
 * NPC::notifyAttacked(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69664
 * Address: 0x00325e9d  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69664
 * Status: analysis listing
 */

00325e9c <_ZN3NPC14notifyAttackedEP11LevelObject>:
  325e9c:	b530      	push	{r4, r5, lr}
  325e9e:	4c0d      	ldr	r4, [pc, #52]	(325ed4 <_ZN3NPC14notifyAttackedEP11LevelObject+0x38>)
  325ea0:	b085      	sub	sp, #20
  325ea2:	1c05      	adds	r5, r0, #0
  325ea4:	447c      	add	r4, pc
  325ea6:	2900      	cmp	r1, #0
  325ea8:	d012      	beq.n	325ed0 <_ZN3NPC14notifyAttackedEP11LevelObject+0x34>
  325eaa:	4b0b      	ldr	r3, [pc, #44]	(325ed8 <_ZN3NPC14notifyAttackedEP11LevelObject+0x3c>)
  325eac:	50c1      	str	r1, [r0, r3]
  325eae:	f778 fb5b 	bl	29e568 <_ZN17GameObjectManager9isCritterEP11LevelObject>
  325eb2:	2800      	cmp	r0, #0
  325eb4:	d10c      	bne.n	325ed0 <_ZN3NPC14notifyAttackedEP11LevelObject+0x34>
  325eb6:	4b09      	ldr	r3, [pc, #36]	(325edc <_ZN3NPC14notifyAttackedEP11LevelObject+0x40>)
  325eb8:	a901      	add	r1, sp, #4
  325eba:	608d      	str	r5, [r1, #8]
  325ebc:	58e3      	ldr	r3, [r4, r3]
  325ebe:	6818      	ldr	r0, [r3, #0]
  325ec0:	2313      	movs	r3, #19
  325ec2:	604b      	str	r3, [r1, #4]
  325ec4:	4b06      	ldr	r3, [pc, #24]	(325ee0 <_ZN3NPC14notifyAttackedEP11LevelObject+0x44>)
  325ec6:	58e3      	ldr	r3, [r4, r3]
  325ec8:	3308      	adds	r3, #8
  325eca:	9301      	str	r3, [sp, #4]
  325ecc:	f04b f896 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  325ed0:	b005      	add	sp, #20
  325ed2:	bd30      	pop	{r4, r5, pc}
  325ed4:	0034dce0 	.word	0x0034dce0
  325ed8:	0000064c 	.word	0x0000064c
  325edc:	00000504 	.word	0x00000504
  325ee0:	00002bbc 	.word	0x00002bbc
