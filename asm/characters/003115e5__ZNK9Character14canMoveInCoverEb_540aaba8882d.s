/* _ZNK9Character14canMoveInCoverEb
 * Character::canMoveInCover(bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68984
 * Address: 0x003115e5  Size: 0x150
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68984
 * Status: analysis listing
 */

003115e4 <_ZNK9Character14canMoveInCoverEb>:
  3115e4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3115e6:	465f      	mov	r7, fp
  3115e8:	4656      	mov	r6, sl
  3115ea:	464d      	mov	r5, r9
  3115ec:	4644      	mov	r4, r8
  3115ee:	b4f0      	push	{r4, r5, r6, r7}
  3115f0:	b08d      	sub	sp, #52
  3115f2:	23aa      	movs	r3, #170
  3115f4:	9102      	str	r1, [sp, #8]
  3115f6:	00db      	lsls	r3, r3, #3
  3115f8:	58c6      	ldr	r6, [r0, r3]
  3115fa:	ac04      	add	r4, sp, #16
  3115fc:	27fe      	movs	r7, #254
  3115fe:	6873      	ldr	r3, [r6, #4]
  311600:	00bf      	lsls	r7, r7, #2
  311602:	4a47      	ldr	r2, [pc, #284]	(311720 <_ZNK9Character14canMoveInCoverEb+0x13c>)
  311604:	9304      	str	r3, [sp, #16]
  311606:	68b3      	ldr	r3, [r6, #8]
  311608:	1c05      	adds	r5, r0, #0
  31160a:	4690      	mov	r8, r2
  31160c:	6063      	str	r3, [r4, #4]
  31160e:	23fd      	movs	r3, #253
  311610:	009b      	lsls	r3, r3, #2
  311612:	58c3      	ldr	r3, [r0, r3]
  311614:	44f8      	add	r8, pc
  311616:	469a      	mov	sl, r3
  311618:	59c3      	ldr	r3, [r0, r7]
  31161a:	4651      	mov	r1, sl
  31161c:	6870      	ldr	r0, [r6, #4]
  31161e:	4699      	mov	r9, r3
  311620:	f76d e940 	blx	27e8a4 <_stack+0x1fe8a4>
  311624:	9003      	str	r0, [sp, #12]
  311626:	4649      	mov	r1, r9
  311628:	68b0      	ldr	r0, [r6, #8]
  31162a:	f76d e93c 	blx	27e8a4 <_stack+0x1fe8a4>
  31162e:	59ee      	ldr	r6, [r5, r7]
  311630:	2280      	movs	r2, #128
  311632:	0612      	lsls	r2, r2, #24
  311634:	18b6      	adds	r6, r6, r2
  311636:	493b      	ldr	r1, [pc, #236]	(311724 <_ZNK9Character14canMoveInCoverEb+0x140>)
  311638:	4683      	mov	fp, r0
  31163a:	1c30      	adds	r0, r6, #0
  31163c:	f76d eda6 	blx	27f18c <_stack+0x1ff18c>
  311640:	4938      	ldr	r1, [pc, #224]	(311724 <_ZNK9Character14canMoveInCoverEb+0x140>)
  311642:	4681      	mov	r9, r0
  311644:	4650      	mov	r0, sl
  311646:	f76d eda2 	blx	27f18c <_stack+0x1ff18c>
  31164a:	9b02      	ldr	r3, [sp, #8]
  31164c:	1c07      	adds	r7, r0, #0
  31164e:	2b00      	cmp	r3, #0
  311650:	d04f      	beq.n	3116f2 <_ZNK9Character14canMoveInCoverEb+0x10e>
  311652:	1c31      	adds	r1, r6, #0
  311654:	9804      	ldr	r0, [sp, #16]
  311656:	f76d e926 	blx	27e8a4 <_stack+0x1fe8a4>
  31165a:	4651      	mov	r1, sl
  31165c:	1c06      	adds	r6, r0, #0
  31165e:	6860      	ldr	r0, [r4, #4]
  311660:	f76d e920 	blx	27e8a4 <_stack+0x1fe8a4>
  311664:	1c39      	adds	r1, r7, #0
  311666:	6060      	str	r0, [r4, #4]
  311668:	4658      	mov	r0, fp
  31166a:	9604      	str	r6, [sp, #16]
  31166c:	f76d e91a 	blx	27e8a4 <_stack+0x1fe8a4>
  311670:	4649      	mov	r1, r9
  311672:	60e0      	str	r0, [r4, #12]
  311674:	9803      	ldr	r0, [sp, #12]
  311676:	f76d e916 	blx	27e8a4 <_stack+0x1fe8a4>
  31167a:	60a0      	str	r0, [r4, #8]
  31167c:	23f5      	movs	r3, #245
  31167e:	009b      	lsls	r3, r3, #2
  311680:	5ceb      	ldrb	r3, [r5, r3]
  311682:	4f29      	ldr	r7, [pc, #164]	(311728 <_ZNK9Character14canMoveInCoverEb+0x144>)
  311684:	2200      	movs	r2, #0
  311686:	9300      	str	r3, [sp, #0]
  311688:	9201      	str	r2, [sp, #4]
  31168a:	1c23      	adds	r3, r4, #0
  31168c:	59e8      	ldr	r0, [r5, r7]
  31168e:	4692      	mov	sl, r2
  311690:	a90b      	add	r1, sp, #44
  311692:	aa08      	add	r2, sp, #32
  311694:	f7ff feee 	bl	311474 <_ZN9Character13getCoverPointEP7b2ShapeRfR6b2Vec2R9b2Segmentbb>
  311698:	4b24      	ldr	r3, [pc, #144]	(31172c <_ZNK9Character14canMoveInCoverEb+0x148>)
  31169a:	4642      	mov	r2, r8
  31169c:	4681      	mov	r9, r0
  31169e:	58d3      	ldr	r3, [r2, r3]
  3116a0:	781b      	ldrb	r3, [r3, #0]
  3116a2:	2b00      	cmp	r3, #0
  3116a4:	d01a      	beq.n	3116dc <_ZNK9Character14canMoveInCoverEb+0xf8>
  3116a6:	2301      	movs	r3, #1
  3116a8:	425b      	negs	r3, r3
  3116aa:	ae0a      	add	r6, sp, #40
  3116ac:	7033      	strb	r3, [r6, #0]
  3116ae:	7073      	strb	r3, [r6, #1]
  3116b0:	70b3      	strb	r3, [r6, #2]
  3116b2:	70f3      	strb	r3, [r6, #3]
  3116b4:	59e8      	ldr	r0, [r5, r7]
  3116b6:	990a      	ldr	r1, [sp, #40]
  3116b8:	f781 fe86 	bl	2933c8 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE>
  3116bc:	464b      	mov	r3, r9
  3116be:	3301      	adds	r3, #1
  3116c0:	d002      	beq.n	3116c8 <_ZNK9Character14canMoveInCoverEb+0xe4>
  3116c2:	4652      	mov	r2, sl
  3116c4:	7072      	strb	r2, [r6, #1]
  3116c6:	70b2      	strb	r2, [r6, #2]
  3116c8:	4b19      	ldr	r3, [pc, #100]	(311730 <_ZNK9Character14canMoveInCoverEb+0x14c>)
  3116ca:	9804      	ldr	r0, [sp, #16]
  3116cc:	9300      	str	r3, [sp, #0]
  3116ce:	9b0a      	ldr	r3, [sp, #40]
  3116d0:	9301      	str	r3, [sp, #4]
  3116d2:	6861      	ldr	r1, [r4, #4]
  3116d4:	68a2      	ldr	r2, [r4, #8]
  3116d6:	68e3      	ldr	r3, [r4, #12]
  3116d8:	f781 f9a6 	bl	292a28 <_ZN9GS3DStuff11drawSegmentE9b2SegmentfN6glitch5video6SColorE>
  3116dc:	4648      	mov	r0, r9
  3116de:	b00d      	add	sp, #52
  3116e0:	3001      	adds	r0, #1
  3116e2:	1e43      	subs	r3, r0, #1
  3116e4:	4198      	sbcs	r0, r3
  3116e6:	bc3c      	pop	{r2, r3, r4, r5}
  3116e8:	4690      	mov	r8, r2
  3116ea:	4699      	mov	r9, r3
  3116ec:	46a2      	mov	sl, r4
  3116ee:	46ab      	mov	fp, r5
  3116f0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3116f2:	9904      	ldr	r1, [sp, #16]
  3116f4:	1c30      	adds	r0, r6, #0
  3116f6:	f76d ec72 	blx	27efdc <_stack+0x1fefdc>
  3116fa:	6861      	ldr	r1, [r4, #4]
  3116fc:	1c06      	adds	r6, r0, #0
  3116fe:	4650      	mov	r0, sl
  311700:	f76d ec6c 	blx	27efdc <_stack+0x1fefdc>
  311704:	1c39      	adds	r1, r7, #0
  311706:	6060      	str	r0, [r4, #4]
  311708:	4658      	mov	r0, fp
  31170a:	9604      	str	r6, [sp, #16]
  31170c:	f76d ec66 	blx	27efdc <_stack+0x1fefdc>
  311710:	4649      	mov	r1, r9
  311712:	60e0      	str	r0, [r4, #12]
  311714:	9803      	ldr	r0, [sp, #12]
  311716:	f76d ec62 	blx	27efdc <_stack+0x1fefdc>
  31171a:	60a0      	str	r0, [r4, #8]
  31171c:	e7ae      	b.n	31167c <_ZNK9Character14canMoveInCoverEb+0x98>
  31171e:	46c0      	nop			(mov r8, r8)
  311720:	00362570 	.word	0x00362570
  311724:	3f8020c5 	.word	0x3f8020c5
  311728:	0000042c 	.word	0x0000042c
  31172c:	00003014 	.word	0x00003014
  311730:	43c80000 	.word	0x43c80000
