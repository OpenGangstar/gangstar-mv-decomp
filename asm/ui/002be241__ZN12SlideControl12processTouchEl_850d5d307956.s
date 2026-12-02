/* _ZN12SlideControl12processTouchEl
 * SlideControl::processTouch(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46888
 * Address: 0x002be241  Size: 0x29c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideControl
 * Source file candidate: SlideControl.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46888
 * Status: analysis listing
 */

002be240 <_ZN12SlideControl12processTouchEl>:
  2be240:	b5f0      	push	{r4, r5, r6, r7, lr}
  2be242:	465f      	mov	r7, fp
  2be244:	4656      	mov	r6, sl
  2be246:	464d      	mov	r5, r9
  2be248:	4644      	mov	r4, r8
  2be24a:	b4f0      	push	{r4, r5, r6, r7}
  2be24c:	b08b      	sub	sp, #44
  2be24e:	1c05      	adds	r5, r0, #0
  2be250:	1c0f      	adds	r7, r1, #0
  2be252:	f7c4 f8d9 	bl	282408 <_ZN11Application11GetInstanceEv>
  2be256:	2300      	movs	r3, #0
  2be258:	a909      	add	r1, sp, #36
  2be25a:	aa08      	add	r2, sp, #32
  2be25c:	9309      	str	r3, [sp, #36]
  2be25e:	9308      	str	r3, [sp, #32]
  2be260:	4c99      	ldr	r4, [pc, #612]	(2be4c8 <_ZN12SlideControl12processTouchEl+0x288>)
  2be262:	f7c5 fa41 	bl	2836e8 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  2be266:	68eb      	ldr	r3, [r5, #12]
  2be268:	447c      	add	r4, pc
  2be26a:	07da      	lsls	r2, r3, #31
  2be26c:	d406      	bmi.n	2be27c <_ZN12SlideControl12processTouchEl+0x3c>
  2be26e:	b00b      	add	sp, #44
  2be270:	bc3c      	pop	{r2, r3, r4, r5}
  2be272:	4690      	mov	r8, r2
  2be274:	4699      	mov	r9, r3
  2be276:	46a2      	mov	sl, r4
  2be278:	46ab      	mov	fp, r5
  2be27a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2be27c:	4b93      	ldr	r3, [pc, #588]	(2be4cc <_ZN12SlideControl12processTouchEl+0x28c>)
  2be27e:	1c39      	adds	r1, r7, #0
  2be280:	58e3      	ldr	r3, [r4, r3]
  2be282:	681e      	ldr	r6, [r3, #0]
  2be284:	6833      	ldr	r3, [r6, #0]
  2be286:	1c30      	adds	r0, r6, #0
  2be288:	6c1b      	ldr	r3, [r3, #64]
  2be28a:	4798      	blx	r3
  2be28c:	4680      	mov	r8, r0
  2be28e:	2800      	cmp	r0, #0
  2be290:	d0ed      	beq.n	2be26e <_ZN12SlideControl12processTouchEl+0x2e>
  2be292:	6833      	ldr	r3, [r6, #0]
  2be294:	1c30      	adds	r0, r6, #0
  2be296:	1c39      	adds	r1, r7, #0
  2be298:	6c5b      	ldr	r3, [r3, #68]
  2be29a:	4798      	blx	r3
  2be29c:	2382      	movs	r3, #130
  2be29e:	5ceb      	ldrb	r3, [r5, r3]
  2be2a0:	1c06      	adds	r6, r0, #0
  2be2a2:	2b00      	cmp	r3, #0
  2be2a4:	d15d      	bne.n	2be362 <_ZN12SlideControl12processTouchEl+0x122>
  2be2a6:	4643      	mov	r3, r8
  2be2a8:	2204      	movs	r2, #4
  2be2aa:	5e98      	ldrsh	r0, [r3, r2]
  2be2ac:	f7c0 ed70 	blx	27ed90 <_stack+0x1fed90>
  2be2b0:	9f09      	ldr	r7, [sp, #36]
  2be2b2:	1c06      	adds	r6, r0, #0
  2be2b4:	6fa9      	ldr	r1, [r5, #120]
  2be2b6:	1c38      	adds	r0, r7, #0
  2be2b8:	f7c0 ef68 	blx	27f18c <_stack+0x1ff18c>
  2be2bc:	1c01      	adds	r1, r0, #0
  2be2be:	1c30      	adds	r0, r6, #0
  2be2c0:	f7c0 eaf0 	blx	27e8a4 <_stack+0x1fe8a4>
  2be2c4:	1c39      	adds	r1, r7, #0
  2be2c6:	f7c0 eef6 	blx	27f0b4 <_stack+0x1ff0b4>
  2be2ca:	f7c0 eb64 	blx	27e994 <_stack+0x1fe994>
  2be2ce:	4643      	mov	r3, r8
  2be2d0:	4682      	mov	sl, r0
  2be2d2:	2206      	movs	r2, #6
  2be2d4:	5e98      	ldrsh	r0, [r3, r2]
  2be2d6:	f7c0 ed5c 	blx	27ed90 <_stack+0x1fed90>
  2be2da:	9f08      	ldr	r7, [sp, #32]
  2be2dc:	1c06      	adds	r6, r0, #0
  2be2de:	6fe9      	ldr	r1, [r5, #124]
  2be2e0:	1c38      	adds	r0, r7, #0
  2be2e2:	f7c0 ef54 	blx	27f18c <_stack+0x1ff18c>
  2be2e6:	1c01      	adds	r1, r0, #0
  2be2e8:	1c30      	adds	r0, r6, #0
  2be2ea:	f7c0 eadc 	blx	27e8a4 <_stack+0x1fe8a4>
  2be2ee:	1c39      	adds	r1, r7, #0
  2be2f0:	f7c0 eee0 	blx	27f0b4 <_stack+0x1ff0b4>
  2be2f4:	f7c0 eb4e 	blx	27e994 <_stack+0x1fe994>
  2be2f8:	6eae      	ldr	r6, [r5, #104]
  2be2fa:	1c07      	adds	r7, r0, #0
  2be2fc:	2e00      	cmp	r6, #0
  2be2fe:	d14f      	bne.n	2be3a0 <_ZN12SlideControl12processTouchEl+0x160>
  2be300:	2700      	movs	r7, #0
  2be302:	4653      	mov	r3, sl
  2be304:	2b00      	cmp	r3, #0
  2be306:	d0b2      	beq.n	2be26e <_ZN12SlideControl12processTouchEl+0x2e>
  2be308:	2e00      	cmp	r6, #0
  2be30a:	d153      	bne.n	2be3b4 <_ZN12SlideControl12processTouchEl+0x174>
  2be30c:	4652      	mov	r2, sl
  2be30e:	2a00      	cmp	r2, #0
  2be310:	da00      	bge.n	2be314 <_ZN12SlideControl12processTouchEl+0xd4>
  2be312:	e09a      	b.n	2be44a <_ZN12SlideControl12processTouchEl+0x20a>
  2be314:	2381      	movs	r3, #129
  2be316:	2201      	movs	r2, #1
  2be318:	54ea      	strb	r2, [r5, r3]
  2be31a:	6deb      	ldr	r3, [r5, #92]
  2be31c:	4699      	mov	r9, r3
  2be31e:	459a      	cmp	sl, r3
  2be320:	dd00      	ble.n	2be324 <_ZN12SlideControl12processTouchEl+0xe4>
  2be322:	e09a      	b.n	2be45a <_ZN12SlideControl12processTouchEl+0x21a>
  2be324:	4650      	mov	r0, sl
  2be326:	f7c0 ed34 	blx	27ed90 <_stack+0x1fed90>
  2be32a:	4683      	mov	fp, r0
  2be32c:	4648      	mov	r0, r9
  2be32e:	f7c0 ed30 	blx	27ed90 <_stack+0x1fed90>
  2be332:	1c06      	adds	r6, r0, #0
  2be334:	1c31      	adds	r1, r6, #0
  2be336:	4658      	mov	r0, fp
  2be338:	f7c0 eebc 	blx	27f0b4 <_stack+0x1ff0b4>
  2be33c:	2100      	movs	r1, #0
  2be33e:	4680      	mov	r8, r0
  2be340:	f7c0 ea7a 	blx	27e838 <_stack+0x1fe838>
  2be344:	2800      	cmp	r0, #0
  2be346:	d107      	bne.n	2be358 <_ZN12SlideControl12processTouchEl+0x118>
  2be348:	2280      	movs	r2, #128
  2be34a:	0612      	lsls	r2, r2, #24
  2be34c:	1c10      	adds	r0, r2, #0
  2be34e:	4458      	add	r0, fp
  2be350:	1c31      	adds	r1, r6, #0
  2be352:	f7c0 eeb0 	blx	27f0b4 <_stack+0x1ff0b4>
  2be356:	4680      	mov	r8, r0
  2be358:	4643      	mov	r3, r8
  2be35a:	66eb      	str	r3, [r5, #108]
  2be35c:	46bb      	mov	fp, r7
  2be35e:	46d1      	mov	r9, sl
  2be360:	e042      	b.n	2be3e8 <_ZN12SlideControl12processTouchEl+0x1a8>
  2be362:	4643      	mov	r3, r8
  2be364:	2204      	movs	r2, #4
  2be366:	5e98      	ldrsh	r0, [r3, r2]
  2be368:	2204      	movs	r2, #4
  2be36a:	5eb3      	ldrsh	r3, [r6, r2]
  2be36c:	1ac0      	subs	r0, r0, r3
  2be36e:	f7c0 ed10 	blx	27ed90 <_stack+0x1fed90>
  2be372:	9909      	ldr	r1, [sp, #36]
  2be374:	f7c0 ee9e 	blx	27f0b4 <_stack+0x1ff0b4>
  2be378:	f7c0 eb0c 	blx	27e994 <_stack+0x1fe994>
  2be37c:	4643      	mov	r3, r8
  2be37e:	4682      	mov	sl, r0
  2be380:	2206      	movs	r2, #6
  2be382:	5e98      	ldrsh	r0, [r3, r2]
  2be384:	2206      	movs	r2, #6
  2be386:	5eb3      	ldrsh	r3, [r6, r2]
  2be388:	1ac0      	subs	r0, r0, r3
  2be38a:	f7c0 ed02 	blx	27ed90 <_stack+0x1fed90>
  2be38e:	9908      	ldr	r1, [sp, #32]
  2be390:	f7c0 ee90 	blx	27f0b4 <_stack+0x1ff0b4>
  2be394:	f7c0 eafe 	blx	27e994 <_stack+0x1fe994>
  2be398:	6eae      	ldr	r6, [r5, #104]
  2be39a:	1c07      	adds	r7, r0, #0
  2be39c:	2e00      	cmp	r6, #0
  2be39e:	d0af      	beq.n	2be300 <_ZN12SlideControl12processTouchEl+0xc0>
  2be3a0:	1e73      	subs	r3, r6, #1
  2be3a2:	1e5a      	subs	r2, r3, #1
  2be3a4:	4193      	sbcs	r3, r2
  2be3a6:	425b      	negs	r3, r3
  2be3a8:	4652      	mov	r2, sl
  2be3aa:	401a      	ands	r2, r3
  2be3ac:	4692      	mov	sl, r2
  2be3ae:	2f00      	cmp	r7, #0
  2be3b0:	d1aa      	bne.n	2be308 <_ZN12SlideControl12processTouchEl+0xc8>
  2be3b2:	e7a6      	b.n	2be302 <_ZN12SlideControl12processTouchEl+0xc2>
  2be3b4:	2f00      	cmp	r7, #0
  2be3b6:	db38      	blt.n	2be42a <_ZN12SlideControl12processTouchEl+0x1ea>
  2be3b8:	2200      	movs	r2, #0
  2be3ba:	2380      	movs	r3, #128
  2be3bc:	54ea      	strb	r2, [r5, r3]
  2be3be:	6e6a      	ldr	r2, [r5, #100]
  2be3c0:	1c38      	adds	r0, r7, #0
  2be3c2:	4693      	mov	fp, r2
  2be3c4:	455f      	cmp	r7, fp
  2be3c6:	dc3a      	bgt.n	2be43e <_ZN12SlideControl12processTouchEl+0x1fe>
  2be3c8:	f7c0 ece2 	blx	27ed90 <_stack+0x1fed90>
  2be3cc:	4680      	mov	r8, r0
  2be3ce:	4658      	mov	r0, fp
  2be3d0:	f7c0 ecde 	blx	27ed90 <_stack+0x1fed90>
  2be3d4:	1c01      	adds	r1, r0, #0
  2be3d6:	4640      	mov	r0, r8
  2be3d8:	f7c0 ee6c 	blx	27f0b4 <_stack+0x1ff0b4>
  2be3dc:	46bb      	mov	fp, r7
  2be3de:	4680      	mov	r8, r0
  2be3e0:	66e8      	str	r0, [r5, #108]
  2be3e2:	46d1      	mov	r9, sl
  2be3e4:	2e00      	cmp	r6, #0
  2be3e6:	d13e      	bne.n	2be466 <_ZN12SlideControl12processTouchEl+0x226>
  2be3e8:	4b39      	ldr	r3, [pc, #228]	(2be4d0 <_ZN12SlideControl12processTouchEl+0x290>)
  2be3ea:	a904      	add	r1, sp, #16
  2be3ec:	58e3      	ldr	r3, [r4, r3]
  2be3ee:	6818      	ldr	r0, [r3, #0]
  2be3f0:	2381      	movs	r3, #129
  2be3f2:	5cea      	ldrb	r2, [r5, r3]
  2be3f4:	2309      	movs	r3, #9
  2be3f6:	604b      	str	r3, [r1, #4]
  2be3f8:	4b36      	ldr	r3, [pc, #216]	(2be4d4 <_ZN12SlideControl12processTouchEl+0x294>)
  2be3fa:	720a      	strb	r2, [r1, #8]
  2be3fc:	58e3      	ldr	r3, [r4, r3]
  2be3fe:	3308      	adds	r3, #8
  2be400:	9304      	str	r3, [sp, #16]
  2be402:	4643      	mov	r3, r8
  2be404:	60cb      	str	r3, [r1, #12]
  2be406:	f0b2 fdf9 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  2be40a:	4648      	mov	r0, r9
  2be40c:	f7c0 ecc0 	blx	27ed90 <_stack+0x1fed90>
  2be410:	6728      	str	r0, [r5, #112]
  2be412:	4658      	mov	r0, fp
  2be414:	f7c0 ecbc 	blx	27ed90 <_stack+0x1fed90>
  2be418:	68ea      	ldr	r2, [r5, #12]
  2be41a:	6768      	str	r0, [r5, #116]
  2be41c:	07d3      	lsls	r3, r2, #31
  2be41e:	d400      	bmi.n	2be422 <_ZN12SlideControl12processTouchEl+0x1e2>
  2be420:	e725      	b.n	2be26e <_ZN12SlideControl12processTouchEl+0x2e>
  2be422:	2302      	movs	r3, #2
  2be424:	4313      	orrs	r3, r2
  2be426:	60eb      	str	r3, [r5, #12]
  2be428:	e721      	b.n	2be26e <_ZN12SlideControl12processTouchEl+0x2e>
  2be42a:	2201      	movs	r2, #1
  2be42c:	2380      	movs	r3, #128
  2be42e:	54ea      	strb	r2, [r5, r3]
  2be430:	6e2a      	ldr	r2, [r5, #96]
  2be432:	4278      	negs	r0, r7
  2be434:	4693      	mov	fp, r2
  2be436:	4558      	cmp	r0, fp
  2be438:	ddc6      	ble.n	2be3c8 <_ZN12SlideControl12processTouchEl+0x188>
  2be43a:	4253      	negs	r3, r2
  2be43c:	469b      	mov	fp, r3
  2be43e:	23fe      	movs	r3, #254
  2be440:	059b      	lsls	r3, r3, #22
  2be442:	66eb      	str	r3, [r5, #108]
  2be444:	46d1      	mov	r9, sl
  2be446:	4698      	mov	r8, r3
  2be448:	e7cc      	b.n	2be3e4 <_ZN12SlideControl12processTouchEl+0x1a4>
  2be44a:	2381      	movs	r3, #129
  2be44c:	54ee      	strb	r6, [r5, r3]
  2be44e:	6dae      	ldr	r6, [r5, #88]
  2be450:	4253      	negs	r3, r2
  2be452:	429e      	cmp	r6, r3
  2be454:	da19      	bge.n	2be48a <_ZN12SlideControl12processTouchEl+0x24a>
  2be456:	4276      	negs	r6, r6
  2be458:	46b1      	mov	r9, r6
  2be45a:	23fe      	movs	r3, #254
  2be45c:	059b      	lsls	r3, r3, #22
  2be45e:	66eb      	str	r3, [r5, #108]
  2be460:	46bb      	mov	fp, r7
  2be462:	4698      	mov	r8, r3
  2be464:	e7c0      	b.n	2be3e8 <_ZN12SlideControl12processTouchEl+0x1a8>
  2be466:	4b1a      	ldr	r3, [pc, #104]	(2be4d0 <_ZN12SlideControl12processTouchEl+0x290>)
  2be468:	4669      	mov	r1, sp
  2be46a:	58e3      	ldr	r3, [r4, r3]
  2be46c:	6818      	ldr	r0, [r3, #0]
  2be46e:	2380      	movs	r3, #128
  2be470:	5cea      	ldrb	r2, [r5, r3]
  2be472:	230b      	movs	r3, #11
  2be474:	9301      	str	r3, [sp, #4]
  2be476:	4b18      	ldr	r3, [pc, #96]	(2be4d8 <_ZN12SlideControl12processTouchEl+0x298>)
  2be478:	720a      	strb	r2, [r1, #8]
  2be47a:	4642      	mov	r2, r8
  2be47c:	58e3      	ldr	r3, [r4, r3]
  2be47e:	60ca      	str	r2, [r1, #12]
  2be480:	3308      	adds	r3, #8
  2be482:	9300      	str	r3, [sp, #0]
  2be484:	f0b2 fdba 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  2be488:	e7bf      	b.n	2be40a <_ZN12SlideControl12processTouchEl+0x1ca>
  2be48a:	4650      	mov	r0, sl
  2be48c:	f7c0 ec80 	blx	27ed90 <_stack+0x1fed90>
  2be490:	4681      	mov	r9, r0
  2be492:	1c30      	adds	r0, r6, #0
  2be494:	f7c0 ec7c 	blx	27ed90 <_stack+0x1fed90>
  2be498:	1c06      	adds	r6, r0, #0
  2be49a:	1c31      	adds	r1, r6, #0
  2be49c:	4648      	mov	r0, r9
  2be49e:	f7c0 ee0a 	blx	27f0b4 <_stack+0x1ff0b4>
  2be4a2:	2100      	movs	r1, #0
  2be4a4:	4680      	mov	r8, r0
  2be4a6:	f7c0 e9c8 	blx	27e838 <_stack+0x1fe838>
  2be4aa:	2800      	cmp	r0, #0
  2be4ac:	d107      	bne.n	2be4be <_ZN12SlideControl12processTouchEl+0x27e>
  2be4ae:	2380      	movs	r3, #128
  2be4b0:	061b      	lsls	r3, r3, #24
  2be4b2:	1c18      	adds	r0, r3, #0
  2be4b4:	4448      	add	r0, r9
  2be4b6:	1c31      	adds	r1, r6, #0
  2be4b8:	f7c0 edfc 	blx	27f0b4 <_stack+0x1ff0b4>
  2be4bc:	4680      	mov	r8, r0
  2be4be:	4642      	mov	r2, r8
  2be4c0:	66ea      	str	r2, [r5, #108]
  2be4c2:	46bb      	mov	fp, r7
  2be4c4:	46d1      	mov	r9, sl
  2be4c6:	e78f      	b.n	2be3e8 <_ZN12SlideControl12processTouchEl+0x1a8>
  2be4c8:	003b591c 	.word	0x003b591c
  2be4cc:	00000554 	.word	0x00000554
  2be4d0:	00000504 	.word	0x00000504
  2be4d4:	000013c4 	.word	0x000013c4
  2be4d8:	00002a40 	.word	0x00002a40
