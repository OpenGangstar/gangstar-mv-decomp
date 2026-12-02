/* _ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE
 * CLightFactory::createGeometry(glitch::collada::CColladaDatabase const&, glitch::video::IVideoDriver*, glitch::collada::SGeometry*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52051
 * Address: 0x002db38d  Size: 0x21c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLightFactory
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52051
 * Status: analysis listing
 */

002db38c <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE>:
  2db38c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2db38e:	465f      	mov	r7, fp
  2db390:	4656      	mov	r6, sl
  2db392:	464d      	mov	r5, r9
  2db394:	4644      	mov	r4, r8
  2db396:	b4f0      	push	{r4, r5, r6, r7}
  2db398:	b08b      	sub	sp, #44
  2db39a:	9d14      	ldr	r5, [sp, #80]
  2db39c:	4c7e      	ldr	r4, [pc, #504]	(2db598 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x20c>)
  2db39e:	1c06      	adds	r6, r0, #0
  2db3a0:	9500      	str	r5, [sp, #0]
  2db3a2:	f1a8 f865 	bl	483470 <_ZN6glitch7collada15CColladaFactory14createGeometryERKNS0_16CColladaDatabaseEPNS_5video12IVideoDriverEPNS0_9SGeometryE>
  2db3a6:	497d      	ldr	r1, [pc, #500]	(2db59c <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x210>)
  2db3a8:	447c      	add	r4, pc
  2db3aa:	6868      	ldr	r0, [r5, #4]
  2db3ac:	1861      	adds	r1, r4, r1
  2db3ae:	f7a3 ee2e 	blx	27f00c <_stack+0x1ff00c>
  2db3b2:	2800      	cmp	r0, #0
  2db3b4:	d100      	bne.n	2db3b8 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x2c>
  2db3b6:	e0cf      	b.n	2db558 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x1cc>
  2db3b8:	6831      	ldr	r1, [r6, #0]
  2db3ba:	2200      	movs	r2, #0
  2db3bc:	a809      	add	r0, sp, #36
  2db3be:	680b      	ldr	r3, [r1, #0]
  2db3c0:	695b      	ldr	r3, [r3, #20]
  2db3c2:	4798      	blx	r3
  2db3c4:	9909      	ldr	r1, [sp, #36]
  2db3c6:	688a      	ldr	r2, [r1, #8]
  2db3c8:	468b      	mov	fp, r1
  2db3ca:	7b13      	ldrb	r3, [r2, #12]
  2db3cc:	4690      	mov	r8, r2
  2db3ce:	2b01      	cmp	r3, #1
  2db3d0:	d800      	bhi.n	2db3d4 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x48>
  2db3d2:	e0bb      	b.n	2db54c <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x1c0>
  2db3d4:	1c15      	adds	r5, r2, #0
  2db3d6:	3524      	adds	r5, #36
  2db3d8:	896b      	ldrh	r3, [r5, #10]
  2db3da:	6897      	ldr	r7, [r2, #8]
  2db3dc:	9305      	str	r3, [sp, #20]
  2db3de:	4b70      	ldr	r3, [pc, #448]	(2db5a0 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x214>)
  2db3e0:	89aa      	ldrh	r2, [r5, #12]
  2db3e2:	9905      	ldr	r1, [sp, #20]
  2db3e4:	58e3      	ldr	r3, [r4, r3]
  2db3e6:	5c5b      	ldrb	r3, [r3, r1]
  2db3e8:	1c11      	adds	r1, r2, #0
  2db3ea:	9204      	str	r2, [sp, #16]
  2db3ec:	1c3a      	adds	r2, r7, #0
  2db3ee:	434a      	muls	r2, r1
  2db3f0:	1c19      	adds	r1, r3, #0
  2db3f2:	4351      	muls	r1, r2
  2db3f4:	4689      	mov	r9, r1
  2db3f6:	9904      	ldr	r1, [sp, #16]
  2db3f8:	1c0a      	adds	r2, r1, #0
  2db3fa:	435a      	muls	r2, r3
  2db3fc:	2103      	movs	r1, #3
  2db3fe:	9207      	str	r2, [sp, #28]
  2db400:	4642      	mov	r2, r8
  2db402:	6a50      	ldr	r0, [r2, #36]
  2db404:	f150 f894 	bl	42b530 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSE>
  2db408:	686b      	ldr	r3, [r5, #4]
  2db40a:	18c0      	adds	r0, r0, r3
  2db40c:	4682      	mov	sl, r0
  2db40e:	f7a7 f805 	bl	28241c <_Z14GetVideoDriverv>
  2db412:	2300      	movs	r3, #0
  2db414:	6802      	ldr	r2, [r0, #0]
  2db416:	9300      	str	r3, [sp, #0]
  2db418:	9301      	str	r3, [sp, #4]
  2db41a:	2301      	movs	r3, #1
  2db41c:	9302      	str	r3, [sp, #8]
  2db41e:	6d92      	ldr	r2, [r2, #88]
  2db420:	1c01      	adds	r1, r0, #0
  2db422:	2300      	movs	r3, #0
  2db424:	4694      	mov	ip, r2
  2db426:	a808      	add	r0, sp, #32
  2db428:	2200      	movs	r2, #0
  2db42a:	47e0      	blx	ip
  2db42c:	9b08      	ldr	r3, [sp, #32]
  2db42e:	495d      	ldr	r1, [pc, #372]	(2db5a4 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x218>)
  2db430:	2298      	movs	r2, #152
  2db432:	9306      	str	r3, [sp, #24]
  2db434:	1861      	adds	r1, r4, r1
  2db436:	4648      	mov	r0, r9
  2db438:	0052      	lsls	r2, r2, #1
  2db43a:	2302      	movs	r3, #2
  2db43c:	f7a6 f870 	bl	281520 <_Z11CustomAllocjPKcii>
  2db440:	4649      	mov	r1, r9
  2db442:	1c02      	adds	r2, r0, #0
  2db444:	2301      	movs	r3, #1
  2db446:	9806      	ldr	r0, [sp, #24]
  2db448:	f150 f94e 	bl	42b6e8 <_ZN6glitch5video7IBuffer5resetEjPvb>
  2db44c:	9908      	ldr	r1, [sp, #32]
  2db44e:	2000      	movs	r0, #0
  2db450:	4689      	mov	r9, r1
  2db452:	2900      	cmp	r1, #0
  2db454:	d003      	beq.n	2db45e <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0xd2>
  2db456:	684b      	ldr	r3, [r1, #4]
  2db458:	3301      	adds	r3, #1
  2db45a:	604b      	str	r3, [r1, #4]
  2db45c:	9808      	ldr	r0, [sp, #32]
  2db45e:	2104      	movs	r1, #4
  2db460:	f150 f866 	bl	42b530 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSE>
  2db464:	1c04      	adds	r4, r0, #0
  2db466:	2f00      	cmp	r7, #0
  2db468:	dd13      	ble.n	2db492 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x106>
  2db46a:	89e9      	ldrh	r1, [r5, #14]
  2db46c:	46b4      	mov	ip, r6
  2db46e:	2300      	movs	r3, #0
  2db470:	1c2e      	adds	r6, r5, #0
  2db472:	4655      	mov	r5, sl
  2db474:	e000      	b.n	2db478 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0xec>
  2db476:	89f1      	ldrh	r1, [r6, #14]
  2db478:	4359      	muls	r1, r3
  2db47a:	00da      	lsls	r2, r3, #3
  2db47c:	1869      	adds	r1, r5, r1
  2db47e:	6808      	ldr	r0, [r1, #0]
  2db480:	6849      	ldr	r1, [r1, #4]
  2db482:	18a2      	adds	r2, r4, r2
  2db484:	3301      	adds	r3, #1
  2db486:	6010      	str	r0, [r2, #0]
  2db488:	6051      	str	r1, [r2, #4]
  2db48a:	429f      	cmp	r7, r3
  2db48c:	d1f3      	bne.n	2db476 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0xea>
  2db48e:	46aa      	mov	sl, r5
  2db490:	4666      	mov	r6, ip
  2db492:	4653      	mov	r3, sl
  2db494:	2b00      	cmp	r3, #0
  2db496:	d00b      	beq.n	2db4b0 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x124>
  2db498:	4641      	mov	r1, r8
  2db49a:	6a4d      	ldr	r5, [r1, #36]
  2db49c:	221f      	movs	r2, #31
  2db49e:	7deb      	ldrb	r3, [r5, #23]
  2db4a0:	1c19      	adds	r1, r3, #0
  2db4a2:	4011      	ands	r1, r2
  2db4a4:	2901      	cmp	r1, #1
  2db4a6:	d95f      	bls.n	2db568 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x1dc>
  2db4a8:	3901      	subs	r1, #1
  2db4aa:	4393      	bics	r3, r2
  2db4ac:	430b      	orrs	r3, r1
  2db4ae:	75eb      	strb	r3, [r5, #23]
  2db4b0:	9907      	ldr	r1, [sp, #28]
  2db4b2:	9d08      	ldr	r5, [sp, #32]
  2db4b4:	040b      	lsls	r3, r1, #16
  2db4b6:	0c1b      	lsrs	r3, r3, #16
  2db4b8:	469a      	mov	sl, r3
  2db4ba:	2d00      	cmp	r5, #0
  2db4bc:	d002      	beq.n	2db4c4 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x138>
  2db4be:	686b      	ldr	r3, [r5, #4]
  2db4c0:	3301      	adds	r3, #1
  2db4c2:	606b      	str	r3, [r5, #4]
  2db4c4:	465a      	mov	r2, fp
  2db4c6:	6897      	ldr	r7, [r2, #8]
  2db4c8:	2324      	movs	r3, #36
  2db4ca:	19db      	adds	r3, r3, r7
  2db4cc:	4698      	mov	r8, r3
  2db4ce:	2d00      	cmp	r5, #0
  2db4d0:	d002      	beq.n	2db4d8 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x14c>
  2db4d2:	686b      	ldr	r3, [r5, #4]
  2db4d4:	3301      	adds	r3, #1
  2db4d6:	606b      	str	r3, [r5, #4]
  2db4d8:	6a78      	ldr	r0, [r7, #36]
  2db4da:	627d      	str	r5, [r7, #36]
  2db4dc:	2800      	cmp	r0, #0
  2db4de:	d001      	beq.n	2db4e4 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x158>
  2db4e0:	f7a6 fe04 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2db4e4:	2300      	movs	r3, #0
  2db4e6:	4641      	mov	r1, r8
  2db4e8:	604b      	str	r3, [r1, #4]
  2db4ea:	466a      	mov	r2, sp
  2db4ec:	2314      	movs	r3, #20
  2db4ee:	5a9b      	ldrh	r3, [r3, r2]
  2db4f0:	4642      	mov	r2, r8
  2db4f2:	4669      	mov	r1, sp
  2db4f4:	8153      	strh	r3, [r2, #10]
  2db4f6:	2210      	movs	r2, #16
  2db4f8:	5a52      	ldrh	r2, [r2, r1]
  2db4fa:	4641      	mov	r1, r8
  2db4fc:	4643      	mov	r3, r8
  2db4fe:	818a      	strh	r2, [r1, #12]
  2db500:	4651      	mov	r1, sl
  2db502:	81d9      	strh	r1, [r3, #14]
  2db504:	1c38      	adds	r0, r7, #0
  2db506:	2100      	movs	r1, #0
  2db508:	f14f fb8e 	bl	42ac28 <_ZN6glitch5video14CVertexStreams25updateHomogeneityInternalEb>
  2db50c:	2d00      	cmp	r5, #0
  2db50e:	d002      	beq.n	2db516 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x18a>
  2db510:	1c28      	adds	r0, r5, #0
  2db512:	f7a6 fdeb 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2db516:	2c00      	cmp	r4, #0
  2db518:	d00b      	beq.n	2db532 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x1a6>
  2db51a:	464a      	mov	r2, r9
  2db51c:	7dd3      	ldrb	r3, [r2, #23]
  2db51e:	221f      	movs	r2, #31
  2db520:	1c19      	adds	r1, r3, #0
  2db522:	4011      	ands	r1, r2
  2db524:	2901      	cmp	r1, #1
  2db526:	d925      	bls.n	2db574 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x1e8>
  2db528:	3901      	subs	r1, #1
  2db52a:	4393      	bics	r3, r2
  2db52c:	430b      	orrs	r3, r1
  2db52e:	4649      	mov	r1, r9
  2db530:	75cb      	strb	r3, [r1, #23]
  2db532:	464b      	mov	r3, r9
  2db534:	2b00      	cmp	r3, #0
  2db536:	d002      	beq.n	2db53e <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x1b2>
  2db538:	4648      	mov	r0, r9
  2db53a:	f7a6 fdd7 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2db53e:	9808      	ldr	r0, [sp, #32]
  2db540:	2800      	cmp	r0, #0
  2db542:	d001      	beq.n	2db548 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x1bc>
  2db544:	f7a6 fdd2 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2db548:	9909      	ldr	r1, [sp, #36]
  2db54a:	468b      	mov	fp, r1
  2db54c:	465a      	mov	r2, fp
  2db54e:	2a00      	cmp	r2, #0
  2db550:	d002      	beq.n	2db558 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x1cc>
  2db552:	4658      	mov	r0, fp
  2db554:	f7a6 fdca 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2db558:	b00b      	add	sp, #44
  2db55a:	1c30      	adds	r0, r6, #0
  2db55c:	bc3c      	pop	{r2, r3, r4, r5}
  2db55e:	4690      	mov	r8, r2
  2db560:	4699      	mov	r9, r3
  2db562:	46a2      	mov	sl, r4
  2db564:	46ab      	mov	fp, r5
  2db566:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2db568:	7dab      	ldrb	r3, [r5, #22]
  2db56a:	069a      	lsls	r2, r3, #26
  2db56c:	d40a      	bmi.n	2db584 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x1f8>
  2db56e:	2300      	movs	r3, #0
  2db570:	75eb      	strb	r3, [r5, #23]
  2db572:	e79d      	b.n	2db4b0 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x124>
  2db574:	464a      	mov	r2, r9
  2db576:	7d93      	ldrb	r3, [r2, #22]
  2db578:	0699      	lsls	r1, r3, #26
  2db57a:	d408      	bmi.n	2db58e <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x202>
  2db57c:	2300      	movs	r3, #0
  2db57e:	464a      	mov	r2, r9
  2db580:	75d3      	strb	r3, [r2, #23]
  2db582:	e7d6      	b.n	2db532 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x1a6>
  2db584:	682b      	ldr	r3, [r5, #0]
  2db586:	1c28      	adds	r0, r5, #0
  2db588:	6a5b      	ldr	r3, [r3, #36]
  2db58a:	4798      	blx	r3
  2db58c:	e7ef      	b.n	2db56e <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x1e2>
  2db58e:	6813      	ldr	r3, [r2, #0]
  2db590:	4648      	mov	r0, r9
  2db592:	6a5b      	ldr	r3, [r3, #36]
  2db594:	4798      	blx	r3
  2db596:	e7f1      	b.n	2db57c <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x1f0>
  2db598:	003987dc 	.word	0x003987dc
  2db59c:	fff47804 	.word	0xfff47804
  2db5a0:	00000cf8 	.word	0x00000cf8
  2db5a4:	fff477a0 	.word	0xfff477a0
