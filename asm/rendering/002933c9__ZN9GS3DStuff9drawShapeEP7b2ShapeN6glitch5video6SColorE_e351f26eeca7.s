/* _ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE
 * GS3DStuff::drawShape(b2Shape*, glitch::video::SColor)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66583
 * Address: 0x002933c9  Size: 0x438
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66583
 * Status: analysis listing
 */

002933c8 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE>:
  2933c8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2933ca:	465f      	mov	r7, fp
  2933cc:	4656      	mov	r6, sl
  2933ce:	464d      	mov	r5, r9
  2933d0:	4644      	mov	r4, r8
  2933d2:	b4f0      	push	{r4, r5, r6, r7}
  2933d4:	b0cd      	sub	sp, #308
  2933d6:	4dc5      	ldr	r5, [pc, #788]	(2936ec <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x324>)
  2933d8:	4680      	mov	r8, r0
  2933da:	910d      	str	r1, [sp, #52]
  2933dc:	f7ef f814 	bl	282408 <_ZN11Application11GetInstanceEv>
  2933e0:	4bc3      	ldr	r3, [pc, #780]	(2936f0 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x328>)
  2933e2:	447d      	add	r5, pc
  2933e4:	4640      	mov	r0, r8
  2933e6:	58ed      	ldr	r5, [r5, r3]
  2933e8:	ae44      	add	r6, sp, #272
  2933ea:	68c4      	ldr	r4, [r0, #12]
  2933ec:	682b      	ldr	r3, [r5, #0]
  2933ee:	1c30      	adds	r0, r6, #0
  2933f0:	1d19      	adds	r1, r3, #4
  2933f2:	685b      	ldr	r3, [r3, #4]
  2933f4:	6ddb      	ldr	r3, [r3, #92]
  2933f6:	4798      	blx	r3
  2933f8:	6828      	ldr	r0, [r5, #0]
  2933fa:	68b6      	ldr	r6, [r6, #8]
  2933fc:	6803      	ldr	r3, [r0, #0]
  2933fe:	6c5b      	ldr	r3, [r3, #68]
  293400:	4798      	blx	r3
  293402:	2800      	cmp	r0, #0
  293404:	d100      	bne.n	293408 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x40>
  293406:	e16a      	b.n	2936de <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x316>
  293408:	6828      	ldr	r0, [r5, #0]
  29340a:	ad41      	add	r5, sp, #260
  29340c:	6803      	ldr	r3, [r0, #0]
  29340e:	6c5b      	ldr	r3, [r3, #68]
  293410:	4798      	blx	r3
  293412:	6803      	ldr	r3, [r0, #0]
  293414:	1c01      	adds	r1, r0, #0
  293416:	1c28      	adds	r0, r5, #0
  293418:	6ddb      	ldr	r3, [r3, #92]
  29341a:	4798      	blx	r3
  29341c:	68a8      	ldr	r0, [r5, #8]
  29341e:	49b5      	ldr	r1, [pc, #724]	(2936f4 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x32c>)
  293420:	f7eb eddc 	blx	27efdc <_stack+0x1fefdc>
  293424:	1c07      	adds	r7, r0, #0
  293426:	4641      	mov	r1, r8
  293428:	684b      	ldr	r3, [r1, #4]
  29342a:	2b00      	cmp	r3, #0
  29342c:	d000      	beq.n	293430 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x68>
  29342e:	e0a7      	b.n	293580 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x1b8>
  293430:	4641      	mov	r1, r8
  293432:	6b0e      	ldr	r6, [r1, #48]
  293434:	6b4a      	ldr	r2, [r1, #52]
  293436:	68e1      	ldr	r1, [r4, #12]
  293438:	1c30      	adds	r0, r6, #0
  29343a:	4692      	mov	sl, r2
  29343c:	f7eb eea6 	blx	27f18c <_stack+0x1ff18c>
  293440:	6961      	ldr	r1, [r4, #20]
  293442:	1c05      	adds	r5, r0, #0
  293444:	4650      	mov	r0, sl
  293446:	f7eb eea2 	blx	27f18c <_stack+0x1ff18c>
  29344a:	1c01      	adds	r1, r0, #0
  29344c:	1c28      	adds	r0, r5, #0
  29344e:	f7eb edc6 	blx	27efdc <_stack+0x1fefdc>
  293452:	6921      	ldr	r1, [r4, #16]
  293454:	4681      	mov	r9, r0
  293456:	1c30      	adds	r0, r6, #0
  293458:	f7eb ee98 	blx	27f18c <_stack+0x1ff18c>
  29345c:	69a1      	ldr	r1, [r4, #24]
  29345e:	1c05      	adds	r5, r0, #0
  293460:	4650      	mov	r0, sl
  293462:	f7eb ee94 	blx	27f18c <_stack+0x1ff18c>
  293466:	1c01      	adds	r1, r0, #0
  293468:	1c28      	adds	r0, r5, #0
  29346a:	f7eb edb8 	blx	27efdc <_stack+0x1fefdc>
  29346e:	4643      	mov	r3, r8
  293470:	1c05      	adds	r5, r0, #0
  293472:	49a1      	ldr	r1, [pc, #644]	(2936f8 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x330>)
  293474:	6b98      	ldr	r0, [r3, #56]
  293476:	f7eb ee8a 	blx	27f18c <_stack+0x1ff18c>
  29347a:	68a1      	ldr	r1, [r4, #8]
  29347c:	4682      	mov	sl, r0
  29347e:	1c28      	adds	r0, r5, #0
  293480:	f7eb edac 	blx	27efdc <_stack+0x1fefdc>
  293484:	499c      	ldr	r1, [pc, #624]	(2936f8 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x330>)
  293486:	f7eb ee82 	blx	27f18c <_stack+0x1ff18c>
  29348a:	6861      	ldr	r1, [r4, #4]
  29348c:	1c06      	adds	r6, r0, #0
  29348e:	4648      	mov	r0, r9
  293490:	f7eb eda4 	blx	27efdc <_stack+0x1fefdc>
  293494:	4998      	ldr	r1, [pc, #608]	(2936f8 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x330>)
  293496:	f7eb ee7a 	blx	27f18c <_stack+0x1ff18c>
  29349a:	ad0f      	add	r5, sp, #60
  29349c:	900f      	str	r0, [sp, #60]
  29349e:	606e      	str	r6, [r5, #4]
  2934a0:	60af      	str	r7, [r5, #8]
  2934a2:	1c28      	adds	r0, r5, #0
  2934a4:	4651      	mov	r1, sl
  2934a6:	2224      	movs	r2, #36
  2934a8:	ab0d      	add	r3, sp, #52
  2934aa:	f7ff fdb5 	bl	293018 <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  2934ae:	2390      	movs	r3, #144
  2934b0:	58e5      	ldr	r5, [r4, r3]
  2934b2:	2d00      	cmp	r5, #0
  2934b4:	d003      	beq.n	2934be <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0xf6>
  2934b6:	682e      	ldr	r6, [r5, #0]
  2934b8:	2e00      	cmp	r6, #0
  2934ba:	d100      	bne.n	2934be <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0xf6>
  2934bc:	e11e      	b.n	2936fc <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x334>
  2934be:	9802      	ldr	r0, [sp, #8]
  2934c0:	498d      	ldr	r1, [pc, #564]	(2936f8 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x330>)
  2934c2:	f7eb ee64 	blx	27f18c <_stack+0x1ff18c>
  2934c6:	498c      	ldr	r1, [pc, #560]	(2936f8 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x330>)
  2934c8:	4681      	mov	r9, r0
  2934ca:	9801      	ldr	r0, [sp, #4]
  2934cc:	f7eb ee5e 	blx	27f18c <_stack+0x1ff18c>
  2934d0:	4683      	mov	fp, r0
  2934d2:	ab20      	add	r3, sp, #128
  2934d4:	4648      	mov	r0, r9
  2934d6:	4659      	mov	r1, fp
  2934d8:	6059      	str	r1, [r3, #4]
  2934da:	609f      	str	r7, [r3, #8]
  2934dc:	9020      	str	r0, [sp, #128]
  2934de:	6921      	ldr	r1, [r4, #16]
  2934e0:	9801      	ldr	r0, [sp, #4]
  2934e2:	4698      	mov	r8, r3
  2934e4:	f7eb ed7a 	blx	27efdc <_stack+0x1fefdc>
  2934e8:	4983      	ldr	r1, [pc, #524]	(2936f8 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x330>)
  2934ea:	f7eb ee50 	blx	27f18c <_stack+0x1ff18c>
  2934ee:	68e1      	ldr	r1, [r4, #12]
  2934f0:	aa1d      	add	r2, sp, #116
  2934f2:	1c05      	adds	r5, r0, #0
  2934f4:	9802      	ldr	r0, [sp, #8]
  2934f6:	4692      	mov	sl, r2
  2934f8:	f7eb ed70 	blx	27efdc <_stack+0x1fefdc>
  2934fc:	497e      	ldr	r1, [pc, #504]	(2936f8 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x330>)
  2934fe:	f7eb ee46 	blx	27f18c <_stack+0x1ff18c>
  293502:	4653      	mov	r3, sl
  293504:	605d      	str	r5, [r3, #4]
  293506:	2501      	movs	r5, #1
  293508:	426d      	negs	r5, r5
  29350a:	2600      	movs	r6, #0
  29350c:	609f      	str	r7, [r3, #8]
  29350e:	ab48      	add	r3, sp, #288
  293510:	701d      	strb	r5, [r3, #0]
  293512:	705e      	strb	r6, [r3, #1]
  293514:	709e      	strb	r6, [r3, #2]
  293516:	70dd      	strb	r5, [r3, #3]
  293518:	4651      	mov	r1, sl
  29351a:	901d      	str	r0, [sp, #116]
  29351c:	9a48      	ldr	r2, [sp, #288]
  29351e:	4640      	mov	r0, r8
  293520:	f7ff f91c 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  293524:	465a      	mov	r2, fp
  293526:	a81a      	add	r0, sp, #104
  293528:	4649      	mov	r1, r9
  29352a:	6042      	str	r2, [r0, #4]
  29352c:	6087      	str	r7, [r0, #8]
  29352e:	911a      	str	r1, [sp, #104]
  293530:	69a1      	ldr	r1, [r4, #24]
  293532:	4680      	mov	r8, r0
  293534:	9801      	ldr	r0, [sp, #4]
  293536:	f7eb ed52 	blx	27efdc <_stack+0x1fefdc>
  29353a:	496f      	ldr	r1, [pc, #444]	(2936f8 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x330>)
  29353c:	f7eb ee26 	blx	27f18c <_stack+0x1ff18c>
  293540:	6961      	ldr	r1, [r4, #20]
  293542:	ab17      	add	r3, sp, #92
  293544:	4681      	mov	r9, r0
  293546:	9802      	ldr	r0, [sp, #8]
  293548:	469a      	mov	sl, r3
  29354a:	f7eb ed48 	blx	27efdc <_stack+0x1fefdc>
  29354e:	496a      	ldr	r1, [pc, #424]	(2936f8 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x330>)
  293550:	f7eb ee1c 	blx	27f18c <_stack+0x1ff18c>
  293554:	ab47      	add	r3, sp, #284
  293556:	4649      	mov	r1, r9
  293558:	9017      	str	r0, [sp, #92]
  29355a:	701e      	strb	r6, [r3, #0]
  29355c:	4650      	mov	r0, sl
  29355e:	705d      	strb	r5, [r3, #1]
  293560:	709e      	strb	r6, [r3, #2]
  293562:	70dd      	strb	r5, [r3, #3]
  293564:	6041      	str	r1, [r0, #4]
  293566:	6087      	str	r7, [r0, #8]
  293568:	4651      	mov	r1, sl
  29356a:	4640      	mov	r0, r8
  29356c:	9a47      	ldr	r2, [sp, #284]
  29356e:	f7ff f8f5 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  293572:	b04d      	add	sp, #308
  293574:	bc3c      	pop	{r2, r3, r4, r5}
  293576:	4690      	mov	r8, r2
  293578:	4699      	mov	r9, r3
  29357a:	46a2      	mov	sl, r4
  29357c:	46ab      	mov	fp, r5
  29357e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  293580:	2b01      	cmp	r3, #1
  293582:	d194      	bne.n	2934ae <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0xe6>
  293584:	23b8      	movs	r3, #184
  293586:	4642      	mov	r2, r8
  293588:	58d3      	ldr	r3, [r2, r3]
  29358a:	9306      	str	r3, [sp, #24]
  29358c:	68a3      	ldr	r3, [r4, #8]
  29358e:	9906      	ldr	r1, [sp, #24]
  293590:	9301      	str	r3, [sp, #4]
  293592:	6860      	ldr	r0, [r4, #4]
  293594:	9002      	str	r0, [sp, #8]
  293596:	2900      	cmp	r1, #0
  293598:	dc00      	bgt.n	29359c <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x1d4>
  29359a:	e788      	b.n	2934ae <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0xe6>
  29359c:	68e2      	ldr	r2, [r4, #12]
  29359e:	4646      	mov	r6, r8
  2935a0:	46a3      	mov	fp, r4
  2935a2:	9208      	str	r2, [sp, #32]
  2935a4:	6963      	ldr	r3, [r4, #20]
  2935a6:	466a      	mov	r2, sp
  2935a8:	323c      	adds	r2, #60
  2935aa:	9304      	str	r3, [sp, #16]
  2935ac:	6920      	ldr	r0, [r4, #16]
  2935ae:	3658      	adds	r6, #88
  2935b0:	46c1      	mov	r9, r8
  2935b2:	9005      	str	r0, [sp, #20]
  2935b4:	9806      	ldr	r0, [sp, #24]
  2935b6:	69a1      	ldr	r1, [r4, #24]
  2935b8:	9209      	str	r2, [sp, #36]
  2935ba:	00c3      	lsls	r3, r0, #3
  2935bc:	18d3      	adds	r3, r2, r3
  2935be:	9103      	str	r1, [sp, #12]
  2935c0:	9307      	str	r3, [sp, #28]
  2935c2:	920a      	str	r2, [sp, #40]
  2935c4:	970b      	str	r7, [sp, #44]
  2935c6:	1c14      	adds	r4, r2, #0
  2935c8:	6837      	ldr	r7, [r6, #0]
  2935ca:	6871      	ldr	r1, [r6, #4]
  2935cc:	9808      	ldr	r0, [sp, #32]
  2935ce:	3608      	adds	r6, #8
  2935d0:	4688      	mov	r8, r1
  2935d2:	1c39      	adds	r1, r7, #0
  2935d4:	f7eb edda 	blx	27f18c <_stack+0x1ff18c>
  2935d8:	9904      	ldr	r1, [sp, #16]
  2935da:	1c05      	adds	r5, r0, #0
  2935dc:	4640      	mov	r0, r8
  2935de:	f7eb edd6 	blx	27f18c <_stack+0x1ff18c>
  2935e2:	1c01      	adds	r1, r0, #0
  2935e4:	1c28      	adds	r0, r5, #0
  2935e6:	f7eb ecfa 	blx	27efdc <_stack+0x1fefdc>
  2935ea:	9905      	ldr	r1, [sp, #20]
  2935ec:	4682      	mov	sl, r0
  2935ee:	1c38      	adds	r0, r7, #0
  2935f0:	f7eb edcc 	blx	27f18c <_stack+0x1ff18c>
  2935f4:	9903      	ldr	r1, [sp, #12]
  2935f6:	1c05      	adds	r5, r0, #0
  2935f8:	4640      	mov	r0, r8
  2935fa:	f7eb edc8 	blx	27f18c <_stack+0x1ff18c>
  2935fe:	1c01      	adds	r1, r0, #0
  293600:	1c28      	adds	r0, r5, #0
  293602:	f7eb ecec 	blx	27efdc <_stack+0x1fefdc>
  293606:	9901      	ldr	r1, [sp, #4]
  293608:	f7eb ece8 	blx	27efdc <_stack+0x1fefdc>
  29360c:	9902      	ldr	r1, [sp, #8]
  29360e:	1c05      	adds	r5, r0, #0
  293610:	4650      	mov	r0, sl
  293612:	f7eb ece4 	blx	27efdc <_stack+0x1fefdc>
  293616:	4938      	ldr	r1, [pc, #224]	(2936f8 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x330>)
  293618:	f7eb edb8 	blx	27f18c <_stack+0x1ff18c>
  29361c:	4936      	ldr	r1, [pc, #216]	(2936f8 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x330>)
  29361e:	6020      	str	r0, [r4, #0]
  293620:	1c28      	adds	r0, r5, #0
  293622:	f7eb edb4 	blx	27f18c <_stack+0x1ff18c>
  293626:	6060      	str	r0, [r4, #4]
  293628:	9a07      	ldr	r2, [sp, #28]
  29362a:	3408      	adds	r4, #8
  29362c:	4294      	cmp	r4, r2
  29362e:	d1cb      	bne.n	2935c8 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x200>
  293630:	9b06      	ldr	r3, [sp, #24]
  293632:	980f      	ldr	r0, [sp, #60]
  293634:	9909      	ldr	r1, [sp, #36]
  293636:	3b01      	subs	r3, #1
  293638:	9303      	str	r3, [sp, #12]
  29363a:	9d0a      	ldr	r5, [sp, #40]
  29363c:	900a      	str	r0, [sp, #40]
  29363e:	6849      	ldr	r1, [r1, #4]
  293640:	aa0d      	add	r2, sp, #52
  293642:	465c      	mov	r4, fp
  293644:	9108      	str	r1, [sp, #32]
  293646:	9903      	ldr	r1, [sp, #12]
  293648:	4693      	mov	fp, r2
  29364a:	9a09      	ldr	r2, [sp, #36]
  29364c:	ab38      	add	r3, sp, #224
  29364e:	00c9      	lsls	r1, r1, #3
  293650:	469a      	mov	sl, r3
  293652:	1853      	adds	r3, r2, r1
  293654:	a835      	add	r0, sp, #212
  293656:	3304      	adds	r3, #4
  293658:	46c8      	mov	r8, r9
  29365a:	9f0b      	ldr	r7, [sp, #44]
  29365c:	4681      	mov	r9, r0
  29365e:	930b      	str	r3, [sp, #44]
  293660:	4668      	mov	r0, sp
  293662:	466b      	mov	r3, sp
  293664:	33f8      	adds	r3, #248
  293666:	30ec      	adds	r0, #236
  293668:	940c      	str	r4, [sp, #48]
  29366a:	2601      	movs	r6, #1
  29366c:	464c      	mov	r4, r9
  29366e:	9107      	str	r1, [sp, #28]
  293670:	9304      	str	r3, [sp, #16]
  293672:	9005      	str	r0, [sp, #20]
  293674:	46c1      	mov	r9, r8
  293676:	9903      	ldr	r1, [sp, #12]
  293678:	1e73      	subs	r3, r6, #1
  29367a:	428b      	cmp	r3, r1
  29367c:	d018      	beq.n	2936b0 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x2e8>
  29367e:	686b      	ldr	r3, [r5, #4]
  293680:	682a      	ldr	r2, [r5, #0]
  293682:	4650      	mov	r0, sl
  293684:	6043      	str	r3, [r0, #4]
  293686:	6002      	str	r2, [r0, #0]
  293688:	6087      	str	r7, [r0, #8]
  29368a:	68eb      	ldr	r3, [r5, #12]
  29368c:	68aa      	ldr	r2, [r5, #8]
  29368e:	60a7      	str	r7, [r4, #8]
  293690:	6063      	str	r3, [r4, #4]
  293692:	6022      	str	r2, [r4, #0]
  293694:	465b      	mov	r3, fp
  293696:	1c21      	adds	r1, r4, #0
  293698:	681a      	ldr	r2, [r3, #0]
  29369a:	46b0      	mov	r8, r6
  29369c:	f7ff f85e 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  2936a0:	9806      	ldr	r0, [sp, #24]
  2936a2:	3601      	adds	r6, #1
  2936a4:	3508      	adds	r5, #8
  2936a6:	4540      	cmp	r0, r8
  2936a8:	dce5      	bgt.n	293676 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x2ae>
  2936aa:	9c0c      	ldr	r4, [sp, #48]
  2936ac:	46c8      	mov	r8, r9
  2936ae:	e6fe      	b.n	2934ae <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0xe6>
  2936b0:	9a0b      	ldr	r2, [sp, #44]
  2936b2:	9809      	ldr	r0, [sp, #36]
  2936b4:	9907      	ldr	r1, [sp, #28]
  2936b6:	6813      	ldr	r3, [r2, #0]
  2936b8:	46b0      	mov	r8, r6
  2936ba:	5842      	ldr	r2, [r0, r1]
  2936bc:	9804      	ldr	r0, [sp, #16]
  2936be:	6002      	str	r2, [r0, #0]
  2936c0:	6043      	str	r3, [r0, #4]
  2936c2:	6087      	str	r7, [r0, #8]
  2936c4:	9a0a      	ldr	r2, [sp, #40]
  2936c6:	9905      	ldr	r1, [sp, #20]
  2936c8:	600a      	str	r2, [r1, #0]
  2936ca:	9b08      	ldr	r3, [sp, #32]
  2936cc:	608f      	str	r7, [r1, #8]
  2936ce:	604b      	str	r3, [r1, #4]
  2936d0:	465b      	mov	r3, fp
  2936d2:	9804      	ldr	r0, [sp, #16]
  2936d4:	9905      	ldr	r1, [sp, #20]
  2936d6:	681a      	ldr	r2, [r3, #0]
  2936d8:	f7ff f840 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  2936dc:	e7e0      	b.n	2936a0 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x2d8>
  2936de:	1c30      	adds	r0, r6, #0
  2936e0:	4904      	ldr	r1, [pc, #16]	(2936f4 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x32c>)
  2936e2:	f7eb ec7c 	blx	27efdc <_stack+0x1fefdc>
  2936e6:	1c07      	adds	r7, r0, #0
  2936e8:	e69d      	b.n	293426 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x5e>
  2936ea:	46c0      	nop			(mov r8, r8)
  2936ec:	003e07a2 	.word	0x003e07a2
  2936f0:	00002844 	.word	0x00002844
  2936f4:	43480000 	.word	0x43480000
  2936f8:	42c80000 	.word	0x42c80000
  2936fc:	4640      	mov	r0, r8
  2936fe:	2126      	movs	r1, #38
  293700:	5e42      	ldrsh	r2, [r0, r1]
  293702:	4b3d      	ldr	r3, [pc, #244]	(2937f8 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x430>)
  293704:	429a      	cmp	r2, r3
  293706:	d100      	bne.n	29370a <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x342>
  293708:	e733      	b.n	293572 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x1aa>
  29370a:	9802      	ldr	r0, [sp, #8]
  29370c:	493b      	ldr	r1, [pc, #236]	(2937fc <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x434>)
  29370e:	f7eb ed3e 	blx	27f18c <_stack+0x1ff18c>
  293712:	493a      	ldr	r1, [pc, #232]	(2937fc <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x434>)
  293714:	4680      	mov	r8, r0
  293716:	9801      	ldr	r0, [sp, #4]
  293718:	f7eb ed38 	blx	27f18c <_stack+0x1ff18c>
  29371c:	686b      	ldr	r3, [r5, #4]
  29371e:	4682      	mov	sl, r0
  293720:	aa32      	add	r2, sp, #200
  293722:	4640      	mov	r0, r8
  293724:	4651      	mov	r1, sl
  293726:	6093      	str	r3, [r2, #8]
  293728:	6051      	str	r1, [r2, #4]
  29372a:	9032      	str	r0, [sp, #200]
  29372c:	6921      	ldr	r1, [r4, #16]
  29372e:	9801      	ldr	r0, [sp, #4]
  293730:	4691      	mov	r9, r2
  293732:	f7eb ec54 	blx	27efdc <_stack+0x1fefdc>
  293736:	4931      	ldr	r1, [pc, #196]	(2937fc <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x434>)
  293738:	f7eb ed28 	blx	27f18c <_stack+0x1ff18c>
  29373c:	686a      	ldr	r2, [r5, #4]
  29373e:	ab2f      	add	r3, sp, #188
  293740:	1c07      	adds	r7, r0, #0
  293742:	9206      	str	r2, [sp, #24]
  293744:	68e1      	ldr	r1, [r4, #12]
  293746:	9802      	ldr	r0, [sp, #8]
  293748:	469b      	mov	fp, r3
  29374a:	f7eb ec48 	blx	27efdc <_stack+0x1fefdc>
  29374e:	492b      	ldr	r1, [pc, #172]	(2937fc <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x434>)
  293750:	f7eb ed1c 	blx	27f18c <_stack+0x1ff18c>
  293754:	902f      	str	r0, [sp, #188]
  293756:	4658      	mov	r0, fp
  293758:	6047      	str	r7, [r0, #4]
  29375a:	9906      	ldr	r1, [sp, #24]
  29375c:	2701      	movs	r7, #1
  29375e:	ab4b      	add	r3, sp, #300
  293760:	427f      	negs	r7, r7
  293762:	701f      	strb	r7, [r3, #0]
  293764:	705e      	strb	r6, [r3, #1]
  293766:	709e      	strb	r6, [r3, #2]
  293768:	70df      	strb	r7, [r3, #3]
  29376a:	6081      	str	r1, [r0, #8]
  29376c:	9a4b      	ldr	r2, [sp, #300]
  29376e:	4648      	mov	r0, r9
  293770:	4659      	mov	r1, fp
  293772:	f7fe fff3 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  293776:	686b      	ldr	r3, [r5, #4]
  293778:	4652      	mov	r2, sl
  29377a:	a82c      	add	r0, sp, #176
  29377c:	4641      	mov	r1, r8
  29377e:	6042      	str	r2, [r0, #4]
  293780:	6083      	str	r3, [r0, #8]
  293782:	912c      	str	r1, [sp, #176]
  293784:	69a1      	ldr	r1, [r4, #24]
  293786:	4683      	mov	fp, r0
  293788:	9801      	ldr	r0, [sp, #4]
  29378a:	f7eb ec28 	blx	27efdc <_stack+0x1fefdc>
  29378e:	491b      	ldr	r1, [pc, #108]	(2937fc <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x434>)
  293790:	f7eb ecfc 	blx	27f18c <_stack+0x1ff18c>
  293794:	9006      	str	r0, [sp, #24]
  293796:	686b      	ldr	r3, [r5, #4]
  293798:	a829      	add	r0, sp, #164
  29379a:	4681      	mov	r9, r0
  29379c:	9301      	str	r3, [sp, #4]
  29379e:	6961      	ldr	r1, [r4, #20]
  2937a0:	9802      	ldr	r0, [sp, #8]
  2937a2:	f7eb ec1c 	blx	27efdc <_stack+0x1fefdc>
  2937a6:	4915      	ldr	r1, [pc, #84]	(2937fc <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x434>)
  2937a8:	f7eb ecf0 	blx	27f18c <_stack+0x1ff18c>
  2937ac:	9a06      	ldr	r2, [sp, #24]
  2937ae:	4649      	mov	r1, r9
  2937b0:	9029      	str	r0, [sp, #164]
  2937b2:	604a      	str	r2, [r1, #4]
  2937b4:	9b01      	ldr	r3, [sp, #4]
  2937b6:	4658      	mov	r0, fp
  2937b8:	608b      	str	r3, [r1, #8]
  2937ba:	ab4a      	add	r3, sp, #296
  2937bc:	701e      	strb	r6, [r3, #0]
  2937be:	705f      	strb	r7, [r3, #1]
  2937c0:	709e      	strb	r6, [r3, #2]
  2937c2:	70df      	strb	r7, [r3, #3]
  2937c4:	9a4a      	ldr	r2, [sp, #296]
  2937c6:	f7fe ffc9 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  2937ca:	686b      	ldr	r3, [r5, #4]
  2937cc:	a826      	add	r0, sp, #152
  2937ce:	4641      	mov	r1, r8
  2937d0:	4652      	mov	r2, sl
  2937d2:	9126      	str	r1, [sp, #152]
  2937d4:	6042      	str	r2, [r0, #4]
  2937d6:	6083      	str	r3, [r0, #8]
  2937d8:	68ab      	ldr	r3, [r5, #8]
  2937da:	a923      	add	r1, sp, #140
  2937dc:	4642      	mov	r2, r8
  2937de:	608b      	str	r3, [r1, #8]
  2937e0:	ab49      	add	r3, sp, #292
  2937e2:	9223      	str	r2, [sp, #140]
  2937e4:	701e      	strb	r6, [r3, #0]
  2937e6:	4652      	mov	r2, sl
  2937e8:	705e      	strb	r6, [r3, #1]
  2937ea:	709f      	strb	r7, [r3, #2]
  2937ec:	70df      	strb	r7, [r3, #3]
  2937ee:	604a      	str	r2, [r1, #4]
  2937f0:	9a49      	ldr	r2, [sp, #292]
  2937f2:	f7fe ffb3 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  2937f6:	e6bc      	b.n	293572 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE+0x1aa>
  2937f8:	000003e7 	.word	0x000003e7
  2937fc:	42c80000 	.word	0x42c80000
