/* _ZNK11RetroEffect6draw2dEv
 * RetroEffect::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60691
 * Address: 0x002bd2c9  Size: 0x250
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RetroEffect
 * Source file candidate: RetroEffect.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60691
 * Status: analysis listing
 */

002bd2c8 <_ZNK11RetroEffect6draw2dEv>:
  2bd2c8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bd2ca:	465f      	mov	r7, fp
  2bd2cc:	4656      	mov	r6, sl
  2bd2ce:	464d      	mov	r5, r9
  2bd2d0:	4644      	mov	r4, r8
  2bd2d2:	b4f0      	push	{r4, r5, r6, r7}
  2bd2d4:	4c88      	ldr	r4, [pc, #544]	(2bd4f8 <_ZNK11RetroEffect6draw2dEv+0x230>)
  2bd2d6:	4b89      	ldr	r3, [pc, #548]	(2bd4fc <_ZNK11RetroEffect6draw2dEv+0x234>)
  2bd2d8:	b0bf      	sub	sp, #252
  2bd2da:	447c      	add	r4, pc
  2bd2dc:	58e3      	ldr	r3, [r4, r3]
  2bd2de:	1c05      	adds	r5, r0, #0
  2bd2e0:	79db      	ldrb	r3, [r3, #7]
  2bd2e2:	2b00      	cmp	r3, #0
  2bd2e4:	d009      	beq.n	2bd2fa <_ZNK11RetroEffect6draw2dEv+0x32>
  2bd2e6:	4b86      	ldr	r3, [pc, #536]	(2bd500 <_ZNK11RetroEffect6draw2dEv+0x238>)
  2bd2e8:	58e3      	ldr	r3, [r4, r3]
  2bd2ea:	781b      	ldrb	r3, [r3, #0]
  2bd2ec:	2b00      	cmp	r3, #0
  2bd2ee:	d004      	beq.n	2bd2fa <_ZNK11RetroEffect6draw2dEv+0x32>
  2bd2f0:	68c3      	ldr	r3, [r0, #12]
  2bd2f2:	2201      	movs	r2, #1
  2bd2f4:	4690      	mov	r8, r2
  2bd2f6:	4213      	tst	r3, r2
  2bd2f8:	d106      	bne.n	2bd308 <_ZNK11RetroEffect6draw2dEv+0x40>
  2bd2fa:	b03f      	add	sp, #252
  2bd2fc:	bc3c      	pop	{r2, r3, r4, r5}
  2bd2fe:	4690      	mov	r8, r2
  2bd300:	4699      	mov	r9, r3
  2bd302:	46a2      	mov	sl, r4
  2bd304:	46ab      	mov	fp, r5
  2bd306:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bd308:	f7c5 f87e 	bl	282408 <_ZN11Application11GetInstanceEv>
  2bd30c:	2300      	movs	r3, #0
  2bd30e:	a93d      	add	r1, sp, #244
  2bd310:	aa3c      	add	r2, sp, #240
  2bd312:	4699      	mov	r9, r3
  2bd314:	933d      	str	r3, [sp, #244]
  2bd316:	933c      	str	r3, [sp, #240]
  2bd318:	f7c6 f9e6 	bl	2836e8 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  2bd31c:	f7c5 f874 	bl	282408 <_ZN11Application11GetInstanceEv>
  2bd320:	4e78      	ldr	r6, [pc, #480]	(2bd504 <_ZNK11RetroEffect6draw2dEv+0x23c>)
  2bd322:	5983      	ldr	r3, [r0, r6]
  2bd324:	691f      	ldr	r7, [r3, #16]
  2bd326:	f7c5 f86f 	bl	282408 <_ZN11Application11GetInstanceEv>
  2bd32a:	5983      	ldr	r3, [r0, r6]
  2bd32c:	ae06      	add	r6, sp, #24
  2bd32e:	1c30      	adds	r0, r6, #0
  2bd330:	695b      	ldr	r3, [r3, #20]
  2bd332:	9303      	str	r3, [sp, #12]
  2bd334:	23cc      	movs	r3, #204
  2bd336:	58fb      	ldr	r3, [r7, r3]
  2bd338:	3b04      	subs	r3, #4
  2bd33a:	681b      	ldr	r3, [r3, #0]
  2bd33c:	69d9      	ldr	r1, [r3, #28]
  2bd33e:	695a      	ldr	r2, [r3, #20]
  2bd340:	1a8a      	subs	r2, r1, r2
  2bd342:	4693      	mov	fp, r2
  2bd344:	6a1a      	ldr	r2, [r3, #32]
  2bd346:	699b      	ldr	r3, [r3, #24]
  2bd348:	2100      	movs	r1, #0
  2bd34a:	1ad3      	subs	r3, r2, r3
  2bd34c:	9302      	str	r3, [sp, #8]
  2bd34e:	683b      	ldr	r3, [r7, #0]
  2bd350:	2240      	movs	r2, #64
  2bd352:	6cdb      	ldr	r3, [r3, #76]
  2bd354:	469a      	mov	sl, r3
  2bd356:	f7c1 eb00 	blx	27e958 <_stack+0x1fe958>
  2bd35a:	23fe      	movs	r3, #254
  2bd35c:	059b      	lsls	r3, r3, #22
  2bd35e:	6173      	str	r3, [r6, #20]
  2bd360:	62b3      	str	r3, [r6, #40]
  2bd362:	63f3      	str	r3, [r6, #60]
  2bd364:	4642      	mov	r2, r8
  2bd366:	9306      	str	r3, [sp, #24]
  2bd368:	2340      	movs	r3, #64
  2bd36a:	54f2      	strb	r2, [r6, r3]
  2bd36c:	1c38      	adds	r0, r7, #0
  2bd36e:	1c32      	adds	r2, r6, #0
  2bd370:	2101      	movs	r1, #1
  2bd372:	47d0      	blx	sl
  2bd374:	6de8      	ldr	r0, [r5, #92]
  2bd376:	4964      	ldr	r1, [pc, #400]	(2bd508 <_ZNK11RetroEffect6draw2dEv+0x240>)
  2bd378:	f7c1 ef08 	blx	27f18c <_stack+0x1ff18c>
  2bd37c:	f0b9 ed56 	blx	376e2c <__aeabi_f2uiz>
  2bd380:	2360      	movs	r3, #96
  2bd382:	5cea      	ldrb	r2, [r5, r3]
  2bd384:	2361      	movs	r3, #97
  2bd386:	5ce9      	ldrb	r1, [r5, r3]
  2bd388:	2362      	movs	r3, #98
  2bd38a:	5cee      	ldrb	r6, [r5, r3]
  2bd38c:	0600      	lsls	r0, r0, #24
  2bd38e:	ab37      	add	r3, sp, #220
  2bd390:	0e00      	lsrs	r0, r0, #24
  2bd392:	70d8      	strb	r0, [r3, #3]
  2bd394:	709e      	strb	r6, [r3, #2]
  2bd396:	7059      	strb	r1, [r3, #1]
  2bd398:	701a      	strb	r2, [r3, #0]
  2bd39a:	2165      	movs	r1, #101
  2bd39c:	2264      	movs	r2, #100
  2bd39e:	2666      	movs	r6, #102
  2bd3a0:	5caa      	ldrb	r2, [r5, r2]
  2bd3a2:	5c69      	ldrb	r1, [r5, r1]
  2bd3a4:	5dae      	ldrb	r6, [r5, r6]
  2bd3a6:	71d8      	strb	r0, [r3, #7]
  2bd3a8:	7159      	strb	r1, [r3, #5]
  2bd3aa:	719e      	strb	r6, [r3, #6]
  2bd3ac:	711a      	strb	r2, [r3, #4]
  2bd3ae:	2169      	movs	r1, #105
  2bd3b0:	2268      	movs	r2, #104
  2bd3b2:	266a      	movs	r6, #106
  2bd3b4:	5caa      	ldrb	r2, [r5, r2]
  2bd3b6:	5c69      	ldrb	r1, [r5, r1]
  2bd3b8:	5dae      	ldrb	r6, [r5, r6]
  2bd3ba:	72d8      	strb	r0, [r3, #11]
  2bd3bc:	721a      	strb	r2, [r3, #8]
  2bd3be:	729e      	strb	r6, [r3, #10]
  2bd3c0:	7259      	strb	r1, [r3, #9]
  2bd3c2:	685a      	ldr	r2, [r3, #4]
  2bd3c4:	9937      	ldr	r1, [sp, #220]
  2bd3c6:	ae23      	add	r6, sp, #140
  2bd3c8:	6072      	str	r2, [r6, #4]
  2bd3ca:	60b2      	str	r2, [r6, #8]
  2bd3cc:	6132      	str	r2, [r6, #16]
  2bd3ce:	6172      	str	r2, [r6, #20]
  2bd3d0:	61b2      	str	r2, [r6, #24]
  2bd3d2:	9123      	str	r1, [sp, #140]
  2bd3d4:	60f1      	str	r1, [r6, #12]
  2bd3d6:	61f2      	str	r2, [r6, #28]
  2bd3d8:	689b      	ldr	r3, [r3, #8]
  2bd3da:	9802      	ldr	r0, [sp, #8]
  2bd3dc:	6232      	str	r2, [r6, #32]
  2bd3de:	62f2      	str	r2, [r6, #44]
  2bd3e0:	6273      	str	r3, [r6, #36]
  2bd3e2:	62b3      	str	r3, [r6, #40]
  2bd3e4:	f7c1 ecd4 	blx	27ed90 <_stack+0x1fed90>
  2bd3e8:	4b48      	ldr	r3, [pc, #288]	(2bd50c <_ZNK11RetroEffect6draw2dEv+0x244>)
  2bd3ea:	9004      	str	r0, [sp, #16]
  2bd3ec:	4948      	ldr	r1, [pc, #288]	(2bd510 <_ZNK11RetroEffect6draw2dEv+0x248>)
  2bd3ee:	58e3      	ldr	r3, [r4, r3]
  2bd3f0:	6818      	ldr	r0, [r3, #0]
  2bd3f2:	f7c1 ee60 	blx	27f0b4 <_stack+0x1ff0b4>
  2bd3f6:	1c01      	adds	r1, r0, #0
  2bd3f8:	9804      	ldr	r0, [sp, #16]
  2bd3fa:	f7c1 eec8 	blx	27f18c <_stack+0x1ff18c>
  2bd3fe:	f7c1 eaca 	blx	27e994 <_stack+0x1fe994>
  2bd402:	9005      	str	r0, [sp, #20]
  2bd404:	4658      	mov	r0, fp
  2bd406:	f7c1 ecc4 	blx	27ed90 <_stack+0x1fed90>
  2bd40a:	4682      	mov	sl, r0
  2bd40c:	9805      	ldr	r0, [sp, #20]
  2bd40e:	f7c1 ecc0 	blx	27ed90 <_stack+0x1fed90>
  2bd412:	ab17      	add	r3, sp, #92
  2bd414:	464a      	mov	r2, r9
  2bd416:	605a      	str	r2, [r3, #4]
  2bd418:	9217      	str	r2, [sp, #92]
  2bd41a:	4652      	mov	r2, sl
  2bd41c:	60d8      	str	r0, [r3, #12]
  2bd41e:	609a      	str	r2, [r3, #8]
  2bd420:	9a05      	ldr	r2, [sp, #20]
  2bd422:	4698      	mov	r8, r3
  2bd424:	9b02      	ldr	r3, [sp, #8]
  2bd426:	4683      	mov	fp, r0
  2bd428:	1a98      	subs	r0, r3, r2
  2bd42a:	f7c1 ecb2 	blx	27ed90 <_stack+0x1fed90>
  2bd42e:	4643      	mov	r3, r8
  2bd430:	464a      	mov	r2, r9
  2bd432:	611a      	str	r2, [r3, #16]
  2bd434:	465a      	mov	r2, fp
  2bd436:	615a      	str	r2, [r3, #20]
  2bd438:	4652      	mov	r2, sl
  2bd43a:	619a      	str	r2, [r3, #24]
  2bd43c:	464a      	mov	r2, r9
  2bd43e:	621a      	str	r2, [r3, #32]
  2bd440:	4652      	mov	r2, sl
  2bd442:	61d8      	str	r0, [r3, #28]
  2bd444:	6258      	str	r0, [r3, #36]
  2bd446:	629a      	str	r2, [r3, #40]
  2bd448:	9a04      	ldr	r2, [sp, #16]
  2bd44a:	1c29      	adds	r1, r5, #0
  2bd44c:	1c38      	adds	r0, r7, #0
  2bd44e:	62da      	str	r2, [r3, #44]
  2bd450:	3158      	adds	r1, #88
  2bd452:	f7ff ff1f 	bl	2bd294 <_ZN6glitch5video12IVideoDriver11setMaterialERKN5boost13intrusive_ptrINS0_9CMaterialEEEPKNS3_INS0_19CVertexAttributeMapEEE.clone.0>
  2bd456:	ad1b      	add	r5, sp, #108
  2bd458:	4648      	mov	r0, r9
  2bd45a:	f7c1 ea9c 	blx	27e994 <_stack+0x1fe994>
  2bd45e:	9002      	str	r0, [sp, #8]
  2bd460:	4648      	mov	r0, r9
  2bd462:	f7c1 ea98 	blx	27e994 <_stack+0x1fe994>
  2bd466:	4681      	mov	r9, r0
  2bd468:	4650      	mov	r0, sl
  2bd46a:	f7c1 ea94 	blx	27e994 <_stack+0x1fe994>
  2bd46e:	4680      	mov	r8, r0
  2bd470:	4658      	mov	r0, fp
  2bd472:	f7c1 ea90 	blx	27e994 <_stack+0x1fe994>
  2bd476:	42ae      	cmp	r6, r5
  2bd478:	d134      	bne.n	2bd4e4 <_ZNK11RetroEffect6draw2dEv+0x21c>
  2bd47a:	9b02      	ldr	r3, [sp, #8]
  2bd47c:	ad33      	add	r5, sp, #204
  2bd47e:	464a      	mov	r2, r9
  2bd480:	9333      	str	r3, [sp, #204]
  2bd482:	4643      	mov	r3, r8
  2bd484:	606a      	str	r2, [r5, #4]
  2bd486:	60ab      	str	r3, [r5, #8]
  2bd488:	60e8      	str	r0, [r5, #12]
  2bd48a:	f7c4 ffbd 	bl	282408 <_ZN11Application11GetInstanceEv>
  2bd48e:	f7c4 ffbb 	bl	282408 <_ZN11Application11GetInstanceEv>
  2bd492:	23e0      	movs	r3, #224
  2bd494:	58f9      	ldr	r1, [r7, r3]
  2bd496:	4b1f      	ldr	r3, [pc, #124]	(2bd514 <_ZNK11RetroEffect6draw2dEv+0x24c>)
  2bd498:	a83b      	add	r0, sp, #236
  2bd49a:	58e3      	ldr	r3, [r4, r3]
  2bd49c:	681a      	ldr	r2, [r3, #0]
  2bd49e:	2300      	movs	r3, #0
  2bd4a0:	f18b fb9c 	bl	448bdc <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  2bd4a4:	9b3b      	ldr	r3, [sp, #236]
  2bd4a6:	aa2f      	add	r2, sp, #188
  2bd4a8:	2060      	movs	r0, #96
  2bd4aa:	6a99      	ldr	r1, [r3, #40]
  2bd4ac:	2340      	movs	r3, #64
  2bd4ae:	932f      	str	r3, [sp, #188]
  2bd4b0:	2300      	movs	r3, #0
  2bd4b2:	6053      	str	r3, [r2, #4]
  2bd4b4:	6090      	str	r0, [r2, #8]
  2bd4b6:	60d1      	str	r1, [r2, #12]
  2bd4b8:	9803      	ldr	r0, [sp, #12]
  2bd4ba:	9300      	str	r3, [sp, #0]
  2bd4bc:	1c29      	adds	r1, r5, #0
  2bd4be:	ab2b      	add	r3, sp, #172
  2bd4c0:	f1aa fc9e 	bl	467e00 <_ZN6glitch5video9C2DDriver15draw2DRectangleERKNS_4core4rectIiEES6_PKNS0_6SColorEPS5_>
  2bd4c4:	983b      	ldr	r0, [sp, #236]
  2bd4c6:	2800      	cmp	r0, #0
  2bd4c8:	d001      	beq.n	2bd4ce <_ZNK11RetroEffect6draw2dEv+0x206>
  2bd4ca:	f7c4 fe0f 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2bd4ce:	ac3a      	add	r4, sp, #232
  2bd4d0:	2300      	movs	r3, #0
  2bd4d2:	1c38      	adds	r0, r7, #0
  2bd4d4:	1c21      	adds	r1, r4, #0
  2bd4d6:	933a      	str	r3, [sp, #232]
  2bd4d8:	f7ff fedc 	bl	2bd294 <_ZN6glitch5video12IVideoDriver11setMaterialERKN5boost13intrusive_ptrINS0_9CMaterialEEEPKNS3_INS0_19CVertexAttributeMapEEE.clone.0>
  2bd4dc:	1c20      	adds	r0, r4, #0
  2bd4de:	f7c6 fb71 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2bd4e2:	e70a      	b.n	2bd2fa <_ZNK11RetroEffect6draw2dEv+0x32>
  2bd4e4:	686a      	ldr	r2, [r5, #4]
  2bd4e6:	68ab      	ldr	r3, [r5, #8]
  2bd4e8:	6828      	ldr	r0, [r5, #0]
  2bd4ea:	4691      	mov	r9, r2
  2bd4ec:	68ea      	ldr	r2, [r5, #12]
  2bd4ee:	469a      	mov	sl, r3
  2bd4f0:	3510      	adds	r5, #16
  2bd4f2:	4693      	mov	fp, r2
  2bd4f4:	e7b1      	b.n	2bd45a <_ZNK11RetroEffect6draw2dEv+0x192>
  2bd4f6:	46c0      	nop			(mov r8, r8)
  2bd4f8:	003b68aa 	.word	0x003b68aa
  2bd4fc:	00001354 	.word	0x00001354
  2bd500:	00002fa4 	.word	0x00002fa4
  2bd504:	000179bc 	.word	0x000179bc
  2bd508:	437f0000 	.word	0x437f0000
  2bd50c:	0000273c 	.word	0x0000273c
  2bd510:	42c80000 	.word	0x42c80000
  2bd514:	0000076c 	.word	0x0000076c
