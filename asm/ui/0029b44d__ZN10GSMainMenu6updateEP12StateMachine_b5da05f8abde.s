/* _ZN10GSMainMenu6updateEP12StateMachine
 * GSMainMenu::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66265
 * Address: 0x0029b44d  Size: 0xec
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMainMenu
 * Source file candidate: GSMainMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66265
 * Status: analysis listing
 */

0029b44c <_ZN10GSMainMenu6updateEP12StateMachine>:
  29b44c:	b570      	push	{r4, r5, r6, lr}
  29b44e:	4c35      	ldr	r4, [pc, #212]	(29b524 <_ZN10GSMainMenu6updateEP12StateMachine+0xd8>)
  29b450:	447c      	add	r4, pc
  29b452:	f0ba fd43 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b456:	f0b9 fac9 	bl	3549ec <_ZNK11MenuManager15areAnimsEnabledEv>
  29b45a:	2800      	cmp	r0, #0
  29b45c:	d028      	beq.n	29b4b0 <_ZN10GSMainMenu6updateEP12StateMachine+0x64>
  29b45e:	f7e6 ffd3 	bl	282408 <_ZN11Application11GetInstanceEv>
  29b462:	4d31      	ldr	r5, [pc, #196]	(29b528 <_ZN10GSMainMenu6updateEP12StateMachine+0xdc>)
  29b464:	5943      	ldr	r3, [r0, r5]
  29b466:	685b      	ldr	r3, [r3, #4]
  29b468:	2b06      	cmp	r3, #6
  29b46a:	d02d      	beq.n	29b4c8 <_ZN10GSMainMenu6updateEP12StateMachine+0x7c>
  29b46c:	f7e6 ffcc 	bl	282408 <_ZN11Application11GetInstanceEv>
  29b470:	5943      	ldr	r3, [r0, r5]
  29b472:	685b      	ldr	r3, [r3, #4]
  29b474:	2b05      	cmp	r3, #5
  29b476:	d038      	beq.n	29b4ea <_ZN10GSMainMenu6updateEP12StateMachine+0x9e>
  29b478:	f0ba fd30 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b47c:	f0b9 fa78 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29b480:	492a      	ldr	r1, [pc, #168]	(29b52c <_ZN10GSMainMenu6updateEP12StateMachine+0xe0>)
  29b482:	2201      	movs	r2, #1
  29b484:	1861      	adds	r1, r4, r1
  29b486:	f116 fa55 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29b48a:	f0ba fd27 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b48e:	f0b9 fa6f 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29b492:	4927      	ldr	r1, [pc, #156]	(29b530 <_ZN10GSMainMenu6updateEP12StateMachine+0xe4>)
  29b494:	2200      	movs	r2, #0
  29b496:	1861      	adds	r1, r4, r1
  29b498:	f116 fa4c 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29b49c:	f0ba fd1e 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b4a0:	f0b9 fa66 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29b4a4:	4923      	ldr	r1, [pc, #140]	(29b534 <_ZN10GSMainMenu6updateEP12StateMachine+0xe8>)
  29b4a6:	2200      	movs	r2, #0
  29b4a8:	1861      	adds	r1, r4, r1
  29b4aa:	f116 fa43 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29b4ae:	bd70      	pop	{r4, r5, r6, pc}
  29b4b0:	f0ba fd14 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b4b4:	2101      	movs	r1, #1
  29b4b6:	f0b9 fa93 	bl	3549e0 <_ZN11MenuManager11enableAnimsEb>
  29b4ba:	f7e6 ffa5 	bl	282408 <_ZN11Application11GetInstanceEv>
  29b4be:	4d1a      	ldr	r5, [pc, #104]	(29b528 <_ZN10GSMainMenu6updateEP12StateMachine+0xdc>)
  29b4c0:	5943      	ldr	r3, [r0, r5]
  29b4c2:	685b      	ldr	r3, [r3, #4]
  29b4c4:	2b06      	cmp	r3, #6
  29b4c6:	d1d1      	bne.n	29b46c <_ZN10GSMainMenu6updateEP12StateMachine+0x20>
  29b4c8:	f0ba fd08 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b4cc:	f0b9 fa50 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29b4d0:	4916      	ldr	r1, [pc, #88]	(29b52c <_ZN10GSMainMenu6updateEP12StateMachine+0xe0>)
  29b4d2:	2200      	movs	r2, #0
  29b4d4:	1861      	adds	r1, r4, r1
  29b4d6:	f116 fa2d 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29b4da:	f0ba fcff 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b4de:	f0b9 fa47 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29b4e2:	4913      	ldr	r1, [pc, #76]	(29b530 <_ZN10GSMainMenu6updateEP12StateMachine+0xe4>)
  29b4e4:	2201      	movs	r2, #1
  29b4e6:	1861      	adds	r1, r4, r1
  29b4e8:	e7d6      	b.n	29b498 <_ZN10GSMainMenu6updateEP12StateMachine+0x4c>
  29b4ea:	f0ba fcf7 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b4ee:	f0b9 fa3f 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29b4f2:	490e      	ldr	r1, [pc, #56]	(29b52c <_ZN10GSMainMenu6updateEP12StateMachine+0xe0>)
  29b4f4:	2200      	movs	r2, #0
  29b4f6:	1861      	adds	r1, r4, r1
  29b4f8:	f116 fa1c 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29b4fc:	f0ba fcee 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b500:	f0b9 fa36 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29b504:	490a      	ldr	r1, [pc, #40]	(29b530 <_ZN10GSMainMenu6updateEP12StateMachine+0xe4>)
  29b506:	2200      	movs	r2, #0
  29b508:	1861      	adds	r1, r4, r1
  29b50a:	f116 fa13 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29b50e:	f0ba fce5 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b512:	f0b9 fa2d 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29b516:	4907      	ldr	r1, [pc, #28]	(29b534 <_ZN10GSMainMenu6updateEP12StateMachine+0xe8>)
  29b518:	2201      	movs	r2, #1
  29b51a:	1861      	adds	r1, r4, r1
  29b51c:	f116 fa0a 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29b520:	e7c5      	b.n	29b4ae <_ZN10GSMainMenu6updateEP12StateMachine+0x62>
  29b522:	46c0      	nop			(mov r8, r8)
  29b524:	003d8734 	.word	0x003d8734
  29b528:	000179e0 	.word	0x000179e0
  29b52c:	fff45270 	.word	0xfff45270
  29b530:	fff4527c 	.word	0xfff4527c
  29b534:	fff45288 	.word	0xfff45288
