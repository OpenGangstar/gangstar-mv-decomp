/* _ZN6Weapon5photoEP9Character
 * Weapon::photo(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67190
 * Address: 0x002c631d  Size: 0x324
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67190
 * Status: analysis listing
 */

002c631c <_ZN6Weapon5photoEP9Character>:
  2c631c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c631e:	465f      	mov	r7, fp
  2c6320:	4656      	mov	r6, sl
  2c6322:	464d      	mov	r5, r9
  2c6324:	4644      	mov	r4, r8
  2c6326:	b4f0      	push	{r4, r5, r6, r7}
  2c6328:	b0a5      	sub	sp, #148
  2c632a:	1c07      	adds	r7, r0, #0
  2c632c:	910a      	str	r1, [sp, #40]
  2c632e:	f08a fd9d 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c6332:	f08a fa6b 	bl	35080c <_ZNK13CameraManager11getPositionEv>
  2c6336:	6803      	ldr	r3, [r0, #0]
  2c6338:	a921      	add	r1, sp, #132
  2c633a:	4689      	mov	r9, r1
  2c633c:	9321      	str	r3, [sp, #132]
  2c633e:	6843      	ldr	r3, [r0, #4]
  2c6340:	4db7      	ldr	r5, [pc, #732]	(2c6620 <_ZN6Weapon5photoEP9Character+0x304>)
  2c6342:	604b      	str	r3, [r1, #4]
  2c6344:	6883      	ldr	r3, [r0, #8]
  2c6346:	447d      	add	r5, pc
  2c6348:	608b      	str	r3, [r1, #8]
  2c634a:	f08a fd8f 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c634e:	f08a facb 	bl	3508e8 <_ZNK13CameraManager9getLookAtEv>
  2c6352:	464a      	mov	r2, r9
  2c6354:	6851      	ldr	r1, [r2, #4]
  2c6356:	1c04      	adds	r4, r0, #0
  2c6358:	6840      	ldr	r0, [r0, #4]
  2c635a:	f7b8 eaa4 	blx	27e8a4 <_stack+0x1fe8a4>
  2c635e:	464b      	mov	r3, r9
  2c6360:	6899      	ldr	r1, [r3, #8]
  2c6362:	1c06      	adds	r6, r0, #0
  2c6364:	68a0      	ldr	r0, [r4, #8]
  2c6366:	f7b8 ea9e 	blx	27e8a4 <_stack+0x1fe8a4>
  2c636a:	a91e      	add	r1, sp, #120
  2c636c:	4680      	mov	r8, r0
  2c636e:	468b      	mov	fp, r1
  2c6370:	6820      	ldr	r0, [r4, #0]
  2c6372:	9921      	ldr	r1, [sp, #132]
  2c6374:	f7b8 ea96 	blx	27e8a4 <_stack+0x1fe8a4>
  2c6378:	4643      	mov	r3, r8
  2c637a:	465a      	mov	r2, fp
  2c637c:	901e      	str	r0, [sp, #120]
  2c637e:	6093      	str	r3, [r2, #8]
  2c6380:	6056      	str	r6, [r2, #4]
  2c6382:	4658      	mov	r0, fp
  2c6384:	f7c9 fd78 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2c6388:	a91b      	add	r1, sp, #108
  2c638a:	2300      	movs	r3, #0
  2c638c:	604b      	str	r3, [r1, #4]
  2c638e:	608b      	str	r3, [r1, #8]
  2c6390:	931b      	str	r3, [sp, #108]
  2c6392:	6c7b      	ldr	r3, [r7, #68]
  2c6394:	4688      	mov	r8, r1
  2c6396:	2100      	movs	r1, #0
  2c6398:	3301      	adds	r3, #1
  2c639a:	647b      	str	r3, [r7, #68]
  2c639c:	4ba1      	ldr	r3, [pc, #644]	(2c6624 <_ZN6Weapon5photoEP9Character+0x308>)
  2c639e:	58eb      	ldr	r3, [r5, r3]
  2c63a0:	6818      	ldr	r0, [r3, #0]
  2c63a2:	f7d7 fb5d 	bl	29da60 <_ZN17GameObjectManager8GetFirstEi>
  2c63a6:	1e04      	subs	r4, r0, #0
  2c63a8:	d01c      	beq.n	2c63e4 <_ZN6Weapon5photoEP9Character+0xc8>
  2c63aa:	4b9f      	ldr	r3, [pc, #636]	(2c6628 <_ZN6Weapon5photoEP9Character+0x30c>)
  2c63ac:	4a9f      	ldr	r2, [pc, #636]	(2c662c <_ZN6Weapon5photoEP9Character+0x310>)
  2c63ae:	58ee      	ldr	r6, [r5, r3]
  2c63b0:	2380      	movs	r3, #128
  2c63b2:	02db      	lsls	r3, r3, #11
  2c63b4:	2524      	movs	r5, #36
  2c63b6:	4692      	mov	sl, r2
  2c63b8:	9308      	str	r3, [sp, #32]
  2c63ba:	e002      	b.n	2c63c2 <_ZN6Weapon5photoEP9Character+0xa6>
  2c63bc:	68e4      	ldr	r4, [r4, #12]
  2c63be:	2c00      	cmp	r4, #0
  2c63c0:	d010      	beq.n	2c63e4 <_ZN6Weapon5photoEP9Character+0xc8>
  2c63c2:	5d63      	ldrb	r3, [r4, r5]
  2c63c4:	56f3      	ldrsb	r3, [r6, r3]
  2c63c6:	2b08      	cmp	r3, #8
  2c63c8:	d1f8      	bne.n	2c63bc <_ZN6Weapon5photoEP9Character+0xa0>
  2c63ca:	1c20      	adds	r0, r4, #0
  2c63cc:	f7d9 fba8 	bl	29fb20 <_ZN11LevelObject17isVisibleOnScreenEv>
  2c63d0:	2800      	cmp	r0, #0
  2c63d2:	d11b      	bne.n	2c640c <_ZN6Weapon5photoEP9Character+0xf0>
  2c63d4:	4652      	mov	r2, sl
  2c63d6:	58a3      	ldr	r3, [r4, r2]
  2c63d8:	9908      	ldr	r1, [sp, #32]
  2c63da:	430b      	orrs	r3, r1
  2c63dc:	50a3      	str	r3, [r4, r2]
  2c63de:	68e4      	ldr	r4, [r4, #12]
  2c63e0:	2c00      	cmp	r4, #0
  2c63e2:	d1ee      	bne.n	2c63c2 <_ZN6Weapon5photoEP9Character+0xa6>
  2c63e4:	f7bc f810 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c63e8:	4b91      	ldr	r3, [pc, #580]	(2c6630 <_ZN6Weapon5photoEP9Character+0x314>)
  2c63ea:	58c3      	ldr	r3, [r0, r3]
  2c63ec:	6a18      	ldr	r0, [r3, #32]
  2c63ee:	6803      	ldr	r3, [r0, #0]
  2c63f0:	691b      	ldr	r3, [r3, #16]
  2c63f2:	4798      	blx	r3
  2c63f4:	2100      	movs	r1, #0
  2c63f6:	66b8      	str	r0, [r7, #104]
  2c63f8:	1c38      	adds	r0, r7, #0
  2c63fa:	f7ff fe43 	bl	2c6084 <_ZN6Weapon14playShootSoundEP9Character>
  2c63fe:	b025      	add	sp, #148
  2c6400:	bc3c      	pop	{r2, r3, r4, r5}
  2c6402:	4690      	mov	r8, r2
  2c6404:	4699      	mov	r9, r3
  2c6406:	46a2      	mov	sl, r4
  2c6408:	46ab      	mov	fp, r5
  2c640a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c640c:	4669      	mov	r1, sp
  2c640e:	3160      	adds	r1, #96
  2c6410:	23bd      	movs	r3, #189
  2c6412:	009b      	lsls	r3, r3, #2
  2c6414:	9106      	str	r1, [sp, #24]
  2c6416:	58e1      	ldr	r1, [r4, r3]
  2c6418:	9806      	ldr	r0, [sp, #24]
  2c641a:	f123 f8c1 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  2c641e:	464a      	mov	r2, r9
  2c6420:	6811      	ldr	r1, [r2, #0]
  2c6422:	9818      	ldr	r0, [sp, #96]
  2c6424:	f7b8 ea3e 	blx	27e8a4 <_stack+0x1fe8a4>
  2c6428:	9b06      	ldr	r3, [sp, #24]
  2c642a:	464a      	mov	r2, r9
  2c642c:	9007      	str	r0, [sp, #28]
  2c642e:	6858      	ldr	r0, [r3, #4]
  2c6430:	6851      	ldr	r1, [r2, #4]
  2c6432:	f7b8 ea38 	blx	27e8a4 <_stack+0x1fe8a4>
  2c6436:	9b06      	ldr	r3, [sp, #24]
  2c6438:	464a      	mov	r2, r9
  2c643a:	9009      	str	r0, [sp, #36]
  2c643c:	6898      	ldr	r0, [r3, #8]
  2c643e:	6891      	ldr	r1, [r2, #8]
  2c6440:	f7b8 ea30 	blx	27e8a4 <_stack+0x1fe8a4>
  2c6444:	4643      	mov	r3, r8
  2c6446:	9a09      	ldr	r2, [sp, #36]
  2c6448:	6098      	str	r0, [r3, #8]
  2c644a:	9907      	ldr	r1, [sp, #28]
  2c644c:	9006      	str	r0, [sp, #24]
  2c644e:	9807      	ldr	r0, [sp, #28]
  2c6450:	6019      	str	r1, [r3, #0]
  2c6452:	605a      	str	r2, [r3, #4]
  2c6454:	1c01      	adds	r1, r0, #0
  2c6456:	f7b8 ee9a 	blx	27f18c <_stack+0x1ff18c>
  2c645a:	9007      	str	r0, [sp, #28]
  2c645c:	9809      	ldr	r0, [sp, #36]
  2c645e:	1c01      	adds	r1, r0, #0
  2c6460:	f7b8 ee94 	blx	27f18c <_stack+0x1ff18c>
  2c6464:	1c01      	adds	r1, r0, #0
  2c6466:	9807      	ldr	r0, [sp, #28]
  2c6468:	f7b8 edb8 	blx	27efdc <_stack+0x1fefdc>
  2c646c:	9007      	str	r0, [sp, #28]
  2c646e:	9806      	ldr	r0, [sp, #24]
  2c6470:	1c01      	adds	r1, r0, #0
  2c6472:	f7b8 ee8c 	blx	27f18c <_stack+0x1ff18c>
  2c6476:	1c01      	adds	r1, r0, #0
  2c6478:	9807      	ldr	r0, [sp, #28]
  2c647a:	f7b8 edb0 	blx	27efdc <_stack+0x1fefdc>
  2c647e:	f7b8 ec2e 	blx	27ecdc <_stack+0x1fecdc>
  2c6482:	f7b8 e956 	blx	27e730 <_stack+0x1fe730>
  2c6486:	900e      	str	r0, [sp, #56]
  2c6488:	910f      	str	r1, [sp, #60]
  2c648a:	4640      	mov	r0, r8
  2c648c:	f7c9 fcf4 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2c6490:	4643      	mov	r3, r8
  2c6492:	465a      	mov	r2, fp
  2c6494:	6819      	ldr	r1, [r3, #0]
  2c6496:	6810      	ldr	r0, [r2, #0]
  2c6498:	f7b8 ee78 	blx	27f18c <_stack+0x1ff18c>
  2c649c:	4642      	mov	r2, r8
  2c649e:	4659      	mov	r1, fp
  2c64a0:	9006      	str	r0, [sp, #24]
  2c64a2:	6848      	ldr	r0, [r1, #4]
  2c64a4:	6851      	ldr	r1, [r2, #4]
  2c64a6:	f7b8 ee72 	blx	27f18c <_stack+0x1ff18c>
  2c64aa:	1c01      	adds	r1, r0, #0
  2c64ac:	9806      	ldr	r0, [sp, #24]
  2c64ae:	f7b8 ed96 	blx	27efdc <_stack+0x1fefdc>
  2c64b2:	465b      	mov	r3, fp
  2c64b4:	4642      	mov	r2, r8
  2c64b6:	6891      	ldr	r1, [r2, #8]
  2c64b8:	9006      	str	r0, [sp, #24]
  2c64ba:	6898      	ldr	r0, [r3, #8]
  2c64bc:	f7b8 ee66 	blx	27f18c <_stack+0x1ff18c>
  2c64c0:	1c01      	adds	r1, r0, #0
  2c64c2:	9806      	ldr	r0, [sp, #24]
  2c64c4:	f7b8 ed8a 	blx	27efdc <_stack+0x1fefdc>
  2c64c8:	f7b8 ea04 	blx	27e8d4 <_stack+0x1fe8d4>
  2c64cc:	900c      	str	r0, [sp, #48]
  2c64ce:	1c38      	adds	r0, r7, #0
  2c64d0:	f7ff f832 	bl	2c5538 <_ZNK6Weapon8getRangeEv>
  2c64d4:	9011      	str	r0, [sp, #68]
  2c64d6:	f08a fcc9 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c64da:	f089 fed1 	bl	350280 <_ZNK13CameraManager6getFOVEv>
  2c64de:	9010      	str	r0, [sp, #64]
  2c64e0:	f08a fcc4 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c64e4:	f089 fecc 	bl	350280 <_ZNK13CameraManager6getFOVEv>
  2c64e8:	4653      	mov	r3, sl
  2c64ea:	900d      	str	r0, [sp, #52]
  2c64ec:	58e2      	ldr	r2, [r4, r3]
  2c64ee:	4b51      	ldr	r3, [pc, #324]	(2c6634 <_ZN6Weapon5photoEP9Character+0x318>)
  2c64f0:	4651      	mov	r1, sl
  2c64f2:	1c38      	adds	r0, r7, #0
  2c64f4:	4013      	ands	r3, r2
  2c64f6:	5063      	str	r3, [r4, r1]
  2c64f8:	f7ff f81e 	bl	2c5538 <_ZNK6Weapon8getRangeEv>
  2c64fc:	f7b8 ec48 	blx	27ed90 <_stack+0x1fed90>
  2c6500:	4642      	mov	r2, r8
  2c6502:	6851      	ldr	r1, [r2, #4]
  2c6504:	9006      	str	r0, [sp, #24]
  2c6506:	f7b8 ee42 	blx	27f18c <_stack+0x1ff18c>
  2c650a:	4643      	mov	r3, r8
  2c650c:	6899      	ldr	r1, [r3, #8]
  2c650e:	9009      	str	r0, [sp, #36]
  2c6510:	9806      	ldr	r0, [sp, #24]
  2c6512:	f7b8 ee3c 	blx	27f18c <_stack+0x1ff18c>
  2c6516:	4669      	mov	r1, sp
  2c6518:	4642      	mov	r2, r8
  2c651a:	3154      	adds	r1, #84
  2c651c:	900b      	str	r0, [sp, #44]
  2c651e:	9107      	str	r1, [sp, #28]
  2c6520:	9806      	ldr	r0, [sp, #24]
  2c6522:	6811      	ldr	r1, [r2, #0]
  2c6524:	f7b8 ee32 	blx	27f18c <_stack+0x1ff18c>
  2c6528:	9909      	ldr	r1, [sp, #36]
  2c652a:	9b07      	ldr	r3, [sp, #28]
  2c652c:	9015      	str	r0, [sp, #84]
  2c652e:	6059      	str	r1, [r3, #4]
  2c6530:	9a0b      	ldr	r2, [sp, #44]
  2c6532:	4649      	mov	r1, r9
  2c6534:	609a      	str	r2, [r3, #8]
  2c6536:	2301      	movs	r3, #1
  2c6538:	9300      	str	r3, [sp, #0]
  2c653a:	2300      	movs	r3, #0
  2c653c:	9301      	str	r3, [sp, #4]
  2c653e:	9302      	str	r3, [sp, #8]
  2c6540:	9303      	str	r3, [sp, #12]
  2c6542:	9304      	str	r3, [sp, #16]
  2c6544:	9305      	str	r3, [sp, #20]
  2c6546:	980a      	ldr	r0, [sp, #40]
  2c6548:	9a07      	ldr	r2, [sp, #28]
  2c654a:	2301      	movs	r3, #1
  2c654c:	f7d9 fb52 	bl	29fbf4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_>
  2c6550:	2800      	cmp	r0, #0
  2c6552:	d006      	beq.n	2c6562 <_ZN6Weapon5photoEP9Character+0x246>
  2c6554:	4651      	mov	r1, sl
  2c6556:	5862      	ldr	r2, [r4, r1]
  2c6558:	2380      	movs	r3, #128
  2c655a:	029b      	lsls	r3, r3, #10
  2c655c:	4313      	orrs	r3, r2
  2c655e:	5063      	str	r3, [r4, r1]
  2c6560:	e72c      	b.n	2c63bc <_ZN6Weapon5photoEP9Character+0xa0>
  2c6562:	466b      	mov	r3, sp
  2c6564:	3348      	adds	r3, #72
  2c6566:	9306      	str	r3, [sp, #24]
  2c6568:	6823      	ldr	r3, [r4, #0]
  2c656a:	9806      	ldr	r0, [sp, #24]
  2c656c:	1c21      	adds	r1, r4, #0
  2c656e:	6e9b      	ldr	r3, [r3, #104]
  2c6570:	4798      	blx	r3
  2c6572:	4659      	mov	r1, fp
  2c6574:	6808      	ldr	r0, [r1, #0]
  2c6576:	9912      	ldr	r1, [sp, #72]
  2c6578:	f7b8 ee08 	blx	27f18c <_stack+0x1ff18c>
  2c657c:	9b06      	ldr	r3, [sp, #24]
  2c657e:	465a      	mov	r2, fp
  2c6580:	9007      	str	r0, [sp, #28]
  2c6582:	6859      	ldr	r1, [r3, #4]
  2c6584:	6850      	ldr	r0, [r2, #4]
  2c6586:	f7b8 ee02 	blx	27f18c <_stack+0x1ff18c>
  2c658a:	1c01      	adds	r1, r0, #0
  2c658c:	9807      	ldr	r0, [sp, #28]
  2c658e:	f7b8 ed26 	blx	27efdc <_stack+0x1fefdc>
  2c6592:	9a06      	ldr	r2, [sp, #24]
  2c6594:	9007      	str	r0, [sp, #28]
  2c6596:	4659      	mov	r1, fp
  2c6598:	6888      	ldr	r0, [r1, #8]
  2c659a:	6891      	ldr	r1, [r2, #8]
  2c659c:	f7b8 edf6 	blx	27f18c <_stack+0x1ff18c>
  2c65a0:	1c01      	adds	r1, r0, #0
  2c65a2:	9807      	ldr	r0, [sp, #28]
  2c65a4:	f7b8 ed1a 	blx	27efdc <_stack+0x1fefdc>
  2c65a8:	2100      	movs	r1, #0
  2c65aa:	f7b8 ec10 	blx	27edcc <_stack+0x1fedcc>
  2c65ae:	2800      	cmp	r0, #0
  2c65b0:	d027      	beq.n	2c6602 <_ZN6Weapon5photoEP9Character+0x2e6>
  2c65b2:	4921      	ldr	r1, [pc, #132]	(2c6638 <_ZN6Weapon5photoEP9Character+0x31c>)
  2c65b4:	980c      	ldr	r0, [sp, #48]
  2c65b6:	f7b8 edea 	blx	27f18c <_stack+0x1ff18c>
  2c65ba:	990d      	ldr	r1, [sp, #52]
  2c65bc:	f7b8 ed7a 	blx	27f0b4 <_stack+0x1ff0b4>
  2c65c0:	21fa      	movs	r1, #250
  2c65c2:	0589      	lsls	r1, r1, #22
  2c65c4:	f7b8 ec02 	blx	27edcc <_stack+0x1fedcc>
  2c65c8:	2800      	cmp	r0, #0
  2c65ca:	d01a      	beq.n	2c6602 <_ZN6Weapon5photoEP9Character+0x2e6>
  2c65cc:	9811      	ldr	r0, [sp, #68]
  2c65ce:	f7b8 ebe0 	blx	27ed90 <_stack+0x1fed90>
  2c65d2:	9006      	str	r0, [sp, #24]
  2c65d4:	980e      	ldr	r0, [sp, #56]
  2c65d6:	990f      	ldr	r1, [sp, #60]
  2c65d8:	f7b8 eae4 	blx	27eba4 <_stack+0x1feba4>
  2c65dc:	1c01      	adds	r1, r0, #0
  2c65de:	9806      	ldr	r0, [sp, #24]
  2c65e0:	f7b8 ed68 	blx	27f0b4 <_stack+0x1ff0b4>
  2c65e4:	9910      	ldr	r1, [sp, #64]
  2c65e6:	f7b8 ed66 	blx	27f0b4 <_stack+0x1ff0b4>
  2c65ea:	4914      	ldr	r1, [pc, #80]	(2c663c <_ZN6Weapon5photoEP9Character+0x320>)
  2c65ec:	f7b8 e9c6 	blx	27e97c <_stack+0x1fe97c>
  2c65f0:	2800      	cmp	r0, #0
  2c65f2:	d00d      	beq.n	2c6610 <_ZN6Weapon5photoEP9Character+0x2f4>
  2c65f4:	4651      	mov	r1, sl
  2c65f6:	5862      	ldr	r2, [r4, r1]
  2c65f8:	2380      	movs	r3, #128
  2c65fa:	025b      	lsls	r3, r3, #9
  2c65fc:	4313      	orrs	r3, r2
  2c65fe:	5063      	str	r3, [r4, r1]
  2c6600:	e6dc      	b.n	2c63bc <_ZN6Weapon5photoEP9Character+0xa0>
  2c6602:	4651      	mov	r1, sl
  2c6604:	5862      	ldr	r2, [r4, r1]
  2c6606:	2380      	movs	r3, #128
  2c6608:	031b      	lsls	r3, r3, #12
  2c660a:	4313      	orrs	r3, r2
  2c660c:	5063      	str	r3, [r4, r1]
  2c660e:	e6d5      	b.n	2c63bc <_ZN6Weapon5photoEP9Character+0xa0>
  2c6610:	4651      	mov	r1, sl
  2c6612:	5862      	ldr	r2, [r4, r1]
  2c6614:	2380      	movs	r3, #128
  2c6616:	035b      	lsls	r3, r3, #13
  2c6618:	4313      	orrs	r3, r2
  2c661a:	5063      	str	r3, [r4, r1]
  2c661c:	e6ce      	b.n	2c63bc <_ZN6Weapon5photoEP9Character+0xa0>
  2c661e:	46c0      	nop			(mov r8, r8)
  2c6620:	003ad83e 	.word	0x003ad83e
  2c6624:	000021ac 	.word	0x000021ac
  2c6628:	000005a4 	.word	0x000005a4
  2c662c:	000006fc 	.word	0x000006fc
  2c6630:	000179bc 	.word	0x000179bc
  2c6634:	ffe1ffff 	.word	0xffe1ffff
  2c6638:	42652ee0 	.word	0x42652ee0
  2c663c:	3e4ccccd 	.word	0x3e4ccccd
