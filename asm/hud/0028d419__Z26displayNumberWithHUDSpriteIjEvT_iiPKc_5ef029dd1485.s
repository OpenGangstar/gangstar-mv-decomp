/* _Z26displayNumberWithHUDSpriteIjEvT_iiPKc
 * void displayNumberWithHUDSprite<unsigned int>(unsigned int, int, int, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52880
 * Address: 0x0028d419  Size: 0x1e0
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:displayNumberWithHUDSprite; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52880
 * Status: analysis listing
 */

0028d418 <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc>:
  28d418:	b5f0      	push	{r4, r5, r6, r7, lr}
  28d41a:	465f      	mov	r7, fp
  28d41c:	4656      	mov	r6, sl
  28d41e:	464d      	mov	r5, r9
  28d420:	4644      	mov	r4, r8
  28d422:	b4f0      	push	{r4, r5, r6, r7}
  28d424:	4c6f      	ldr	r4, [pc, #444]	(28d5e4 <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x1cc>)
  28d426:	1c06      	adds	r6, r0, #0
  28d428:	486f      	ldr	r0, [pc, #444]	(28d5e8 <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x1d0>)
  28d42a:	46a2      	mov	sl, r4
  28d42c:	b08b      	sub	sp, #44
  28d42e:	44fa      	add	sl, pc
  28d430:	9103      	str	r1, [sp, #12]
  28d432:	4651      	mov	r1, sl
  28d434:	1c15      	adds	r5, r2, #0
  28d436:	580a      	ldr	r2, [r1, r0]
  28d438:	9002      	str	r0, [sp, #8]
  28d43a:	6812      	ldr	r2, [r2, #0]
  28d43c:	9209      	str	r2, [sp, #36]
  28d43e:	4a6b      	ldr	r2, [pc, #428]	(28d5ec <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x1d4>)
  28d440:	588a      	ldr	r2, [r1, r2]
  28d442:	6812      	ldr	r2, [r2, #0]
  28d444:	6a54      	ldr	r4, [r2, #36]
  28d446:	2c00      	cmp	r4, #0
  28d448:	d100      	bne.n	28d44c <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x34>
  28d44a:	e08f      	b.n	28d56c <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x154>
  28d44c:	2b00      	cmp	r3, #0
  28d44e:	d100      	bne.n	28d452 <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x3a>
  28d450:	e0bd      	b.n	28d5ce <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x1b6>
  28d452:	aa06      	add	r2, sp, #24
  28d454:	4693      	mov	fp, r2
  28d456:	1c10      	adds	r0, r2, #0
  28d458:	1c19      	adds	r1, r3, #0
  28d45a:	1c32      	adds	r2, r6, #0
  28d45c:	f7f1 ed40 	blx	27eee0 <_stack+0x1feee0>
  28d460:	f7f4 ffd2 	bl	282408 <_ZN11Application11GetInstanceEv>
  28d464:	a905      	add	r1, sp, #20
  28d466:	aa04      	add	r2, sp, #16
  28d468:	f7f6 f930 	bl	2836cc <_ZNK11Application19GetScreenDimensionsERiS0_>
  28d46c:	2d00      	cmp	r5, #0
  28d46e:	da00      	bge.n	28d472 <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x5a>
  28d470:	e08d      	b.n	28d58e <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x176>
  28d472:	2d00      	cmp	r5, #0
  28d474:	d100      	bne.n	28d478 <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x60>
  28d476:	e08d      	b.n	28d594 <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x17c>
  28d478:	4b5d      	ldr	r3, [pc, #372]	(28d5f0 <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x1d8>)
  28d47a:	4651      	mov	r1, sl
  28d47c:	1c20      	adds	r0, r4, #0
  28d47e:	58cb      	ldr	r3, [r1, r3]
  28d480:	681d      	ldr	r5, [r3, #0]
  28d482:	1c29      	adds	r1, r5, #0
  28d484:	f0d6 f8ee 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  28d488:	1c29      	adds	r1, r5, #0
  28d48a:	68c6      	ldr	r6, [r0, #12]
  28d48c:	1c20      	adds	r0, r4, #0
  28d48e:	f0d6 f8e9 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  28d492:	9b04      	ldr	r3, [sp, #16]
  28d494:	6882      	ldr	r2, [r0, #8]
  28d496:	3b04      	subs	r3, #4
  28d498:	1ab6      	subs	r6, r6, r2
  28d49a:	1b9e      	subs	r6, r3, r6
  28d49c:	9604      	str	r6, [sp, #16]
  28d49e:	4658      	mov	r0, fp
  28d4a0:	7803      	ldrb	r3, [r0, #0]
  28d4a2:	2700      	movs	r7, #0
  28d4a4:	2b00      	cmp	r3, #0
  28d4a6:	d026      	beq.n	28d4f6 <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0xde>
  28d4a8:	4851      	ldr	r0, [pc, #324]	(28d5f0 <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x1d8>)
  28d4aa:	466e      	mov	r6, sp
  28d4ac:	3619      	adds	r6, #25
  28d4ae:	2700      	movs	r7, #0
  28d4b0:	4681      	mov	r9, r0
  28d4b2:	1c1a      	adds	r2, r3, #0
  28d4b4:	3a30      	subs	r2, #48
  28d4b6:	0612      	lsls	r2, r2, #24
  28d4b8:	0e12      	lsrs	r2, r2, #24
  28d4ba:	254c      	movs	r5, #76
  28d4bc:	2a09      	cmp	r2, #9
  28d4be:	d806      	bhi.n	28d4ce <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0xb6>
  28d4c0:	4651      	mov	r1, sl
  28d4c2:	4449      	add	r1, r9
  28d4c4:	680a      	ldr	r2, [r1, #0]
  28d4c6:	061b      	lsls	r3, r3, #24
  28d4c8:	159b      	asrs	r3, r3, #22
  28d4ca:	3bc0      	subs	r3, #192
  28d4cc:	589d      	ldr	r5, [r3, r2]
  28d4ce:	1c29      	adds	r1, r5, #0
  28d4d0:	1c20      	adds	r0, r4, #0
  28d4d2:	f0d6 f8c7 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  28d4d6:	6840      	ldr	r0, [r0, #4]
  28d4d8:	1c29      	adds	r1, r5, #0
  28d4da:	4680      	mov	r8, r0
  28d4dc:	1c20      	adds	r0, r4, #0
  28d4de:	f0d6 f8c1 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  28d4e2:	6803      	ldr	r3, [r0, #0]
  28d4e4:	4642      	mov	r2, r8
  28d4e6:	1ad3      	subs	r3, r2, r3
  28d4e8:	18ff      	adds	r7, r7, r3
  28d4ea:	7833      	ldrb	r3, [r6, #0]
  28d4ec:	3601      	adds	r6, #1
  28d4ee:	2b00      	cmp	r3, #0
  28d4f0:	d1df      	bne.n	28d4b2 <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x9a>
  28d4f2:	4658      	mov	r0, fp
  28d4f4:	7803      	ldrb	r3, [r0, #0]
  28d4f6:	9903      	ldr	r1, [sp, #12]
  28d4f8:	2900      	cmp	r1, #0
  28d4fa:	db45      	blt.n	28d588 <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x170>
  28d4fc:	9a03      	ldr	r2, [sp, #12]
  28d4fe:	2a00      	cmp	r2, #0
  28d500:	d05e      	beq.n	28d5c0 <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x1a8>
  28d502:	9a05      	ldr	r2, [sp, #20]
  28d504:	3a04      	subs	r2, #4
  28d506:	1bd7      	subs	r7, r2, r7
  28d508:	9705      	str	r7, [sp, #20]
  28d50a:	2b00      	cmp	r3, #0
  28d50c:	d02e      	beq.n	28d56c <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x154>
  28d50e:	4838      	ldr	r0, [pc, #224]	(28d5f0 <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x1d8>)
  28d510:	466e      	mov	r6, sp
  28d512:	2100      	movs	r1, #0
  28d514:	9a05      	ldr	r2, [sp, #20]
  28d516:	3619      	adds	r6, #25
  28d518:	4681      	mov	r9, r0
  28d51a:	4688      	mov	r8, r1
  28d51c:	e002      	b.n	28d524 <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x10c>
  28d51e:	18ba      	adds	r2, r7, r2
  28d520:	1a52      	subs	r2, r2, r1
  28d522:	9205      	str	r2, [sp, #20]
  28d524:	1c19      	adds	r1, r3, #0
  28d526:	3930      	subs	r1, #48
  28d528:	0609      	lsls	r1, r1, #24
  28d52a:	0e09      	lsrs	r1, r1, #24
  28d52c:	254c      	movs	r5, #76
  28d52e:	2909      	cmp	r1, #9
  28d530:	d806      	bhi.n	28d540 <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x128>
  28d532:	4650      	mov	r0, sl
  28d534:	4448      	add	r0, r9
  28d536:	6801      	ldr	r1, [r0, #0]
  28d538:	061b      	lsls	r3, r3, #24
  28d53a:	159b      	asrs	r3, r3, #22
  28d53c:	3bc0      	subs	r3, #192
  28d53e:	585d      	ldr	r5, [r3, r1]
  28d540:	4641      	mov	r1, r8
  28d542:	9b04      	ldr	r3, [sp, #16]
  28d544:	9100      	str	r1, [sp, #0]
  28d546:	1c20      	adds	r0, r4, #0
  28d548:	1c29      	adds	r1, r5, #0
  28d54a:	f0d7 f93b 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  28d54e:	1c29      	adds	r1, r5, #0
  28d550:	1c20      	adds	r0, r4, #0
  28d552:	f0d6 f887 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  28d556:	1c29      	adds	r1, r5, #0
  28d558:	6847      	ldr	r7, [r0, #4]
  28d55a:	1c20      	adds	r0, r4, #0
  28d55c:	f0d6 f882 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  28d560:	7833      	ldrb	r3, [r6, #0]
  28d562:	6801      	ldr	r1, [r0, #0]
  28d564:	9a05      	ldr	r2, [sp, #20]
  28d566:	3601      	adds	r6, #1
  28d568:	2b00      	cmp	r3, #0
  28d56a:	d1d8      	bne.n	28d51e <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x106>
  28d56c:	9c02      	ldr	r4, [sp, #8]
  28d56e:	4652      	mov	r2, sl
  28d570:	5913      	ldr	r3, [r2, r4]
  28d572:	9a09      	ldr	r2, [sp, #36]
  28d574:	681b      	ldr	r3, [r3, #0]
  28d576:	429a      	cmp	r2, r3
  28d578:	d132      	bne.n	28d5e0 <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x1c8>
  28d57a:	b00b      	add	sp, #44
  28d57c:	bc3c      	pop	{r2, r3, r4, r5}
  28d57e:	4690      	mov	r8, r2
  28d580:	4699      	mov	r9, r3
  28d582:	46a2      	mov	sl, r4
  28d584:	46ab      	mov	fp, r5
  28d586:	bdf0      	pop	{r4, r5, r6, r7, pc}
  28d588:	2204      	movs	r2, #4
  28d58a:	9205      	str	r2, [sp, #20]
  28d58c:	e7bd      	b.n	28d50a <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0xf2>
  28d58e:	2304      	movs	r3, #4
  28d590:	9304      	str	r3, [sp, #16]
  28d592:	e784      	b.n	28d49e <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x86>
  28d594:	4b16      	ldr	r3, [pc, #88]	(28d5f0 <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x1d8>)
  28d596:	4652      	mov	r2, sl
  28d598:	1c20      	adds	r0, r4, #0
  28d59a:	58d3      	ldr	r3, [r2, r3]
  28d59c:	9f04      	ldr	r7, [sp, #16]
  28d59e:	681d      	ldr	r5, [r3, #0]
  28d5a0:	1c29      	adds	r1, r5, #0
  28d5a2:	f0d6 f85f 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  28d5a6:	1c29      	adds	r1, r5, #0
  28d5a8:	68c6      	ldr	r6, [r0, #12]
  28d5aa:	1c20      	adds	r0, r4, #0
  28d5ac:	f0d6 f85a 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  28d5b0:	6883      	ldr	r3, [r0, #8]
  28d5b2:	1af6      	subs	r6, r6, r3
  28d5b4:	1bbf      	subs	r7, r7, r6
  28d5b6:	0ffb      	lsrs	r3, r7, #31
  28d5b8:	19df      	adds	r7, r3, r7
  28d5ba:	107f      	asrs	r7, r7, #1
  28d5bc:	9704      	str	r7, [sp, #16]
  28d5be:	e76e      	b.n	28d49e <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x86>
  28d5c0:	9a05      	ldr	r2, [sp, #20]
  28d5c2:	1bd7      	subs	r7, r2, r7
  28d5c4:	0ffa      	lsrs	r2, r7, #31
  28d5c6:	19d7      	adds	r7, r2, r7
  28d5c8:	107f      	asrs	r7, r7, #1
  28d5ca:	9705      	str	r7, [sp, #20]
  28d5cc:	e79d      	b.n	28d50a <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0xf2>
  28d5ce:	4909      	ldr	r1, [pc, #36]	(28d5f4 <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x1dc>)
  28d5d0:	ab06      	add	r3, sp, #24
  28d5d2:	1c18      	adds	r0, r3, #0
  28d5d4:	4451      	add	r1, sl
  28d5d6:	1c32      	adds	r2, r6, #0
  28d5d8:	469b      	mov	fp, r3
  28d5da:	f7f1 ec82 	blx	27eee0 <_stack+0x1feee0>
  28d5de:	e73f      	b.n	28d460 <_Z26displayNumberWithHUDSpriteIjEvT_iiPKc+0x48>
  28d5e0:	f7f1 e936 	blx	27e850 <_stack+0x1fe850>
  28d5e4:	003e6756 	.word	0x003e6756
  28d5e8:	00002ec8 	.word	0x00002ec8
  28d5ec:	000034a4 	.word	0x000034a4
  28d5f0:	00001d1c 	.word	0x00001d1c
  28d5f4:	fff43d6c 	.word	0xfff43d6c
