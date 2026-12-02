/* _ZN14ScriptCommands17ActorUpdateHurdle5setupEv
 * ScriptCommands::ActorUpdateHurdle::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63506
 * Address: 0x002f40a5  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63506
 * Status: analysis listing
 */

002f40a4 <_ZN14ScriptCommands17ActorUpdateHurdle5setupEv>:
  2f40a4:	b530      	push	{r4, r5, lr}
  2f40a6:	1c03      	adds	r3, r0, #0
  2f40a8:	b085      	sub	sp, #20
  2f40aa:	6840      	ldr	r0, [r0, #4]
  2f40ac:	6959      	ldr	r1, [r3, #20]
  2f40ae:	f7f3 fee3 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f40b2:	1c04      	adds	r4, r0, #0
  2f40b4:	302c      	adds	r0, #44
  2f40b6:	f040 fd87 	bl	334bc8 <_ZNK17CharacterAnimator20isMainAnimationEndedEv>
  2f40ba:	2800      	cmp	r0, #0
  2f40bc:	d014      	beq.n	2f40e8 <_ZN14ScriptCommands17ActorUpdateHurdle5setupEv+0x44>
  2f40be:	1c20      	adds	r0, r4, #0
  2f40c0:	f01c fd00 	bl	310ac4 <_ZN9Character15resetCollisionsEv>
  2f40c4:	4b09      	ldr	r3, [pc, #36]	(2f40ec <_ZN14ScriptCommands17ActorUpdateHurdle5setupEv+0x48>)
  2f40c6:	6821      	ldr	r1, [r4, #0]
  2f40c8:	2200      	movs	r2, #0
  2f40ca:	2006      	movs	r0, #6
  2f40cc:	54e2      	strb	r2, [r4, r3]
  2f40ce:	9000      	str	r0, [sp, #0]
  2f40d0:	23c4      	movs	r3, #196
  2f40d2:	207d      	movs	r0, #125
  2f40d4:	005b      	lsls	r3, r3, #1
  2f40d6:	9001      	str	r0, [sp, #4]
  2f40d8:	9202      	str	r2, [sp, #8]
  2f40da:	22fe      	movs	r2, #254
  2f40dc:	58cd      	ldr	r5, [r1, r3]
  2f40de:	1c20      	adds	r0, r4, #0
  2f40e0:	2153      	movs	r1, #83
  2f40e2:	0592      	lsls	r2, r2, #22
  2f40e4:	2300      	movs	r3, #0
  2f40e6:	47a8      	blx	r5
  2f40e8:	b005      	add	sp, #20
  2f40ea:	bd30      	pop	{r4, r5, pc}
  2f40ec:	00000455 	.word	0x00000455
