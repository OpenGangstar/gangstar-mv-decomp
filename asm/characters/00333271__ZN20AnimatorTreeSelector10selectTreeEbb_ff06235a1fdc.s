/* _ZN20AnimatorTreeSelector10selectTreeEbb
 * AnimatorTreeSelector::selectTree(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51859
 * Address: 0x00333271  Size: 0x256
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeSelector
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51859
 * Status: analysis listing
 */

00333270 <_ZN20AnimatorTreeSelector10selectTreeEbb>:
  333270:	b5f0      	push	{r4, r5, r6, r7, lr}
  333272:	465f      	mov	r7, fp
  333274:	4656      	mov	r6, sl
  333276:	464d      	mov	r5, r9
  333278:	4644      	mov	r4, r8
  33327a:	b4f0      	push	{r4, r5, r6, r7}
  33327c:	6d43      	ldr	r3, [r0, #84]
  33327e:	1c16      	adds	r6, r2, #0
  333280:	1e4a      	subs	r2, r1, #1
  333282:	4191      	sbcs	r1, r2
  333284:	69c2      	ldr	r2, [r0, #28]
  333286:	185b      	adds	r3, r3, r1
  333288:	b08f      	sub	sp, #60
  33328a:	1c04      	adds	r4, r0, #0
  33328c:	429a      	cmp	r2, r3
  33328e:	d100      	bne.n	333292 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x22>
  333290:	e0c7      	b.n	333422 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x1b2>
  333292:	6a02      	ldr	r2, [r0, #32]
  333294:	ad05      	add	r5, sp, #20
  333296:	a90a      	add	r1, sp, #40
  333298:	9205      	str	r2, [sp, #20]
  33329a:	6a42      	ldr	r2, [r0, #36]
  33329c:	468b      	mov	fp, r1
  33329e:	606a      	str	r2, [r5, #4]
  3332a0:	6a82      	ldr	r2, [r0, #40]
  3332a2:	60aa      	str	r2, [r5, #8]
  3332a4:	6ac2      	ldr	r2, [r0, #44]
  3332a6:	60ea      	str	r2, [r5, #12]
  3332a8:	6b02      	ldr	r2, [r0, #48]
  3332aa:	612a      	str	r2, [r5, #16]
  3332ac:	6b47      	ldr	r7, [r0, #52]
  3332ae:	970a      	str	r7, [sp, #40]
  3332b0:	6b82      	ldr	r2, [r0, #56]
  3332b2:	604a      	str	r2, [r1, #4]
  3332b4:	6bc2      	ldr	r2, [r0, #60]
  3332b6:	608a      	str	r2, [r1, #8]
  3332b8:	6c02      	ldr	r2, [r0, #64]
  3332ba:	60ca      	str	r2, [r1, #12]
  3332bc:	6c42      	ldr	r2, [r0, #68]
  3332be:	9201      	str	r2, [sp, #4]
  3332c0:	6c81      	ldr	r1, [r0, #72]
  3332c2:	9102      	str	r1, [sp, #8]
  3332c4:	61c3      	str	r3, [r0, #28]
  3332c6:	f7ff fc31 	bl	332b2c <_ZN20AnimatorTreeSelector14resetAnimatorsEv>
  3332ca:	1c20      	adds	r0, r4, #0
  3332cc:	f7ff fc36 	bl	332b3c <_ZN20AnimatorTreeSelector13resetBlendersEv>
  3332d0:	2300      	movs	r3, #0
  3332d2:	6463      	str	r3, [r4, #68]
  3332d4:	64a3      	str	r3, [r4, #72]
  3332d6:	69e3      	ldr	r3, [r4, #28]
  3332d8:	2b00      	cmp	r3, #0
  3332da:	d000      	beq.n	3332de <_ZN20AnimatorTreeSelector10selectTreeEbb+0x6e>
  3332dc:	e0a8      	b.n	333430 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x1c0>
  3332de:	6863      	ldr	r3, [r4, #4]
  3332e0:	685b      	ldr	r3, [r3, #4]
  3332e2:	6223      	str	r3, [r4, #32]
  3332e4:	2e00      	cmp	r6, #0
  3332e6:	d100      	bne.n	3332ea <_ZN20AnimatorTreeSelector10selectTreeEbb+0x7a>
  3332e8:	e09b      	b.n	333422 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x1b2>
  3332ea:	1c26      	adds	r6, r4, #0
  3332ec:	9403      	str	r4, [sp, #12]
  3332ee:	46b9      	mov	r9, r7
  3332f0:	46a2      	mov	sl, r4
  3332f2:	682c      	ldr	r4, [r5, #0]
  3332f4:	2c00      	cmp	r4, #0
  3332f6:	d04e      	beq.n	333396 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x126>
  3332f8:	6a30      	ldr	r0, [r6, #32]
  3332fa:	2800      	cmp	r0, #0
  3332fc:	d04b      	beq.n	333396 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x126>
  3332fe:	6803      	ldr	r3, [r0, #0]
  333300:	6c5b      	ldr	r3, [r3, #68]
  333302:	4798      	blx	r3
  333304:	6803      	ldr	r3, [r0, #0]
  333306:	1c07      	adds	r7, r0, #0
  333308:	1c20      	adds	r0, r4, #0
  33330a:	691b      	ldr	r3, [r3, #16]
  33330c:	4698      	mov	r8, r3
  33330e:	6823      	ldr	r3, [r4, #0]
  333310:	6c5b      	ldr	r3, [r3, #68]
  333312:	4798      	blx	r3
  333314:	6803      	ldr	r3, [r0, #0]
  333316:	6b9b      	ldr	r3, [r3, #56]
  333318:	4798      	blx	r3
  33331a:	1c01      	adds	r1, r0, #0
  33331c:	1c38      	adds	r0, r7, #0
  33331e:	47c0      	blx	r8
  333320:	6a30      	ldr	r0, [r6, #32]
  333322:	6803      	ldr	r3, [r0, #0]
  333324:	6c5b      	ldr	r3, [r3, #68]
  333326:	4798      	blx	r3
  333328:	6803      	ldr	r3, [r0, #0]
  33332a:	1c07      	adds	r7, r0, #0
  33332c:	1c20      	adds	r0, r4, #0
  33332e:	68db      	ldr	r3, [r3, #12]
  333330:	4698      	mov	r8, r3
  333332:	6823      	ldr	r3, [r4, #0]
  333334:	6c5b      	ldr	r3, [r3, #68]
  333336:	4798      	blx	r3
  333338:	6841      	ldr	r1, [r0, #4]
  33333a:	1c38      	adds	r0, r7, #0
  33333c:	47c0      	blx	r8
  33333e:	6a30      	ldr	r0, [r6, #32]
  333340:	6803      	ldr	r3, [r0, #0]
  333342:	6c5b      	ldr	r3, [r3, #68]
  333344:	4798      	blx	r3
  333346:	6803      	ldr	r3, [r0, #0]
  333348:	1c07      	adds	r7, r0, #0
  33334a:	1c20      	adds	r0, r4, #0
  33334c:	6c1b      	ldr	r3, [r3, #64]
  33334e:	4698      	mov	r8, r3
  333350:	6823      	ldr	r3, [r4, #0]
  333352:	6c5b      	ldr	r3, [r3, #68]
  333354:	4798      	blx	r3
  333356:	6803      	ldr	r3, [r0, #0]
  333358:	6c5b      	ldr	r3, [r3, #68]
  33335a:	4798      	blx	r3
  33335c:	1c01      	adds	r1, r0, #0
  33335e:	1c38      	adds	r0, r7, #0
  333360:	47c0      	blx	r8
  333362:	6a30      	ldr	r0, [r6, #32]
  333364:	6803      	ldr	r3, [r0, #0]
  333366:	6c5b      	ldr	r3, [r3, #68]
  333368:	4798      	blx	r3
  33336a:	6803      	ldr	r3, [r0, #0]
  33336c:	1c07      	adds	r7, r0, #0
  33336e:	1c20      	adds	r0, r4, #0
  333370:	6c9b      	ldr	r3, [r3, #72]
  333372:	4698      	mov	r8, r3
  333374:	6823      	ldr	r3, [r4, #0]
  333376:	6c5b      	ldr	r3, [r3, #68]
  333378:	4798      	blx	r3
  33337a:	6803      	ldr	r3, [r0, #0]
  33337c:	6cdb      	ldr	r3, [r3, #76]
  33337e:	4798      	blx	r3
  333380:	1c01      	adds	r1, r0, #0
  333382:	1c38      	adds	r0, r7, #0
  333384:	47c0      	blx	r8
  333386:	6a30      	ldr	r0, [r6, #32]
  333388:	2764      	movs	r7, #100
  33338a:	6de1      	ldr	r1, [r4, #92]
  33338c:	3058      	adds	r0, #88
  33338e:	6e22      	ldr	r2, [r4, #96]
  333390:	5de3      	ldrb	r3, [r4, r7]
  333392:	f7a8 fe0b 	bl	2dbfac <_ZN29CustomSceneNodeAnimatorFilter9setFilterEiib>
  333396:	3504      	adds	r5, #4
  333398:	3604      	adds	r6, #4
  33339a:	45ab      	cmp	fp, r5
  33339c:	d1a9      	bne.n	3332f2 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x82>
  33339e:	9903      	ldr	r1, [sp, #12]
  3333a0:	4654      	mov	r4, sl
  3333a2:	1c23      	adds	r3, r4, #0
  3333a4:	464f      	mov	r7, r9
  3333a6:	ae0e      	add	r6, sp, #56
  3333a8:	227c      	movs	r2, #124
  3333aa:	ad0b      	add	r5, sp, #44
  3333ac:	4692      	mov	sl, r2
  3333ae:	46b1      	mov	r9, r6
  3333b0:	1c0c      	adds	r4, r1, #0
  3333b2:	4698      	mov	r8, r3
  3333b4:	2f00      	cmp	r7, #0
  3333b6:	d013      	beq.n	3333e0 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x170>
  3333b8:	6b63      	ldr	r3, [r4, #52]
  3333ba:	2b00      	cmp	r3, #0
  3333bc:	d010      	beq.n	3333e0 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x170>
  3333be:	6b7a      	ldr	r2, [r7, #52]
  3333c0:	6b5b      	ldr	r3, [r3, #52]
  3333c2:	4656      	mov	r6, sl
  3333c4:	6812      	ldr	r2, [r2, #0]
  3333c6:	601a      	str	r2, [r3, #0]
  3333c8:	6b63      	ldr	r3, [r4, #52]
  3333ca:	6b7a      	ldr	r2, [r7, #52]
  3333cc:	6b5b      	ldr	r3, [r3, #52]
  3333ce:	6852      	ldr	r2, [r2, #4]
  3333d0:	605a      	str	r2, [r3, #4]
  3333d2:	6b60      	ldr	r0, [r4, #52]
  3333d4:	6f79      	ldr	r1, [r7, #116]
  3333d6:	6fba      	ldr	r2, [r7, #120]
  3333d8:	3070      	adds	r0, #112
  3333da:	5dbb      	ldrb	r3, [r7, r6]
  3333dc:	f7a8 fde6 	bl	2dbfac <_ZN29CustomSceneNodeAnimatorFilter9setFilterEiib>
  3333e0:	3404      	adds	r4, #4
  3333e2:	454d      	cmp	r5, r9
  3333e4:	d005      	beq.n	3333f2 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x182>
  3333e6:	cd80      	ldmia	r5!, {r7}
  3333e8:	2f00      	cmp	r7, #0
  3333ea:	d1e5      	bne.n	3333b8 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x148>
  3333ec:	3404      	adds	r4, #4
  3333ee:	454d      	cmp	r5, r9
  3333f0:	d1f9      	bne.n	3333e6 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x176>
  3333f2:	9f01      	ldr	r7, [sp, #4]
  3333f4:	4644      	mov	r4, r8
  3333f6:	2f00      	cmp	r7, #0
  3333f8:	d00b      	beq.n	333412 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x1a2>
  3333fa:	6c63      	ldr	r3, [r4, #68]
  3333fc:	2b00      	cmp	r3, #0
  3333fe:	d008      	beq.n	333412 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x1a2>
  333400:	6b7a      	ldr	r2, [r7, #52]
  333402:	6b5b      	ldr	r3, [r3, #52]
  333404:	6812      	ldr	r2, [r2, #0]
  333406:	601a      	str	r2, [r3, #0]
  333408:	6c63      	ldr	r3, [r4, #68]
  33340a:	6b7a      	ldr	r2, [r7, #52]
  33340c:	6b5b      	ldr	r3, [r3, #52]
  33340e:	6852      	ldr	r2, [r2, #4]
  333410:	605a      	str	r2, [r3, #4]
  333412:	9902      	ldr	r1, [sp, #8]
  333414:	2900      	cmp	r1, #0
  333416:	d004      	beq.n	333422 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x1b2>
  333418:	6ca0      	ldr	r0, [r4, #72]
  33341a:	2800      	cmp	r0, #0
  33341c:	d001      	beq.n	333422 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x1b2>
  33341e:	f7a8 fe27 	bl	2dc070 <_ZN31CustomSceneNodeAnimatorSnapShot13GetBufferFromEPS_>
  333422:	b00f      	add	sp, #60
  333424:	bc3c      	pop	{r2, r3, r4, r5}
  333426:	4690      	mov	r8, r2
  333428:	4699      	mov	r9, r3
  33342a:	46a2      	mov	sl, r4
  33342c:	46ab      	mov	fp, r5
  33342e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  333430:	2b01      	cmp	r3, #1
  333432:	d028      	beq.n	333486 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x216>
  333434:	2b02      	cmp	r3, #2
  333436:	d02e      	beq.n	333496 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x226>
  333438:	2b03      	cmp	r3, #3
  33343a:	d018      	beq.n	33346e <_ZN20AnimatorTreeSelector10selectTreeEbb+0x1fe>
  33343c:	2b04      	cmp	r3, #4
  33343e:	d032      	beq.n	3334a6 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x236>
  333440:	2b05      	cmp	r3, #5
  333442:	d000      	beq.n	333446 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x1d6>
  333444:	e74e      	b.n	3332e4 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x74>
  333446:	69a3      	ldr	r3, [r4, #24]
  333448:	685a      	ldr	r2, [r3, #4]
  33344a:	6462      	str	r2, [r4, #68]
  33344c:	68da      	ldr	r2, [r3, #12]
  33344e:	6362      	str	r2, [r4, #52]
  333450:	695a      	ldr	r2, [r3, #20]
  333452:	6222      	str	r2, [r4, #32]
  333454:	69da      	ldr	r2, [r3, #28]
  333456:	63a2      	str	r2, [r4, #56]
  333458:	6bda      	ldr	r2, [r3, #60]
  33345a:	6262      	str	r2, [r4, #36]
  33345c:	6a5a      	ldr	r2, [r3, #36]
  33345e:	63e2      	str	r2, [r4, #60]
  333460:	6ada      	ldr	r2, [r3, #44]
  333462:	62a2      	str	r2, [r4, #40]
  333464:	6b5a      	ldr	r2, [r3, #52]
  333466:	62e2      	str	r2, [r4, #44]
  333468:	6c5b      	ldr	r3, [r3, #68]
  33346a:	64a3      	str	r3, [r4, #72]
  33346c:	e73a      	b.n	3332e4 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x74>
  33346e:	6923      	ldr	r3, [r4, #16]
  333470:	685a      	ldr	r2, [r3, #4]
  333472:	6462      	str	r2, [r4, #68]
  333474:	68da      	ldr	r2, [r3, #12]
  333476:	6362      	str	r2, [r4, #52]
  333478:	695a      	ldr	r2, [r3, #20]
  33347a:	6222      	str	r2, [r4, #32]
  33347c:	69da      	ldr	r2, [r3, #28]
  33347e:	6262      	str	r2, [r4, #36]
  333480:	6a5b      	ldr	r3, [r3, #36]
  333482:	64a3      	str	r3, [r4, #72]
  333484:	e72e      	b.n	3332e4 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x74>
  333486:	68a3      	ldr	r3, [r4, #8]
  333488:	685a      	ldr	r2, [r3, #4]
  33348a:	6462      	str	r2, [r4, #68]
  33348c:	68da      	ldr	r2, [r3, #12]
  33348e:	6222      	str	r2, [r4, #32]
  333490:	695b      	ldr	r3, [r3, #20]
  333492:	64a3      	str	r3, [r4, #72]
  333494:	e726      	b.n	3332e4 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x74>
  333496:	68e3      	ldr	r3, [r4, #12]
  333498:	685a      	ldr	r2, [r3, #4]
  33349a:	6362      	str	r2, [r4, #52]
  33349c:	68da      	ldr	r2, [r3, #12]
  33349e:	6222      	str	r2, [r4, #32]
  3334a0:	695b      	ldr	r3, [r3, #20]
  3334a2:	6263      	str	r3, [r4, #36]
  3334a4:	e71e      	b.n	3332e4 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x74>
  3334a6:	6963      	ldr	r3, [r4, #20]
  3334a8:	685a      	ldr	r2, [r3, #4]
  3334aa:	6362      	str	r2, [r4, #52]
  3334ac:	68da      	ldr	r2, [r3, #12]
  3334ae:	6222      	str	r2, [r4, #32]
  3334b0:	695a      	ldr	r2, [r3, #20]
  3334b2:	63a2      	str	r2, [r4, #56]
  3334b4:	6b5a      	ldr	r2, [r3, #52]
  3334b6:	6262      	str	r2, [r4, #36]
  3334b8:	69da      	ldr	r2, [r3, #28]
  3334ba:	63e2      	str	r2, [r4, #60]
  3334bc:	6a5a      	ldr	r2, [r3, #36]
  3334be:	62a2      	str	r2, [r4, #40]
  3334c0:	6adb      	ldr	r3, [r3, #44]
  3334c2:	62e3      	str	r3, [r4, #44]
  3334c4:	e70e      	b.n	3332e4 <_ZN20AnimatorTreeSelector10selectTreeEbb+0x74>
