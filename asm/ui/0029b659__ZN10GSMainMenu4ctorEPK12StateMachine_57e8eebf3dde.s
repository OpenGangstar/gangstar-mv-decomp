/* _ZN10GSMainMenu4ctorEPK12StateMachine
 * GSMainMenu::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51151
 * Address: 0x0029b659  Size: 0x128
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMainMenu
 * Source file candidate: GSMainMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51151
 * Status: analysis listing
 */

0029b658 <_ZN10GSMainMenu4ctorEPK12StateMachine>:
  29b658:	b570      	push	{r4, r5, r6, lr}
  29b65a:	b08a      	sub	sp, #40
  29b65c:	4c3c      	ldr	r4, [pc, #240]	(29b750 <_ZN10GSMainMenu4ctorEPK12StateMachine+0xf8>)
  29b65e:	f7e6 fed3 	bl	282408 <_ZN11Application11GetInstanceEv>
  29b662:	4b3c      	ldr	r3, [pc, #240]	(29b754 <_ZN10GSMainMenu4ctorEPK12StateMachine+0xfc>)
  29b664:	447c      	add	r4, pc
  29b666:	58e3      	ldr	r3, [r4, r3]
  29b668:	6818      	ldr	r0, [r3, #0]
  29b66a:	f0cb fde7 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  29b66e:	f0ba fc35 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b672:	4939      	ldr	r1, [pc, #228]	(29b758 <_ZN10GSMainMenu4ctorEPK12StateMachine+0x100>)
  29b674:	2201      	movs	r2, #1
  29b676:	1861      	adds	r1, r4, r1
  29b678:	f0b9 fef4 	bl	355464 <_ZN11MenuManager4pushEPKcb>
  29b67c:	f7e6 fec4 	bl	282408 <_ZN11Application11GetInstanceEv>
  29b680:	2100      	movs	r1, #0
  29b682:	f7e8 f85d 	bl	283740 <_ZN11Application10SetDrawAllEb>
  29b686:	f7e6 febf 	bl	282408 <_ZN11Application11GetInstanceEv>
  29b68a:	2101      	movs	r1, #1
  29b68c:	f7e8 f858 	bl	283740 <_ZN11Application10SetDrawAllEb>
  29b690:	f06d fb7a 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  29b694:	2201      	movs	r2, #1
  29b696:	4252      	negs	r2, r2
  29b698:	1c13      	adds	r3, r2, #0
  29b69a:	2100      	movs	r1, #0
  29b69c:	f06c fa2c 	bl	307af8 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>
  29b6a0:	f06d fb72 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  29b6a4:	2151      	movs	r1, #81
  29b6a6:	2200      	movs	r2, #0
  29b6a8:	f06b fb3c 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  29b6ac:	4b2b      	ldr	r3, [pc, #172]	(29b75c <_ZN10GSMainMenu4ctorEPK12StateMachine+0x104>)
  29b6ae:	58e3      	ldr	r3, [r4, r3]
  29b6b0:	6018      	str	r0, [r3, #0]
  29b6b2:	2800      	cmp	r0, #0
  29b6b4:	d001      	beq.n	29b6ba <_ZN10GSMainMenu4ctorEPK12StateMachine+0x62>
  29b6b6:	f04c fa93 	bl	2e7be0 <_ZN6Script3runEv>
  29b6ba:	4b29      	ldr	r3, [pc, #164]	(29b760 <_ZN10GSMainMenu4ctorEPK12StateMachine+0x108>)
  29b6bc:	2501      	movs	r5, #1
  29b6be:	58e3      	ldr	r3, [r4, r3]
  29b6c0:	701d      	strb	r5, [r3, #0]
  29b6c2:	4b28      	ldr	r3, [pc, #160]	(29b764 <_ZN10GSMainMenu4ctorEPK12StateMachine+0x10c>)
  29b6c4:	58e3      	ldr	r3, [r4, r3]
  29b6c6:	681e      	ldr	r6, [r3, #0]
  29b6c8:	1c30      	adds	r0, r6, #0
  29b6ca:	f01a f813 	bl	2b56f4 <_ZN11CHudManager4hideEv>
  29b6ce:	1c30      	adds	r0, r6, #0
  29b6d0:	f01a f838 	bl	2b5744 <_ZN11CHudManager4lockEv>
  29b6d4:	4b24      	ldr	r3, [pc, #144]	(29b768 <_ZN10GSMainMenu4ctorEPK12StateMachine+0x110>)
  29b6d6:	ae07      	add	r6, sp, #28
  29b6d8:	58e3      	ldr	r3, [r4, r3]
  29b6da:	701d      	strb	r5, [r3, #0]
  29b6dc:	f0ba fbfe 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b6e0:	f0b9 f946 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29b6e4:	4921      	ldr	r1, [pc, #132]	(29b76c <_ZN10GSMainMenu4ctorEPK12StateMachine+0x114>)
  29b6e6:	2200      	movs	r2, #0
  29b6e8:	ad04      	add	r5, sp, #16
  29b6ea:	1861      	adds	r1, r4, r1
  29b6ec:	f116 f922 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29b6f0:	f0ba fbf4 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b6f4:	f0b9 f93c 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29b6f8:	491d      	ldr	r1, [pc, #116]	(29b770 <_ZN10GSMainMenu4ctorEPK12StateMachine+0x118>)
  29b6fa:	2200      	movs	r2, #0
  29b6fc:	1861      	adds	r1, r4, r1
  29b6fe:	f116 f919 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29b702:	f0ba fbeb 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b706:	f0b9 f933 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29b70a:	491a      	ldr	r1, [pc, #104]	(29b774 <_ZN10GSMainMenu4ctorEPK12StateMachine+0x11c>)
  29b70c:	2200      	movs	r2, #0
  29b70e:	1861      	adds	r1, r4, r1
  29b710:	f116 f910 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29b714:	f0b5 fbaa 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  29b718:	2200      	movs	r2, #0
  29b71a:	2326      	movs	r3, #38
  29b71c:	54c2      	strb	r2, [r0, r3]
  29b71e:	4b16      	ldr	r3, [pc, #88]	(29b778 <_ZN10GSMainMenu4ctorEPK12StateMachine+0x120>)
  29b720:	22fe      	movs	r2, #254
  29b722:	ac01      	add	r4, sp, #4
  29b724:	9307      	str	r3, [sp, #28]
  29b726:	4b15      	ldr	r3, [pc, #84]	(29b77c <_ZN10GSMainMenu4ctorEPK12StateMachine+0x124>)
  29b728:	0592      	lsls	r2, r2, #22
  29b72a:	606a      	str	r2, [r5, #4]
  29b72c:	6073      	str	r3, [r6, #4]
  29b72e:	2300      	movs	r3, #0
  29b730:	60b3      	str	r3, [r6, #8]
  29b732:	60ab      	str	r3, [r5, #8]
  29b734:	6063      	str	r3, [r4, #4]
  29b736:	60a2      	str	r2, [r4, #8]
  29b738:	9304      	str	r3, [sp, #16]
  29b73a:	9301      	str	r3, [sp, #4]
  29b73c:	f7e9 fc2e 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  29b740:	1c31      	adds	r1, r6, #0
  29b742:	1c2a      	adds	r2, r5, #0
  29b744:	1c23      	adds	r3, r4, #0
  29b746:	f0d3 ff21 	bl	36f58c <_ZN12SoundManager14setListenerPosERKN6glitch4core8vector3dIfEES5_S5_>
  29b74a:	b00a      	add	sp, #40
  29b74c:	bd70      	pop	{r4, r5, r6, pc}
  29b74e:	46c0      	nop			(mov r8, r8)
  29b750:	003d8520 	.word	0x003d8520
  29b754:	00000554 	.word	0x00000554
  29b758:	fff45298 	.word	0xfff45298
  29b75c:	00001330 	.word	0x00001330
  29b760:	00000b18 	.word	0x00000b18
  29b764:	000034a4 	.word	0x000034a4
  29b768:	00003344 	.word	0x00003344
  29b76c:	fff45270 	.word	0xfff45270
  29b770:	fff4527c 	.word	0xfff4527c
  29b774:	fff45288 	.word	0xfff45288
  29b778:	c9742400 	.word	0xc9742400
  29b77c:	49742400 	.word	0x49742400
