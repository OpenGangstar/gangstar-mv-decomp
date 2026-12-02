/* _ZN9Character13getCoverPointEP7b2ShapeRfR6b2Vec2R9b2Segmentbb
 * Character::getCoverPoint(b2Shape*, float&, b2Vec2&, b2Segment&, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68735
 * Address: 0x00311475  Size: 0x16e
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68735
 * Status: analysis listing
 */

00311474 <_ZN9Character13getCoverPointEP7b2ShapeRfR6b2Vec2R9b2Segmentbb>:
  311474:	b5f0      	push	{r4, r5, r6, r7, lr}
  311476:	465f      	mov	r7, fp
  311478:	4656      	mov	r6, sl
  31147a:	464d      	mov	r5, r9
  31147c:	4644      	mov	r4, r8
  31147e:	b4f0      	push	{r4, r5, r6, r7}
  311480:	b085      	sub	sp, #20
  311482:	1c1d      	adds	r5, r3, #0
  311484:	ab0e      	add	r3, sp, #56
  311486:	1c17      	adds	r7, r2, #0
  311488:	781a      	ldrb	r2, [r3, #0]
  31148a:	ab0f      	add	r3, sp, #60
  31148c:	781b      	ldrb	r3, [r3, #0]
  31148e:	1c04      	adds	r4, r0, #0
  311490:	1c0e      	adds	r6, r1, #0
  311492:	4698      	mov	r8, r3
  311494:	2800      	cmp	r0, #0
  311496:	d108      	bne.n	3114aa <_ZN9Character13getCoverPointEP7b2ShapeRfR6b2Vec2R9b2Segmentbb+0x36>
  311498:	2001      	movs	r0, #1
  31149a:	4240      	negs	r0, r0
  31149c:	b005      	add	sp, #20
  31149e:	bc3c      	pop	{r2, r3, r4, r5}
  3114a0:	4690      	mov	r8, r2
  3114a2:	4699      	mov	r9, r3
  3114a4:	46a2      	mov	sl, r4
  3114a6:	46ab      	mov	fp, r5
  3114a8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3114aa:	6843      	ldr	r3, [r0, #4]
  3114ac:	2b00      	cmp	r3, #0
  3114ae:	d163      	bne.n	311578 <_ZN9Character13getCoverPointEP7b2ShapeRfR6b2Vec2R9b2Segmentbb+0x104>
  3114b0:	2a00      	cmp	r2, #0
  3114b2:	d131      	bne.n	311518 <_ZN9Character13getCoverPointEP7b2ShapeRfR6b2Vec2R9b2Segmentbb+0xa4>
  3114b4:	68c3      	ldr	r3, [r0, #12]
  3114b6:	469a      	mov	sl, r3
  3114b8:	6b03      	ldr	r3, [r0, #48]
  3114ba:	469b      	mov	fp, r3
  3114bc:	1c18      	adds	r0, r3, #0
  3114be:	4653      	mov	r3, sl
  3114c0:	68d9      	ldr	r1, [r3, #12]
  3114c2:	f76d ee64 	blx	27f18c <_stack+0x1ff18c>
  3114c6:	4653      	mov	r3, sl
  3114c8:	6959      	ldr	r1, [r3, #20]
  3114ca:	4681      	mov	r9, r0
  3114cc:	6b60      	ldr	r0, [r4, #52]
  3114ce:	f76d ee5e 	blx	27f18c <_stack+0x1ff18c>
  3114d2:	1c01      	adds	r1, r0, #0
  3114d4:	4648      	mov	r0, r9
  3114d6:	f76d ed82 	blx	27efdc <_stack+0x1fefdc>
  3114da:	4653      	mov	r3, sl
  3114dc:	9003      	str	r0, [sp, #12]
  3114de:	6919      	ldr	r1, [r3, #16]
  3114e0:	4658      	mov	r0, fp
  3114e2:	f76d ee54 	blx	27f18c <_stack+0x1ff18c>
  3114e6:	4653      	mov	r3, sl
  3114e8:	6999      	ldr	r1, [r3, #24]
  3114ea:	4681      	mov	r9, r0
  3114ec:	6b60      	ldr	r0, [r4, #52]
  3114ee:	f76d ee4e 	blx	27f18c <_stack+0x1ff18c>
  3114f2:	1c01      	adds	r1, r0, #0
  3114f4:	4648      	mov	r0, r9
  3114f6:	f76d ed72 	blx	27efdc <_stack+0x1fefdc>
  3114fa:	4653      	mov	r3, sl
  3114fc:	6859      	ldr	r1, [r3, #4]
  3114fe:	4681      	mov	r9, r0
  311500:	9803      	ldr	r0, [sp, #12]
  311502:	f76d ed6c 	blx	27efdc <_stack+0x1fefdc>
  311506:	4653      	mov	r3, sl
  311508:	6899      	ldr	r1, [r3, #8]
  31150a:	4683      	mov	fp, r0
  31150c:	4648      	mov	r0, r9
  31150e:	f76d ed66 	blx	27efdc <_stack+0x1fefdc>
  311512:	465b      	mov	r3, fp
  311514:	60e8      	str	r0, [r5, #12]
  311516:	60ab      	str	r3, [r5, #8]
  311518:	4643      	mov	r3, r8
  31151a:	2b00      	cmp	r3, #0
  31151c:	d01b      	beq.n	311556 <_ZN9Character13getCoverPointEP7b2ShapeRfR6b2Vec2R9b2Segmentbb+0xe2>
  31151e:	682b      	ldr	r3, [r5, #0]
  311520:	68a8      	ldr	r0, [r5, #8]
  311522:	4699      	mov	r9, r3
  311524:	686b      	ldr	r3, [r5, #4]
  311526:	4649      	mov	r1, r9
  311528:	4698      	mov	r8, r3
  31152a:	f76d e9bc 	blx	27e8a4 <_stack+0x1fe8a4>
  31152e:	1c01      	adds	r1, r0, #0
  311530:	f76d ed54 	blx	27efdc <_stack+0x1fefdc>
  311534:	4641      	mov	r1, r8
  311536:	4682      	mov	sl, r0
  311538:	68e8      	ldr	r0, [r5, #12]
  31153a:	f76d e9b4 	blx	27e8a4 <_stack+0x1fe8a4>
  31153e:	1c01      	adds	r1, r0, #0
  311540:	f76d ed4c 	blx	27efdc <_stack+0x1fefdc>
  311544:	4641      	mov	r1, r8
  311546:	f76d ed4a 	blx	27efdc <_stack+0x1fefdc>
  31154a:	4649      	mov	r1, r9
  31154c:	6068      	str	r0, [r5, #4]
  31154e:	4650      	mov	r0, sl
  311550:	f76d ed44 	blx	27efdc <_stack+0x1fefdc>
  311554:	6028      	str	r0, [r5, #0]
  311556:	6823      	ldr	r3, [r4, #0]
  311558:	68e1      	ldr	r1, [r4, #12]
  31155a:	22fe      	movs	r2, #254
  31155c:	0592      	lsls	r2, r2, #22
  31155e:	9201      	str	r2, [sp, #4]
  311560:	9500      	str	r5, [sp, #0]
  311562:	685d      	ldr	r5, [r3, #4]
  311564:	3104      	adds	r1, #4
  311566:	1c20      	adds	r0, r4, #0
  311568:	1c32      	adds	r2, r6, #0
  31156a:	1c3b      	adds	r3, r7, #0
  31156c:	47a8      	blx	r5
  31156e:	2800      	cmp	r0, #0
  311570:	d092      	beq.n	311498 <_ZN9Character13getCoverPointEP7b2ShapeRfR6b2Vec2R9b2Segmentbb+0x24>
  311572:	2002      	movs	r0, #2
  311574:	4240      	negs	r0, r0
  311576:	e791      	b.n	31149c <_ZN9Character13getCoverPointEP7b2ShapeRfR6b2Vec2R9b2Segmentbb+0x28>
  311578:	2b01      	cmp	r3, #1
  31157a:	d000      	beq.n	31157e <_ZN9Character13getCoverPointEP7b2ShapeRfR6b2Vec2R9b2Segmentbb+0x10a>
  31157c:	e78c      	b.n	311498 <_ZN9Character13getCoverPointEP7b2ShapeRfR6b2Vec2R9b2Segmentbb+0x24>
  31157e:	2a00      	cmp	r2, #0
  311580:	d104      	bne.n	31158c <_ZN9Character13getCoverPointEP7b2ShapeRfR6b2Vec2R9b2Segmentbb+0x118>
  311582:	68c3      	ldr	r3, [r0, #12]
  311584:	685a      	ldr	r2, [r3, #4]
  311586:	60aa      	str	r2, [r5, #8]
  311588:	689b      	ldr	r3, [r3, #8]
  31158a:	60eb      	str	r3, [r5, #12]
  31158c:	4643      	mov	r3, r8
  31158e:	2b00      	cmp	r3, #0
  311590:	d01b      	beq.n	3115ca <_ZN9Character13getCoverPointEP7b2ShapeRfR6b2Vec2R9b2Segmentbb+0x156>
  311592:	682b      	ldr	r3, [r5, #0]
  311594:	68a8      	ldr	r0, [r5, #8]
  311596:	4699      	mov	r9, r3
  311598:	686b      	ldr	r3, [r5, #4]
  31159a:	4649      	mov	r1, r9
  31159c:	4698      	mov	r8, r3
  31159e:	f76d e982 	blx	27e8a4 <_stack+0x1fe8a4>
  3115a2:	1c01      	adds	r1, r0, #0
  3115a4:	f76d ed1a 	blx	27efdc <_stack+0x1fefdc>
  3115a8:	4641      	mov	r1, r8
  3115aa:	4682      	mov	sl, r0
  3115ac:	68e8      	ldr	r0, [r5, #12]
  3115ae:	f76d e97a 	blx	27e8a4 <_stack+0x1fe8a4>
  3115b2:	1c01      	adds	r1, r0, #0
  3115b4:	f76d ed12 	blx	27efdc <_stack+0x1fefdc>
  3115b8:	4641      	mov	r1, r8
  3115ba:	f76d ed10 	blx	27efdc <_stack+0x1fefdc>
  3115be:	4649      	mov	r1, r9
  3115c0:	6068      	str	r0, [r5, #4]
  3115c2:	4650      	mov	r0, sl
  3115c4:	f76d ed0a 	blx	27efdc <_stack+0x1fefdc>
  3115c8:	6028      	str	r0, [r5, #0]
  3115ca:	68e1      	ldr	r1, [r4, #12]
  3115cc:	23fe      	movs	r3, #254
  3115ce:	059b      	lsls	r3, r3, #22
  3115d0:	9301      	str	r3, [sp, #4]
  3115d2:	3104      	adds	r1, #4
  3115d4:	1c20      	adds	r0, r4, #0
  3115d6:	1c32      	adds	r2, r6, #0
  3115d8:	1c3b      	adds	r3, r7, #0
  3115da:	9500      	str	r5, [sp, #0]
  3115dc:	f77d f954 	bl	28e888 <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK7b2XFormPfP6b2Vec2RK9b2Segmentf>
  3115e0:	e75c      	b.n	31149c <_ZN9Character13getCoverPointEP7b2ShapeRfR6b2Vec2R9b2Segmentbb+0x28>
