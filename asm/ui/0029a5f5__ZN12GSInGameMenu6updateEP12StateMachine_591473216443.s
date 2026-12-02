/* _ZN12GSInGameMenu6updateEP12StateMachine
 * GSInGameMenu::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53011
 * Address: 0x0029a5f5  Size: 0x144
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: GSInGameMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53011
 * Status: analysis listing
 */

0029a5f4 <_ZN12GSInGameMenu6updateEP12StateMachine>:
  29a5f4:	b5f0      	push	{r4, r5, r6, r7, lr}
  29a5f6:	b083      	sub	sp, #12
  29a5f8:	1c05      	adds	r5, r0, #0
  29a5fa:	1c0e      	adds	r6, r1, #0
  29a5fc:	f7e7 ff04 	bl	282408 <_ZN11Application11GetInstanceEv>
  29a600:	4c47      	ldr	r4, [pc, #284]	(29a720 <_ZN12GSInGameMenu6updateEP12StateMachine+0x12c>)
  29a602:	686b      	ldr	r3, [r5, #4]
  29a604:	1c07      	adds	r7, r0, #0
  29a606:	447c      	add	r4, pc
  29a608:	2b01      	cmp	r3, #1
  29a60a:	d038      	beq.n	29a67e <_ZN12GSInGameMenu6updateEP12StateMachine+0x8a>
  29a60c:	2b02      	cmp	r3, #2
  29a60e:	d016      	beq.n	29a63e <_ZN12GSInGameMenu6updateEP12StateMachine+0x4a>
  29a610:	2b00      	cmp	r3, #0
  29a612:	d112      	bne.n	29a63a <_ZN12GSInGameMenu6updateEP12StateMachine+0x46>
  29a614:	68a8      	ldr	r0, [r5, #8]
  29a616:	f7e4 ed9c 	blx	27f150 <_stack+0x1ff150>
  29a61a:	9000      	str	r0, [sp, #0]
  29a61c:	9101      	str	r1, [sp, #4]
  29a61e:	1c30      	adds	r0, r6, #0
  29a620:	f7f3 fd38 	bl	28e094 <_ZNK12StateMachine12getTimeStampEv>
  29a624:	1c02      	adds	r2, r0, #0
  29a626:	1c0b      	adds	r3, r1, #0
  29a628:	9800      	ldr	r0, [sp, #0]
  29a62a:	9901      	ldr	r1, [sp, #4]
  29a62c:	f7e4 e9f4 	blx	27ea18 <_stack+0x1fea18>
  29a630:	f7e4 ec08 	blx	27ee44 <_stack+0x1fee44>
  29a634:	60a8      	str	r0, [r5, #8]
  29a636:	2800      	cmp	r0, #0
  29a638:	dd4b      	ble.n	29a6d2 <_ZN12GSInGameMenu6updateEP12StateMachine+0xde>
  29a63a:	b003      	add	sp, #12
  29a63c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29a63e:	68a8      	ldr	r0, [r5, #8]
  29a640:	f7e4 ed86 	blx	27f150 <_stack+0x1ff150>
  29a644:	9000      	str	r0, [sp, #0]
  29a646:	9101      	str	r1, [sp, #4]
  29a648:	1c30      	adds	r0, r6, #0
  29a64a:	f7f3 fd23 	bl	28e094 <_ZNK12StateMachine12getTimeStampEv>
  29a64e:	1c02      	adds	r2, r0, #0
  29a650:	1c0b      	adds	r3, r1, #0
  29a652:	9800      	ldr	r0, [sp, #0]
  29a654:	9901      	ldr	r1, [sp, #4]
  29a656:	f7e4 e9e0 	blx	27ea18 <_stack+0x1fea18>
  29a65a:	f7e4 ebf4 	blx	27ee44 <_stack+0x1fee44>
  29a65e:	60a8      	str	r0, [r5, #8]
  29a660:	2800      	cmp	r0, #0
  29a662:	dcea      	bgt.n	29a63a <_ZN12GSInGameMenu6updateEP12StateMachine+0x46>
  29a664:	f7ea fc9a 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  29a668:	f0d5 f85e 	bl	36f728 <_ZN12SoundManager15resumeAllSoundsEv>
  29a66c:	4b2d      	ldr	r3, [pc, #180]	(29a724 <_ZN12GSInGameMenu6updateEP12StateMachine+0x130>)
  29a66e:	58e3      	ldr	r3, [r4, r3]
  29a670:	6818      	ldr	r0, [r3, #0]
  29a672:	f0cc fde3 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  29a676:	1c30      	adds	r0, r6, #0
  29a678:	f7f3 fdfc 	bl	28e274 <_ZN12StateMachine8popStateEv>
  29a67c:	e7dd      	b.n	29a63a <_ZN12GSInGameMenu6updateEP12StateMachine+0x46>
  29a67e:	f0bb fc2d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29a682:	f0ba f979 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  29a686:	692b      	ldr	r3, [r5, #16]
  29a688:	4298      	cmp	r0, r3
  29a68a:	dcd6      	bgt.n	29a63a <_ZN12GSInGameMenu6updateEP12StateMachine+0x46>
  29a68c:	2302      	movs	r3, #2
  29a68e:	606b      	str	r3, [r5, #4]
  29a690:	f0bb fc24 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29a694:	23fc      	movs	r3, #252
  29a696:	005b      	lsls	r3, r3, #1
  29a698:	5cc3      	ldrb	r3, [r0, r3]
  29a69a:	2b00      	cmp	r3, #0
  29a69c:	d036      	beq.n	29a70c <_ZN12GSInGameMenu6updateEP12StateMachine+0x118>
  29a69e:	23af      	movs	r3, #175
  29a6a0:	005b      	lsls	r3, r3, #1
  29a6a2:	60eb      	str	r3, [r5, #12]
  29a6a4:	60ab      	str	r3, [r5, #8]
  29a6a6:	4b20      	ldr	r3, [pc, #128]	(29a728 <_ZN12GSInGameMenu6updateEP12StateMachine+0x134>)
  29a6a8:	58e3      	ldr	r3, [r4, r3]
  29a6aa:	781a      	ldrb	r2, [r3, #0]
  29a6ac:	2a00      	cmp	r2, #0
  29a6ae:	d10c      	bne.n	29a6ca <_ZN12GSInGameMenu6updateEP12StateMachine+0xd6>
  29a6b0:	4b1e      	ldr	r3, [pc, #120]	(29a72c <_ZN12GSInGameMenu6updateEP12StateMachine+0x138>)
  29a6b2:	58e3      	ldr	r3, [r4, r3]
  29a6b4:	781b      	ldrb	r3, [r3, #0]
  29a6b6:	2b00      	cmp	r3, #0
  29a6b8:	d001      	beq.n	29a6be <_ZN12GSInGameMenu6updateEP12StateMachine+0xca>
  29a6ba:	2300      	movs	r3, #0
  29a6bc:	60ab      	str	r3, [r5, #8]
  29a6be:	f0bb fc0d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29a6c2:	2101      	movs	r1, #1
  29a6c4:	f0bd f966 	bl	357994 <_ZN11MenuManager13topSetVisibleEb>
  29a6c8:	e7b7      	b.n	29a63a <_ZN12GSInGameMenu6updateEP12StateMachine+0x46>
  29a6ca:	2200      	movs	r2, #0
  29a6cc:	60aa      	str	r2, [r5, #8]
  29a6ce:	701a      	strb	r2, [r3, #0]
  29a6d0:	e7ee      	b.n	29a6b0 <_ZN12GSInGameMenu6updateEP12StateMachine+0xbc>
  29a6d2:	2301      	movs	r3, #1
  29a6d4:	606b      	str	r3, [r5, #4]
  29a6d6:	f0bb fc01 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29a6da:	2100      	movs	r1, #0
  29a6dc:	f0bd f95a 	bl	357994 <_ZN11MenuManager13topSetVisibleEb>
  29a6e0:	f0bb fbfc 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29a6e4:	4912      	ldr	r1, [pc, #72]	(29a730 <_ZN12GSInGameMenu6updateEP12StateMachine+0x13c>)
  29a6e6:	2200      	movs	r2, #0
  29a6e8:	1861      	adds	r1, r4, r1
  29a6ea:	f0ba febb 	bl	355464 <_ZN11MenuManager4pushEPKcb>
  29a6ee:	1c38      	adds	r0, r7, #0
  29a6f0:	2100      	movs	r1, #0
  29a6f2:	f7e9 f825 	bl	283740 <_ZN11Application10SetDrawAllEb>
  29a6f6:	4b0f      	ldr	r3, [pc, #60]	(29a734 <_ZN12GSInGameMenu6updateEP12StateMachine+0x140>)
  29a6f8:	58e3      	ldr	r3, [r4, r3]
  29a6fa:	6818      	ldr	r0, [r3, #0]
  29a6fc:	f01a fffa 	bl	2b56f4 <_ZN11CHudManager4hideEv>
  29a700:	4b08      	ldr	r3, [pc, #32]	(29a724 <_ZN12GSInGameMenu6updateEP12StateMachine+0x130>)
  29a702:	58e3      	ldr	r3, [r4, r3]
  29a704:	6818      	ldr	r0, [r3, #0]
  29a706:	f0cc fd99 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  29a70a:	e796      	b.n	29a63a <_ZN12GSInGameMenu6updateEP12StateMachine+0x46>
  29a70c:	1c38      	adds	r0, r7, #0
  29a70e:	2101      	movs	r1, #1
  29a710:	f7e9 f816 	bl	283740 <_ZN11Application10SetDrawAllEb>
  29a714:	4b07      	ldr	r3, [pc, #28]	(29a734 <_ZN12GSInGameMenu6updateEP12StateMachine+0x140>)
  29a716:	58e3      	ldr	r3, [r4, r3]
  29a718:	6818      	ldr	r0, [r3, #0]
  29a71a:	f01a ffd7 	bl	2b56cc <_ZN11CHudManager4showEv>
  29a71e:	e7be      	b.n	29a69e <_ZN12GSInGameMenu6updateEP12StateMachine+0xaa>
  29a720:	003d957e 	.word	0x003d957e
  29a724:	00000554 	.word	0x00000554
  29a728:	00001430 	.word	0x00001430
  29a72c:	000018d0 	.word	0x000018d0
  29a730:	fff43c94 	.word	0xfff43c94
  29a734:	000034a4 	.word	0x000034a4
