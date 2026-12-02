/* _ZN16PhysicAttributesD2Ev
 * PhysicAttributes::~PhysicAttributes()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72172
 * Address: 0x002ac425  Size: 0x128
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72172
 * Status: analysis listing
 */

002ac424 <_ZN16PhysicAttributesD2Ev>:
  2ac424:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ac426:	465f      	mov	r7, fp
  2ac428:	4656      	mov	r6, sl
  2ac42a:	464d      	mov	r5, r9
  2ac42c:	4644      	mov	r4, r8
  2ac42e:	b4f0      	push	{r4, r5, r6, r7}
  2ac430:	4941      	ldr	r1, [pc, #260]	(2ac538 <_ZN16PhysicAttributesD2Ev+0x114>)
  2ac432:	b085      	sub	sp, #20
  2ac434:	1c05      	adds	r5, r0, #0
  2ac436:	4479      	add	r1, pc
  2ac438:	9101      	str	r1, [sp, #4]
  2ac43a:	6803      	ldr	r3, [r0, #0]
  2ac43c:	2b31      	cmp	r3, #49
  2ac43e:	d900      	bls.n	2ac442 <_ZN16PhysicAttributesD2Ev+0x1e>
  2ac440:	e073      	b.n	2ac52a <_ZN16PhysicAttributesD2Ev+0x106>
  2ac442:	4a3e      	ldr	r2, [pc, #248]	(2ac53c <_ZN16PhysicAttributesD2Ev+0x118>)
  2ac444:	588a      	ldr	r2, [r1, r2]
  2ac446:	2100      	movs	r1, #0
  2ac448:	54d1      	strb	r1, [r2, r3]
  2ac44a:	6b43      	ldr	r3, [r0, #52]
  2ac44c:	2b00      	cmp	r3, #0
  2ac44e:	dc00      	bgt.n	2ac452 <_ZN16PhysicAttributesD2Ev+0x2e>
  2ac450:	e070      	b.n	2ac534 <_ZN16PhysicAttributesD2Ev+0x110>
  2ac452:	4b3b      	ldr	r3, [pc, #236]	(2ac540 <_ZN16PhysicAttributesD2Ev+0x11c>)
  2ac454:	2700      	movs	r7, #0
  2ac456:	2290      	movs	r2, #144
  2ac458:	6b00      	ldr	r0, [r0, #48]
  2ac45a:	46b9      	mov	r9, r7
  2ac45c:	9703      	str	r7, [sp, #12]
  2ac45e:	4693      	mov	fp, r2
  2ac460:	9302      	str	r3, [sp, #8]
  2ac462:	2400      	movs	r4, #0
  2ac464:	2116      	movs	r1, #22
  2ac466:	1909      	adds	r1, r1, r4
  2ac468:	468a      	mov	sl, r1
  2ac46a:	0089      	lsls	r1, r1, #2
  2ac46c:	4688      	mov	r8, r1
  2ac46e:	19c3      	adds	r3, r0, r7
  2ac470:	4443      	add	r3, r8
  2ac472:	6859      	ldr	r1, [r3, #4]
  2ac474:	2900      	cmp	r1, #0
  2ac476:	d022      	beq.n	2ac4be <_ZN16PhysicAttributesD2Ev+0x9a>
  2ac478:	465a      	mov	r2, fp
  2ac47a:	588e      	ldr	r6, [r1, r2]
  2ac47c:	2e00      	cmp	r6, #0
  2ac47e:	d010      	beq.n	2ac4a2 <_ZN16PhysicAttributesD2Ev+0x7e>
  2ac480:	1c30      	adds	r0, r6, #0
  2ac482:	f7e2 f987 	bl	28e794 <_ZN13Box2DUserInfoD1Ev>
  2ac486:	1c30      	adds	r0, r6, #0
  2ac488:	f7e3 f896 	bl	28f5b8 <_ZN13Box2DUserInfo4FreeEPv>
  2ac48c:	6b2b      	ldr	r3, [r5, #48]
  2ac48e:	4649      	mov	r1, r9
  2ac490:	4658      	mov	r0, fp
  2ac492:	19db      	adds	r3, r3, r7
  2ac494:	4443      	add	r3, r8
  2ac496:	685b      	ldr	r3, [r3, #4]
  2ac498:	5019      	str	r1, [r3, r0]
  2ac49a:	6b2b      	ldr	r3, [r5, #48]
  2ac49c:	19db      	adds	r3, r3, r7
  2ac49e:	4443      	add	r3, r8
  2ac4a0:	6859      	ldr	r1, [r3, #4]
  2ac4a2:	9a01      	ldr	r2, [sp, #4]
  2ac4a4:	9802      	ldr	r0, [sp, #8]
  2ac4a6:	5813      	ldr	r3, [r2, r0]
  2ac4a8:	6818      	ldr	r0, [r3, #0]
  2ac4aa:	f2c0 fb59 	bl	56cb60 <_ZN7b2World11DestroyBodyEP6b2Body>
  2ac4ae:	6b2b      	ldr	r3, [r5, #48]
  2ac4b0:	4651      	mov	r1, sl
  2ac4b2:	008a      	lsls	r2, r1, #2
  2ac4b4:	19db      	adds	r3, r3, r7
  2ac4b6:	189b      	adds	r3, r3, r2
  2ac4b8:	464a      	mov	r2, r9
  2ac4ba:	605a      	str	r2, [r3, #4]
  2ac4bc:	6b28      	ldr	r0, [r5, #48]
  2ac4be:	3401      	adds	r4, #1
  2ac4c0:	2c0c      	cmp	r4, #12
  2ac4c2:	d1cf      	bne.n	2ac464 <_ZN16PhysicAttributesD2Ev+0x40>
  2ac4c4:	9b03      	ldr	r3, [sp, #12]
  2ac4c6:	37d0      	adds	r7, #208
  2ac4c8:	3301      	adds	r3, #1
  2ac4ca:	9303      	str	r3, [sp, #12]
  2ac4cc:	9903      	ldr	r1, [sp, #12]
  2ac4ce:	6b6b      	ldr	r3, [r5, #52]
  2ac4d0:	428b      	cmp	r3, r1
  2ac4d2:	dcc6      	bgt.n	2ac462 <_ZN16PhysicAttributesD2Ev+0x3e>
  2ac4d4:	2800      	cmp	r0, #0
  2ac4d6:	d002      	beq.n	2ac4de <_ZN16PhysicAttributesD2Ev+0xba>
  2ac4d8:	3808      	subs	r0, #8
  2ac4da:	f7d4 ff9d 	bl	281418 <_ZdaPv>
  2ac4de:	2300      	movs	r3, #0
  2ac4e0:	632b      	str	r3, [r5, #48]
  2ac4e2:	6be8      	ldr	r0, [r5, #60]
  2ac4e4:	6c2b      	ldr	r3, [r5, #64]
  2ac4e6:	4283      	cmp	r3, r0
  2ac4e8:	d00c      	beq.n	2ac504 <_ZN16PhysicAttributesD2Ev+0xe0>
  2ac4ea:	1c1a      	adds	r2, r3, #0
  2ac4ec:	3a18      	subs	r2, #24
  2ac4ee:	4915      	ldr	r1, [pc, #84]	(2ac544 <_ZN16PhysicAttributesD2Ev+0x120>)
  2ac4f0:	1a12      	subs	r2, r2, r0
  2ac4f2:	08d2      	lsrs	r2, r2, #3
  2ac4f4:	4351      	muls	r1, r2
  2ac4f6:	4a14      	ldr	r2, [pc, #80]	(2ac548 <_ZN16PhysicAttributesD2Ev+0x124>)
  2ac4f8:	4011      	ands	r1, r2
  2ac4fa:	2218      	movs	r2, #24
  2ac4fc:	4252      	negs	r2, r2
  2ac4fe:	434a      	muls	r2, r1
  2ac500:	3a18      	subs	r2, #24
  2ac502:	189b      	adds	r3, r3, r2
  2ac504:	2b00      	cmp	r3, #0
  2ac506:	d002      	beq.n	2ac50e <_ZN16PhysicAttributesD2Ev+0xea>
  2ac508:	2100      	movs	r1, #0
  2ac50a:	f7d4 ff55 	bl	2813b8 <_Z10CustomFreePvi>
  2ac50e:	6a28      	ldr	r0, [r5, #32]
  2ac510:	2800      	cmp	r0, #0
  2ac512:	d002      	beq.n	2ac51a <_ZN16PhysicAttributesD2Ev+0xf6>
  2ac514:	2100      	movs	r1, #0
  2ac516:	f7d4 ff4f 	bl	2813b8 <_Z10CustomFreePvi>
  2ac51a:	b005      	add	sp, #20
  2ac51c:	1c28      	adds	r0, r5, #0
  2ac51e:	bc3c      	pop	{r2, r3, r4, r5}
  2ac520:	4690      	mov	r8, r2
  2ac522:	4699      	mov	r9, r3
  2ac524:	46a2      	mov	sl, r4
  2ac526:	46ab      	mov	fp, r5
  2ac528:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ac52a:	6c03      	ldr	r3, [r0, #64]
  2ac52c:	6bc0      	ldr	r0, [r0, #60]
  2ac52e:	4283      	cmp	r3, r0
  2ac530:	d1db      	bne.n	2ac4ea <_ZN16PhysicAttributesD2Ev+0xc6>
  2ac532:	e7e7      	b.n	2ac504 <_ZN16PhysicAttributesD2Ev+0xe0>
  2ac534:	6b00      	ldr	r0, [r0, #48]
  2ac536:	e7cd      	b.n	2ac4d4 <_ZN16PhysicAttributesD2Ev+0xb0>
  2ac538:	003c774e 	.word	0x003c774e
  2ac53c:	00002d00 	.word	0x00002d00
  2ac540:	000012ac 	.word	0x000012ac
  2ac544:	0aaaaaab 	.word	0x0aaaaaab
  2ac548:	1fffffff 	.word	0x1fffffff
