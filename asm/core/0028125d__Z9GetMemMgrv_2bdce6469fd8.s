/* _Z9GetMemMgrv
 * GetMemMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58804
 * Address: 0x0028125d  Size: 0x15c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:GetMemMgr
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58804
 * Status: analysis listing
 */

0028125c <_Z9GetMemMgrv>:
  28125c:	b5f0      	push	{r4, r5, r6, r7, lr}
  28125e:	465f      	mov	r7, fp
  281260:	4656      	mov	r6, sl
  281262:	464d      	mov	r5, r9
  281264:	4644      	mov	r4, r8
  281266:	b4f0      	push	{r4, r5, r6, r7}
  281268:	4e4a      	ldr	r6, [pc, #296]	(281394 <_Z9GetMemMgrv+0x138>)
  28126a:	4a4b      	ldr	r2, [pc, #300]	(281398 <_Z9GetMemMgrv+0x13c>)
  28126c:	2301      	movs	r3, #1
  28126e:	447e      	add	r6, pc
  281270:	18b4      	adds	r4, r6, r2
  281272:	6825      	ldr	r5, [r4, #0]
  281274:	b085      	sub	sp, #20
  281276:	4691      	mov	r9, r2
  281278:	401d      	ands	r5, r3
  28127a:	d008      	beq.n	28128e <_Z9GetMemMgrv+0x32>
  28127c:	444e      	add	r6, r9
  28127e:	b005      	add	sp, #20
  281280:	1d30      	adds	r0, r6, #4
  281282:	bc3c      	pop	{r2, r3, r4, r5}
  281284:	4690      	mov	r8, r2
  281286:	4699      	mov	r9, r3
  281288:	46a2      	mov	sl, r4
  28128a:	46ab      	mov	fp, r5
  28128c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  28128e:	1c20      	adds	r0, r4, #0
  281290:	f7fd ecbe 	blx	27ec10 <_stack+0x1fec10>
  281294:	2800      	cmp	r0, #0
  281296:	d0f1      	beq.n	28127c <_Z9GetMemMgrv+0x20>
  281298:	23c8      	movs	r3, #200
  28129a:	50e5      	str	r5, [r4, r3]
  28129c:	23cc      	movs	r3, #204
  28129e:	50e5      	str	r5, [r4, r3]
  2812a0:	23d0      	movs	r3, #208
  2812a2:	50e5      	str	r5, [r4, r3]
  2812a4:	23d4      	movs	r3, #212
  2812a6:	50e5      	str	r5, [r4, r3]
  2812a8:	23d8      	movs	r3, #216
  2812aa:	50e5      	str	r5, [r4, r3]
  2812ac:	23dc      	movs	r3, #220
  2812ae:	50e5      	str	r5, [r4, r3]
  2812b0:	23e0      	movs	r3, #224
  2812b2:	50e5      	str	r5, [r4, r3]
  2812b4:	23e4      	movs	r3, #228
  2812b6:	50e5      	str	r5, [r4, r3]
  2812b8:	4b38      	ldr	r3, [pc, #224]	(28139c <_Z9GetMemMgrv+0x140>)
  2812ba:	58f3      	ldr	r3, [r6, r3]
  2812bc:	781b      	ldrb	r3, [r3, #0]
  2812be:	2b00      	cmp	r3, #0
  2812c0:	d058      	beq.n	281374 <_Z9GetMemMgrv+0x118>
  2812c2:	23a0      	movs	r3, #160
  2812c4:	041a      	lsls	r2, r3, #16
  2812c6:	23f0      	movs	r3, #240
  2812c8:	045b      	lsls	r3, r3, #17
  2812ca:	9301      	str	r3, [sp, #4]
  2812cc:	4b34      	ldr	r3, [pc, #208]	(2813a0 <_Z9GetMemMgrv+0x144>)
  2812ce:	4693      	mov	fp, r2
  2812d0:	2700      	movs	r7, #0
  2812d2:	18f3      	adds	r3, r6, r3
  2812d4:	9302      	str	r3, [sp, #8]
  2812d6:	4b33      	ldr	r3, [pc, #204]	(2813a4 <_Z9GetMemMgrv+0x148>)
  2812d8:	46b2      	mov	sl, r6
  2812da:	18f3      	adds	r3, r6, r3
  2812dc:	9303      	str	r3, [sp, #12]
  2812de:	e027      	b.n	281330 <_Z9GetMemMgrv+0xd4>
  2812e0:	21d6      	movs	r1, #214
  2812e2:	0589      	lsls	r1, r1, #22
  2812e4:	1c28      	adds	r0, r5, #0
  2812e6:	f7fd ef52 	blx	27f18c <_stack+0x1ff18c>
  2812ea:	f7fd ecf8 	blx	27ecdc <_stack+0x1fecdc>
  2812ee:	1c02      	adds	r2, r0, #0
  2812f0:	1c0b      	adds	r3, r1, #0
  2812f2:	9803      	ldr	r0, [sp, #12]
  2812f4:	f290 fd2e 	bl	511d54 <_ZN3glf7Console7PrintlnEPKcz>
  2812f8:	4655      	mov	r5, sl
  2812fa:	444d      	add	r5, r9
  2812fc:	23e4      	movs	r3, #228
  2812fe:	58ea      	ldr	r2, [r5, r3]
  281300:	1c30      	adds	r0, r6, #0
  281302:	1c21      	adds	r1, r4, #0
  281304:	18a2      	adds	r2, r4, r2
  281306:	50ea      	str	r2, [r5, r3]
  281308:	23c8      	movs	r3, #200
  28130a:	58ea      	ldr	r2, [r5, r3]
  28130c:	193f      	adds	r7, r7, r4
  28130e:	4690      	mov	r8, r2
  281310:	3201      	adds	r2, #1
  281312:	50ea      	str	r2, [r5, r3]
  281314:	2200      	movs	r2, #0
  281316:	f7ff fc3f 	bl	280b98 <create_mspace_with_base>
  28131a:	4642      	mov	r2, r8
  28131c:	0053      	lsls	r3, r2, #1
  28131e:	4443      	add	r3, r8
  281320:	009b      	lsls	r3, r3, #2
  281322:	18ed      	adds	r5, r5, r3
  281324:	6128      	str	r0, [r5, #16]
  281326:	60ae      	str	r6, [r5, #8]
  281328:	60ec      	str	r4, [r5, #12]
  28132a:	4b1f      	ldr	r3, [pc, #124]	(2813a8 <_Z9GetMemMgrv+0x14c>)
  28132c:	429f      	cmp	r7, r3
  28132e:	d820      	bhi.n	281372 <_Z9GetMemMgrv+0x116>
  281330:	9a01      	ldr	r2, [sp, #4]
  281332:	1bd4      	subs	r4, r2, r7
  281334:	455c      	cmp	r4, fp
  281336:	d900      	bls.n	28133a <_Z9GetMemMgrv+0xde>
  281338:	465c      	mov	r4, fp
  28133a:	1c20      	adds	r0, r4, #0
  28133c:	f0f5 f924 	bl	376588 <malloc>
  281340:	1e06      	subs	r6, r0, #0
  281342:	d024      	beq.n	28138e <_Z9GetMemMgrv+0x132>
  281344:	1c20      	adds	r0, r4, #0
  281346:	f7fd ea6c 	blx	27e820 <_stack+0x1fe820>
  28134a:	2189      	movs	r1, #137
  28134c:	05c9      	lsls	r1, r1, #23
  28134e:	1c05      	adds	r5, r0, #0
  281350:	f7fd ea72 	blx	27e838 <_stack+0x1fe838>
  281354:	2800      	cmp	r0, #0
  281356:	d1c3      	bne.n	2812e0 <_Z9GetMemMgrv+0x84>
  281358:	21ea      	movs	r1, #234
  28135a:	1c28      	adds	r0, r5, #0
  28135c:	0589      	lsls	r1, r1, #22
  28135e:	f7fd ef16 	blx	27f18c <_stack+0x1ff18c>
  281362:	f7fd ecbc 	blx	27ecdc <_stack+0x1fecdc>
  281366:	1c02      	adds	r2, r0, #0
  281368:	1c0b      	adds	r3, r1, #0
  28136a:	9802      	ldr	r0, [sp, #8]
  28136c:	f290 fcf2 	bl	511d54 <_ZN3glf7Console7PrintlnEPKcz>
  281370:	e7c2      	b.n	2812f8 <_Z9GetMemMgrv+0x9c>
  281372:	4656      	mov	r6, sl
  281374:	464a      	mov	r2, r9
  281376:	18b4      	adds	r4, r6, r2
  281378:	1c20      	adds	r0, r4, #0
  28137a:	f7fd ed6a 	blx	27ee50 <_stack+0x1fee50>
  28137e:	4b0b      	ldr	r3, [pc, #44]	(2813ac <_Z9GetMemMgrv+0x150>)
  281380:	1d20      	adds	r0, r4, #4
  281382:	58f1      	ldr	r1, [r6, r3]
  281384:	4b0a      	ldr	r3, [pc, #40]	(2813b0 <_Z9GetMemMgrv+0x154>)
  281386:	58f2      	ldr	r2, [r6, r3]
  281388:	f7fd ea5c 	blx	27e844 <_stack+0x1fe844>
  28138c:	e776      	b.n	28127c <_Z9GetMemMgrv+0x20>
  28138e:	4b09      	ldr	r3, [pc, #36]	(2813b4 <_Z9GetMemMgrv+0x158>)
  281390:	449b      	add	fp, r3
  281392:	e7ca      	b.n	28132a <_Z9GetMemMgrv+0xce>
  281394:	003f2916 	.word	0x003f2916
  281398:	0000d510 	.word	0x0000d510
  28139c:	00000d70 	.word	0x00000d70
  2813a0:	fff43708 	.word	0xfff43708
  2813a4:	fff436f4 	.word	0xfff436f4
  2813a8:	01dfffff 	.word	0x01dfffff
  2813ac:	00002748 	.word	0x00002748
  2813b0:	00001220 	.word	0x00001220
  2813b4:	fff80000 	.word	0xfff80000
