/* _ZN5Menus11Achievement6UpdateEv
 * Menus::Achievement::Update()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51714
 * Address: 0x0035a459  Size: 0x80
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51714
 * Status: analysis listing
 */

0035a458 <_ZN5Menus11Achievement6UpdateEv>:
  35a458:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  35a45a:	1c05      	adds	r5, r0, #0
  35a45c:	6f00      	ldr	r0, [r0, #112]
  35a45e:	f724 ee78 	blx	27f150 <_stack+0x1ff150>
  35a462:	1c0f      	adds	r7, r1, #0
  35a464:	1c06      	adds	r6, r0, #0
  35a466:	f72a fdb7 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  35a46a:	f733 fe13 	bl	28e094 <_ZNK12StateMachine12getTimeStampEv>
  35a46e:	1c0b      	adds	r3, r1, #0
  35a470:	1c02      	adds	r2, r0, #0
  35a472:	1c39      	adds	r1, r7, #0
  35a474:	1c30      	adds	r0, r6, #0
  35a476:	f724 ead0 	blx	27ea18 <_stack+0x1fea18>
  35a47a:	f724 ece4 	blx	27ee44 <_stack+0x1fee44>
  35a47e:	6728      	str	r0, [r5, #112]
  35a480:	f7ae fc82 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  35a484:	1c07      	adds	r7, r0, #0
  35a486:	f773 fc67 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  35a48a:	4c11      	ldr	r4, [pc, #68]	(35a4d0 <_ZN5Menus11Achievement6UpdateEv+0x78>)
  35a48c:	6f2b      	ldr	r3, [r5, #112]
  35a48e:	1c06      	adds	r6, r0, #0
  35a490:	447c      	add	r4, pc
  35a492:	2b00      	cmp	r3, #0
  35a494:	db04      	blt.n	35a4a0 <_ZN5Menus11Achievement6UpdateEv+0x48>
  35a496:	1c38      	adds	r0, r7, #0
  35a498:	f7ac fc5e 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  35a49c:	2800      	cmp	r0, #0
  35a49e:	d005      	beq.n	35a4ac <_ZN5Menus11Achievement6UpdateEv+0x54>
  35a4a0:	f7fb fd1c 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35a4a4:	2101      	movs	r1, #1
  35a4a6:	f7fa ff43 	bl	355330 <_ZN11MenuManager3popEb>
  35a4aa:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  35a4ac:	6870      	ldr	r0, [r6, #4]
  35a4ae:	f78a fc4f 	bl	2e4d50 <_ZNK7Mission8getStateEv>
  35a4b2:	2800      	cmp	r0, #0
  35a4b4:	d004      	beq.n	35a4c0 <_ZN5Menus11Achievement6UpdateEv+0x68>
  35a4b6:	6870      	ldr	r0, [r6, #4]
  35a4b8:	f78a fc4a 	bl	2e4d50 <_ZNK7Mission8getStateEv>
  35a4bc:	2804      	cmp	r0, #4
  35a4be:	d1ef      	bne.n	35a4a0 <_ZN5Menus11Achievement6UpdateEv+0x48>
  35a4c0:	4b04      	ldr	r3, [pc, #16]	(35a4d4 <_ZN5Menus11Achievement6UpdateEv+0x7c>)
  35a4c2:	58e3      	ldr	r3, [r4, r3]
  35a4c4:	6818      	ldr	r0, [r3, #0]
  35a4c6:	f736 f933 	bl	290730 <_ZN11CHudManager21isAnyMessageDisplayedEv>
  35a4ca:	2800      	cmp	r0, #0
  35a4cc:	d0ed      	beq.n	35a4aa <_ZN5Menus11Achievement6UpdateEv+0x52>
  35a4ce:	e7e7      	b.n	35a4a0 <_ZN5Menus11Achievement6UpdateEv+0x48>
  35a4d0:	003196f4 	.word	0x003196f4
  35a4d4:	000034a4 	.word	0x000034a4
