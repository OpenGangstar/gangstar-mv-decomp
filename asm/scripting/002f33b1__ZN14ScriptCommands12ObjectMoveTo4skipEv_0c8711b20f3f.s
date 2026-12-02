/* _ZN14ScriptCommands12ObjectMoveTo4skipEv
 * ScriptCommands::ObjectMoveTo::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67425
 * Address: 0x002f33b1  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67425
 * Status: analysis listing
 */

002f33b0 <_ZN14ScriptCommands12ObjectMoveTo4skipEv>:
  2f33b0:	b530      	push	{r4, r5, lr}
  2f33b2:	1c03      	adds	r3, r0, #0
  2f33b4:	b085      	sub	sp, #20
  2f33b6:	6840      	ldr	r0, [r0, #4]
  2f33b8:	69d9      	ldr	r1, [r3, #28]
  2f33ba:	f7f4 fd5d 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f33be:	1e04      	subs	r4, r0, #0
  2f33c0:	d008      	beq.n	2f33d4 <_ZN14ScriptCommands12ObjectMoveTo4skipEv+0x24>
  2f33c2:	1c20      	adds	r0, r4, #0
  2f33c4:	f7aa fa3c 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2f33c8:	2800      	cmp	r0, #0
  2f33ca:	d003      	beq.n	2f33d4 <_ZN14ScriptCommands12ObjectMoveTo4skipEv+0x24>
  2f33cc:	4b0d      	ldr	r3, [pc, #52]	(2f3404 <_ZN14ScriptCommands12ObjectMoveTo4skipEv+0x54>)
  2f33ce:	5ce3      	ldrb	r3, [r4, r3]
  2f33d0:	2b00      	cmp	r3, #0
  2f33d2:	d101      	bne.n	2f33d8 <_ZN14ScriptCommands12ObjectMoveTo4skipEv+0x28>
  2f33d4:	b005      	add	sp, #20
  2f33d6:	bd30      	pop	{r4, r5, pc}
  2f33d8:	2106      	movs	r1, #6
  2f33da:	6822      	ldr	r2, [r4, #0]
  2f33dc:	9100      	str	r1, [sp, #0]
  2f33de:	217d      	movs	r1, #125
  2f33e0:	9101      	str	r1, [sp, #4]
  2f33e2:	23c4      	movs	r3, #196
  2f33e4:	2100      	movs	r1, #0
  2f33e6:	9102      	str	r1, [sp, #8]
  2f33e8:	005b      	lsls	r3, r3, #1
  2f33ea:	58d5      	ldr	r5, [r2, r3]
  2f33ec:	22fe      	movs	r2, #254
  2f33ee:	1c20      	adds	r0, r4, #0
  2f33f0:	2153      	movs	r1, #83
  2f33f2:	0592      	lsls	r2, r2, #22
  2f33f4:	2300      	movs	r3, #0
  2f33f6:	47a8      	blx	r5
  2f33f8:	1c20      	adds	r0, r4, #0
  2f33fa:	2101      	movs	r1, #1
  2f33fc:	f019 ff4c 	bl	30d298 <_ZN9Character12resetTurningEb>
  2f3400:	e7e8      	b.n	2f33d4 <_ZN14ScriptCommands12ObjectMoveTo4skipEv+0x24>
  2f3402:	46c0      	nop			(mov r8, r8)
  2f3404:	00000664 	.word	0x00000664
