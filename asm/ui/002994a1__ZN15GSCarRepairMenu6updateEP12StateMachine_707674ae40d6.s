/* _ZN15GSCarRepairMenu6updateEP12StateMachine
 * GSCarRepairMenu::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53895
 * Address: 0x002994a1  Size: 0x160
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCarRepairMenu
 * Source file candidate: GSCarRepairMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53895
 * Status: analysis listing
 */

002994a0 <_ZN15GSCarRepairMenu6updateEP12StateMachine>:
  2994a0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2994a2:	1c04      	adds	r4, r0, #0
  2994a4:	6940      	ldr	r0, [r0, #20]
  2994a6:	4d52      	ldr	r5, [pc, #328]	(2995f0 <_ZN15GSCarRepairMenu6updateEP12StateMachine+0x150>)
  2994a8:	23d0      	movs	r3, #208
  2994aa:	6802      	ldr	r2, [r0, #0]
  2994ac:	b085      	sub	sp, #20
  2994ae:	1c0f      	adds	r7, r1, #0
  2994b0:	58d3      	ldr	r3, [r2, r3]
  2994b2:	4798      	blx	r3
  2994b4:	447d      	add	r5, pc
  2994b6:	6926      	ldr	r6, [r4, #16]
  2994b8:	f0bc fd10 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2994bc:	f0bb fa5c 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  2994c0:	4286      	cmp	r6, r0
  2994c2:	da01      	bge.n	2994c8 <_ZN15GSCarRepairMenu6updateEP12StateMachine+0x28>
  2994c4:	b005      	add	sp, #20
  2994c6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2994c8:	68e0      	ldr	r0, [r4, #12]
  2994ca:	f7e5 ee42 	blx	27f150 <_stack+0x1ff150>
  2994ce:	9002      	str	r0, [sp, #8]
  2994d0:	9103      	str	r1, [sp, #12]
  2994d2:	1c38      	adds	r0, r7, #0
  2994d4:	f7f4 fdde 	bl	28e094 <_ZNK12StateMachine12getTimeStampEv>
  2994d8:	1c0b      	adds	r3, r1, #0
  2994da:	1c02      	adds	r2, r0, #0
  2994dc:	9802      	ldr	r0, [sp, #8]
  2994de:	9903      	ldr	r1, [sp, #12]
  2994e0:	f7e5 ea9a 	blx	27ea18 <_stack+0x1fea18>
  2994e4:	f7e5 ecae 	blx	27ee44 <_stack+0x1fee44>
  2994e8:	6863      	ldr	r3, [r4, #4]
  2994ea:	60e0      	str	r0, [r4, #12]
  2994ec:	2b02      	cmp	r3, #2
  2994ee:	d03c      	beq.n	29956a <_ZN15GSCarRepairMenu6updateEP12StateMachine+0xca>
  2994f0:	2b03      	cmp	r3, #3
  2994f2:	d033      	beq.n	29955c <_ZN15GSCarRepairMenu6updateEP12StateMachine+0xbc>
  2994f4:	2b01      	cmp	r3, #1
  2994f6:	d03c      	beq.n	299572 <_ZN15GSCarRepairMenu6updateEP12StateMachine+0xd2>
  2994f8:	f0bc fcf0 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2994fc:	493d      	ldr	r1, [pc, #244]	(2995f4 <_ZN15GSCarRepairMenu6updateEP12StateMachine+0x154>)
  2994fe:	1869      	adds	r1, r5, r1
  299500:	f0bb ff10 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  299504:	f0bf fb20 	bl	358b48 <_ZNK5Menus7Confirm9ConfirmedEv>
  299508:	2800      	cmp	r0, #0
  29950a:	d05f      	beq.n	2995cc <_ZN15GSCarRepairMenu6updateEP12StateMachine+0x12c>
  29950c:	6963      	ldr	r3, [r4, #20]
  29950e:	2b00      	cmp	r3, #0
  299510:	d05c      	beq.n	2995cc <_ZN15GSCarRepairMenu6updateEP12StateMachine+0x12c>
  299512:	f7eb fd43 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  299516:	2200      	movs	r2, #0
  299518:	2160      	movs	r1, #96
  29951a:	2300      	movs	r3, #0
  29951c:	9300      	str	r3, [sp, #0]
  29951e:	f0d5 fa05 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  299522:	4b35      	ldr	r3, [pc, #212]	(2995f8 <_ZN15GSCarRepairMenu6updateEP12StateMachine+0x158>)
  299524:	58eb      	ldr	r3, [r5, r3]
  299526:	681e      	ldr	r6, [r3, #0]
  299528:	f0bc fcd8 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29952c:	f0bb f9e6 	bl	3548fc <_ZNK11MenuManager13getRepairCostEv>
  299530:	1c01      	adds	r1, r0, #0
  299532:	1c30      	adds	r0, r6, #0
  299534:	f08e fefe 	bl	328334 <_ZN6Player7subCashEi>
  299538:	4b30      	ldr	r3, [pc, #192]	(2995fc <_ZN15GSCarRepairMenu6updateEP12StateMachine+0x15c>)
  29953a:	58eb      	ldr	r3, [r5, r3]
  29953c:	681d      	ldr	r5, [r3, #0]
  29953e:	f0bc fccd 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  299542:	f0bb f9db 	bl	3548fc <_ZNK11MenuManager13getRepairCostEv>
  299546:	1c01      	adds	r1, r0, #0
  299548:	1c28      	adds	r0, r5, #0
  29954a:	f033 ffd3 	bl	2cd4f4 <_ZN18AchievementManager12recordRepairEi>
  29954e:	2301      	movs	r3, #1
  299550:	6063      	str	r3, [r4, #4]
  299552:	23fa      	movs	r3, #250
  299554:	005b      	lsls	r3, r3, #1
  299556:	60e3      	str	r3, [r4, #12]
  299558:	60a3      	str	r3, [r4, #8]
  29955a:	e7b3      	b.n	2994c4 <_ZN15GSCarRepairMenu6updateEP12StateMachine+0x24>
  29955c:	2800      	cmp	r0, #0
  29955e:	dab1      	bge.n	2994c4 <_ZN15GSCarRepairMenu6updateEP12StateMachine+0x24>
  299560:	f7eb fd3a 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  299564:	f7f4 fe86 	bl	28e274 <_ZN12StateMachine8popStateEv>
  299568:	e7ac      	b.n	2994c4 <_ZN15GSCarRepairMenu6updateEP12StateMachine+0x24>
  29956a:	2303      	movs	r3, #3
  29956c:	2800      	cmp	r0, #0
  29956e:	daa9      	bge.n	2994c4 <_ZN15GSCarRepairMenu6updateEP12StateMachine+0x24>
  299570:	e7ee      	b.n	299550 <_ZN15GSCarRepairMenu6updateEP12StateMachine+0xb0>
  299572:	2800      	cmp	r0, #0
  299574:	daa6      	bge.n	2994c4 <_ZN15GSCarRepairMenu6updateEP12StateMachine+0x24>
  299576:	2302      	movs	r3, #2
  299578:	6063      	str	r3, [r4, #4]
  29957a:	23fa      	movs	r3, #250
  29957c:	00db      	lsls	r3, r3, #3
  29957e:	60e3      	str	r3, [r4, #12]
  299580:	60a3      	str	r3, [r4, #8]
  299582:	f7eb fd0b 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  299586:	2300      	movs	r3, #0
  299588:	2162      	movs	r1, #98
  29958a:	2200      	movs	r2, #0
  29958c:	9300      	str	r3, [sp, #0]
  29958e:	f0d5 f9cd 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  299592:	6960      	ldr	r0, [r4, #20]
  299594:	23a0      	movs	r3, #160
  299596:	009b      	lsls	r3, r3, #2
  299598:	58c5      	ldr	r5, [r0, r3]
  29959a:	2d00      	cmp	r5, #0
  29959c:	d023      	beq.n	2995e6 <_ZN15GSCarRepairMenu6updateEP12StateMachine+0x146>
  29959e:	23a8      	movs	r3, #168
  2995a0:	005b      	lsls	r3, r3, #1
  2995a2:	58c1      	ldr	r1, [r0, r3]
  2995a4:	692a      	ldr	r2, [r5, #16]
  2995a6:	1c28      	adds	r0, r5, #0
  2995a8:	f07c f982 	bl	3158b0 <_ZN9Character33reparentNodeAndInheritOrientationEPN6glitch5scene10ISceneNodeES3_>
  2995ac:	1c28      	adds	r0, r5, #0
  2995ae:	f07b fe39 	bl	315224 <_ZN9Character15reparentToWorldEv>
  2995b2:	6960      	ldr	r0, [r4, #20]
  2995b4:	2100      	movs	r1, #0
  2995b6:	f0b4 fed3 	bl	34e360 <_ZN7Vehicle6repairEb>
  2995ba:	6962      	ldr	r2, [r4, #20]
  2995bc:	23ac      	movs	r3, #172
  2995be:	005b      	lsls	r3, r3, #1
  2995c0:	58d1      	ldr	r1, [r2, r3]
  2995c2:	1c28      	adds	r0, r5, #0
  2995c4:	692a      	ldr	r2, [r5, #16]
  2995c6:	f07c f973 	bl	3158b0 <_ZN9Character33reparentNodeAndInheritOrientationEPN6glitch5scene10ISceneNodeES3_>
  2995ca:	e77b      	b.n	2994c4 <_ZN15GSCarRepairMenu6updateEP12StateMachine+0x24>
  2995cc:	f7eb fce6 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2995d0:	2300      	movs	r3, #0
  2995d2:	215d      	movs	r1, #93
  2995d4:	2200      	movs	r2, #0
  2995d6:	9300      	str	r3, [sp, #0]
  2995d8:	f0d5 f9a8 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2995dc:	f7eb fcfc 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  2995e0:	f7f4 fe48 	bl	28e274 <_ZN12StateMachine8popStateEv>
  2995e4:	e76e      	b.n	2994c4 <_ZN15GSCarRepairMenu6updateEP12StateMachine+0x24>
  2995e6:	2100      	movs	r1, #0
  2995e8:	f0b4 feba 	bl	34e360 <_ZN7Vehicle6repairEb>
  2995ec:	e76a      	b.n	2994c4 <_ZN15GSCarRepairMenu6updateEP12StateMachine+0x24>
  2995ee:	46c0      	nop			(mov r8, r8)
  2995f0:	003da6d0 	.word	0x003da6d0
  2995f4:	fff44cec 	.word	0xfff44cec
  2995f8:	00002844 	.word	0x00002844
  2995fc:	00000950 	.word	0x00000950
