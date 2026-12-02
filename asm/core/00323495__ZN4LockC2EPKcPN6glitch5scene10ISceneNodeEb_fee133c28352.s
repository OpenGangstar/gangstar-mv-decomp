/* _ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb
 * Lock::Lock(char const*, glitch::scene::ISceneNode*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72500
 * Address: 0x00323495  Size: 0x170
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Lock
 * Source file candidate: Lock.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72500
 * Status: analysis listing
 */

00323494 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb>:
  323494:	b5f0      	push	{r4, r5, r6, r7, lr}
  323496:	2300      	movs	r3, #0
  323498:	b085      	sub	sp, #20
  32349a:	6043      	str	r3, [r0, #4]
  32349c:	60c3      	str	r3, [r0, #12]
  32349e:	1c04      	adds	r4, r0, #0
  3234a0:	1c0f      	adds	r7, r1, #0
  3234a2:	f75e ffb1 	bl	282408 <_ZN11Application11GetInstanceEv>
  3234a6:	4b51      	ldr	r3, [pc, #324]	(3235ec <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x158>)
  3234a8:	4d51      	ldr	r5, [pc, #324]	(3235f0 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x15c>)
  3234aa:	1c39      	adds	r1, r7, #0
  3234ac:	58c6      	ldr	r6, [r0, r3]
  3234ae:	4b51      	ldr	r3, [pc, #324]	(3235f4 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x160>)
  3234b0:	447d      	add	r5, pc
  3234b2:	6930      	ldr	r0, [r6, #16]
  3234b4:	58ea      	ldr	r2, [r5, r3]
  3234b6:	f152 fa85 	bl	4759c4 <_ZN6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEPKcPNS0_15CColladaFactoryE>
  3234ba:	60a0      	str	r0, [r4, #8]
  3234bc:	f0c6 f81a 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  3234c0:	6803      	ldr	r3, [r0, #0]
  3234c2:	6898      	ldr	r0, [r3, #8]
  3234c4:	6803      	ldr	r3, [r0, #0]
  3234c6:	6c5b      	ldr	r3, [r3, #68]
  3234c8:	4798      	blx	r3
  3234ca:	6803      	ldr	r3, [r0, #0]
  3234cc:	2100      	movs	r1, #0
  3234ce:	6c1b      	ldr	r3, [r3, #64]
  3234d0:	4798      	blx	r3
  3234d2:	4949      	ldr	r1, [pc, #292]	(3235f8 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x164>)
  3234d4:	68a0      	ldr	r0, [r4, #8]
  3234d6:	1869      	adds	r1, r5, r1
  3234d8:	f76c fb2e 	bl	28fb38 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc>
  3234dc:	6802      	ldr	r2, [r0, #0]
  3234de:	23d4      	movs	r3, #212
  3234e0:	2102      	movs	r1, #2
  3234e2:	1c05      	adds	r5, r0, #0
  3234e4:	58d3      	ldr	r3, [r2, r3]
  3234e6:	4249      	negs	r1, r1
  3234e8:	4798      	blx	r3
  3234ea:	682a      	ldr	r2, [r5, #0]
  3234ec:	23f8      	movs	r3, #248
  3234ee:	1c29      	adds	r1, r5, #0
  3234f0:	58d3      	ldr	r3, [r2, r3]
  3234f2:	a803      	add	r0, sp, #12
  3234f4:	4798      	blx	r3
  3234f6:	9903      	ldr	r1, [sp, #12]
  3234f8:	ad02      	add	r5, sp, #8
  3234fa:	2200      	movs	r2, #0
  3234fc:	680b      	ldr	r3, [r1, #0]
  3234fe:	1c28      	adds	r0, r5, #0
  323500:	699b      	ldr	r3, [r3, #24]
  323502:	4798      	blx	r3
  323504:	9b02      	ldr	r3, [sp, #8]
  323506:	2200      	movs	r2, #0
  323508:	9300      	str	r3, [sp, #0]
  32350a:	2b00      	cmp	r3, #0
  32350c:	d003      	beq.n	323516 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x82>
  32350e:	681a      	ldr	r2, [r3, #0]
  323510:	3201      	adds	r2, #1
  323512:	601a      	str	r2, [r3, #0]
  323514:	9a00      	ldr	r2, [sp, #0]
  323516:	68e3      	ldr	r3, [r4, #12]
  323518:	4668      	mov	r0, sp
  32351a:	60e2      	str	r2, [r4, #12]
  32351c:	9300      	str	r3, [sp, #0]
  32351e:	f760 fb51 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  323522:	1c28      	adds	r0, r5, #0
  323524:	f760 fb4e 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  323528:	9803      	ldr	r0, [sp, #12]
  32352a:	2800      	cmp	r0, #0
  32352c:	d001      	beq.n	323532 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x9e>
  32352e:	f75e fddd 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  323532:	68e0      	ldr	r0, [r4, #12]
  323534:	6843      	ldr	r3, [r0, #4]
  323536:	9301      	str	r3, [sp, #4]
  323538:	2b00      	cmp	r3, #0
  32353a:	d003      	beq.n	323544 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0xb0>
  32353c:	681a      	ldr	r2, [r3, #0]
  32353e:	3201      	adds	r2, #1
  323540:	601a      	str	r2, [r3, #0]
  323542:	68e0      	ldr	r0, [r4, #12]
  323544:	f110 f8ac 	bl	4336a0 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  323548:	68e3      	ldr	r3, [r4, #12]
  32354a:	0042      	lsls	r2, r0, #1
  32354c:	1810      	adds	r0, r2, r0
  32354e:	685b      	ldr	r3, [r3, #4]
  323550:	0080      	lsls	r0, r0, #2
  323552:	699b      	ldr	r3, [r3, #24]
  323554:	1818      	adds	r0, r3, r0
  323556:	6882      	ldr	r2, [r0, #8]
  323558:	2380      	movs	r3, #128
  32355a:	061b      	lsls	r3, r3, #24
  32355c:	6811      	ldr	r1, [r2, #0]
  32355e:	430b      	orrs	r3, r1
  323560:	6013      	str	r3, [r2, #0]
  323562:	2900      	cmp	r1, #0
  323564:	db02      	blt.n	32356c <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0xd8>
  323566:	2101      	movs	r1, #1
  323568:	2330      	movs	r3, #48
  32356a:	54d1      	strb	r1, [r2, r3]
  32356c:	9b01      	ldr	r3, [sp, #4]
  32356e:	4823      	ldr	r0, [pc, #140]	(3235fc <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x168>)
  323570:	699b      	ldr	r3, [r3, #24]
  323572:	689a      	ldr	r2, [r3, #8]
  323574:	23f0      	movs	r3, #240
  323576:	051b      	lsls	r3, r3, #20
  323578:	6811      	ldr	r1, [r2, #0]
  32357a:	4008      	ands	r0, r1
  32357c:	4318      	orrs	r0, r3
  32357e:	4019      	ands	r1, r3
  323580:	6010      	str	r0, [r2, #0]
  323582:	4299      	cmp	r1, r3
  323584:	d002      	beq.n	32358c <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0xf8>
  323586:	2101      	movs	r1, #1
  323588:	2330      	movs	r3, #48
  32358a:	54d1      	strb	r1, [r2, r3]
  32358c:	9b01      	ldr	r3, [sp, #4]
  32358e:	22ff      	movs	r2, #255
  323590:	2011      	movs	r0, #17
  323592:	699b      	ldr	r3, [r3, #24]
  323594:	689b      	ldr	r3, [r3, #8]
  323596:	6819      	ldr	r1, [r3, #0]
  323598:	1c0d      	adds	r5, r1, #0
  32359a:	4395      	bics	r5, r2
  32359c:	4328      	orrs	r0, r5
  32359e:	400a      	ands	r2, r1
  3235a0:	6018      	str	r0, [r3, #0]
  3235a2:	2a11      	cmp	r2, #17
  3235a4:	d002      	beq.n	3235ac <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x118>
  3235a6:	2101      	movs	r1, #1
  3235a8:	2230      	movs	r2, #48
  3235aa:	5499      	strb	r1, [r3, r2]
  3235ac:	68e0      	ldr	r0, [r4, #12]
  3235ae:	f110 f877 	bl	4336a0 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  3235b2:	68e3      	ldr	r3, [r4, #12]
  3235b4:	0042      	lsls	r2, r0, #1
  3235b6:	1810      	adds	r0, r2, r0
  3235b8:	685b      	ldr	r3, [r3, #4]
  3235ba:	0080      	lsls	r0, r0, #2
  3235bc:	4910      	ldr	r1, [pc, #64]	(323600 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x16c>)
  3235be:	699b      	ldr	r3, [r3, #24]
  3235c0:	1818      	adds	r0, r3, r0
  3235c2:	6883      	ldr	r3, [r0, #8]
  3235c4:	685a      	ldr	r2, [r3, #4]
  3235c6:	4011      	ands	r1, r2
  3235c8:	6059      	str	r1, [r3, #4]
  3235ca:	0211      	lsls	r1, r2, #8
  3235cc:	d502      	bpl.n	3235d4 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x140>
  3235ce:	2101      	movs	r1, #1
  3235d0:	2230      	movs	r2, #48
  3235d2:	5499      	strb	r1, [r3, r2]
  3235d4:	6a30      	ldr	r0, [r6, #32]
  3235d6:	6803      	ldr	r3, [r0, #0]
  3235d8:	68db      	ldr	r3, [r3, #12]
  3235da:	4798      	blx	r3
  3235dc:	6020      	str	r0, [r4, #0]
  3235de:	a801      	add	r0, sp, #4
  3235e0:	f760 fa6e 	bl	283ac0 <_ZN5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEED1Ev>
  3235e4:	b005      	add	sp, #20
  3235e6:	1c20      	adds	r0, r4, #0
  3235e8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3235ea:	46c0      	nop			(mov r8, r8)
  3235ec:	000179bc 	.word	0x000179bc
  3235f0:	003506d4 	.word	0x003506d4
  3235f4:	00003310 	.word	0x00003310
  3235f8:	fff47a0c 	.word	0xfff47a0c
  3235fc:	f0ffffff 	.word	0xf0ffffff
  323600:	ff7fffff 	.word	0xff7fffff
