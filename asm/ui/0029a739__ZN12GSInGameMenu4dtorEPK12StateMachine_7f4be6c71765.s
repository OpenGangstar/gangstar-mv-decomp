/* _ZN12GSInGameMenu4dtorEPK12StateMachine
 * GSInGameMenu::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47442
 * Address: 0x0029a739  Size: 0x104
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: GSInGameMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47442
 * Status: analysis listing
 */

0029a738 <_ZN12GSInGameMenu4dtorEPK12StateMachine>:
  29a738:	b570      	push	{r4, r5, r6, lr}
  29a73a:	4c35      	ldr	r4, [pc, #212]	(29a810 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0xd8>)
  29a73c:	4b35      	ldr	r3, [pc, #212]	(29a814 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0xdc>)
  29a73e:	447c      	add	r4, pc
  29a740:	58e5      	ldr	r5, [r4, r3]
  29a742:	6828      	ldr	r0, [r5, #0]
  29a744:	3004      	adds	r0, #4
  29a746:	f7f4 f803 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  29a74a:	2800      	cmp	r0, #0
  29a74c:	d104      	bne.n	29a758 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0x20>
  29a74e:	6828      	ldr	r0, [r5, #0]
  29a750:	4b31      	ldr	r3, [pc, #196]	(29a818 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0xe0>)
  29a752:	5cc3      	ldrb	r3, [r0, r3]
  29a754:	2b00      	cmp	r3, #0
  29a756:	d03d      	beq.n	29a7d4 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0x9c>
  29a758:	f7ea fc20 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  29a75c:	2201      	movs	r2, #1
  29a75e:	210c      	movs	r1, #12
  29a760:	4252      	negs	r2, r2
  29a762:	2300      	movs	r3, #0
  29a764:	f0d4 ff74 	bl	36f650 <_ZN12SoundManager4stopEiif>
  29a768:	f0bb fbb8 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29a76c:	1c05      	adds	r5, r0, #0
  29a76e:	f0ba fb0b 	bl	354d88 <_ZN11MenuManager9showTextsEv>
  29a772:	f7e7 fe49 	bl	282408 <_ZN11Application11GetInstanceEv>
  29a776:	f06e fb07 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  29a77a:	f06c fab9 	bl	306cf0 <_ZN13ScriptManager6resumeEv>
  29a77e:	4927      	ldr	r1, [pc, #156]	(29a81c <_ZN12GSInGameMenu4dtorEPK12StateMachine+0xe4>)
  29a780:	1c28      	adds	r0, r5, #0
  29a782:	1861      	adds	r1, r4, r1
  29a784:	f0ba fdc0 	bl	355308 <_ZNK11MenuManager14isCurrentStateEPKc>
  29a788:	2800      	cmp	r0, #0
  29a78a:	d03a      	beq.n	29a802 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0xca>
  29a78c:	4b24      	ldr	r3, [pc, #144]	(29a820 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0xe8>)
  29a78e:	58e3      	ldr	r3, [r4, r3]
  29a790:	681d      	ldr	r5, [r3, #0]
  29a792:	4b24      	ldr	r3, [pc, #144]	(29a824 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0xec>)
  29a794:	58e3      	ldr	r3, [r4, r3]
  29a796:	6818      	ldr	r0, [r3, #0]
  29a798:	f0cc fd50 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  29a79c:	1c28      	adds	r0, r5, #0
  29a79e:	f01b f849 	bl	2b5834 <_ZN11CHudManager14activateScreenEv>
  29a7a2:	4b21      	ldr	r3, [pc, #132]	(29a828 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0xf0>)
  29a7a4:	58e5      	ldr	r5, [r4, r3]
  29a7a6:	782b      	ldrb	r3, [r5, #0]
  29a7a8:	2b00      	cmp	r3, #0
  29a7aa:	d11b      	bne.n	29a7e4 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0xac>
  29a7ac:	4b1f      	ldr	r3, [pc, #124]	(29a82c <_ZN12GSInGameMenu4dtorEPK12StateMachine+0xf4>)
  29a7ae:	58e5      	ldr	r5, [r4, r3]
  29a7b0:	782b      	ldrb	r3, [r5, #0]
  29a7b2:	2b00      	cmp	r3, #0
  29a7b4:	d00d      	beq.n	29a7d2 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0x9a>
  29a7b6:	f0bb fb91 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29a7ba:	4b1d      	ldr	r3, [pc, #116]	(29a830 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0xf8>)
  29a7bc:	210a      	movs	r1, #10
  29a7be:	58e4      	ldr	r4, [r4, r3]
  29a7c0:	2300      	movs	r3, #0
  29a7c2:	6822      	ldr	r2, [r4, #0]
  29a7c4:	f0ba fd56 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  29a7c8:	2301      	movs	r3, #1
  29a7ca:	425b      	negs	r3, r3
  29a7cc:	6023      	str	r3, [r4, #0]
  29a7ce:	2300      	movs	r3, #0
  29a7d0:	702b      	strb	r3, [r5, #0]
  29a7d2:	bd70      	pop	{r4, r5, r6, pc}
  29a7d4:	4b17      	ldr	r3, [pc, #92]	(29a834 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0xfc>)
  29a7d6:	5cc3      	ldrb	r3, [r0, r3]
  29a7d8:	2b00      	cmp	r3, #0
  29a7da:	d1bd      	bne.n	29a758 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0x20>
  29a7dc:	6803      	ldr	r3, [r0, #0]
  29a7de:	6a1b      	ldr	r3, [r3, #32]
  29a7e0:	4798      	blx	r3
  29a7e2:	e7b9      	b.n	29a758 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0x20>
  29a7e4:	f0bb fb7a 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29a7e8:	4b13      	ldr	r3, [pc, #76]	(29a838 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0x100>)
  29a7ea:	2109      	movs	r1, #9
  29a7ec:	58e6      	ldr	r6, [r4, r3]
  29a7ee:	2300      	movs	r3, #0
  29a7f0:	6832      	ldr	r2, [r6, #0]
  29a7f2:	f0ba fd3f 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  29a7f6:	2301      	movs	r3, #1
  29a7f8:	425b      	negs	r3, r3
  29a7fa:	6033      	str	r3, [r6, #0]
  29a7fc:	2300      	movs	r3, #0
  29a7fe:	702b      	strb	r3, [r5, #0]
  29a800:	e7d4      	b.n	29a7ac <_ZN12GSInGameMenu4dtorEPK12StateMachine+0x74>
  29a802:	4b07      	ldr	r3, [pc, #28]	(29a820 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0xe8>)
  29a804:	58e3      	ldr	r3, [r4, r3]
  29a806:	681d      	ldr	r5, [r3, #0]
  29a808:	1c28      	adds	r0, r5, #0
  29a80a:	f01a ff9f 	bl	2b574c <_ZN11CHudManager6unlockEv>
  29a80e:	e7c0      	b.n	29a792 <_ZN12GSInGameMenu4dtorEPK12StateMachine+0x5a>
  29a810:	003d9446 	.word	0x003d9446
  29a814:	00002844 	.word	0x00002844
  29a818:	00000459 	.word	0x00000459
  29a81c:	fff44bcc 	.word	0xfff44bcc
  29a820:	000034a4 	.word	0x000034a4
  29a824:	00000554 	.word	0x00000554
  29a828:	000034d8 	.word	0x000034d8
  29a82c:	00002e28 	.word	0x00002e28
  29a830:	000024e0 	.word	0x000024e0
  29a834:	0000045a 	.word	0x0000045a
  29a838:	00000f54 	.word	0x00000f54
