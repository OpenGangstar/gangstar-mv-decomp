/* _ZN12GSInGameMenu6draw2dEPK12StateMachine
 * GSInGameMenu::draw2d(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53934
 * Address: 0x0029a581  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: GSInGameMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53934
 * Status: analysis listing
 */

0029a580 <_ZN12GSInGameMenu6draw2dEPK12StateMachine>:
  29a580:	b530      	push	{r4, r5, lr}
  29a582:	6842      	ldr	r2, [r0, #4]
  29a584:	b089      	sub	sp, #36
  29a586:	1c03      	adds	r3, r0, #0
  29a588:	2a00      	cmp	r2, #0
  29a58a:	d126      	bne.n	29a5da <_ZN12GSInGameMenu6draw2dEPK12StateMachine+0x5a>
  29a58c:	6882      	ldr	r2, [r0, #8]
  29a58e:	68d9      	ldr	r1, [r3, #12]
  29a590:	0210      	lsls	r0, r2, #8
  29a592:	1a10      	subs	r0, r2, r0
  29a594:	f7e4 e932 	blx	27e7fc <_stack+0x1fe7fc>
  29a598:	1c04      	adds	r4, r0, #0
  29a59a:	34ff      	adds	r4, #255
  29a59c:	2c00      	cmp	r4, #0
  29a59e:	dd1a      	ble.n	29a5d6 <_ZN12GSInGameMenu6draw2dEPK12StateMachine+0x56>
  29a5a0:	f7e7 ff32 	bl	282408 <_ZN11Application11GetInstanceEv>
  29a5a4:	4b12      	ldr	r3, [pc, #72]	(29a5f0 <_ZN12GSInGameMenu6draw2dEPK12StateMachine+0x70>)
  29a5a6:	a907      	add	r1, sp, #28
  29a5a8:	aa06      	add	r2, sp, #24
  29a5aa:	58c3      	ldr	r3, [r0, r3]
  29a5ac:	695d      	ldr	r5, [r3, #20]
  29a5ae:	f7e9 f88d 	bl	2836cc <_ZNK11Application19GetScreenDimensionsERiS0_>
  29a5b2:	2300      	movs	r3, #0
  29a5b4:	aa05      	add	r2, sp, #20
  29a5b6:	7013      	strb	r3, [r2, #0]
  29a5b8:	7053      	strb	r3, [r2, #1]
  29a5ba:	7093      	strb	r3, [r2, #2]
  29a5bc:	70d4      	strb	r4, [r2, #3]
  29a5be:	aa01      	add	r2, sp, #4
  29a5c0:	6053      	str	r3, [r2, #4]
  29a5c2:	9301      	str	r3, [sp, #4]
  29a5c4:	9b07      	ldr	r3, [sp, #28]
  29a5c6:	1c28      	adds	r0, r5, #0
  29a5c8:	9905      	ldr	r1, [sp, #20]
  29a5ca:	6093      	str	r3, [r2, #8]
  29a5cc:	9b06      	ldr	r3, [sp, #24]
  29a5ce:	60d3      	str	r3, [r2, #12]
  29a5d0:	2300      	movs	r3, #0
  29a5d2:	f1cd fe79 	bl	4682c8 <_ZN6glitch5video9C2DDriver15draw2DRectangleENS0_6SColorERKNS_4core4rectIiEEPS6_>
  29a5d6:	b009      	add	sp, #36
  29a5d8:	bd30      	pop	{r4, r5, pc}
  29a5da:	2a02      	cmp	r2, #2
  29a5dc:	d1fb      	bne.n	29a5d6 <_ZN12GSInGameMenu6draw2dEPK12StateMachine+0x56>
  29a5de:	6882      	ldr	r2, [r0, #8]
  29a5e0:	68d9      	ldr	r1, [r3, #12]
  29a5e2:	0210      	lsls	r0, r2, #8
  29a5e4:	1a80      	subs	r0, r0, r2
  29a5e6:	f7e4 e90a 	blx	27e7fc <_stack+0x1fe7fc>
  29a5ea:	1c04      	adds	r4, r0, #0
  29a5ec:	e7d6      	b.n	29a59c <_ZN12GSInGameMenu6draw2dEPK12StateMachine+0x1c>
  29a5ee:	46c0      	nop			(mov r8, r8)
  29a5f0:	000179bc 	.word	0x000179bc
