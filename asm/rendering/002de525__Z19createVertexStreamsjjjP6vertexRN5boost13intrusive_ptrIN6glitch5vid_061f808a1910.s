/* _Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE
 * createVertexStreams(unsigned int, unsigned int, unsigned int, vertex*, boost::intrusive_ptr<glitch::video::IBuffer>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58178
 * Address: 0x002de525  Size: 0x224
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:createVertexStreams
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58178
 * Status: analysis listing
 */

002de524 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE>:
  2de524:	b5f0      	push	{r4, r5, r6, r7, lr}
  2de526:	465f      	mov	r7, fp
  2de528:	4656      	mov	r6, sl
  2de52a:	464d      	mov	r5, r9
  2de52c:	4644      	mov	r4, r8
  2de52e:	b4f0      	push	{r4, r5, r6, r7}
  2de530:	4a83      	ldr	r2, [pc, #524]	(2de740 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x21c>)
  2de532:	b093      	sub	sp, #76
  2de534:	4681      	mov	r9, r0
  2de536:	447a      	add	r2, pc
  2de538:	9200      	str	r2, [sp, #0]
  2de53a:	9301      	str	r3, [sp, #4]
  2de53c:	9e1d      	ldr	r6, [sp, #116]
  2de53e:	f14c fdff 	bl	42b140 <_ZN6glitch5video14CVertexStreams8allocateEj>
  2de542:	464b      	mov	r3, r9
  2de544:	6818      	ldr	r0, [r3, #0]
  2de546:	7b43      	ldrb	r3, [r0, #13]
  2de548:	4683      	mov	fp, r0
  2de54a:	2b00      	cmp	r3, #0
  2de54c:	d03d      	beq.n	2de5ca <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0xa6>
  2de54e:	aa06      	add	r2, sp, #24
  2de550:	46b0      	mov	r8, r6
  2de552:	2400      	movs	r4, #0
  2de554:	2500      	movs	r5, #0
  2de556:	af0a      	add	r7, sp, #40
  2de558:	1c16      	adds	r6, r2, #0
  2de55a:	e00d      	b.n	2de578 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x54>
  2de55c:	2b01      	cmp	r3, #1
  2de55e:	dc00      	bgt.n	2de562 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x3e>
  2de560:	e0bd      	b.n	2de6de <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x1ba>
  2de562:	2b11      	cmp	r3, #17
  2de564:	d100      	bne.n	2de568 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x44>
  2de566:	e09d      	b.n	2de6a4 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x180>
  2de568:	2b12      	cmp	r3, #18
  2de56a:	d100      	bne.n	2de56e <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x4a>
  2de56c:	e077      	b.n	2de65e <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x13a>
  2de56e:	7b43      	ldrb	r3, [r0, #13]
  2de570:	3501      	adds	r5, #1
  2de572:	3410      	adds	r4, #16
  2de574:	42ab      	cmp	r3, r5
  2de576:	d927      	bls.n	2de5c8 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0xa4>
  2de578:	465a      	mov	r2, fp
  2de57a:	1913      	adds	r3, r2, r4
  2de57c:	8b9b      	ldrh	r3, [r3, #28]
  2de57e:	2b01      	cmp	r3, #1
  2de580:	d1ec      	bne.n	2de55c <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x38>
  2de582:	4642      	mov	r2, r8
  2de584:	6813      	ldr	r3, [r2, #0]
  2de586:	603b      	str	r3, [r7, #0]
  2de588:	2b00      	cmp	r3, #0
  2de58a:	d002      	beq.n	2de592 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x6e>
  2de58c:	685a      	ldr	r2, [r3, #4]
  2de58e:	3201      	adds	r2, #1
  2de590:	605a      	str	r2, [r3, #4]
  2de592:	1c01      	adds	r1, r0, #0
  2de594:	231c      	movs	r3, #28
  2de596:	2206      	movs	r2, #6
  2de598:	607b      	str	r3, [r7, #4]
  2de59a:	60ba      	str	r2, [r7, #8]
  2de59c:	2302      	movs	r3, #2
  2de59e:	2224      	movs	r2, #36
  2de5a0:	3114      	adds	r1, #20
  2de5a2:	81fa      	strh	r2, [r7, #14]
  2de5a4:	81bb      	strh	r3, [r7, #12]
  2de5a6:	1909      	adds	r1, r1, r4
  2de5a8:	1c3a      	adds	r2, r7, #0
  2de5aa:	f7fe fe89 	bl	2dd2c0 <_ZN6glitch5video14CVertexStreams9setStreamEPNS0_13SVertexStreamERKNS0_17SVertexStreamDataEb.clone.3>
  2de5ae:	6838      	ldr	r0, [r7, #0]
  2de5b0:	2800      	cmp	r0, #0
  2de5b2:	d100      	bne.n	2de5b6 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x92>
  2de5b4:	e073      	b.n	2de69e <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x17a>
  2de5b6:	f7a3 fd99 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2de5ba:	464a      	mov	r2, r9
  2de5bc:	6810      	ldr	r0, [r2, #0]
  2de5be:	3501      	adds	r5, #1
  2de5c0:	3410      	adds	r4, #16
  2de5c2:	7b43      	ldrb	r3, [r0, #13]
  2de5c4:	42ab      	cmp	r3, r5
  2de5c6:	d8d7      	bhi.n	2de578 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x54>
  2de5c8:	4646      	mov	r6, r8
  2de5ca:	9a01      	ldr	r2, [sp, #4]
  2de5cc:	495d      	ldr	r1, [pc, #372]	(2de744 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x220>)
  2de5ce:	6082      	str	r2, [r0, #8]
  2de5d0:	9b00      	ldr	r3, [sp, #0]
  2de5d2:	00d7      	lsls	r7, r2, #3
  2de5d4:	18bf      	adds	r7, r7, r2
  2de5d6:	00bf      	lsls	r7, r7, #2
  2de5d8:	1859      	adds	r1, r3, r1
  2de5da:	2283      	movs	r2, #131
  2de5dc:	2302      	movs	r3, #2
  2de5de:	1c38      	adds	r0, r7, #0
  2de5e0:	f7a2 ff9e 	bl	281520 <_Z11CustomAllocjPKcii>
  2de5e4:	1c39      	adds	r1, r7, #0
  2de5e6:	1c02      	adds	r2, r0, #0
  2de5e8:	2301      	movs	r3, #1
  2de5ea:	6830      	ldr	r0, [r6, #0]
  2de5ec:	f14d f87c 	bl	42b6e8 <_ZN6glitch5video7IBuffer5resetEjPvb>
  2de5f0:	6835      	ldr	r5, [r6, #0]
  2de5f2:	2000      	movs	r0, #0
  2de5f4:	2d00      	cmp	r5, #0
  2de5f6:	d003      	beq.n	2de600 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0xdc>
  2de5f8:	686b      	ldr	r3, [r5, #4]
  2de5fa:	3301      	adds	r3, #1
  2de5fc:	606b      	str	r3, [r5, #4]
  2de5fe:	6830      	ldr	r0, [r6, #0]
  2de600:	2104      	movs	r1, #4
  2de602:	f14c ff95 	bl	42b530 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSE>
  2de606:	991c      	ldr	r1, [sp, #112]
  2de608:	1c04      	adds	r4, r0, #0
  2de60a:	1c3a      	adds	r2, r7, #0
  2de60c:	f7a0 eb4e 	blx	27ecac <_stack+0x1fecac>
  2de610:	2c00      	cmp	r4, #0
  2de612:	d00a      	beq.n	2de62a <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x106>
  2de614:	7deb      	ldrb	r3, [r5, #23]
  2de616:	221f      	movs	r2, #31
  2de618:	1c19      	adds	r1, r3, #0
  2de61a:	4011      	ands	r1, r2
  2de61c:	2901      	cmp	r1, #1
  2de61e:	d800      	bhi.n	2de622 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0xfe>
  2de620:	e083      	b.n	2de72a <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x206>
  2de622:	3901      	subs	r1, #1
  2de624:	4393      	bics	r3, r2
  2de626:	430b      	orrs	r3, r1
  2de628:	75eb      	strb	r3, [r5, #23]
  2de62a:	2d00      	cmp	r5, #0
  2de62c:	d002      	beq.n	2de634 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x110>
  2de62e:	1c28      	adds	r0, r5, #0
  2de630:	f7a3 fd5c 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2de634:	6830      	ldr	r0, [r6, #0]
  2de636:	7d83      	ldrb	r3, [r0, #22]
  2de638:	071a      	lsls	r2, r3, #28
  2de63a:	d501      	bpl.n	2de640 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x11c>
  2de63c:	079a      	lsls	r2, r3, #30
  2de63e:	d506      	bpl.n	2de64e <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x12a>
  2de640:	7d43      	ldrb	r3, [r0, #21]
  2de642:	2b04      	cmp	r3, #4
  2de644:	d003      	beq.n	2de64e <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x12a>
  2de646:	6803      	ldr	r3, [r0, #0]
  2de648:	2100      	movs	r1, #0
  2de64a:	699b      	ldr	r3, [r3, #24]
  2de64c:	4798      	blx	r3
  2de64e:	b013      	add	sp, #76
  2de650:	4648      	mov	r0, r9
  2de652:	bc3c      	pop	{r2, r3, r4, r5}
  2de654:	4690      	mov	r8, r2
  2de656:	4699      	mov	r9, r3
  2de658:	46a2      	mov	sl, r4
  2de65a:	46ab      	mov	fp, r5
  2de65c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2de65e:	4642      	mov	r2, r8
  2de660:	6813      	ldr	r3, [r2, #0]
  2de662:	aa02      	add	r2, sp, #8
  2de664:	4692      	mov	sl, r2
  2de666:	9302      	str	r3, [sp, #8]
  2de668:	2b00      	cmp	r3, #0
  2de66a:	d002      	beq.n	2de672 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x14e>
  2de66c:	685a      	ldr	r2, [r3, #4]
  2de66e:	3201      	adds	r2, #1
  2de670:	605a      	str	r2, [r3, #4]
  2de672:	4652      	mov	r2, sl
  2de674:	2318      	movs	r3, #24
  2de676:	6053      	str	r3, [r2, #4]
  2de678:	2301      	movs	r3, #1
  2de67a:	6093      	str	r3, [r2, #8]
  2de67c:	1c01      	adds	r1, r0, #0
  2de67e:	2304      	movs	r3, #4
  2de680:	8193      	strh	r3, [r2, #12]
  2de682:	3114      	adds	r1, #20
  2de684:	4653      	mov	r3, sl
  2de686:	2224      	movs	r2, #36
  2de688:	81da      	strh	r2, [r3, #14]
  2de68a:	1909      	adds	r1, r1, r4
  2de68c:	4652      	mov	r2, sl
  2de68e:	f7fe fe17 	bl	2dd2c0 <_ZN6glitch5video14CVertexStreams9setStreamEPNS0_13SVertexStreamERKNS0_17SVertexStreamDataEb.clone.3>
  2de692:	4653      	mov	r3, sl
  2de694:	6818      	ldr	r0, [r3, #0]
  2de696:	2800      	cmp	r0, #0
  2de698:	d044      	beq.n	2de724 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x200>
  2de69a:	f7a3 fd27 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2de69e:	464b      	mov	r3, r9
  2de6a0:	6818      	ldr	r0, [r3, #0]
  2de6a2:	e764      	b.n	2de56e <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x4a>
  2de6a4:	4642      	mov	r2, r8
  2de6a6:	6813      	ldr	r3, [r2, #0]
  2de6a8:	6033      	str	r3, [r6, #0]
  2de6aa:	2b00      	cmp	r3, #0
  2de6ac:	d002      	beq.n	2de6b4 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x190>
  2de6ae:	685a      	ldr	r2, [r3, #4]
  2de6b0:	3201      	adds	r2, #1
  2de6b2:	605a      	str	r2, [r3, #4]
  2de6b4:	1c01      	adds	r1, r0, #0
  2de6b6:	230c      	movs	r3, #12
  2de6b8:	2206      	movs	r2, #6
  2de6ba:	6073      	str	r3, [r6, #4]
  2de6bc:	60b2      	str	r2, [r6, #8]
  2de6be:	2303      	movs	r3, #3
  2de6c0:	2224      	movs	r2, #36
  2de6c2:	3114      	adds	r1, #20
  2de6c4:	81f2      	strh	r2, [r6, #14]
  2de6c6:	81b3      	strh	r3, [r6, #12]
  2de6c8:	1909      	adds	r1, r1, r4
  2de6ca:	1c32      	adds	r2, r6, #0
  2de6cc:	f7fe fdf8 	bl	2dd2c0 <_ZN6glitch5video14CVertexStreams9setStreamEPNS0_13SVertexStreamERKNS0_17SVertexStreamDataEb.clone.3>
  2de6d0:	6830      	ldr	r0, [r6, #0]
  2de6d2:	2800      	cmp	r0, #0
  2de6d4:	d000      	beq.n	2de6d8 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x1b4>
  2de6d6:	e76e      	b.n	2de5b6 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x92>
  2de6d8:	464b      	mov	r3, r9
  2de6da:	6818      	ldr	r0, [r3, #0]
  2de6dc:	e747      	b.n	2de56e <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x4a>
  2de6de:	2b00      	cmp	r3, #0
  2de6e0:	d000      	beq.n	2de6e4 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x1c0>
  2de6e2:	e744      	b.n	2de56e <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x4a>
  2de6e4:	4642      	mov	r2, r8
  2de6e6:	6813      	ldr	r3, [r2, #0]
  2de6e8:	aa0e      	add	r2, sp, #56
  2de6ea:	4692      	mov	sl, r2
  2de6ec:	930e      	str	r3, [sp, #56]
  2de6ee:	2b00      	cmp	r3, #0
  2de6f0:	d002      	beq.n	2de6f8 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x1d4>
  2de6f2:	685a      	ldr	r2, [r3, #4]
  2de6f4:	3201      	adds	r2, #1
  2de6f6:	605a      	str	r2, [r3, #4]
  2de6f8:	4652      	mov	r2, sl
  2de6fa:	2300      	movs	r3, #0
  2de6fc:	6053      	str	r3, [r2, #4]
  2de6fe:	2306      	movs	r3, #6
  2de700:	6093      	str	r3, [r2, #8]
  2de702:	1c01      	adds	r1, r0, #0
  2de704:	2303      	movs	r3, #3
  2de706:	8193      	strh	r3, [r2, #12]
  2de708:	3114      	adds	r1, #20
  2de70a:	2324      	movs	r3, #36
  2de70c:	81d3      	strh	r3, [r2, #14]
  2de70e:	1909      	adds	r1, r1, r4
  2de710:	f7fe fdd6 	bl	2dd2c0 <_ZN6glitch5video14CVertexStreams9setStreamEPNS0_13SVertexStreamERKNS0_17SVertexStreamDataEb.clone.3>
  2de714:	4652      	mov	r2, sl
  2de716:	6810      	ldr	r0, [r2, #0]
  2de718:	2800      	cmp	r0, #0
  2de71a:	d000      	beq.n	2de71e <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x1fa>
  2de71c:	e74b      	b.n	2de5b6 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x92>
  2de71e:	464b      	mov	r3, r9
  2de720:	6818      	ldr	r0, [r3, #0]
  2de722:	e724      	b.n	2de56e <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x4a>
  2de724:	464a      	mov	r2, r9
  2de726:	6810      	ldr	r0, [r2, #0]
  2de728:	e721      	b.n	2de56e <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x4a>
  2de72a:	7dab      	ldrb	r3, [r5, #22]
  2de72c:	069a      	lsls	r2, r3, #26
  2de72e:	d402      	bmi.n	2de736 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x212>
  2de730:	2300      	movs	r3, #0
  2de732:	75eb      	strb	r3, [r5, #23]
  2de734:	e779      	b.n	2de62a <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x106>
  2de736:	682b      	ldr	r3, [r5, #0]
  2de738:	1c28      	adds	r0, r5, #0
  2de73a:	6a5b      	ldr	r3, [r3, #36]
  2de73c:	4798      	blx	r3
  2de73e:	e7f7      	b.n	2de730 <_Z19createVertexStreamsjjjP6vertexRN5boost13intrusive_ptrIN6glitch5video7IBufferEEE+0x20c>
  2de740:	0039564e 	.word	0x0039564e
  2de744:	fff47994 	.word	0xfff47994
