/* _ZN14ScriptCommands6Dialog18setListenAnimationEv
 * ScriptCommands::Dialog::setListenAnimation()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70765
 * Address: 0x002fa475  Size: 0x80
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70765
 * Status: analysis listing
 */

002fa474 <_ZN14ScriptCommands6Dialog18setListenAnimationEv>:
  2fa474:	b570      	push	{r4, r5, r6, lr}
  2fa476:	6843      	ldr	r3, [r0, #4]
  2fa478:	b084      	sub	sp, #16
  2fa47a:	1c04      	adds	r4, r0, #0
  2fa47c:	695d      	ldr	r5, [r3, #20]
  2fa47e:	2d00      	cmp	r5, #0
  2fa480:	d007      	beq.n	2fa492 <_ZN14ScriptCommands6Dialog18setListenAnimationEv+0x1e>
  2fa482:	2345      	movs	r3, #69
  2fa484:	5cc3      	ldrb	r3, [r0, r3]
  2fa486:	2b00      	cmp	r3, #0
  2fa488:	d103      	bne.n	2fa492 <_ZN14ScriptCommands6Dialog18setListenAnimationEv+0x1e>
  2fa48a:	4b19      	ldr	r3, [pc, #100]	(2fa4f0 <_ZN14ScriptCommands6Dialog18setListenAnimationEv+0x7c>)
  2fa48c:	58eb      	ldr	r3, [r5, r3]
  2fa48e:	07da      	lsls	r2, r3, #31
  2fa490:	d501      	bpl.n	2fa496 <_ZN14ScriptCommands6Dialog18setListenAnimationEv+0x22>
  2fa492:	b004      	add	sp, #16
  2fa494:	bd70      	pop	{r4, r5, r6, pc}
  2fa496:	1c28      	adds	r0, r5, #0
  2fa498:	f794 f95a 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2fa49c:	2800      	cmp	r0, #0
  2fa49e:	d1f8      	bne.n	2fa492 <_ZN14ScriptCommands6Dialog18setListenAnimationEv+0x1e>
  2fa4a0:	f00e fc72 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fa4a4:	1c29      	adds	r1, r5, #0
  2fa4a6:	f00c fc93 	bl	306dd0 <_ZN13ScriptManager21removeRandomAnimationEP9Character>
  2fa4aa:	6921      	ldr	r1, [r4, #16]
  2fa4ac:	1c4b      	adds	r3, r1, #1
  2fa4ae:	d00a      	beq.n	2fa4c6 <_ZN14ScriptCommands6Dialog18setListenAnimationEv+0x52>
  2fa4b0:	6963      	ldr	r3, [r4, #20]
  2fa4b2:	2b00      	cmp	r3, #0
  2fa4b4:	d00b      	beq.n	2fa4ce <_ZN14ScriptCommands6Dialog18setListenAnimationEv+0x5a>
  2fa4b6:	f00e fc67 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fa4ba:	6963      	ldr	r3, [r4, #20]
  2fa4bc:	6922      	ldr	r2, [r4, #16]
  2fa4be:	1c29      	adds	r1, r5, #0
  2fa4c0:	425b      	negs	r3, r3
  2fa4c2:	f00c ff53 	bl	30736c <_ZN13ScriptManager18addRandomAnimationEP9Characterii>
  2fa4c6:	2201      	movs	r2, #1
  2fa4c8:	2345      	movs	r3, #69
  2fa4ca:	54e2      	strb	r2, [r4, r3]
  2fa4cc:	e7e1      	b.n	2fa492 <_ZN14ScriptCommands6Dialog18setListenAnimationEv+0x1e>
  2fa4ce:	2007      	movs	r0, #7
  2fa4d0:	682e      	ldr	r6, [r5, #0]
  2fa4d2:	9000      	str	r0, [sp, #0]
  2fa4d4:	2096      	movs	r0, #150
  2fa4d6:	0040      	lsls	r0, r0, #1
  2fa4d8:	22c4      	movs	r2, #196
  2fa4da:	9001      	str	r0, [sp, #4]
  2fa4dc:	9302      	str	r3, [sp, #8]
  2fa4de:	0052      	lsls	r2, r2, #1
  2fa4e0:	58b6      	ldr	r6, [r6, r2]
  2fa4e2:	22fe      	movs	r2, #254
  2fa4e4:	1c28      	adds	r0, r5, #0
  2fa4e6:	0592      	lsls	r2, r2, #22
  2fa4e8:	2300      	movs	r3, #0
  2fa4ea:	47b0      	blx	r6
  2fa4ec:	e7eb      	b.n	2fa4c6 <_ZN14ScriptCommands6Dialog18setListenAnimationEv+0x52>
  2fa4ee:	46c0      	nop			(mov r8, r8)
  2fa4f0:	00000584 	.word	0x00000584
