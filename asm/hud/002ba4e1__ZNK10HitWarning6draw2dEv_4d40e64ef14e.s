/* _ZNK10HitWarning6draw2dEv
 * HitWarning::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56818
 * Address: 0x002ba4e1  Size: 0x1a4
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HitWarning
 * Source file candidate: HitWarning.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56818
 * Status: analysis listing
 */

002ba4e0 <_ZNK10HitWarning6draw2dEv>:
  2ba4e0:	b570      	push	{r4, r5, r6, lr}
  2ba4e2:	4d66      	ldr	r5, [pc, #408]	(2ba67c <_ZNK10HitWarning6draw2dEv+0x19c>)
  2ba4e4:	6d82      	ldr	r2, [r0, #88]
  2ba4e6:	b082      	sub	sp, #8
  2ba4e8:	447d      	add	r5, pc
  2ba4ea:	1c04      	adds	r4, r0, #0
  2ba4ec:	2a00      	cmp	r2, #0
  2ba4ee:	dc00      	bgt.n	2ba4f2 <_ZNK10HitWarning6draw2dEv+0x12>
  2ba4f0:	e0c2      	b.n	2ba678 <_ZNK10HitWarning6draw2dEv+0x198>
  2ba4f2:	2347      	movs	r3, #71
  2ba4f4:	54c2      	strb	r2, [r0, r3]
  2ba4f6:	2301      	movs	r3, #1
  2ba4f8:	425b      	negs	r3, r3
  2ba4fa:	2144      	movs	r1, #68
  2ba4fc:	5443      	strb	r3, [r0, r1]
  2ba4fe:	2145      	movs	r1, #69
  2ba500:	5443      	strb	r3, [r0, r1]
  2ba502:	2146      	movs	r1, #70
  2ba504:	5443      	strb	r3, [r0, r1]
  2ba506:	214b      	movs	r1, #75
  2ba508:	5442      	strb	r2, [r0, r1]
  2ba50a:	2148      	movs	r1, #72
  2ba50c:	5443      	strb	r3, [r0, r1]
  2ba50e:	2149      	movs	r1, #73
  2ba510:	5443      	strb	r3, [r0, r1]
  2ba512:	214a      	movs	r1, #74
  2ba514:	5443      	strb	r3, [r0, r1]
  2ba516:	214f      	movs	r1, #79
  2ba518:	5442      	strb	r2, [r0, r1]
  2ba51a:	214c      	movs	r1, #76
  2ba51c:	5443      	strb	r3, [r0, r1]
  2ba51e:	214d      	movs	r1, #77
  2ba520:	5443      	strb	r3, [r0, r1]
  2ba522:	214e      	movs	r1, #78
  2ba524:	5443      	strb	r3, [r0, r1]
  2ba526:	2153      	movs	r1, #83
  2ba528:	5442      	strb	r2, [r0, r1]
  2ba52a:	4e55      	ldr	r6, [pc, #340]	(2ba680 <_ZNK10HitWarning6draw2dEv+0x1a0>)
  2ba52c:	2250      	movs	r2, #80
  2ba52e:	5483      	strb	r3, [r0, r2]
  2ba530:	2251      	movs	r2, #81
  2ba532:	5483      	strb	r3, [r0, r2]
  2ba534:	2252      	movs	r2, #82
  2ba536:	5483      	strb	r3, [r0, r2]
  2ba538:	59ab      	ldr	r3, [r5, r6]
  2ba53a:	1c02      	adds	r2, r0, #0
  2ba53c:	3244      	adds	r2, #68
  2ba53e:	601a      	str	r2, [r3, #0]
  2ba540:	6ac0      	ldr	r0, [r0, #44]
  2ba542:	2300      	movs	r3, #0
  2ba544:	6ea1      	ldr	r1, [r4, #104]
  2ba546:	2200      	movs	r2, #0
  2ba548:	9300      	str	r3, [sp, #0]
  2ba54a:	f0aa f93b 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2ba54e:	6de2      	ldr	r2, [r4, #92]
  2ba550:	2a00      	cmp	r2, #0
  2ba552:	dd2c      	ble.n	2ba5ae <_ZNK10HitWarning6draw2dEv+0xce>
  2ba554:	2347      	movs	r3, #71
  2ba556:	54e2      	strb	r2, [r4, r3]
  2ba558:	2301      	movs	r3, #1
  2ba55a:	425b      	negs	r3, r3
  2ba55c:	2144      	movs	r1, #68
  2ba55e:	5463      	strb	r3, [r4, r1]
  2ba560:	2145      	movs	r1, #69
  2ba562:	5463      	strb	r3, [r4, r1]
  2ba564:	2146      	movs	r1, #70
  2ba566:	5463      	strb	r3, [r4, r1]
  2ba568:	214b      	movs	r1, #75
  2ba56a:	5462      	strb	r2, [r4, r1]
  2ba56c:	2148      	movs	r1, #72
  2ba56e:	5463      	strb	r3, [r4, r1]
  2ba570:	2149      	movs	r1, #73
  2ba572:	5463      	strb	r3, [r4, r1]
  2ba574:	214a      	movs	r1, #74
  2ba576:	5463      	strb	r3, [r4, r1]
  2ba578:	214f      	movs	r1, #79
  2ba57a:	5462      	strb	r2, [r4, r1]
  2ba57c:	214c      	movs	r1, #76
  2ba57e:	5463      	strb	r3, [r4, r1]
  2ba580:	214d      	movs	r1, #77
  2ba582:	5463      	strb	r3, [r4, r1]
  2ba584:	214e      	movs	r1, #78
  2ba586:	5463      	strb	r3, [r4, r1]
  2ba588:	2153      	movs	r1, #83
  2ba58a:	5462      	strb	r2, [r4, r1]
  2ba58c:	2250      	movs	r2, #80
  2ba58e:	54a3      	strb	r3, [r4, r2]
  2ba590:	2251      	movs	r2, #81
  2ba592:	54a3      	strb	r3, [r4, r2]
  2ba594:	2252      	movs	r2, #82
  2ba596:	54a3      	strb	r3, [r4, r2]
  2ba598:	59ab      	ldr	r3, [r5, r6]
  2ba59a:	1c22      	adds	r2, r4, #0
  2ba59c:	3244      	adds	r2, #68
  2ba59e:	601a      	str	r2, [r3, #0]
  2ba5a0:	6ae0      	ldr	r0, [r4, #44]
  2ba5a2:	2300      	movs	r3, #0
  2ba5a4:	6ee1      	ldr	r1, [r4, #108]
  2ba5a6:	2200      	movs	r2, #0
  2ba5a8:	9300      	str	r3, [sp, #0]
  2ba5aa:	f0aa f90b 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2ba5ae:	6e22      	ldr	r2, [r4, #96]
  2ba5b0:	2a00      	cmp	r2, #0
  2ba5b2:	dd2c      	ble.n	2ba60e <_ZNK10HitWarning6draw2dEv+0x12e>
  2ba5b4:	2347      	movs	r3, #71
  2ba5b6:	54e2      	strb	r2, [r4, r3]
  2ba5b8:	2301      	movs	r3, #1
  2ba5ba:	425b      	negs	r3, r3
  2ba5bc:	2144      	movs	r1, #68
  2ba5be:	5463      	strb	r3, [r4, r1]
  2ba5c0:	2145      	movs	r1, #69
  2ba5c2:	5463      	strb	r3, [r4, r1]
  2ba5c4:	2146      	movs	r1, #70
  2ba5c6:	5463      	strb	r3, [r4, r1]
  2ba5c8:	214b      	movs	r1, #75
  2ba5ca:	5462      	strb	r2, [r4, r1]
  2ba5cc:	2148      	movs	r1, #72
  2ba5ce:	5463      	strb	r3, [r4, r1]
  2ba5d0:	2149      	movs	r1, #73
  2ba5d2:	5463      	strb	r3, [r4, r1]
  2ba5d4:	214a      	movs	r1, #74
  2ba5d6:	5463      	strb	r3, [r4, r1]
  2ba5d8:	214f      	movs	r1, #79
  2ba5da:	5462      	strb	r2, [r4, r1]
  2ba5dc:	214c      	movs	r1, #76
  2ba5de:	5463      	strb	r3, [r4, r1]
  2ba5e0:	214d      	movs	r1, #77
  2ba5e2:	5463      	strb	r3, [r4, r1]
  2ba5e4:	214e      	movs	r1, #78
  2ba5e6:	5463      	strb	r3, [r4, r1]
  2ba5e8:	2153      	movs	r1, #83
  2ba5ea:	5462      	strb	r2, [r4, r1]
  2ba5ec:	2250      	movs	r2, #80
  2ba5ee:	54a3      	strb	r3, [r4, r2]
  2ba5f0:	2251      	movs	r2, #81
  2ba5f2:	54a3      	strb	r3, [r4, r2]
  2ba5f4:	2252      	movs	r2, #82
  2ba5f6:	54a3      	strb	r3, [r4, r2]
  2ba5f8:	59ab      	ldr	r3, [r5, r6]
  2ba5fa:	1c22      	adds	r2, r4, #0
  2ba5fc:	3244      	adds	r2, #68
  2ba5fe:	601a      	str	r2, [r3, #0]
  2ba600:	6ae0      	ldr	r0, [r4, #44]
  2ba602:	2300      	movs	r3, #0
  2ba604:	6f21      	ldr	r1, [r4, #112]
  2ba606:	2200      	movs	r2, #0
  2ba608:	9300      	str	r3, [sp, #0]
  2ba60a:	f0aa f8db 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2ba60e:	6e62      	ldr	r2, [r4, #100]
  2ba610:	2a00      	cmp	r2, #0
  2ba612:	dd2c      	ble.n	2ba66e <_ZNK10HitWarning6draw2dEv+0x18e>
  2ba614:	2347      	movs	r3, #71
  2ba616:	54e2      	strb	r2, [r4, r3]
  2ba618:	2301      	movs	r3, #1
  2ba61a:	425b      	negs	r3, r3
  2ba61c:	2144      	movs	r1, #68
  2ba61e:	5463      	strb	r3, [r4, r1]
  2ba620:	2145      	movs	r1, #69
  2ba622:	5463      	strb	r3, [r4, r1]
  2ba624:	2146      	movs	r1, #70
  2ba626:	5463      	strb	r3, [r4, r1]
  2ba628:	214b      	movs	r1, #75
  2ba62a:	5462      	strb	r2, [r4, r1]
  2ba62c:	2148      	movs	r1, #72
  2ba62e:	5463      	strb	r3, [r4, r1]
  2ba630:	2149      	movs	r1, #73
  2ba632:	5463      	strb	r3, [r4, r1]
  2ba634:	214a      	movs	r1, #74
  2ba636:	5463      	strb	r3, [r4, r1]
  2ba638:	214f      	movs	r1, #79
  2ba63a:	5462      	strb	r2, [r4, r1]
  2ba63c:	214c      	movs	r1, #76
  2ba63e:	5463      	strb	r3, [r4, r1]
  2ba640:	214d      	movs	r1, #77
  2ba642:	5463      	strb	r3, [r4, r1]
  2ba644:	214e      	movs	r1, #78
  2ba646:	5463      	strb	r3, [r4, r1]
  2ba648:	2153      	movs	r1, #83
  2ba64a:	5462      	strb	r2, [r4, r1]
  2ba64c:	2250      	movs	r2, #80
  2ba64e:	54a3      	strb	r3, [r4, r2]
  2ba650:	2251      	movs	r2, #81
  2ba652:	54a3      	strb	r3, [r4, r2]
  2ba654:	2252      	movs	r2, #82
  2ba656:	54a3      	strb	r3, [r4, r2]
  2ba658:	59ab      	ldr	r3, [r5, r6]
  2ba65a:	1c22      	adds	r2, r4, #0
  2ba65c:	3244      	adds	r2, #68
  2ba65e:	601a      	str	r2, [r3, #0]
  2ba660:	6ae0      	ldr	r0, [r4, #44]
  2ba662:	2300      	movs	r3, #0
  2ba664:	6f61      	ldr	r1, [r4, #116]
  2ba666:	2200      	movs	r2, #0
  2ba668:	9300      	str	r3, [sp, #0]
  2ba66a:	f0aa f8ab 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2ba66e:	59ab      	ldr	r3, [r5, r6]
  2ba670:	2200      	movs	r2, #0
  2ba672:	b002      	add	sp, #8
  2ba674:	601a      	str	r2, [r3, #0]
  2ba676:	bd70      	pop	{r4, r5, r6, pc}
  2ba678:	4e01      	ldr	r6, [pc, #4]	(2ba680 <_ZNK10HitWarning6draw2dEv+0x1a0>)
  2ba67a:	e768      	b.n	2ba54e <_ZNK10HitWarning6draw2dEv+0x6e>
  2ba67c:	003b969c 	.word	0x003b969c
  2ba680:	000017cc 	.word	0x000017cc
