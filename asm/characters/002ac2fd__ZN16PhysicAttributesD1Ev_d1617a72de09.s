/* _ZN16PhysicAttributesD1Ev
 * PhysicAttributes::~PhysicAttributes()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63317
 * Address: 0x002ac2fd  Size: 0x128
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63317
 * Status: analysis listing
 */

002ac2fc <_ZN16PhysicAttributesD1Ev>:
  2ac2fc:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ac2fe:	465f      	mov	r7, fp
  2ac300:	4656      	mov	r6, sl
  2ac302:	464d      	mov	r5, r9
  2ac304:	4644      	mov	r4, r8
  2ac306:	b4f0      	push	{r4, r5, r6, r7}
  2ac308:	4941      	ldr	r1, [pc, #260]	(2ac410 <_ZN16PhysicAttributesD1Ev+0x114>)
  2ac30a:	b085      	sub	sp, #20
  2ac30c:	1c05      	adds	r5, r0, #0
  2ac30e:	4479      	add	r1, pc
  2ac310:	9101      	str	r1, [sp, #4]
  2ac312:	6803      	ldr	r3, [r0, #0]
  2ac314:	2b31      	cmp	r3, #49
  2ac316:	d900      	bls.n	2ac31a <_ZN16PhysicAttributesD1Ev+0x1e>
  2ac318:	e073      	b.n	2ac402 <_ZN16PhysicAttributesD1Ev+0x106>
  2ac31a:	4a3e      	ldr	r2, [pc, #248]	(2ac414 <_ZN16PhysicAttributesD1Ev+0x118>)
  2ac31c:	588a      	ldr	r2, [r1, r2]
  2ac31e:	2100      	movs	r1, #0
  2ac320:	54d1      	strb	r1, [r2, r3]
  2ac322:	6b43      	ldr	r3, [r0, #52]
  2ac324:	2b00      	cmp	r3, #0
  2ac326:	dc00      	bgt.n	2ac32a <_ZN16PhysicAttributesD1Ev+0x2e>
  2ac328:	e070      	b.n	2ac40c <_ZN16PhysicAttributesD1Ev+0x110>
  2ac32a:	4b3b      	ldr	r3, [pc, #236]	(2ac418 <_ZN16PhysicAttributesD1Ev+0x11c>)
  2ac32c:	2700      	movs	r7, #0
  2ac32e:	2290      	movs	r2, #144
  2ac330:	6b00      	ldr	r0, [r0, #48]
  2ac332:	46b9      	mov	r9, r7
  2ac334:	9703      	str	r7, [sp, #12]
  2ac336:	4693      	mov	fp, r2
  2ac338:	9302      	str	r3, [sp, #8]
  2ac33a:	2400      	movs	r4, #0
  2ac33c:	2116      	movs	r1, #22
  2ac33e:	1909      	adds	r1, r1, r4
  2ac340:	468a      	mov	sl, r1
  2ac342:	0089      	lsls	r1, r1, #2
  2ac344:	4688      	mov	r8, r1
  2ac346:	19c3      	adds	r3, r0, r7
  2ac348:	4443      	add	r3, r8
  2ac34a:	6859      	ldr	r1, [r3, #4]
  2ac34c:	2900      	cmp	r1, #0
  2ac34e:	d022      	beq.n	2ac396 <_ZN16PhysicAttributesD1Ev+0x9a>
  2ac350:	465a      	mov	r2, fp
  2ac352:	588e      	ldr	r6, [r1, r2]
  2ac354:	2e00      	cmp	r6, #0
  2ac356:	d010      	beq.n	2ac37a <_ZN16PhysicAttributesD1Ev+0x7e>
  2ac358:	1c30      	adds	r0, r6, #0
  2ac35a:	f7e2 fa1b 	bl	28e794 <_ZN13Box2DUserInfoD1Ev>
  2ac35e:	1c30      	adds	r0, r6, #0
  2ac360:	f7e3 f92a 	bl	28f5b8 <_ZN13Box2DUserInfo4FreeEPv>
  2ac364:	6b2b      	ldr	r3, [r5, #48]
  2ac366:	4649      	mov	r1, r9
  2ac368:	4658      	mov	r0, fp
  2ac36a:	19db      	adds	r3, r3, r7
  2ac36c:	4443      	add	r3, r8
  2ac36e:	685b      	ldr	r3, [r3, #4]
  2ac370:	5019      	str	r1, [r3, r0]
  2ac372:	6b2b      	ldr	r3, [r5, #48]
  2ac374:	19db      	adds	r3, r3, r7
  2ac376:	4443      	add	r3, r8
  2ac378:	6859      	ldr	r1, [r3, #4]
  2ac37a:	9a01      	ldr	r2, [sp, #4]
  2ac37c:	9802      	ldr	r0, [sp, #8]
  2ac37e:	5813      	ldr	r3, [r2, r0]
  2ac380:	6818      	ldr	r0, [r3, #0]
  2ac382:	f2c0 fbed 	bl	56cb60 <_ZN7b2World11DestroyBodyEP6b2Body>
  2ac386:	6b2b      	ldr	r3, [r5, #48]
  2ac388:	4651      	mov	r1, sl
  2ac38a:	008a      	lsls	r2, r1, #2
  2ac38c:	19db      	adds	r3, r3, r7
  2ac38e:	189b      	adds	r3, r3, r2
  2ac390:	464a      	mov	r2, r9
  2ac392:	605a      	str	r2, [r3, #4]
  2ac394:	6b28      	ldr	r0, [r5, #48]
  2ac396:	3401      	adds	r4, #1
  2ac398:	2c0c      	cmp	r4, #12
  2ac39a:	d1cf      	bne.n	2ac33c <_ZN16PhysicAttributesD1Ev+0x40>
  2ac39c:	9b03      	ldr	r3, [sp, #12]
  2ac39e:	37d0      	adds	r7, #208
  2ac3a0:	3301      	adds	r3, #1
  2ac3a2:	9303      	str	r3, [sp, #12]
  2ac3a4:	9903      	ldr	r1, [sp, #12]
  2ac3a6:	6b6b      	ldr	r3, [r5, #52]
  2ac3a8:	428b      	cmp	r3, r1
  2ac3aa:	dcc6      	bgt.n	2ac33a <_ZN16PhysicAttributesD1Ev+0x3e>
  2ac3ac:	2800      	cmp	r0, #0
  2ac3ae:	d002      	beq.n	2ac3b6 <_ZN16PhysicAttributesD1Ev+0xba>
  2ac3b0:	3808      	subs	r0, #8
  2ac3b2:	f7d5 f831 	bl	281418 <_ZdaPv>
  2ac3b6:	2300      	movs	r3, #0
  2ac3b8:	632b      	str	r3, [r5, #48]
  2ac3ba:	6be8      	ldr	r0, [r5, #60]
  2ac3bc:	6c2b      	ldr	r3, [r5, #64]
  2ac3be:	4283      	cmp	r3, r0
  2ac3c0:	d00c      	beq.n	2ac3dc <_ZN16PhysicAttributesD1Ev+0xe0>
  2ac3c2:	1c1a      	adds	r2, r3, #0
  2ac3c4:	3a18      	subs	r2, #24
  2ac3c6:	4915      	ldr	r1, [pc, #84]	(2ac41c <_ZN16PhysicAttributesD1Ev+0x120>)
  2ac3c8:	1a12      	subs	r2, r2, r0
  2ac3ca:	08d2      	lsrs	r2, r2, #3
  2ac3cc:	4351      	muls	r1, r2
  2ac3ce:	4a14      	ldr	r2, [pc, #80]	(2ac420 <_ZN16PhysicAttributesD1Ev+0x124>)
  2ac3d0:	4011      	ands	r1, r2
  2ac3d2:	2218      	movs	r2, #24
  2ac3d4:	4252      	negs	r2, r2
  2ac3d6:	434a      	muls	r2, r1
  2ac3d8:	3a18      	subs	r2, #24
  2ac3da:	189b      	adds	r3, r3, r2
  2ac3dc:	2b00      	cmp	r3, #0
  2ac3de:	d002      	beq.n	2ac3e6 <_ZN16PhysicAttributesD1Ev+0xea>
  2ac3e0:	2100      	movs	r1, #0
  2ac3e2:	f7d4 ffe9 	bl	2813b8 <_Z10CustomFreePvi>
  2ac3e6:	6a28      	ldr	r0, [r5, #32]
  2ac3e8:	2800      	cmp	r0, #0
  2ac3ea:	d002      	beq.n	2ac3f2 <_ZN16PhysicAttributesD1Ev+0xf6>
  2ac3ec:	2100      	movs	r1, #0
  2ac3ee:	f7d4 ffe3 	bl	2813b8 <_Z10CustomFreePvi>
  2ac3f2:	b005      	add	sp, #20
  2ac3f4:	1c28      	adds	r0, r5, #0
  2ac3f6:	bc3c      	pop	{r2, r3, r4, r5}
  2ac3f8:	4690      	mov	r8, r2
  2ac3fa:	4699      	mov	r9, r3
  2ac3fc:	46a2      	mov	sl, r4
  2ac3fe:	46ab      	mov	fp, r5
  2ac400:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ac402:	6c03      	ldr	r3, [r0, #64]
  2ac404:	6bc0      	ldr	r0, [r0, #60]
  2ac406:	4283      	cmp	r3, r0
  2ac408:	d1db      	bne.n	2ac3c2 <_ZN16PhysicAttributesD1Ev+0xc6>
  2ac40a:	e7e7      	b.n	2ac3dc <_ZN16PhysicAttributesD1Ev+0xe0>
  2ac40c:	6b00      	ldr	r0, [r0, #48]
  2ac40e:	e7cd      	b.n	2ac3ac <_ZN16PhysicAttributesD1Ev+0xb0>
  2ac410:	003c7876 	.word	0x003c7876
  2ac414:	00002d00 	.word	0x00002d00
  2ac418:	000012ac 	.word	0x000012ac
  2ac41c:	0aaaaaab 	.word	0x0aaaaaab
  2ac420:	1fffffff 	.word	0x1fffffff
