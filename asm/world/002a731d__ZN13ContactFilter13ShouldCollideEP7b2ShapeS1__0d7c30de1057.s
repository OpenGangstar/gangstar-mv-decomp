/* _ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_
 * ContactFilter::ShouldCollide(b2Shape*, b2Shape*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48853
 * Address: 0x002a731d  Size: 0xb44
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ContactFilter; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48853
 * Status: analysis listing
 */

002a731c <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_>:
  2a731c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a731e:	465f      	mov	r7, fp
  2a7320:	4656      	mov	r6, sl
  2a7322:	464d      	mov	r5, r9
  2a7324:	4644      	mov	r4, r8
  2a7326:	b4f0      	push	{r4, r5, r6, r7}
  2a7328:	4fa0      	ldr	r7, [pc, #640]	(2a75ac <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x290>)
  2a732a:	8c4b      	ldrh	r3, [r1, #34]
  2a732c:	b0eb      	sub	sp, #428
  2a732e:	447f      	add	r7, pc
  2a7330:	1c0c      	adds	r4, r1, #0
  2a7332:	1c15      	adds	r5, r2, #0
  2a7334:	2b00      	cmp	r3, #0
  2a7336:	d107      	bne.n	2a7348 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x2c>
  2a7338:	2026      	movs	r0, #38
  2a733a:	5e0a      	ldrsh	r2, [r1, r0]
  2a733c:	2a00      	cmp	r2, #0
  2a733e:	d103      	bne.n	2a7348 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x2c>
  2a7340:	8c8a      	ldrh	r2, [r1, #36]
  2a7342:	2a00      	cmp	r2, #0
  2a7344:	d100      	bne.n	2a7348 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x2c>
  2a7346:	e0dd      	b.n	2a7504 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1e8>
  2a7348:	8c6a      	ldrh	r2, [r5, #34]
  2a734a:	2a00      	cmp	r2, #0
  2a734c:	d107      	bne.n	2a735e <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x42>
  2a734e:	2626      	movs	r6, #38
  2a7350:	5fa9      	ldrsh	r1, [r5, r6]
  2a7352:	2900      	cmp	r1, #0
  2a7354:	d103      	bne.n	2a735e <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x42>
  2a7356:	8ca9      	ldrh	r1, [r5, #36]
  2a7358:	2900      	cmp	r1, #0
  2a735a:	d100      	bne.n	2a735e <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x42>
  2a735c:	e0d2      	b.n	2a7504 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1e8>
  2a735e:	2b00      	cmp	r3, #0
  2a7360:	d11a      	bne.n	2a7398 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x7c>
  2a7362:	2126      	movs	r1, #38
  2a7364:	5e60      	ldrsh	r0, [r4, r1]
  2a7366:	2626      	movs	r6, #38
  2a7368:	5fa9      	ldrsh	r1, [r5, r6]
  2a736a:	4288      	cmp	r0, r1
  2a736c:	d020      	beq.n	2a73b0 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x94>
  2a736e:	8ca1      	ldrh	r1, [r4, #36]
  2a7370:	420a      	tst	r2, r1
  2a7372:	d11a      	bne.n	2a73aa <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x8e>
  2a7374:	4b8e      	ldr	r3, [pc, #568]	(2a75b0 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x294>)
  2a7376:	2626      	movs	r6, #38
  2a7378:	5fa2      	ldrsh	r2, [r4, r6]
  2a737a:	429a      	cmp	r2, r3
  2a737c:	d018      	beq.n	2a73b0 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x94>
  2a737e:	2026      	movs	r0, #38
  2a7380:	5e2a      	ldrsh	r2, [r5, r0]
  2a7382:	2600      	movs	r6, #0
  2a7384:	429a      	cmp	r2, r3
  2a7386:	d013      	beq.n	2a73b0 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x94>
  2a7388:	b06b      	add	sp, #428
  2a738a:	1c30      	adds	r0, r6, #0
  2a738c:	bc3c      	pop	{r2, r3, r4, r5}
  2a738e:	4690      	mov	r8, r2
  2a7390:	4699      	mov	r9, r3
  2a7392:	46a2      	mov	sl, r4
  2a7394:	46ab      	mov	fp, r5
  2a7396:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a7398:	2a00      	cmp	r2, #0
  2a739a:	d1e8      	bne.n	2a736e <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x52>
  2a739c:	2126      	movs	r1, #38
  2a739e:	5e60      	ldrsh	r0, [r4, r1]
  2a73a0:	2626      	movs	r6, #38
  2a73a2:	5fa9      	ldrsh	r1, [r5, r6]
  2a73a4:	4288      	cmp	r0, r1
  2a73a6:	d1e2      	bne.n	2a736e <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x52>
  2a73a8:	e002      	b.n	2a73b0 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x94>
  2a73aa:	8caa      	ldrh	r2, [r5, #36]
  2a73ac:	4213      	tst	r3, r2
  2a73ae:	d0e1      	beq.n	2a7374 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x58>
  2a73b0:	68e3      	ldr	r3, [r4, #12]
  2a73b2:	2290      	movs	r2, #144
  2a73b4:	589b      	ldr	r3, [r3, r2]
  2a73b6:	4698      	mov	r8, r3
  2a73b8:	2b00      	cmp	r3, #0
  2a73ba:	d100      	bne.n	2a73be <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xa2>
  2a73bc:	e0ae      	b.n	2a751c <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x200>
  2a73be:	68eb      	ldr	r3, [r5, #12]
  2a73c0:	589e      	ldr	r6, [r3, r2]
  2a73c2:	2e00      	cmp	r6, #0
  2a73c4:	d100      	bne.n	2a73c8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xac>
  2a73c6:	e0a9      	b.n	2a751c <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x200>
  2a73c8:	4641      	mov	r1, r8
  2a73ca:	6808      	ldr	r0, [r1, #0]
  2a73cc:	2800      	cmp	r0, #0
  2a73ce:	d100      	bne.n	2a73d2 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xb6>
  2a73d0:	e1e0      	b.n	2a7794 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x478>
  2a73d2:	6833      	ldr	r3, [r6, #0]
  2a73d4:	2b00      	cmp	r3, #0
  2a73d6:	d023      	beq.n	2a7420 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x104>
  2a73d8:	f7f6 fa32 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2a73dc:	2800      	cmp	r0, #0
  2a73de:	d000      	beq.n	2a73e2 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xc6>
  2a73e0:	e0a8      	b.n	2a7534 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x218>
  2a73e2:	6830      	ldr	r0, [r6, #0]
  2a73e4:	f7f6 fa2c 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2a73e8:	2800      	cmp	r0, #0
  2a73ea:	d000      	beq.n	2a73ee <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xd2>
  2a73ec:	e2ae      	b.n	2a794c <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x630>
  2a73ee:	4640      	mov	r0, r8
  2a73f0:	6800      	ldr	r0, [r0, #0]
  2a73f2:	6831      	ldr	r1, [r6, #0]
  2a73f4:	4681      	mov	r9, r0
  2a73f6:	468b      	mov	fp, r1
  2a73f8:	2224      	movs	r2, #36
  2a73fa:	4b6e      	ldr	r3, [pc, #440]	(2a75b4 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x298>)
  2a73fc:	4694      	mov	ip, r2
  2a73fe:	464a      	mov	r2, r9
  2a7400:	4462      	add	r2, ip
  2a7402:	58f9      	ldr	r1, [r7, r3]
  2a7404:	7812      	ldrb	r2, [r2, #0]
  2a7406:	4648      	mov	r0, r9
  2a7408:	5689      	ldrsb	r1, [r1, r2]
  2a740a:	2913      	cmp	r1, #19
  2a740c:	d100      	bne.n	2a7410 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xf4>
  2a740e:	e1ce      	b.n	2a77ae <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x492>
  2a7410:	58fa      	ldr	r2, [r7, r3]
  2a7412:	4659      	mov	r1, fp
  2a7414:	2324      	movs	r3, #36
  2a7416:	5ccb      	ldrb	r3, [r1, r3]
  2a7418:	56d3      	ldrsb	r3, [r2, r3]
  2a741a:	2b13      	cmp	r3, #19
  2a741c:	d100      	bne.n	2a7420 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x104>
  2a741e:	e2a3      	b.n	2a7968 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x64c>
  2a7420:	f7f6 fa0e 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2a7424:	2800      	cmp	r0, #0
  2a7426:	d100      	bne.n	2a742a <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x10e>
  2a7428:	e0b5      	b.n	2a7596 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x27a>
  2a742a:	4643      	mov	r3, r8
  2a742c:	6818      	ldr	r0, [r3, #0]
  2a742e:	4b62      	ldr	r3, [pc, #392]	(2a75b8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x29c>)
  2a7430:	5cc3      	ldrb	r3, [r0, r3]
  2a7432:	2b00      	cmp	r3, #0
  2a7434:	d000      	beq.n	2a7438 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x11c>
  2a7436:	e169      	b.n	2a770c <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x3f0>
  2a7438:	2300      	movs	r3, #0
  2a743a:	9308      	str	r3, [sp, #32]
  2a743c:	6802      	ldr	r2, [r0, #0]
  2a743e:	239c      	movs	r3, #156
  2a7440:	58d3      	ldr	r3, [r2, r3]
  2a7442:	4798      	blx	r3
  2a7444:	6882      	ldr	r2, [r0, #8]
  2a7446:	9206      	str	r2, [sp, #24]
  2a7448:	6940      	ldr	r0, [r0, #20]
  2a744a:	9009      	str	r0, [sp, #36]
  2a744c:	6830      	ldr	r0, [r6, #0]
  2a744e:	2800      	cmp	r0, #0
  2a7450:	d100      	bne.n	2a7454 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x138>
  2a7452:	e0a5      	b.n	2a75a0 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x284>
  2a7454:	f7f6 f9f4 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2a7458:	2800      	cmp	r0, #0
  2a745a:	d100      	bne.n	2a745e <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x142>
  2a745c:	e09e      	b.n	2a759c <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x280>
  2a745e:	6830      	ldr	r0, [r6, #0]
  2a7460:	4b55      	ldr	r3, [pc, #340]	(2a75b8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x29c>)
  2a7462:	5cc3      	ldrb	r3, [r0, r3]
  2a7464:	2b00      	cmp	r3, #0
  2a7466:	d000      	beq.n	2a746a <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x14e>
  2a7468:	e14d      	b.n	2a7706 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x3ea>
  2a746a:	6802      	ldr	r2, [r0, #0]
  2a746c:	239c      	movs	r3, #156
  2a746e:	58d3      	ldr	r3, [r2, r3]
  2a7470:	4798      	blx	r3
  2a7472:	6881      	ldr	r1, [r0, #8]
  2a7474:	9107      	str	r1, [sp, #28]
  2a7476:	6940      	ldr	r0, [r0, #20]
  2a7478:	9005      	str	r0, [sp, #20]
  2a747a:	9905      	ldr	r1, [sp, #20]
  2a747c:	9806      	ldr	r0, [sp, #24]
  2a747e:	f7d7 ebb0 	blx	27ebe0 <_stack+0x1febe0>
  2a7482:	2100      	movs	r1, #0
  2a7484:	468b      	mov	fp, r1
  2a7486:	2800      	cmp	r0, #0
  2a7488:	d00c      	beq.n	2a74a4 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x188>
  2a748a:	2200      	movs	r2, #0
  2a748c:	9809      	ldr	r0, [sp, #36]
  2a748e:	9907      	ldr	r1, [sp, #28]
  2a7490:	4693      	mov	fp, r2
  2a7492:	f7d7 e9d2 	blx	27e838 <_stack+0x1fe838>
  2a7496:	2800      	cmp	r0, #0
  2a7498:	d000      	beq.n	2a749c <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x180>
  2a749a:	e11d      	b.n	2a76d8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x3bc>
  2a749c:	4658      	mov	r0, fp
  2a749e:	0603      	lsls	r3, r0, #24
  2a74a0:	0e1b      	lsrs	r3, r3, #24
  2a74a2:	469b      	mov	fp, r3
  2a74a4:	4b45      	ldr	r3, [pc, #276]	(2a75bc <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x2a0>)
  2a74a6:	58fb      	ldr	r3, [r7, r3]
  2a74a8:	681b      	ldr	r3, [r3, #0]
  2a74aa:	469a      	mov	sl, r3
  2a74ac:	2b00      	cmp	r3, #0
  2a74ae:	d003      	beq.n	2a74b8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x19c>
  2a74b0:	685b      	ldr	r3, [r3, #4]
  2a74b2:	4651      	mov	r1, sl
  2a74b4:	3301      	adds	r3, #1
  2a74b6:	604b      	str	r3, [r1, #4]
  2a74b8:	2328      	movs	r3, #40
  2a74ba:	5ce3      	ldrb	r3, [r4, r3]
  2a74bc:	2b00      	cmp	r3, #0
  2a74be:	d02f      	beq.n	2a7520 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x204>
  2a74c0:	4640      	mov	r0, r8
  2a74c2:	6802      	ldr	r2, [r0, #0]
  2a74c4:	2a00      	cmp	r2, #0
  2a74c6:	d02b      	beq.n	2a7520 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x204>
  2a74c8:	6863      	ldr	r3, [r4, #4]
  2a74ca:	2b00      	cmp	r3, #0
  2a74cc:	d11e      	bne.n	2a750c <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1f0>
  2a74ce:	4641      	mov	r1, r8
  2a74d0:	680b      	ldr	r3, [r1, #0]
  2a74d2:	2b00      	cmp	r3, #0
  2a74d4:	d076      	beq.n	2a75c4 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x2a8>
  2a74d6:	6833      	ldr	r3, [r6, #0]
  2a74d8:	2b00      	cmp	r3, #0
  2a74da:	d073      	beq.n	2a75c4 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x2a8>
  2a74dc:	465e      	mov	r6, fp
  2a74de:	2e00      	cmp	r6, #0
  2a74e0:	d012      	beq.n	2a7508 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1ec>
  2a74e2:	9808      	ldr	r0, [sp, #32]
  2a74e4:	2601      	movs	r6, #1
  2a74e6:	2800      	cmp	r0, #0
  2a74e8:	d10e      	bne.n	2a7508 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1ec>
  2a74ea:	4651      	mov	r1, sl
  2a74ec:	2900      	cmp	r1, #0
  2a74ee:	d100      	bne.n	2a74f2 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1d6>
  2a74f0:	e74a      	b.n	2a7388 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x6c>
  2a74f2:	4650      	mov	r0, sl
  2a74f4:	f7da fdfa 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2a74f8:	e746      	b.n	2a7388 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x6c>
  2a74fa:	4b31      	ldr	r3, [pc, #196]	(2a75c0 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x2a4>)
  2a74fc:	4650      	mov	r0, sl
  2a74fe:	58c3      	ldr	r3, [r0, r3]
  2a7500:	0699      	lsls	r1, r3, #26
  2a7502:	d535      	bpl.n	2a7570 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x254>
  2a7504:	2600      	movs	r6, #0
  2a7506:	e73f      	b.n	2a7388 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x6c>
  2a7508:	2600      	movs	r6, #0
  2a750a:	e7ee      	b.n	2a74ea <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1ce>
  2a750c:	2328      	movs	r3, #40
  2a750e:	5ceb      	ldrb	r3, [r5, r3]
  2a7510:	2b00      	cmp	r3, #0
  2a7512:	d0e3      	beq.n	2a74dc <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1c0>
  2a7514:	686b      	ldr	r3, [r5, #4]
  2a7516:	2b00      	cmp	r3, #0
  2a7518:	d1e0      	bne.n	2a74dc <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1c0>
  2a751a:	e7d8      	b.n	2a74ce <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1b2>
  2a751c:	2601      	movs	r6, #1
  2a751e:	e733      	b.n	2a7388 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x6c>
  2a7520:	2228      	movs	r2, #40
  2a7522:	5caa      	ldrb	r2, [r5, r2]
  2a7524:	2a00      	cmp	r2, #0
  2a7526:	d0d2      	beq.n	2a74ce <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1b2>
  2a7528:	6832      	ldr	r2, [r6, #0]
  2a752a:	2a00      	cmp	r2, #0
  2a752c:	d0cf      	beq.n	2a74ce <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1b2>
  2a752e:	2b00      	cmp	r3, #0
  2a7530:	d0f0      	beq.n	2a7514 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1f8>
  2a7532:	e7c9      	b.n	2a74c8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1ac>
  2a7534:	6830      	ldr	r0, [r6, #0]
  2a7536:	f7f6 f91d 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2a753a:	2800      	cmp	r0, #0
  2a753c:	d100      	bne.n	2a7540 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x224>
  2a753e:	e750      	b.n	2a73e2 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xc6>
  2a7540:	4642      	mov	r2, r8
  2a7542:	6812      	ldr	r2, [r2, #0]
  2a7544:	6833      	ldr	r3, [r6, #0]
  2a7546:	4691      	mov	r9, r2
  2a7548:	4692      	mov	sl, r2
  2a754a:	469b      	mov	fp, r3
  2a754c:	9305      	str	r3, [sp, #20]
  2a754e:	9905      	ldr	r1, [sp, #20]
  2a7550:	2900      	cmp	r1, #0
  2a7552:	d100      	bne.n	2a7556 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x23a>
  2a7554:	e750      	b.n	2a73f8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xdc>
  2a7556:	4652      	mov	r2, sl
  2a7558:	2a00      	cmp	r2, #0
  2a755a:	d100      	bne.n	2a755e <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x242>
  2a755c:	e74c      	b.n	2a73f8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xdc>
  2a755e:	6812      	ldr	r2, [r2, #0]
  2a7560:	2386      	movs	r3, #134
  2a7562:	005b      	lsls	r3, r3, #1
  2a7564:	58d3      	ldr	r3, [r2, r3]
  2a7566:	4650      	mov	r0, sl
  2a7568:	4798      	blx	r3
  2a756a:	9b05      	ldr	r3, [sp, #20]
  2a756c:	4298      	cmp	r0, r3
  2a756e:	d0c4      	beq.n	2a74fa <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1de>
  2a7570:	9a05      	ldr	r2, [sp, #20]
  2a7572:	23d1      	movs	r3, #209
  2a7574:	009b      	lsls	r3, r3, #2
  2a7576:	58d3      	ldr	r3, [r2, r3]
  2a7578:	2b00      	cmp	r3, #0
  2a757a:	d006      	beq.n	2a758a <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x26e>
  2a757c:	9a05      	ldr	r2, [sp, #20]
  2a757e:	23a0      	movs	r3, #160
  2a7580:	009b      	lsls	r3, r3, #2
  2a7582:	58d3      	ldr	r3, [r2, r3]
  2a7584:	2b00      	cmp	r3, #0
  2a7586:	d100      	bne.n	2a758a <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x26e>
  2a7588:	e201      	b.n	2a798e <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x672>
  2a758a:	4643      	mov	r3, r8
  2a758c:	681b      	ldr	r3, [r3, #0]
  2a758e:	6830      	ldr	r0, [r6, #0]
  2a7590:	4699      	mov	r9, r3
  2a7592:	4683      	mov	fp, r0
  2a7594:	e730      	b.n	2a73f8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xdc>
  2a7596:	4642      	mov	r2, r8
  2a7598:	6810      	ldr	r0, [r2, #0]
  2a759a:	e74d      	b.n	2a7438 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x11c>
  2a759c:	6830      	ldr	r0, [r6, #0]
  2a759e:	e764      	b.n	2a746a <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x14e>
  2a75a0:	6872      	ldr	r2, [r6, #4]
  2a75a2:	9207      	str	r2, [sp, #28]
  2a75a4:	68b3      	ldr	r3, [r6, #8]
  2a75a6:	9305      	str	r3, [sp, #20]
  2a75a8:	e767      	b.n	2a747a <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x15e>
  2a75aa:	46c0      	nop			(mov r8, r8)
  2a75ac:	003cc856 	.word	0x003cc856
  2a75b0:	000003e7 	.word	0x000003e7
  2a75b4:	000005a4 	.word	0x000005a4
  2a75b8:	0000045c 	.word	0x0000045c
  2a75bc:	00000b24 	.word	0x00000b24
  2a75c0:	00000584 	.word	0x00000584
  2a75c4:	2280      	movs	r2, #128
  2a75c6:	0052      	lsls	r2, r2, #1
  2a75c8:	446a      	add	r2, sp
  2a75ca:	4691      	mov	r9, r2
  2a75cc:	6823      	ldr	r3, [r4, #0]
  2a75ce:	68e2      	ldr	r2, [r4, #12]
  2a75d0:	4649      	mov	r1, r9
  2a75d2:	689b      	ldr	r3, [r3, #8]
  2a75d4:	3204      	adds	r2, #4
  2a75d6:	1c20      	adds	r0, r4, #0
  2a75d8:	4798      	blx	r3
  2a75da:	9840      	ldr	r0, [sp, #256]
  2a75dc:	49d4      	ldr	r1, [pc, #848]	(2a7930 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x614>)
  2a75de:	f7d7 edd6 	blx	27f18c <_stack+0x1ff18c>
  2a75e2:	49d4      	ldr	r1, [pc, #848]	(2a7934 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x618>)
  2a75e4:	f7d7 e95e 	blx	27e8a4 <_stack+0x1fe8a4>
  2a75e8:	464b      	mov	r3, r9
  2a75ea:	9013      	str	r0, [sp, #76]
  2a75ec:	49d0      	ldr	r1, [pc, #832]	(2a7930 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x614>)
  2a75ee:	6858      	ldr	r0, [r3, #4]
  2a75f0:	f7d7 edcc 	blx	27f18c <_stack+0x1ff18c>
  2a75f4:	49cf      	ldr	r1, [pc, #828]	(2a7934 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x618>)
  2a75f6:	f7d7 e956 	blx	27e8a4 <_stack+0x1fe8a4>
  2a75fa:	4649      	mov	r1, r9
  2a75fc:	9012      	str	r0, [sp, #72]
  2a75fe:	6888      	ldr	r0, [r1, #8]
  2a7600:	49cb      	ldr	r1, [pc, #812]	(2a7930 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x614>)
  2a7602:	f7d7 edc4 	blx	27f18c <_stack+0x1ff18c>
  2a7606:	49cb      	ldr	r1, [pc, #812]	(2a7934 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x618>)
  2a7608:	f7d7 ece8 	blx	27efdc <_stack+0x1fefdc>
  2a760c:	464a      	mov	r2, r9
  2a760e:	9011      	str	r0, [sp, #68]
  2a7610:	49c7      	ldr	r1, [pc, #796]	(2a7930 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x614>)
  2a7612:	68d0      	ldr	r0, [r2, #12]
  2a7614:	f7d7 edba 	blx	27f18c <_stack+0x1ff18c>
  2a7618:	49c6      	ldr	r1, [pc, #792]	(2a7934 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x618>)
  2a761a:	f7d7 ece0 	blx	27efdc <_stack+0x1fefdc>
  2a761e:	9010      	str	r0, [sp, #64]
  2a7620:	682b      	ldr	r3, [r5, #0]
  2a7622:	68ea      	ldr	r2, [r5, #12]
  2a7624:	4649      	mov	r1, r9
  2a7626:	689b      	ldr	r3, [r3, #8]
  2a7628:	3204      	adds	r2, #4
  2a762a:	1c28      	adds	r0, r5, #0
  2a762c:	4798      	blx	r3
  2a762e:	49c0      	ldr	r1, [pc, #768]	(2a7930 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x614>)
  2a7630:	9840      	ldr	r0, [sp, #256]
  2a7632:	f7d7 edac 	blx	27f18c <_stack+0x1ff18c>
  2a7636:	49bf      	ldr	r1, [pc, #764]	(2a7934 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x618>)
  2a7638:	f7d7 e934 	blx	27e8a4 <_stack+0x1fe8a4>
  2a763c:	464b      	mov	r3, r9
  2a763e:	900f      	str	r0, [sp, #60]
  2a7640:	49bb      	ldr	r1, [pc, #748]	(2a7930 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x614>)
  2a7642:	6858      	ldr	r0, [r3, #4]
  2a7644:	f7d7 eda2 	blx	27f18c <_stack+0x1ff18c>
  2a7648:	49ba      	ldr	r1, [pc, #744]	(2a7934 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x618>)
  2a764a:	f7d7 e92c 	blx	27e8a4 <_stack+0x1fe8a4>
  2a764e:	4649      	mov	r1, r9
  2a7650:	900e      	str	r0, [sp, #56]
  2a7652:	6888      	ldr	r0, [r1, #8]
  2a7654:	49b6      	ldr	r1, [pc, #728]	(2a7930 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x614>)
  2a7656:	f7d7 ed9a 	blx	27f18c <_stack+0x1ff18c>
  2a765a:	49b6      	ldr	r1, [pc, #728]	(2a7934 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x618>)
  2a765c:	f7d7 ecbe 	blx	27efdc <_stack+0x1fefdc>
  2a7660:	464a      	mov	r2, r9
  2a7662:	900d      	str	r0, [sp, #52]
  2a7664:	49b2      	ldr	r1, [pc, #712]	(2a7930 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x614>)
  2a7666:	68d0      	ldr	r0, [r2, #12]
  2a7668:	f7d7 ed90 	blx	27f18c <_stack+0x1ff18c>
  2a766c:	49b1      	ldr	r1, [pc, #708]	(2a7934 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x618>)
  2a766e:	f7d7 ecb6 	blx	27efdc <_stack+0x1fefdc>
  2a7672:	4643      	mov	r3, r8
  2a7674:	4681      	mov	r9, r0
  2a7676:	6818      	ldr	r0, [r3, #0]
  2a7678:	2800      	cmp	r0, #0
  2a767a:	d04a      	beq.n	2a7712 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x3f6>
  2a767c:	f7f6 f87a 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2a7680:	2800      	cmp	r0, #0
  2a7682:	d100      	bne.n	2a7686 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x36a>
  2a7684:	e090      	b.n	2a77a8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x48c>
  2a7686:	4643      	mov	r3, r8
  2a7688:	6818      	ldr	r0, [r3, #0]
  2a768a:	4bab      	ldr	r3, [pc, #684]	(2a7938 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x61c>)
  2a768c:	58fa      	ldr	r2, [r7, r3]
  2a768e:	2324      	movs	r3, #36
  2a7690:	5cc3      	ldrb	r3, [r0, r3]
  2a7692:	56d3      	ldrsb	r3, [r2, r3]
  2a7694:	2b05      	cmp	r3, #5
  2a7696:	d100      	bne.n	2a769a <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x37e>
  2a7698:	e2aa      	b.n	2a7bf0 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x8d4>
  2a769a:	2200      	movs	r2, #0
  2a769c:	920c      	str	r2, [sp, #48]
  2a769e:	f7f6 f869 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2a76a2:	2800      	cmp	r0, #0
  2a76a4:	d009      	beq.n	2a76ba <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x39e>
  2a76a6:	4ba4      	ldr	r3, [pc, #656]	(2a7938 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x61c>)
  2a76a8:	58fa      	ldr	r2, [r7, r3]
  2a76aa:	4643      	mov	r3, r8
  2a76ac:	6819      	ldr	r1, [r3, #0]
  2a76ae:	2324      	movs	r3, #36
  2a76b0:	5ccb      	ldrb	r3, [r1, r3]
  2a76b2:	56d3      	ldrsb	r3, [r2, r3]
  2a76b4:	2b06      	cmp	r3, #6
  2a76b6:	d100      	bne.n	2a76ba <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x39e>
  2a76b8:	e18a      	b.n	2a79d0 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x6b4>
  2a76ba:	2000      	movs	r0, #0
  2a76bc:	9014      	str	r0, [sp, #80]
  2a76be:	499f      	ldr	r1, [pc, #636]	(2a793c <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x620>)
  2a76c0:	587b      	ldr	r3, [r7, r1]
  2a76c2:	910a      	str	r1, [sp, #40]
  2a76c4:	681a      	ldr	r2, [r3, #0]
  2a76c6:	6810      	ldr	r0, [r2, #0]
  2a76c8:	4290      	cmp	r0, r2
  2a76ca:	d100      	bne.n	2a76ce <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x3b2>
  2a76cc:	e079      	b.n	2a77c2 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x4a6>
  2a76ce:	6883      	ldr	r3, [r0, #8]
  2a76d0:	42ab      	cmp	r3, r5
  2a76d2:	d004      	beq.n	2a76de <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x3c2>
  2a76d4:	6800      	ldr	r0, [r0, #0]
  2a76d6:	e7f7      	b.n	2a76c8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x3ac>
  2a76d8:	2301      	movs	r3, #1
  2a76da:	469b      	mov	fp, r3
  2a76dc:	e6de      	b.n	2a749c <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x180>
  2a76de:	68c3      	ldr	r3, [r0, #12]
  2a76e0:	42a3      	cmp	r3, r4
  2a76e2:	d1f7      	bne.n	2a76d4 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x3b8>
  2a76e4:	3008      	adds	r0, #8
  2a76e6:	f7ff fc6d 	bl	2a6fc4 <_ZN21ManagedBroadPhasePair15isIntersectingZEv>
  2a76ea:	2800      	cmp	r0, #0
  2a76ec:	d100      	bne.n	2a76f0 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x3d4>
  2a76ee:	e70b      	b.n	2a7508 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1ec>
  2a76f0:	9a0c      	ldr	r2, [sp, #48]
  2a76f2:	2a00      	cmp	r2, #0
  2a76f4:	d000      	beq.n	2a76f8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x3dc>
  2a76f6:	e707      	b.n	2a7508 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1ec>
  2a76f8:	9e14      	ldr	r6, [sp, #80]
  2a76fa:	2301      	movs	r3, #1
  2a76fc:	4073      	eors	r3, r6
  2a76fe:	061b      	lsls	r3, r3, #24
  2a7700:	0e1b      	lsrs	r3, r3, #24
  2a7702:	469b      	mov	fp, r3
  2a7704:	e6ea      	b.n	2a74dc <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1c0>
  2a7706:	2301      	movs	r3, #1
  2a7708:	9308      	str	r3, [sp, #32]
  2a770a:	e6ae      	b.n	2a746a <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x14e>
  2a770c:	2101      	movs	r1, #1
  2a770e:	9108      	str	r1, [sp, #32]
  2a7710:	e694      	b.n	2a743c <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x120>
  2a7712:	6830      	ldr	r0, [r6, #0]
  2a7714:	f7f6 f82e 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2a7718:	2800      	cmp	r0, #0
  2a771a:	d100      	bne.n	2a771e <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x402>
  2a771c:	e16a      	b.n	2a79f4 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x6d8>
  2a771e:	4b86      	ldr	r3, [pc, #536]	(2a7938 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x61c>)
  2a7720:	6830      	ldr	r0, [r6, #0]
  2a7722:	58fa      	ldr	r2, [r7, r3]
  2a7724:	2324      	movs	r3, #36
  2a7726:	5cc3      	ldrb	r3, [r0, r3]
  2a7728:	56d3      	ldrsb	r3, [r2, r3]
  2a772a:	2b05      	cmp	r3, #5
  2a772c:	d100      	bne.n	2a7730 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x414>
  2a772e:	e329      	b.n	2a7d84 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xa68>
  2a7730:	2100      	movs	r1, #0
  2a7732:	9114      	str	r1, [sp, #80]
  2a7734:	f7f6 f81e 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2a7738:	2800      	cmp	r0, #0
  2a773a:	d008      	beq.n	2a774e <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x432>
  2a773c:	4b7e      	ldr	r3, [pc, #504]	(2a7938 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x61c>)
  2a773e:	6831      	ldr	r1, [r6, #0]
  2a7740:	58fa      	ldr	r2, [r7, r3]
  2a7742:	2324      	movs	r3, #36
  2a7744:	5ccb      	ldrb	r3, [r1, r3]
  2a7746:	56d3      	ldrsb	r3, [r2, r3]
  2a7748:	2b06      	cmp	r3, #6
  2a774a:	d100      	bne.n	2a774e <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x432>
  2a774c:	e264      	b.n	2a7c18 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x8fc>
  2a774e:	2100      	movs	r1, #0
  2a7750:	9115      	str	r1, [sp, #84]
  2a7752:	4a7a      	ldr	r2, [pc, #488]	(2a793c <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x620>)
  2a7754:	58bb      	ldr	r3, [r7, r2]
  2a7756:	920a      	str	r2, [sp, #40]
  2a7758:	681a      	ldr	r2, [r3, #0]
  2a775a:	6810      	ldr	r0, [r2, #0]
  2a775c:	4290      	cmp	r0, r2
  2a775e:	d100      	bne.n	2a7762 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x446>
  2a7760:	e14a      	b.n	2a79f8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x6dc>
  2a7762:	6883      	ldr	r3, [r0, #8]
  2a7764:	42a3      	cmp	r3, r4
  2a7766:	d001      	beq.n	2a776c <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x450>
  2a7768:	6800      	ldr	r0, [r0, #0]
  2a776a:	e7f7      	b.n	2a775c <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x440>
  2a776c:	68c3      	ldr	r3, [r0, #12]
  2a776e:	42ab      	cmp	r3, r5
  2a7770:	d1fa      	bne.n	2a7768 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x44c>
  2a7772:	3008      	adds	r0, #8
  2a7774:	f7ff fc26 	bl	2a6fc4 <_ZN21ManagedBroadPhasePair15isIntersectingZEv>
  2a7778:	2800      	cmp	r0, #0
  2a777a:	d100      	bne.n	2a777e <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x462>
  2a777c:	e6c4      	b.n	2a7508 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1ec>
  2a777e:	9b14      	ldr	r3, [sp, #80]
  2a7780:	2b00      	cmp	r3, #0
  2a7782:	d000      	beq.n	2a7786 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x46a>
  2a7784:	e6c0      	b.n	2a7508 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1ec>
  2a7786:	9e15      	ldr	r6, [sp, #84]
  2a7788:	2301      	movs	r3, #1
  2a778a:	4073      	eors	r3, r6
  2a778c:	061b      	lsls	r3, r3, #24
  2a778e:	0e1b      	lsrs	r3, r3, #24
  2a7790:	469b      	mov	fp, r3
  2a7792:	e6a3      	b.n	2a74dc <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1c0>
  2a7794:	4643      	mov	r3, r8
  2a7796:	685b      	ldr	r3, [r3, #4]
  2a7798:	6830      	ldr	r0, [r6, #0]
  2a779a:	4641      	mov	r1, r8
  2a779c:	9306      	str	r3, [sp, #24]
  2a779e:	6889      	ldr	r1, [r1, #8]
  2a77a0:	2200      	movs	r2, #0
  2a77a2:	9208      	str	r2, [sp, #32]
  2a77a4:	9109      	str	r1, [sp, #36]
  2a77a6:	e652      	b.n	2a744e <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x132>
  2a77a8:	4641      	mov	r1, r8
  2a77aa:	6808      	ldr	r0, [r1, #0]
  2a77ac:	e775      	b.n	2a769a <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x37e>
  2a77ae:	4649      	mov	r1, r9
  2a77b0:	6b4a      	ldr	r2, [r1, #52]
  2a77b2:	2a00      	cmp	r2, #0
  2a77b4:	d100      	bne.n	2a77b8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x49c>
  2a77b6:	e62b      	b.n	2a7410 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xf4>
  2a77b8:	455a      	cmp	r2, fp
  2a77ba:	d000      	beq.n	2a77be <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x4a2>
  2a77bc:	e628      	b.n	2a7410 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xf4>
  2a77be:	2600      	movs	r6, #0
  2a77c0:	e5e2      	b.n	2a7388 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x6c>
  2a77c2:	980e      	ldr	r0, [sp, #56]
  2a77c4:	ae2e      	add	r6, sp, #184
  2a77c6:	9b0f      	ldr	r3, [sp, #60]
  2a77c8:	6070      	str	r0, [r6, #4]
  2a77ca:	9907      	ldr	r1, [sp, #28]
  2a77cc:	932e      	str	r3, [sp, #184]
  2a77ce:	464b      	mov	r3, r9
  2a77d0:	60b1      	str	r1, [r6, #8]
  2a77d2:	9a0d      	ldr	r2, [sp, #52]
  2a77d4:	6133      	str	r3, [r6, #16]
  2a77d6:	a928      	add	r1, sp, #160
  2a77d8:	60f2      	str	r2, [r6, #12]
  2a77da:	9805      	ldr	r0, [sp, #20]
  2a77dc:	4689      	mov	r9, r1
  2a77de:	6170      	str	r0, [r6, #20]
  2a77e0:	9b12      	ldr	r3, [sp, #72]
  2a77e2:	9a13      	ldr	r2, [sp, #76]
  2a77e4:	604b      	str	r3, [r1, #4]
  2a77e6:	9806      	ldr	r0, [sp, #24]
  2a77e8:	9228      	str	r2, [sp, #160]
  2a77ea:	6088      	str	r0, [r1, #8]
  2a77ec:	9a11      	ldr	r2, [sp, #68]
  2a77ee:	60ca      	str	r2, [r1, #12]
  2a77f0:	9b10      	ldr	r3, [sp, #64]
  2a77f2:	2200      	movs	r2, #0
  2a77f4:	610b      	str	r3, [r1, #16]
  2a77f6:	9809      	ldr	r0, [sp, #36]
  2a77f8:	6148      	str	r0, [r1, #20]
  2a77fa:	4669      	mov	r1, sp
  2a77fc:	760a      	strb	r2, [r1, #24]
  2a77fe:	9807      	ldr	r0, [sp, #28]
  2a7800:	494f      	ldr	r1, [pc, #316]	(2a7940 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x624>)
  2a7802:	f7d6 eebe 	blx	27e580 <_stack+0x1fe580>
  2a7806:	2800      	cmp	r0, #0
  2a7808:	d002      	beq.n	2a7810 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x4f4>
  2a780a:	2101      	movs	r1, #1
  2a780c:	4668      	mov	r0, sp
  2a780e:	7601      	strb	r1, [r0, #24]
  2a7810:	466a      	mov	r2, sp
  2a7812:	7e12      	ldrb	r2, [r2, #24]
  2a7814:	0613      	lsls	r3, r2, #24
  2a7816:	0e1b      	lsrs	r3, r3, #24
  2a7818:	9306      	str	r3, [sp, #24]
  2a781a:	9806      	ldr	r0, [sp, #24]
  2a781c:	2300      	movs	r3, #0
  2a781e:	2800      	cmp	r0, #0
  2a7820:	d111      	bne.n	2a7846 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x52a>
  2a7822:	4669      	mov	r1, sp
  2a7824:	2200      	movs	r2, #0
  2a7826:	770a      	strb	r2, [r1, #28]
  2a7828:	9805      	ldr	r0, [sp, #20]
  2a782a:	4946      	ldr	r1, [pc, #280]	(2a7944 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x628>)
  2a782c:	f7d6 eea8 	blx	27e580 <_stack+0x1fe580>
  2a7830:	2800      	cmp	r0, #0
  2a7832:	d002      	beq.n	2a783a <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x51e>
  2a7834:	2001      	movs	r0, #1
  2a7836:	466b      	mov	r3, sp
  2a7838:	7718      	strb	r0, [r3, #28]
  2a783a:	4669      	mov	r1, sp
  2a783c:	7f09      	ldrb	r1, [r1, #28]
  2a783e:	2301      	movs	r3, #1
  2a7840:	404b      	eors	r3, r1
  2a7842:	061b      	lsls	r3, r3, #24
  2a7844:	0e1b      	lsrs	r3, r3, #24
  2a7846:	466a      	mov	r2, sp
  2a7848:	3264      	adds	r2, #100
  2a784a:	9205      	str	r2, [sp, #20]
  2a784c:	9a06      	ldr	r2, [sp, #24]
  2a784e:	4648      	mov	r0, r9
  2a7850:	4659      	mov	r1, fp
  2a7852:	9000      	str	r0, [sp, #0]
  2a7854:	9101      	str	r1, [sp, #4]
  2a7856:	9302      	str	r3, [sp, #8]
  2a7858:	9203      	str	r2, [sp, #12]
  2a785a:	1c23      	adds	r3, r4, #0
  2a785c:	1c32      	adds	r2, r6, #0
  2a785e:	9805      	ldr	r0, [sp, #20]
  2a7860:	1c29      	adds	r1, r5, #0
  2a7862:	f7fb fc5f 	bl	2a3124 <_ZN21ManagedBroadPhasePairC1EP7b2ShapeN6glitch4core8aabbox3dIfEES1_S5_bbb>
  2a7866:	68ea      	ldr	r2, [r5, #12]
  2a7868:	2390      	movs	r3, #144
  2a786a:	58d3      	ldr	r3, [r2, r3]
  2a786c:	699a      	ldr	r2, [r3, #24]
  2a786e:	2300      	movs	r3, #0
  2a7870:	1c56      	adds	r6, r2, #1
  2a7872:	d005      	beq.n	2a7880 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x564>
  2a7874:	4650      	mov	r0, sl
  2a7876:	6f03      	ldr	r3, [r0, #112]
  2a7878:	435a      	muls	r2, r3
  2a787a:	6883      	ldr	r3, [r0, #8]
  2a787c:	189a      	adds	r2, r3, r2
  2a787e:	6ad3      	ldr	r3, [r2, #44]
  2a7880:	9905      	ldr	r1, [sp, #20]
  2a7882:	223a      	movs	r2, #58
  2a7884:	5c8a      	ldrb	r2, [r1, r2]
  2a7886:	2a00      	cmp	r2, #0
  2a7888:	d000      	beq.n	2a788c <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x570>
  2a788a:	e07d      	b.n	2a7988 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x66c>
  2a788c:	2b00      	cmp	r3, #0
  2a788e:	d003      	beq.n	2a7898 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x57c>
  2a7890:	2200      	movs	r2, #0
  2a7892:	5e9b      	ldrsh	r3, [r3, r2]
  2a7894:	2b0a      	cmp	r3, #10
  2a7896:	d027      	beq.n	2a78e8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x5cc>
  2a7898:	4643      	mov	r3, r8
  2a789a:	6819      	ldr	r1, [r3, #0]
  2a789c:	ac53      	add	r4, sp, #332
  2a789e:	1c20      	adds	r0, r4, #0
  2a78a0:	680b      	ldr	r3, [r1, #0]
  2a78a2:	6ddb      	ldr	r3, [r3, #92]
  2a78a4:	4798      	blx	r3
  2a78a6:	1c21      	adds	r1, r4, #0
  2a78a8:	9805      	ldr	r0, [sp, #20]
  2a78aa:	f7ff f961 	bl	2a6b70 <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE>
  2a78ae:	4641      	mov	r1, r8
  2a78b0:	1c06      	adds	r6, r0, #0
  2a78b2:	6808      	ldr	r0, [r1, #0]
  2a78b4:	f7f5 ff5e 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2a78b8:	2800      	cmp	r0, #0
  2a78ba:	d000      	beq.n	2a78be <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x5a2>
  2a78bc:	e1a9      	b.n	2a7c12 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x8f6>
  2a78be:	4a22      	ldr	r2, [pc, #136]	(2a7948 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x62c>)
  2a78c0:	4693      	mov	fp, r2
  2a78c2:	9805      	ldr	r0, [sp, #20]
  2a78c4:	2539      	movs	r5, #57
  2a78c6:	5d43      	ldrb	r3, [r0, r5]
  2a78c8:	2b00      	cmp	r3, #0
  2a78ca:	d000      	beq.n	2a78ce <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x5b2>
  2a78cc:	e148      	b.n	2a7b60 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x844>
  2a78ce:	4641      	mov	r1, r8
  2a78d0:	6809      	ldr	r1, [r1, #0]
  2a78d2:	4689      	mov	r9, r1
  2a78d4:	4648      	mov	r0, r9
  2a78d6:	6983      	ldr	r3, [r0, #24]
  2a78d8:	9905      	ldr	r1, [sp, #20]
  2a78da:	6908      	ldr	r0, [r1, #16]
  2a78dc:	6919      	ldr	r1, [r3, #16]
  2a78de:	f7d7 e980 	blx	27ebe0 <_stack+0x1febe0>
  2a78e2:	2800      	cmp	r0, #0
  2a78e4:	d000      	beq.n	2a78e8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x5cc>
  2a78e6:	e1af      	b.n	2a7c48 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x92c>
  2a78e8:	9805      	ldr	r0, [sp, #20]
  2a78ea:	f7ff fb6b 	bl	2a6fc4 <_ZN21ManagedBroadPhasePair15isIntersectingZEv>
  2a78ee:	9e05      	ldr	r6, [sp, #20]
  2a78f0:	2438      	movs	r4, #56
  2a78f2:	aa68      	add	r2, sp, #416
  2a78f4:	5530      	strb	r0, [r6, r4]
  2a78f6:	980a      	ldr	r0, [sp, #40]
  2a78f8:	583b      	ldr	r3, [r7, r0]
  2a78fa:	a816      	add	r0, sp, #88
  2a78fc:	6819      	ldr	r1, [r3, #0]
  2a78fe:	1c33      	adds	r3, r6, #0
  2a7900:	9168      	str	r1, [sp, #416]
  2a7902:	f7fd fb87 	bl	2a5014 <_ZNSt4listI21ManagedBroadPhasePair13GameAllocatorIS0_EE6insertEN9stlp_priv14_List_iteratorIS0_St16_Nonconst_traitsIS0_EEERKS0_>
  2a7906:	5d33      	ldrb	r3, [r6, r4]
  2a7908:	2b00      	cmp	r3, #0
  2a790a:	d00e      	beq.n	2a792a <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x60e>
  2a790c:	9908      	ldr	r1, [sp, #32]
  2a790e:	2900      	cmp	r1, #0
  2a7910:	d10b      	bne.n	2a792a <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x60e>
  2a7912:	9a0c      	ldr	r2, [sp, #48]
  2a7914:	2a00      	cmp	r2, #0
  2a7916:	d108      	bne.n	2a792a <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x60e>
  2a7918:	9b14      	ldr	r3, [sp, #80]
  2a791a:	2601      	movs	r6, #1
  2a791c:	405e      	eors	r6, r3
  2a791e:	0636      	lsls	r6, r6, #24
  2a7920:	0e36      	lsrs	r6, r6, #24
  2a7922:	9805      	ldr	r0, [sp, #20]
  2a7924:	f7fb fc42 	bl	2a31ac <_ZN21ManagedBroadPhasePairD1Ev>
  2a7928:	e5df      	b.n	2a74ea <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1ce>
  2a792a:	2600      	movs	r6, #0
  2a792c:	e7f9      	b.n	2a7922 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x606>
  2a792e:	46c0      	nop			(mov r8, r8)
  2a7930:	42c80000 	.word	0x42c80000
  2a7934:	41200000 	.word	0x41200000
  2a7938:	000005a4 	.word	0x000005a4
  2a793c:	00001794 	.word	0x00001794
  2a7940:	c97423f0 	.word	0xc97423f0
  2a7944:	497423f0 	.word	0x497423f0
  2a7948:	42200000 	.word	0x42200000
  2a794c:	4641      	mov	r1, r8
  2a794e:	6808      	ldr	r0, [r1, #0]
  2a7950:	f7f5 ff10 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2a7954:	2800      	cmp	r0, #0
  2a7956:	d011      	beq.n	2a797c <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x660>
  2a7958:	4640      	mov	r0, r8
  2a795a:	6800      	ldr	r0, [r0, #0]
  2a795c:	9005      	str	r0, [sp, #20]
  2a795e:	4681      	mov	r9, r0
  2a7960:	6830      	ldr	r0, [r6, #0]
  2a7962:	4683      	mov	fp, r0
  2a7964:	4682      	mov	sl, r0
  2a7966:	e5f2      	b.n	2a754e <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x232>
  2a7968:	465a      	mov	r2, fp
  2a796a:	6b53      	ldr	r3, [r2, #52]
  2a796c:	2b00      	cmp	r3, #0
  2a796e:	d100      	bne.n	2a7972 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x656>
  2a7970:	e556      	b.n	2a7420 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x104>
  2a7972:	4599      	cmp	r9, r3
  2a7974:	d000      	beq.n	2a7978 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x65c>
  2a7976:	e553      	b.n	2a7420 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x104>
  2a7978:	2600      	movs	r6, #0
  2a797a:	e505      	b.n	2a7388 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x6c>
  2a797c:	4642      	mov	r2, r8
  2a797e:	6812      	ldr	r2, [r2, #0]
  2a7980:	6833      	ldr	r3, [r6, #0]
  2a7982:	4691      	mov	r9, r2
  2a7984:	469b      	mov	fp, r3
  2a7986:	e537      	b.n	2a73f8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xdc>
  2a7988:	2b00      	cmp	r3, #0
  2a798a:	d1ad      	bne.n	2a78e8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x5cc>
  2a798c:	e784      	b.n	2a7898 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x57c>
  2a798e:	4bcd      	ldr	r3, [pc, #820]	(2a7cc4 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x9a8>)
  2a7990:	4651      	mov	r1, sl
  2a7992:	5ccb      	ldrb	r3, [r1, r3]
  2a7994:	2b00      	cmp	r3, #0
  2a7996:	d0f1      	beq.n	2a797c <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x660>
  2a7998:	4bcb      	ldr	r3, [pc, #812]	(2a7cc8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x9ac>)
  2a799a:	4650      	mov	r0, sl
  2a799c:	5cc3      	ldrb	r3, [r0, r3]
  2a799e:	2b00      	cmp	r3, #0
  2a79a0:	d100      	bne.n	2a79a4 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x688>
  2a79a2:	e5af      	b.n	2a7504 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1e8>
  2a79a4:	4bc9      	ldr	r3, [pc, #804]	(2a7ccc <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x9b0>)
  2a79a6:	5cc3      	ldrb	r3, [r0, r3]
  2a79a8:	2b00      	cmp	r3, #0
  2a79aa:	d100      	bne.n	2a79ae <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x692>
  2a79ac:	e5aa      	b.n	2a7504 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1e8>
  2a79ae:	238b      	movs	r3, #139
  2a79b0:	00db      	lsls	r3, r3, #3
  2a79b2:	5cc3      	ldrb	r3, [r0, r3]
  2a79b4:	2b00      	cmp	r3, #0
  2a79b6:	d100      	bne.n	2a79ba <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x69e>
  2a79b8:	e5a4      	b.n	2a7504 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1e8>
  2a79ba:	4bc5      	ldr	r3, [pc, #788]	(2a7cd0 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x9b4>)
  2a79bc:	5cc3      	ldrb	r3, [r0, r3]
  2a79be:	2b00      	cmp	r3, #0
  2a79c0:	d100      	bne.n	2a79c4 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x6a8>
  2a79c2:	e59f      	b.n	2a7504 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x1e8>
  2a79c4:	4641      	mov	r1, r8
  2a79c6:	6809      	ldr	r1, [r1, #0]
  2a79c8:	6832      	ldr	r2, [r6, #0]
  2a79ca:	4689      	mov	r9, r1
  2a79cc:	4693      	mov	fp, r2
  2a79ce:	e513      	b.n	2a73f8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xdc>
  2a79d0:	2100      	movs	r1, #0
  2a79d2:	a80a      	add	r0, sp, #40
  2a79d4:	7001      	strb	r1, [r0, #0]
  2a79d6:	68b0      	ldr	r0, [r6, #8]
  2a79d8:	49be      	ldr	r1, [pc, #760]	(2a7cd4 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x9b8>)
  2a79da:	f7d6 edd2 	blx	27e580 <_stack+0x1fe580>
  2a79de:	2800      	cmp	r0, #0
  2a79e0:	d002      	beq.n	2a79e8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x6cc>
  2a79e2:	2301      	movs	r3, #1
  2a79e4:	aa0a      	add	r2, sp, #40
  2a79e6:	7013      	strb	r3, [r2, #0]
  2a79e8:	ae0a      	add	r6, sp, #40
  2a79ea:	7836      	ldrb	r6, [r6, #0]
  2a79ec:	0633      	lsls	r3, r6, #24
  2a79ee:	0e1b      	lsrs	r3, r3, #24
  2a79f0:	9314      	str	r3, [sp, #80]
  2a79f2:	e664      	b.n	2a76be <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x3a2>
  2a79f4:	6830      	ldr	r0, [r6, #0]
  2a79f6:	e69b      	b.n	2a7730 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x414>
  2a79f8:	9812      	ldr	r0, [sp, #72]
  2a79fa:	466a      	mov	r2, sp
  2a79fc:	32e8      	adds	r2, #232
  2a79fe:	9b13      	ldr	r3, [sp, #76]
  2a7a00:	920c      	str	r2, [sp, #48]
  2a7a02:	6050      	str	r0, [r2, #4]
  2a7a04:	9906      	ldr	r1, [sp, #24]
  2a7a06:	933a      	str	r3, [sp, #232]
  2a7a08:	6091      	str	r1, [r2, #8]
  2a7a0a:	9b11      	ldr	r3, [sp, #68]
  2a7a0c:	60d3      	str	r3, [r2, #12]
  2a7a0e:	9810      	ldr	r0, [sp, #64]
  2a7a10:	6110      	str	r0, [r2, #16]
  2a7a12:	9909      	ldr	r1, [sp, #36]
  2a7a14:	6151      	str	r1, [r2, #20]
  2a7a16:	980e      	ldr	r0, [sp, #56]
  2a7a18:	aa34      	add	r2, sp, #208
  2a7a1a:	9b0f      	ldr	r3, [sp, #60]
  2a7a1c:	6050      	str	r0, [r2, #4]
  2a7a1e:	9907      	ldr	r1, [sp, #28]
  2a7a20:	9334      	str	r3, [sp, #208]
  2a7a22:	4648      	mov	r0, r9
  2a7a24:	6091      	str	r1, [r2, #8]
  2a7a26:	9b0d      	ldr	r3, [sp, #52]
  2a7a28:	6110      	str	r0, [r2, #16]
  2a7a2a:	4690      	mov	r8, r2
  2a7a2c:	60d3      	str	r3, [r2, #12]
  2a7a2e:	9905      	ldr	r1, [sp, #20]
  2a7a30:	6151      	str	r1, [r2, #20]
  2a7a32:	9806      	ldr	r0, [sp, #24]
  2a7a34:	2200      	movs	r2, #0
  2a7a36:	49a8      	ldr	r1, [pc, #672]	(2a7cd8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x9bc>)
  2a7a38:	4691      	mov	r9, r2
  2a7a3a:	f7d6 eda2 	blx	27e580 <_stack+0x1fe580>
  2a7a3e:	2800      	cmp	r0, #0
  2a7a40:	d001      	beq.n	2a7a46 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x72a>
  2a7a42:	2001      	movs	r0, #1
  2a7a44:	4681      	mov	r9, r0
  2a7a46:	4649      	mov	r1, r9
  2a7a48:	060b      	lsls	r3, r1, #24
  2a7a4a:	0e1b      	lsrs	r3, r3, #24
  2a7a4c:	4699      	mov	r9, r3
  2a7a4e:	464a      	mov	r2, r9
  2a7a50:	2300      	movs	r3, #0
  2a7a52:	2a00      	cmp	r2, #0
  2a7a54:	d111      	bne.n	2a7a7a <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x75e>
  2a7a56:	2000      	movs	r0, #0
  2a7a58:	466b      	mov	r3, sp
  2a7a5a:	7518      	strb	r0, [r3, #20]
  2a7a5c:	499d      	ldr	r1, [pc, #628]	(2a7cd4 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x9b8>)
  2a7a5e:	9809      	ldr	r0, [sp, #36]
  2a7a60:	f7d6 ed8e 	blx	27e580 <_stack+0x1fe580>
  2a7a64:	2800      	cmp	r0, #0
  2a7a66:	d002      	beq.n	2a7a6e <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x752>
  2a7a68:	2201      	movs	r2, #1
  2a7a6a:	4669      	mov	r1, sp
  2a7a6c:	750a      	strb	r2, [r1, #20]
  2a7a6e:	4668      	mov	r0, sp
  2a7a70:	7d00      	ldrb	r0, [r0, #20]
  2a7a72:	2301      	movs	r3, #1
  2a7a74:	4043      	eors	r3, r0
  2a7a76:	061b      	lsls	r3, r3, #24
  2a7a78:	0e1b      	lsrs	r3, r3, #24
  2a7a7a:	4669      	mov	r1, sp
  2a7a7c:	3164      	adds	r1, #100
  2a7a7e:	9105      	str	r1, [sp, #20]
  2a7a80:	4642      	mov	r2, r8
  2a7a82:	4658      	mov	r0, fp
  2a7a84:	4649      	mov	r1, r9
  2a7a86:	9200      	str	r2, [sp, #0]
  2a7a88:	9001      	str	r0, [sp, #4]
  2a7a8a:	9302      	str	r3, [sp, #8]
  2a7a8c:	9103      	str	r1, [sp, #12]
  2a7a8e:	9a0c      	ldr	r2, [sp, #48]
  2a7a90:	1c2b      	adds	r3, r5, #0
  2a7a92:	9805      	ldr	r0, [sp, #20]
  2a7a94:	1c21      	adds	r1, r4, #0
  2a7a96:	f7fb fb45 	bl	2a3124 <_ZN21ManagedBroadPhasePairC1EP7b2ShapeN6glitch4core8aabbox3dIfEES1_S5_bbb>
  2a7a9a:	68e2      	ldr	r2, [r4, #12]
  2a7a9c:	2390      	movs	r3, #144
  2a7a9e:	58d3      	ldr	r3, [r2, r3]
  2a7aa0:	699a      	ldr	r2, [r3, #24]
  2a7aa2:	2300      	movs	r3, #0
  2a7aa4:	1c50      	adds	r0, r2, #1
  2a7aa6:	d005      	beq.n	2a7ab4 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x798>
  2a7aa8:	4651      	mov	r1, sl
  2a7aaa:	6f0b      	ldr	r3, [r1, #112]
  2a7aac:	435a      	muls	r2, r3
  2a7aae:	688b      	ldr	r3, [r1, #8]
  2a7ab0:	189a      	adds	r2, r3, r2
  2a7ab2:	6ad3      	ldr	r3, [r2, #44]
  2a7ab4:	9805      	ldr	r0, [sp, #20]
  2a7ab6:	223a      	movs	r2, #58
  2a7ab8:	5c82      	ldrb	r2, [r0, r2]
  2a7aba:	2a00      	cmp	r2, #0
  2a7abc:	d000      	beq.n	2a7ac0 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x7a4>
  2a7abe:	e0a5      	b.n	2a7c0c <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x8f0>
  2a7ac0:	2b00      	cmp	r3, #0
  2a7ac2:	d003      	beq.n	2a7acc <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x7b0>
  2a7ac4:	2100      	movs	r1, #0
  2a7ac6:	5e5b      	ldrsh	r3, [r3, r1]
  2a7ac8:	2b0a      	cmp	r3, #10
  2a7aca:	d029      	beq.n	2a7b20 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x804>
  2a7acc:	6831      	ldr	r1, [r6, #0]
  2a7ace:	ac65      	add	r4, sp, #404
  2a7ad0:	1c20      	adds	r0, r4, #0
  2a7ad2:	680b      	ldr	r3, [r1, #0]
  2a7ad4:	6ddb      	ldr	r3, [r3, #92]
  2a7ad6:	4798      	blx	r3
  2a7ad8:	9805      	ldr	r0, [sp, #20]
  2a7ada:	1c21      	adds	r1, r4, #0
  2a7adc:	f7ff f848 	bl	2a6b70 <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE>
  2a7ae0:	1c05      	adds	r5, r0, #0
  2a7ae2:	6830      	ldr	r0, [r6, #0]
  2a7ae4:	f7f5 fe46 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2a7ae8:	2800      	cmp	r0, #0
  2a7aea:	d000      	beq.n	2a7aee <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x7d2>
  2a7aec:	e15b      	b.n	2a7da6 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xa8a>
  2a7aee:	4a7b      	ldr	r2, [pc, #492]	(2a7cdc <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x9c0>)
  2a7af0:	4690      	mov	r8, r2
  2a7af2:	9805      	ldr	r0, [sp, #20]
  2a7af4:	2339      	movs	r3, #57
  2a7af6:	5cc3      	ldrb	r3, [r0, r3]
  2a7af8:	2b00      	cmp	r3, #0
  2a7afa:	d100      	bne.n	2a7afe <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x7e2>
  2a7afc:	e0f2      	b.n	2a7ce4 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x9c8>
  2a7afe:	6832      	ldr	r2, [r6, #0]
  2a7b00:	9905      	ldr	r1, [sp, #20]
  2a7b02:	6993      	ldr	r3, [r2, #24]
  2a7b04:	69c8      	ldr	r0, [r1, #28]
  2a7b06:	4693      	mov	fp, r2
  2a7b08:	68d9      	ldr	r1, [r3, #12]
  2a7b0a:	f7d6 ee96 	blx	27e838 <_stack+0x1fe838>
  2a7b0e:	2800      	cmp	r0, #0
  2a7b10:	d000      	beq.n	2a7b14 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x7f8>
  2a7b12:	e14b      	b.n	2a7dac <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xa90>
  2a7b14:	9805      	ldr	r0, [sp, #20]
  2a7b16:	2339      	movs	r3, #57
  2a7b18:	5cc3      	ldrb	r3, [r0, r3]
  2a7b1a:	2b00      	cmp	r3, #0
  2a7b1c:	d100      	bne.n	2a7b20 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x804>
  2a7b1e:	e0e3      	b.n	2a7ce8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x9cc>
  2a7b20:	9805      	ldr	r0, [sp, #20]
  2a7b22:	f7ff fa4f 	bl	2a6fc4 <_ZN21ManagedBroadPhasePair15isIntersectingZEv>
  2a7b26:	9a0a      	ldr	r2, [sp, #40]
  2a7b28:	9905      	ldr	r1, [sp, #20]
  2a7b2a:	2438      	movs	r4, #56
  2a7b2c:	58bb      	ldr	r3, [r7, r2]
  2a7b2e:	5508      	strb	r0, [r1, r4]
  2a7b30:	aa69      	add	r2, sp, #420
  2a7b32:	6819      	ldr	r1, [r3, #0]
  2a7b34:	a816      	add	r0, sp, #88
  2a7b36:	9b05      	ldr	r3, [sp, #20]
  2a7b38:	9169      	str	r1, [sp, #420]
  2a7b3a:	f7fd fa6b 	bl	2a5014 <_ZNSt4listI21ManagedBroadPhasePair13GameAllocatorIS0_EE6insertEN9stlp_priv14_List_iteratorIS0_St16_Nonconst_traitsIS0_EEERKS0_>
  2a7b3e:	9e05      	ldr	r6, [sp, #20]
  2a7b40:	5d33      	ldrb	r3, [r6, r4]
  2a7b42:	2b00      	cmp	r3, #0
  2a7b44:	d100      	bne.n	2a7b48 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x82c>
  2a7b46:	e6f0      	b.n	2a792a <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x60e>
  2a7b48:	9808      	ldr	r0, [sp, #32]
  2a7b4a:	2800      	cmp	r0, #0
  2a7b4c:	d000      	beq.n	2a7b50 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x834>
  2a7b4e:	e6ec      	b.n	2a792a <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x60e>
  2a7b50:	9914      	ldr	r1, [sp, #80]
  2a7b52:	2900      	cmp	r1, #0
  2a7b54:	d000      	beq.n	2a7b58 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x83c>
  2a7b56:	e6e8      	b.n	2a792a <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x60e>
  2a7b58:	9a15      	ldr	r2, [sp, #84]
  2a7b5a:	2601      	movs	r6, #1
  2a7b5c:	4056      	eors	r6, r2
  2a7b5e:	e6e0      	b.n	2a7922 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x606>
  2a7b60:	4642      	mov	r2, r8
  2a7b62:	6814      	ldr	r4, [r2, #0]
  2a7b64:	9905      	ldr	r1, [sp, #20]
  2a7b66:	69a3      	ldr	r3, [r4, #24]
  2a7b68:	69c8      	ldr	r0, [r1, #28]
  2a7b6a:	68d9      	ldr	r1, [r3, #12]
  2a7b6c:	f7d6 ee64 	blx	27e838 <_stack+0x1fe838>
  2a7b70:	2800      	cmp	r0, #0
  2a7b72:	d100      	bne.n	2a7b76 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x85a>
  2a7b74:	e6b8      	b.n	2a78e8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x5cc>
  2a7b76:	466a      	mov	r2, sp
  2a7b78:	3241      	adds	r2, #65
  2a7b7a:	32ff      	adds	r2, #255
  2a7b7c:	9207      	str	r2, [sp, #28]
  2a7b7e:	6823      	ldr	r3, [r4, #0]
  2a7b80:	1c10      	adds	r0, r2, #0
  2a7b82:	1c21      	adds	r1, r4, #0
  2a7b84:	6ddb      	ldr	r3, [r3, #92]
  2a7b86:	4798      	blx	r3
  2a7b88:	4643      	mov	r3, r8
  2a7b8a:	681b      	ldr	r3, [r3, #0]
  2a7b8c:	9907      	ldr	r1, [sp, #28]
  2a7b8e:	6998      	ldr	r0, [r3, #24]
  2a7b90:	4699      	mov	r9, r3
  2a7b92:	9006      	str	r0, [sp, #24]
  2a7b94:	6888      	ldr	r0, [r1, #8]
  2a7b96:	1c31      	adds	r1, r6, #0
  2a7b98:	f7d6 ee84 	blx	27e8a4 <_stack+0x1fe8a4>
  2a7b9c:	9a06      	ldr	r2, [sp, #24]
  2a7b9e:	68d1      	ldr	r1, [r2, #12]
  2a7ba0:	f7d6 ee4a 	blx	27e838 <_stack+0x1fe838>
  2a7ba4:	2800      	cmp	r0, #0
  2a7ba6:	d100      	bne.n	2a7baa <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x88e>
  2a7ba8:	e086      	b.n	2a7cb8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x99c>
  2a7baa:	9905      	ldr	r1, [sp, #20]
  2a7bac:	69c8      	ldr	r0, [r1, #28]
  2a7bae:	4659      	mov	r1, fp
  2a7bb0:	f7d6 ee78 	blx	27e8a4 <_stack+0x1fe8a4>
  2a7bb4:	9a05      	ldr	r2, [sp, #20]
  2a7bb6:	6a91      	ldr	r1, [r2, #40]
  2a7bb8:	f7d7 e812 	blx	27ebe0 <_stack+0x1febe0>
  2a7bbc:	2800      	cmp	r0, #0
  2a7bbe:	d072      	beq.n	2a7ca6 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x98a>
  2a7bc0:	4649      	mov	r1, r9
  2a7bc2:	680b      	ldr	r3, [r1, #0]
  2a7bc4:	ac4d      	add	r4, sp, #308
  2a7bc6:	1c20      	adds	r0, r4, #0
  2a7bc8:	6ddb      	ldr	r3, [r3, #92]
  2a7bca:	4798      	blx	r3
  2a7bcc:	68a3      	ldr	r3, [r4, #8]
  2a7bce:	9a06      	ldr	r2, [sp, #24]
  2a7bd0:	4646      	mov	r6, r8
  2a7bd2:	ac4a      	add	r4, sp, #296
  2a7bd4:	60d3      	str	r3, [r2, #12]
  2a7bd6:	6833      	ldr	r3, [r6, #0]
  2a7bd8:	1c20      	adds	r0, r4, #0
  2a7bda:	9905      	ldr	r1, [sp, #20]
  2a7bdc:	699d      	ldr	r5, [r3, #24]
  2a7bde:	f7fe fef1 	bl	2a69c4 <_ZN21ManagedBroadPhasePair24GetStaticCollisionNormalEv>
  2a7be2:	9b4a      	ldr	r3, [sp, #296]
  2a7be4:	616b      	str	r3, [r5, #20]
  2a7be6:	6863      	ldr	r3, [r4, #4]
  2a7be8:	61ab      	str	r3, [r5, #24]
  2a7bea:	68a3      	ldr	r3, [r4, #8]
  2a7bec:	61eb      	str	r3, [r5, #28]
  2a7bee:	e67b      	b.n	2a78e8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x5cc>
  2a7bf0:	f09e fcea 	bl	3465c8 <_ZNK7Vehicle9isOnWaterEv>
  2a7bf4:	2800      	cmp	r0, #0
  2a7bf6:	d100      	bne.n	2a7bfa <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x8de>
  2a7bf8:	e5d6      	b.n	2a77a8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x48c>
  2a7bfa:	6870      	ldr	r0, [r6, #4]
  2a7bfc:	4936      	ldr	r1, [pc, #216]	(2a7cd8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x9bc>)
  2a7bfe:	f7d6 ecc0 	blx	27e580 <_stack+0x1fe580>
  2a7c02:	2800      	cmp	r0, #0
  2a7c04:	d11b      	bne.n	2a7c3e <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x922>
  2a7c06:	4642      	mov	r2, r8
  2a7c08:	6810      	ldr	r0, [r2, #0]
  2a7c0a:	e546      	b.n	2a769a <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x37e>
  2a7c0c:	2b00      	cmp	r3, #0
  2a7c0e:	d187      	bne.n	2a7b20 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x804>
  2a7c10:	e75c      	b.n	2a7acc <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x7b0>
  2a7c12:	4b33      	ldr	r3, [pc, #204]	(2a7ce0 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x9c4>)
  2a7c14:	469b      	mov	fp, r3
  2a7c16:	e654      	b.n	2a78c2 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x5a6>
  2a7c18:	2000      	movs	r0, #0
  2a7c1a:	ab0a      	add	r3, sp, #40
  2a7c1c:	4641      	mov	r1, r8
  2a7c1e:	7018      	strb	r0, [r3, #0]
  2a7c20:	6888      	ldr	r0, [r1, #8]
  2a7c22:	492c      	ldr	r1, [pc, #176]	(2a7cd4 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x9b8>)
  2a7c24:	f7d6 ecac 	blx	27e580 <_stack+0x1fe580>
  2a7c28:	2800      	cmp	r0, #0
  2a7c2a:	d002      	beq.n	2a7c32 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x916>
  2a7c2c:	2301      	movs	r3, #1
  2a7c2e:	aa0a      	add	r2, sp, #40
  2a7c30:	7013      	strb	r3, [r2, #0]
  2a7c32:	a80a      	add	r0, sp, #40
  2a7c34:	7800      	ldrb	r0, [r0, #0]
  2a7c36:	0603      	lsls	r3, r0, #24
  2a7c38:	0e1b      	lsrs	r3, r3, #24
  2a7c3a:	9315      	str	r3, [sp, #84]
  2a7c3c:	e589      	b.n	2a7752 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x436>
  2a7c3e:	4643      	mov	r3, r8
  2a7c40:	2101      	movs	r1, #1
  2a7c42:	6818      	ldr	r0, [r3, #0]
  2a7c44:	910c      	str	r1, [sp, #48]
  2a7c46:	e52a      	b.n	2a769e <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x382>
  2a7c48:	464a      	mov	r2, r9
  2a7c4a:	6813      	ldr	r3, [r2, #0]
  2a7c4c:	ad47      	add	r5, sp, #284
  2a7c4e:	1c28      	adds	r0, r5, #0
  2a7c50:	6ddb      	ldr	r3, [r3, #92]
  2a7c52:	4649      	mov	r1, r9
  2a7c54:	4798      	blx	r3
  2a7c56:	4643      	mov	r3, r8
  2a7c58:	681c      	ldr	r4, [r3, #0]
  2a7c5a:	1c31      	adds	r1, r6, #0
  2a7c5c:	69a0      	ldr	r0, [r4, #24]
  2a7c5e:	4680      	mov	r8, r0
  2a7c60:	68a8      	ldr	r0, [r5, #8]
  2a7c62:	f7d6 ee20 	blx	27e8a4 <_stack+0x1fe8a4>
  2a7c66:	4642      	mov	r2, r8
  2a7c68:	6911      	ldr	r1, [r2, #16]
  2a7c6a:	f7d6 efba 	blx	27ebe0 <_stack+0x1febe0>
  2a7c6e:	2800      	cmp	r0, #0
  2a7c70:	d100      	bne.n	2a7c74 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x958>
  2a7c72:	e639      	b.n	2a78e8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x5cc>
  2a7c74:	9b05      	ldr	r3, [sp, #20]
  2a7c76:	4658      	mov	r0, fp
  2a7c78:	6b5d      	ldr	r5, [r3, #52]
  2a7c7a:	6919      	ldr	r1, [r3, #16]
  2a7c7c:	f7d7 e9ae 	blx	27efdc <_stack+0x1fefdc>
  2a7c80:	1c29      	adds	r1, r5, #0
  2a7c82:	f7d6 edda 	blx	27e838 <_stack+0x1fe838>
  2a7c86:	2800      	cmp	r0, #0
  2a7c88:	d100      	bne.n	2a7c8c <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x970>
  2a7c8a:	e0d2      	b.n	2a7e32 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xb16>
  2a7c8c:	6823      	ldr	r3, [r4, #0]
  2a7c8e:	ad44      	add	r5, sp, #272
  2a7c90:	1c28      	adds	r0, r5, #0
  2a7c92:	6ddb      	ldr	r3, [r3, #92]
  2a7c94:	1c21      	adds	r1, r4, #0
  2a7c96:	4798      	blx	r3
  2a7c98:	68a8      	ldr	r0, [r5, #8]
  2a7c9a:	1c31      	adds	r1, r6, #0
  2a7c9c:	f7d6 ee02 	blx	27e8a4 <_stack+0x1fe8a4>
  2a7ca0:	4643      	mov	r3, r8
  2a7ca2:	6118      	str	r0, [r3, #16]
  2a7ca4:	e620      	b.n	2a78e8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x5cc>
  2a7ca6:	1c31      	adds	r1, r6, #0
  2a7ca8:	4658      	mov	r0, fp
  2a7caa:	f7d7 e998 	blx	27efdc <_stack+0x1fefdc>
  2a7cae:	2100      	movs	r1, #0
  2a7cb0:	f7d6 ee64 	blx	27e97c <_stack+0x1fe97c>
  2a7cb4:	2800      	cmp	r0, #0
  2a7cb6:	d183      	bne.n	2a7bc0 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x8a4>
  2a7cb8:	9805      	ldr	r0, [sp, #20]
  2a7cba:	5d43      	ldrb	r3, [r0, r5]
  2a7cbc:	2b00      	cmp	r3, #0
  2a7cbe:	d000      	beq.n	2a7cc2 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x9a6>
  2a7cc0:	e612      	b.n	2a78e8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x5cc>
  2a7cc2:	e607      	b.n	2a78d4 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x5b8>
  2a7cc4:	000006f1 	.word	0x000006f1
  2a7cc8:	00000456 	.word	0x00000456
  2a7ccc:	00000457 	.word	0x00000457
  2a7cd0:	00000459 	.word	0x00000459
  2a7cd4:	497423f0 	.word	0x497423f0
  2a7cd8:	c97423f0 	.word	0xc97423f0
  2a7cdc:	42200000 	.word	0x42200000
  2a7ce0:	41f00000 	.word	0x41f00000
  2a7ce4:	6831      	ldr	r1, [r6, #0]
  2a7ce6:	468b      	mov	fp, r1
  2a7ce8:	465a      	mov	r2, fp
  2a7cea:	9905      	ldr	r1, [sp, #20]
  2a7cec:	6993      	ldr	r3, [r2, #24]
  2a7cee:	6908      	ldr	r0, [r1, #16]
  2a7cf0:	6919      	ldr	r1, [r3, #16]
  2a7cf2:	f7d6 ef76 	blx	27ebe0 <_stack+0x1febe0>
  2a7cf6:	2800      	cmp	r0, #0
  2a7cf8:	d100      	bne.n	2a7cfc <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x9e0>
  2a7cfa:	e711      	b.n	2a7b20 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x804>
  2a7cfc:	4658      	mov	r0, fp
  2a7cfe:	6803      	ldr	r3, [r0, #0]
  2a7d00:	22b2      	movs	r2, #178
  2a7d02:	0052      	lsls	r2, r2, #1
  2a7d04:	446a      	add	r2, sp
  2a7d06:	6ddb      	ldr	r3, [r3, #92]
  2a7d08:	1c10      	adds	r0, r2, #0
  2a7d0a:	4659      	mov	r1, fp
  2a7d0c:	4691      	mov	r9, r2
  2a7d0e:	4798      	blx	r3
  2a7d10:	6834      	ldr	r4, [r6, #0]
  2a7d12:	464a      	mov	r2, r9
  2a7d14:	6890      	ldr	r0, [r2, #8]
  2a7d16:	69a1      	ldr	r1, [r4, #24]
  2a7d18:	468b      	mov	fp, r1
  2a7d1a:	1c29      	adds	r1, r5, #0
  2a7d1c:	f7d6 edc2 	blx	27e8a4 <_stack+0x1fe8a4>
  2a7d20:	465b      	mov	r3, fp
  2a7d22:	6919      	ldr	r1, [r3, #16]
  2a7d24:	f7d6 ef5c 	blx	27ebe0 <_stack+0x1febe0>
  2a7d28:	2800      	cmp	r0, #0
  2a7d2a:	d100      	bne.n	2a7d2e <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xa12>
  2a7d2c:	e6f8      	b.n	2a7b20 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x804>
  2a7d2e:	9805      	ldr	r0, [sp, #20]
  2a7d30:	9a05      	ldr	r2, [sp, #20]
  2a7d32:	6b46      	ldr	r6, [r0, #52]
  2a7d34:	6911      	ldr	r1, [r2, #16]
  2a7d36:	4640      	mov	r0, r8
  2a7d38:	f7d7 e950 	blx	27efdc <_stack+0x1fefdc>
  2a7d3c:	1c31      	adds	r1, r6, #0
  2a7d3e:	f7d6 ed7c 	blx	27e838 <_stack+0x1fe838>
  2a7d42:	2800      	cmp	r0, #0
  2a7d44:	d111      	bne.n	2a7d6a <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xa4e>
  2a7d46:	9b05      	ldr	r3, [sp, #20]
  2a7d48:	1c30      	adds	r0, r6, #0
  2a7d4a:	6a99      	ldr	r1, [r3, #40]
  2a7d4c:	f7d6 edaa 	blx	27e8a4 <_stack+0x1fe8a4>
  2a7d50:	1c01      	adds	r1, r0, #0
  2a7d52:	1c28      	adds	r0, r5, #0
  2a7d54:	f7d7 e942 	blx	27efdc <_stack+0x1fefdc>
  2a7d58:	4641      	mov	r1, r8
  2a7d5a:	f7d6 eda4 	blx	27e8a4 <_stack+0x1fe8a4>
  2a7d5e:	2100      	movs	r1, #0
  2a7d60:	f7d7 e834 	blx	27edcc <_stack+0x1fedcc>
  2a7d64:	2800      	cmp	r0, #0
  2a7d66:	d100      	bne.n	2a7d6a <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xa4e>
  2a7d68:	e6da      	b.n	2a7b20 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x804>
  2a7d6a:	6823      	ldr	r3, [r4, #0]
  2a7d6c:	ae56      	add	r6, sp, #344
  2a7d6e:	1c30      	adds	r0, r6, #0
  2a7d70:	6ddb      	ldr	r3, [r3, #92]
  2a7d72:	1c21      	adds	r1, r4, #0
  2a7d74:	4798      	blx	r3
  2a7d76:	68b0      	ldr	r0, [r6, #8]
  2a7d78:	1c29      	adds	r1, r5, #0
  2a7d7a:	f7d6 ed94 	blx	27e8a4 <_stack+0x1fe8a4>
  2a7d7e:	465e      	mov	r6, fp
  2a7d80:	6130      	str	r0, [r6, #16]
  2a7d82:	e6cd      	b.n	2a7b20 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x804>
  2a7d84:	f09e fc20 	bl	3465c8 <_ZNK7Vehicle9isOnWaterEv>
  2a7d88:	2800      	cmp	r0, #0
  2a7d8a:	d100      	bne.n	2a7d8e <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xa72>
  2a7d8c:	e632      	b.n	2a79f4 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x6d8>
  2a7d8e:	4641      	mov	r1, r8
  2a7d90:	6848      	ldr	r0, [r1, #4]
  2a7d92:	4931      	ldr	r1, [pc, #196]	(2a7e58 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xb3c>)
  2a7d94:	f7d6 ebf4 	blx	27e580 <_stack+0x1fe580>
  2a7d98:	2800      	cmp	r0, #0
  2a7d9a:	d100      	bne.n	2a7d9e <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xa82>
  2a7d9c:	e62a      	b.n	2a79f4 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x6d8>
  2a7d9e:	2201      	movs	r2, #1
  2a7da0:	6830      	ldr	r0, [r6, #0]
  2a7da2:	9214      	str	r2, [sp, #80]
  2a7da4:	e4c6      	b.n	2a7734 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x418>
  2a7da6:	4b2d      	ldr	r3, [pc, #180]	(2a7e5c <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xb40>)
  2a7da8:	4698      	mov	r8, r3
  2a7daa:	e6a2      	b.n	2a7af2 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x7d6>
  2a7dac:	465a      	mov	r2, fp
  2a7dae:	6813      	ldr	r3, [r2, #0]
  2a7db0:	ac62      	add	r4, sp, #392
  2a7db2:	4659      	mov	r1, fp
  2a7db4:	6ddb      	ldr	r3, [r3, #92]
  2a7db6:	1c20      	adds	r0, r4, #0
  2a7db8:	4798      	blx	r3
  2a7dba:	6833      	ldr	r3, [r6, #0]
  2a7dbc:	1c29      	adds	r1, r5, #0
  2a7dbe:	6998      	ldr	r0, [r3, #24]
  2a7dc0:	469b      	mov	fp, r3
  2a7dc2:	4681      	mov	r9, r0
  2a7dc4:	68a0      	ldr	r0, [r4, #8]
  2a7dc6:	f7d6 ed6e 	blx	27e8a4 <_stack+0x1fe8a4>
  2a7dca:	464a      	mov	r2, r9
  2a7dcc:	68d1      	ldr	r1, [r2, #12]
  2a7dce:	f7d6 ed34 	blx	27e838 <_stack+0x1fe838>
  2a7dd2:	2800      	cmp	r0, #0
  2a7dd4:	d100      	bne.n	2a7dd8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xabc>
  2a7dd6:	e69d      	b.n	2a7b14 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x7f8>
  2a7dd8:	9b05      	ldr	r3, [sp, #20]
  2a7dda:	4641      	mov	r1, r8
  2a7ddc:	69d8      	ldr	r0, [r3, #28]
  2a7dde:	f7d6 ed62 	blx	27e8a4 <_stack+0x1fe8a4>
  2a7de2:	9a05      	ldr	r2, [sp, #20]
  2a7de4:	6a91      	ldr	r1, [r2, #40]
  2a7de6:	f7d6 eefc 	blx	27ebe0 <_stack+0x1febe0>
  2a7dea:	2800      	cmp	r0, #0
  2a7dec:	d109      	bne.n	2a7e02 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xae6>
  2a7dee:	1c29      	adds	r1, r5, #0
  2a7df0:	4640      	mov	r0, r8
  2a7df2:	f7d7 e8f4 	blx	27efdc <_stack+0x1fefdc>
  2a7df6:	2100      	movs	r1, #0
  2a7df8:	f7d6 edc0 	blx	27e97c <_stack+0x1fe97c>
  2a7dfc:	2800      	cmp	r0, #0
  2a7dfe:	d100      	bne.n	2a7e02 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xae6>
  2a7e00:	e688      	b.n	2a7b14 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x7f8>
  2a7e02:	4658      	mov	r0, fp
  2a7e04:	6803      	ldr	r3, [r0, #0]
  2a7e06:	ac5f      	add	r4, sp, #380
  2a7e08:	1c20      	adds	r0, r4, #0
  2a7e0a:	6ddb      	ldr	r3, [r3, #92]
  2a7e0c:	4659      	mov	r1, fp
  2a7e0e:	4798      	blx	r3
  2a7e10:	68a3      	ldr	r3, [r4, #8]
  2a7e12:	4649      	mov	r1, r9
  2a7e14:	ac5c      	add	r4, sp, #368
  2a7e16:	60cb      	str	r3, [r1, #12]
  2a7e18:	6833      	ldr	r3, [r6, #0]
  2a7e1a:	1c20      	adds	r0, r4, #0
  2a7e1c:	9905      	ldr	r1, [sp, #20]
  2a7e1e:	699d      	ldr	r5, [r3, #24]
  2a7e20:	f7fe fdd0 	bl	2a69c4 <_ZN21ManagedBroadPhasePair24GetStaticCollisionNormalEv>
  2a7e24:	9b5c      	ldr	r3, [sp, #368]
  2a7e26:	616b      	str	r3, [r5, #20]
  2a7e28:	6863      	ldr	r3, [r4, #4]
  2a7e2a:	61ab      	str	r3, [r5, #24]
  2a7e2c:	68a3      	ldr	r3, [r4, #8]
  2a7e2e:	61eb      	str	r3, [r5, #28]
  2a7e30:	e676      	b.n	2a7b20 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x804>
  2a7e32:	9a05      	ldr	r2, [sp, #20]
  2a7e34:	1c28      	adds	r0, r5, #0
  2a7e36:	6a91      	ldr	r1, [r2, #40]
  2a7e38:	f7d6 ed34 	blx	27e8a4 <_stack+0x1fe8a4>
  2a7e3c:	1c01      	adds	r1, r0, #0
  2a7e3e:	1c30      	adds	r0, r6, #0
  2a7e40:	f7d7 e8cc 	blx	27efdc <_stack+0x1fefdc>
  2a7e44:	4659      	mov	r1, fp
  2a7e46:	f7d6 ed2e 	blx	27e8a4 <_stack+0x1fe8a4>
  2a7e4a:	2100      	movs	r1, #0
  2a7e4c:	f7d6 efbe 	blx	27edcc <_stack+0x1fedcc>
  2a7e50:	2800      	cmp	r0, #0
  2a7e52:	d100      	bne.n	2a7e56 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0xb3a>
  2a7e54:	e548      	b.n	2a78e8 <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x5cc>
  2a7e56:	e719      	b.n	2a7c8c <_ZN13ContactFilter13ShouldCollideEP7b2ShapeS1_+0x970>
  2a7e58:	c97423f0 	.word	0xc97423f0
  2a7e5c:	41f00000 	.word	0x41f00000
