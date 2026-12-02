/* _ZN10GSMainMenu4dtorEPK12StateMachine
 * GSMainMenu::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47120
 * Address: 0x0029b539  Size: 0x120
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMainMenu
 * Source file candidate: GSMainMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47120
 * Status: analysis listing
 */

0029b538 <_ZN10GSMainMenu4dtorEPK12StateMachine>:
  29b538:	b570      	push	{r4, r5, r6, lr}
  29b53a:	f0ba fccf 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b53e:	4c39      	ldr	r4, [pc, #228]	(29b624 <_ZN10GSMainMenu4dtorEPK12StateMachine+0xec>)
  29b540:	2101      	movs	r1, #1
  29b542:	f0b9 ffdd 	bl	355500 <_ZN11MenuManager6popAllEb>
  29b546:	f0b5 fd67 	bl	351018 <_ZN13CameraManager5cleanEv>
  29b54a:	f0b5 fc8f 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  29b54e:	4b36      	ldr	r3, [pc, #216]	(29b628 <_ZN10GSMainMenu4dtorEPK12StateMachine+0xf0>)
  29b550:	447c      	add	r4, pc
  29b552:	2500      	movs	r5, #0
  29b554:	58e3      	ldr	r3, [r4, r3]
  29b556:	681b      	ldr	r3, [r3, #0]
  29b558:	1d19      	adds	r1, r3, #4
  29b55a:	1e5a      	subs	r2, r3, #1
  29b55c:	4193      	sbcs	r3, r2
  29b55e:	425b      	negs	r3, r3
  29b560:	4019      	ands	r1, r3
  29b562:	f0b4 fe71 	bl	350248 <_ZN13CameraManager9setTargetEP11LevelObject>
  29b566:	f7e6 ff4f 	bl	282408 <_ZN11Application11GetInstanceEv>
  29b56a:	2100      	movs	r1, #0
  29b56c:	f7e8 f8e8 	bl	283740 <_ZN11Application10SetDrawAllEb>
  29b570:	f7e6 ff4a 	bl	282408 <_ZN11Application11GetInstanceEv>
  29b574:	2101      	movs	r1, #1
  29b576:	f7e8 f8e3 	bl	283740 <_ZN11Application10SetDrawAllEb>
  29b57a:	4b2c      	ldr	r3, [pc, #176]	(29b62c <_ZN10GSMainMenu4dtorEPK12StateMachine+0xf4>)
  29b57c:	58e3      	ldr	r3, [r4, r3]
  29b57e:	6818      	ldr	r0, [r3, #0]
  29b580:	f0cb fe5c 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  29b584:	f06d fc00 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  29b588:	2201      	movs	r2, #1
  29b58a:	4252      	negs	r2, r2
  29b58c:	2100      	movs	r1, #0
  29b58e:	1c13      	adds	r3, r2, #0
  29b590:	f06c fab2 	bl	307af8 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>
  29b594:	4b26      	ldr	r3, [pc, #152]	(29b630 <_ZN10GSMainMenu4dtorEPK12StateMachine+0xf8>)
  29b596:	58e3      	ldr	r3, [r4, r3]
  29b598:	701d      	strb	r5, [r3, #0]
  29b59a:	f06d fbf5 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  29b59e:	f06c f947 	bl	307830 <_ZN13ScriptManager19unlockFrozenScriptsEv>
  29b5a2:	4b24      	ldr	r3, [pc, #144]	(29b634 <_ZN10GSMainMenu4dtorEPK12StateMachine+0xfc>)
  29b5a4:	58e2      	ldr	r2, [r4, r3]
  29b5a6:	4b24      	ldr	r3, [pc, #144]	(29b638 <_ZN10GSMainMenu4dtorEPK12StateMachine+0x100>)
  29b5a8:	6013      	str	r3, [r2, #0]
  29b5aa:	4a24      	ldr	r2, [pc, #144]	(29b63c <_ZN10GSMainMenu4dtorEPK12StateMachine+0x104>)
  29b5ac:	58a2      	ldr	r2, [r4, r2]
  29b5ae:	6013      	str	r3, [r2, #0]
  29b5b0:	f032 fbd2 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  29b5b4:	f032 fcdc 	bl	2cdf70 <_ZN12StoryManager20missionResumeFadeOutEv>
  29b5b8:	f7e6 ff26 	bl	282408 <_ZN11Application11GetInstanceEv>
  29b5bc:	4b20      	ldr	r3, [pc, #128]	(29b640 <_ZN10GSMainMenu4dtorEPK12StateMachine+0x108>)
  29b5be:	58c0      	ldr	r0, [r0, r3]
  29b5c0:	f025 fdb2 	bl	2c1128 <_ZN15CControlManager6unlockEv>
  29b5c4:	4b1f      	ldr	r3, [pc, #124]	(29b644 <_ZN10GSMainMenu4dtorEPK12StateMachine+0x10c>)
  29b5c6:	58e3      	ldr	r3, [r4, r3]
  29b5c8:	681e      	ldr	r6, [r3, #0]
  29b5ca:	1c30      	adds	r0, r6, #0
  29b5cc:	f01a f8be 	bl	2b574c <_ZN11CHudManager6unlockEv>
  29b5d0:	1c30      	adds	r0, r6, #0
  29b5d2:	f01a f87b 	bl	2b56cc <_ZN11CHudManager4showEv>
  29b5d6:	4b1c      	ldr	r3, [pc, #112]	(29b648 <_ZN10GSMainMenu4dtorEPK12StateMachine+0x110>)
  29b5d8:	58e3      	ldr	r3, [r4, r3]
  29b5da:	701d      	strb	r5, [r3, #0]
  29b5dc:	f7f3 fb6e 	bl	28ecbc <_ZN9GS3DStuff13streamingInitEv>
  29b5e0:	f0ba fc7c 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b5e4:	f0b9 f9c4 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29b5e8:	4918      	ldr	r1, [pc, #96]	(29b64c <_ZN10GSMainMenu4dtorEPK12StateMachine+0x114>)
  29b5ea:	2200      	movs	r2, #0
  29b5ec:	1861      	adds	r1, r4, r1
  29b5ee:	f116 f9a1 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29b5f2:	f0ba fc73 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b5f6:	f0b9 f9bb 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29b5fa:	4915      	ldr	r1, [pc, #84]	(29b650 <_ZN10GSMainMenu4dtorEPK12StateMachine+0x118>)
  29b5fc:	2200      	movs	r2, #0
  29b5fe:	1861      	adds	r1, r4, r1
  29b600:	f116 f998 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29b604:	f0ba fc6a 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b608:	f0b9 f9b2 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29b60c:	4911      	ldr	r1, [pc, #68]	(29b654 <_ZN10GSMainMenu4dtorEPK12StateMachine+0x11c>)
  29b60e:	2200      	movs	r2, #0
  29b610:	1861      	adds	r1, r4, r1
  29b612:	f116 f98f 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29b616:	f0b5 fc29 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  29b61a:	2201      	movs	r2, #1
  29b61c:	2326      	movs	r3, #38
  29b61e:	54c2      	strb	r2, [r0, r3]
  29b620:	bd70      	pop	{r4, r5, r6, pc}
  29b622:	46c0      	nop			(mov r8, r8)
  29b624:	003d8634 	.word	0x003d8634
  29b628:	00002844 	.word	0x00002844
  29b62c:	00000554 	.word	0x00000554
  29b630:	00000b18 	.word	0x00000b18
  29b634:	00000a9c 	.word	0x00000a9c
  29b638:	fffffc19 	.word	0xfffffc19
  29b63c:	0000103c 	.word	0x0000103c
  29b640:	000179e4 	.word	0x000179e4
  29b644:	000034a4 	.word	0x000034a4
  29b648:	00003344 	.word	0x00003344
  29b64c:	fff45270 	.word	0xfff45270
  29b650:	fff4527c 	.word	0xfff4527c
  29b654:	fff45288 	.word	0xfff45288
