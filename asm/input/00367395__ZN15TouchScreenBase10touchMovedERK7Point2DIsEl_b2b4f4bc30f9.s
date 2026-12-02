/* _ZN15TouchScreenBase10touchMovedERK7Point2DIsEl
 * TouchScreenBase::touchMoved(Point2D<short> const&, long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51845
 * Address: 0x00367395  Size: 0xa0
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51845
 * Status: analysis listing
 */

00367394 <_ZN15TouchScreenBase10touchMovedERK7Point2DIsEl>:
  367394:	b570      	push	{r4, r5, r6, lr}
  367396:	4b25      	ldr	r3, [pc, #148]	(36742c <_ZN15TouchScreenBase10touchMovedERK7Point2DIsEl+0x98>)
  367398:	1c0e      	adds	r6, r1, #0
  36739a:	4925      	ldr	r1, [pc, #148]	(367430 <_ZN15TouchScreenBase10touchMovedERK7Point2DIsEl+0x9c>)
  36739c:	447b      	add	r3, pc
  36739e:	1c15      	adds	r5, r2, #0
  3673a0:	1859      	adds	r1, r3, r1
  3673a2:	1c04      	adds	r4, r0, #0
  3673a4:	f7ff fed0 	bl	367148 <_ZNK15TouchScreenBase6_traceEPKc>
  3673a8:	00eb      	lsls	r3, r5, #3
  3673aa:	1b5d      	subs	r5, r3, r5
  3673ac:	00eb      	lsls	r3, r5, #3
  3673ae:	18e3      	adds	r3, r4, r3
  3673b0:	1c1a      	adds	r2, r3, #0
  3673b2:	3230      	adds	r2, #48
  3673b4:	7912      	ldrb	r2, [r2, #4]
  3673b6:	2a00      	cmp	r2, #0
  3673b8:	d034      	beq.n	367424 <_ZN15TouchScreenBase10touchMovedERK7Point2DIsEl+0x90>
  3673ba:	1c1a      	adds	r2, r3, #0
  3673bc:	3210      	adds	r2, #16
  3673be:	8890      	ldrh	r0, [r2, #4]
  3673c0:	1c19      	adds	r1, r3, #0
  3673c2:	3118      	adds	r1, #24
  3673c4:	8088      	strh	r0, [r1, #4]
  3673c6:	88d0      	ldrh	r0, [r2, #6]
  3673c8:	3501      	adds	r5, #1
  3673ca:	00ed      	lsls	r5, r5, #3
  3673cc:	80c8      	strh	r0, [r1, #6]
  3673ce:	88b1      	ldrh	r1, [r6, #4]
  3673d0:	20e4      	movs	r0, #228
  3673d2:	0040      	lsls	r0, r0, #1
  3673d4:	8091      	strh	r1, [r2, #4]
  3673d6:	88f1      	ldrh	r1, [r6, #6]
  3673d8:	80d1      	strh	r1, [r2, #6]
  3673da:	1821      	adds	r1, r4, r0
  3673dc:	6808      	ldr	r0, [r1, #0]
  3673de:	6849      	ldr	r1, [r1, #4]
  3673e0:	6218      	str	r0, [r3, #32]
  3673e2:	6259      	str	r1, [r3, #36]
  3673e4:	1c19      	adds	r1, r3, #0
  3673e6:	3128      	adds	r1, #40
  3673e8:	6848      	ldr	r0, [r1, #4]
  3673ea:	1964      	adds	r4, r4, r5
  3673ec:	3001      	adds	r0, #1
  3673ee:	6048      	str	r0, [r1, #4]
  3673f0:	88a5      	ldrh	r5, [r4, #4]
  3673f2:	8890      	ldrh	r0, [r2, #4]
  3673f4:	2606      	movs	r6, #6
  3673f6:	5fa4      	ldrsh	r4, [r4, r6]
  3673f8:	2606      	movs	r6, #6
  3673fa:	5f92      	ldrsh	r2, [r2, r6]
  3673fc:	042d      	lsls	r5, r5, #16
  3673fe:	0400      	lsls	r0, r0, #16
  367400:	142d      	asrs	r5, r5, #16
  367402:	1400      	asrs	r0, r0, #16
  367404:	1a29      	subs	r1, r5, r0
  367406:	1aa2      	subs	r2, r4, r2
  367408:	1c14      	adds	r4, r2, #0
  36740a:	1c0e      	adds	r6, r1, #0
  36740c:	4362      	muls	r2, r4
  36740e:	4371      	muls	r1, r6
  367410:	1852      	adds	r2, r2, r1
  367412:	2a8f      	cmp	r2, #143
  367414:	dd06      	ble.n	367424 <_ZN15TouchScreenBase10touchMovedERK7Point2DIsEl+0x90>
  367416:	6b1a      	ldr	r2, [r3, #48]
  367418:	2a00      	cmp	r2, #0
  36741a:	d103      	bne.n	367424 <_ZN15TouchScreenBase10touchMovedERK7Point2DIsEl+0x90>
  36741c:	4285      	cmp	r5, r0
  36741e:	db02      	blt.n	367426 <_ZN15TouchScreenBase10touchMovedERK7Point2DIsEl+0x92>
  367420:	2201      	movs	r2, #1
  367422:	631a      	str	r2, [r3, #48]
  367424:	bd70      	pop	{r4, r5, r6, pc}
  367426:	2202      	movs	r2, #2
  367428:	631a      	str	r2, [r3, #48]
  36742a:	e7fb      	b.n	367424 <_ZN15TouchScreenBase10touchMovedERK7Point2DIsEl+0x90>
  36742c:	0030c7e8 	.word	0x0030c7e8
  367430:	fff51364 	.word	0xfff51364
