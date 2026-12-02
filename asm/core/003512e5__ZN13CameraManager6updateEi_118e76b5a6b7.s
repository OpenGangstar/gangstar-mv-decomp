/* _ZN13CameraManager6updateEi
 * CameraManager::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54069
 * Address: 0x003512e5  Size: 0x268
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54069
 * Status: analysis listing
 */

003512e4 <_ZN13CameraManager6updateEi>:
  3512e4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3512e6:	4657      	mov	r7, sl
  3512e8:	464e      	mov	r6, r9
  3512ea:	4645      	mov	r5, r8
  3512ec:	b4e0      	push	{r5, r6, r7}
  3512ee:	4e91      	ldr	r6, [pc, #580]	(351534 <_ZN13CameraManager6updateEi+0x250>)
  3512f0:	6885      	ldr	r5, [r0, #8]
  3512f2:	b09c      	sub	sp, #112
  3512f4:	447e      	add	r6, pc
  3512f6:	1c04      	adds	r4, r0, #0
  3512f8:	4688      	mov	r8, r1
  3512fa:	2d00      	cmp	r5, #0
  3512fc:	d100      	bne.n	351300 <_ZN13CameraManager6updateEi+0x1c>
  3512fe:	e0a9      	b.n	351454 <_ZN13CameraManager6updateEi+0x170>
  351300:	1c08      	adds	r0, r1, #0
  351302:	f72d ed46 	blx	27ed90 <_stack+0x1fed90>
  351306:	498c      	ldr	r1, [pc, #560]	(351538 <_ZN13CameraManager6updateEi+0x254>)
  351308:	f72d ef40 	blx	27f18c <_stack+0x1ff18c>
  35130c:	682b      	ldr	r3, [r5, #0]
  35130e:	1c07      	adds	r7, r0, #0
  351310:	1c39      	adds	r1, r7, #0
  351312:	689b      	ldr	r3, [r3, #8]
  351314:	1c28      	adds	r0, r5, #0
  351316:	2525      	movs	r5, #37
  351318:	4798      	blx	r3
  35131a:	5d63      	ldrb	r3, [r4, r5]
  35131c:	2b00      	cmp	r3, #0
  35131e:	d000      	beq.n	351322 <_ZN13CameraManager6updateEi+0x3e>
  351320:	e0b1      	b.n	351486 <_ZN13CameraManager6updateEi+0x1a2>
  351322:	1c20      	adds	r0, r4, #0
  351324:	4641      	mov	r1, r8
  351326:	f7ff fe8f 	bl	351048 <_ZN13CameraManager14updateFreeLookEi>
  35132a:	2325      	movs	r3, #37
  35132c:	5ce3      	ldrb	r3, [r4, r3]
  35132e:	2b00      	cmp	r3, #0
  351330:	d100      	bne.n	351334 <_ZN13CameraManager6updateEi+0x50>
  351332:	e0e1      	b.n	3514f8 <_ZN13CameraManager6updateEi+0x214>
  351334:	1c20      	adds	r0, r4, #0
  351336:	1c39      	adds	r1, r7, #0
  351338:	3028      	adds	r0, #40
  35133a:	f7ff f8e7 	bl	35050c <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf>
  35133e:	1c20      	adds	r0, r4, #0
  351340:	1c39      	adds	r1, r7, #0
  351342:	ad13      	add	r5, sp, #76
  351344:	305c      	adds	r0, #92
  351346:	f7ff f8e1 	bl	35050c <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf>
  35134a:	4641      	mov	r1, r8
  35134c:	1c28      	adds	r0, r5, #0
  35134e:	f772 f963 	bl	2c3618 <_ZN9Explosion13updateShakeFxEi>
  351352:	68a7      	ldr	r7, [r4, #8]
  351354:	1c38      	adds	r0, r7, #0
  351356:	f7fe fe1f 	bl	34ff98 <_ZNK6Camera11getPositionEv>
  35135a:	6803      	ldr	r3, [r0, #0]
  35135c:	a910      	add	r1, sp, #64
  35135e:	9310      	str	r3, [sp, #64]
  351360:	6843      	ldr	r3, [r0, #4]
  351362:	604b      	str	r3, [r1, #4]
  351364:	6883      	ldr	r3, [r0, #8]
  351366:	1c38      	adds	r0, r7, #0
  351368:	af0d      	add	r7, sp, #52
  35136a:	608b      	str	r3, [r1, #8]
  35136c:	f7fe fe6e 	bl	35004c <_ZNK6Camera9getHeightEN6glitch4core8vector3dIfEE>
  351370:	6869      	ldr	r1, [r5, #4]
  351372:	4681      	mov	r9, r0
  351374:	6c60      	ldr	r0, [r4, #68]
  351376:	f72d ee32 	blx	27efdc <_stack+0x1fefdc>
  35137a:	68a9      	ldr	r1, [r5, #8]
  35137c:	4680      	mov	r8, r0
  35137e:	6ca0      	ldr	r0, [r4, #72]
  351380:	f72d ee2c 	blx	27efdc <_stack+0x1fefdc>
  351384:	9913      	ldr	r1, [sp, #76]
  351386:	4682      	mov	sl, r0
  351388:	6c20      	ldr	r0, [r4, #64]
  35138a:	f72d ee28 	blx	27efdc <_stack+0x1fefdc>
  35138e:	4643      	mov	r3, r8
  351390:	607b      	str	r3, [r7, #4]
  351392:	4653      	mov	r3, sl
  351394:	900d      	str	r0, [sp, #52]
  351396:	60bb      	str	r3, [r7, #8]
  351398:	68a0      	ldr	r0, [r4, #8]
  35139a:	6803      	ldr	r3, [r0, #0]
  35139c:	681b      	ldr	r3, [r3, #0]
  35139e:	4798      	blx	r3
  3513a0:	2800      	cmp	r0, #0
  3513a2:	d05d      	beq.n	351460 <_ZN13CameraManager6updateEi+0x17c>
  3513a4:	4b65      	ldr	r3, [pc, #404]	(35153c <_ZN13CameraManager6updateEi+0x258>)
  3513a6:	68b8      	ldr	r0, [r7, #8]
  3513a8:	1c19      	adds	r1, r3, #0
  3513aa:	4698      	mov	r8, r3
  3513ac:	f72d ec18 	blx	27ebe0 <_stack+0x1febe0>
  3513b0:	2800      	cmp	r0, #0
  3513b2:	d055      	beq.n	351460 <_ZN13CameraManager6updateEi+0x17c>
  3513b4:	4643      	mov	r3, r8
  3513b6:	60bb      	str	r3, [r7, #8]
  3513b8:	6820      	ldr	r0, [r4, #0]
  3513ba:	23a4      	movs	r3, #164
  3513bc:	1c39      	adds	r1, r7, #0
  3513be:	6802      	ldr	r2, [r0, #0]
  3513c0:	58d3      	ldr	r3, [r2, r3]
  3513c2:	4798      	blx	r3
  3513c4:	6827      	ldr	r7, [r4, #0]
  3513c6:	2382      	movs	r3, #130
  3513c8:	005b      	lsls	r3, r3, #1
  3513ca:	683a      	ldr	r2, [r7, #0]
  3513cc:	6869      	ldr	r1, [r5, #4]
  3513ce:	6fa0      	ldr	r0, [r4, #120]
  3513d0:	58d3      	ldr	r3, [r2, r3]
  3513d2:	4699      	mov	r9, r3
  3513d4:	f72d ee02 	blx	27efdc <_stack+0x1fefdc>
  3513d8:	68a9      	ldr	r1, [r5, #8]
  3513da:	4682      	mov	sl, r0
  3513dc:	6fe0      	ldr	r0, [r4, #124]
  3513de:	f72d edfe 	blx	27efdc <_stack+0x1fefdc>
  3513e2:	9913      	ldr	r1, [sp, #76]
  3513e4:	4680      	mov	r8, r0
  3513e6:	6f60      	ldr	r0, [r4, #116]
  3513e8:	f72d edf8 	blx	27efdc <_stack+0x1fefdc>
  3513ec:	ad0a      	add	r5, sp, #40
  3513ee:	4653      	mov	r3, sl
  3513f0:	606b      	str	r3, [r5, #4]
  3513f2:	4643      	mov	r3, r8
  3513f4:	60ab      	str	r3, [r5, #8]
  3513f6:	1c29      	adds	r1, r5, #0
  3513f8:	900a      	str	r0, [sp, #40]
  3513fa:	1c38      	adds	r0, r7, #0
  3513fc:	47c8      	blx	r9
  3513fe:	6820      	ldr	r0, [r4, #0]
  351400:	23b8      	movs	r3, #184
  351402:	2100      	movs	r1, #0
  351404:	6802      	ldr	r2, [r0, #0]
  351406:	ad07      	add	r5, sp, #28
  351408:	58d3      	ldr	r3, [r2, r3]
  35140a:	4798      	blx	r3
  35140c:	6820      	ldr	r0, [r4, #0]
  35140e:	2384      	movs	r3, #132
  351410:	005b      	lsls	r3, r3, #1
  351412:	6802      	ldr	r2, [r0, #0]
  351414:	58d3      	ldr	r3, [r2, r3]
  351416:	4798      	blx	r3
  351418:	1c07      	adds	r7, r0, #0
  35141a:	6820      	ldr	r0, [r4, #0]
  35141c:	23a0      	movs	r3, #160
  35141e:	6802      	ldr	r2, [r0, #0]
  351420:	58d3      	ldr	r3, [r2, r3]
  351422:	4798      	blx	r3
  351424:	4680      	mov	r8, r0
  351426:	4643      	mov	r3, r8
  351428:	6859      	ldr	r1, [r3, #4]
  35142a:	6878      	ldr	r0, [r7, #4]
  35142c:	f72d ea3a 	blx	27e8a4 <_stack+0x1fe8a4>
  351430:	4643      	mov	r3, r8
  351432:	6819      	ldr	r1, [r3, #0]
  351434:	4682      	mov	sl, r0
  351436:	6838      	ldr	r0, [r7, #0]
  351438:	f72d ea34 	blx	27e8a4 <_stack+0x1fe8a4>
  35143c:	2700      	movs	r7, #0
  35143e:	4653      	mov	r3, sl
  351440:	9007      	str	r0, [sp, #28]
  351442:	606b      	str	r3, [r5, #4]
  351444:	60af      	str	r7, [r5, #8]
  351446:	1c28      	adds	r0, r5, #0
  351448:	f73e fd16 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  35144c:	2326      	movs	r3, #38
  35144e:	5ce3      	ldrb	r3, [r4, r3]
  351450:	2b00      	cmp	r3, #0
  351452:	d139      	bne.n	3514c8 <_ZN13CameraManager6updateEi+0x1e4>
  351454:	b01c      	add	sp, #112
  351456:	bc1c      	pop	{r2, r3, r4}
  351458:	4690      	mov	r8, r2
  35145a:	4699      	mov	r9, r3
  35145c:	46a2      	mov	sl, r4
  35145e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  351460:	6863      	ldr	r3, [r4, #4]
  351462:	2b01      	cmp	r3, #1
  351464:	d8a8      	bhi.n	3513b8 <_ZN13CameraManager6updateEi+0xd4>
  351466:	4936      	ldr	r1, [pc, #216]	(351540 <_ZN13CameraManager6updateEi+0x25c>)
  351468:	68b8      	ldr	r0, [r7, #8]
  35146a:	f72d ea1c 	blx	27e8a4 <_stack+0x1fe8a4>
  35146e:	1c01      	adds	r1, r0, #0
  351470:	4648      	mov	r0, r9
  351472:	f72d e9e2 	blx	27e838 <_stack+0x1fe838>
  351476:	2800      	cmp	r0, #0
  351478:	d09e      	beq.n	3513b8 <_ZN13CameraManager6updateEi+0xd4>
  35147a:	4648      	mov	r0, r9
  35147c:	4930      	ldr	r1, [pc, #192]	(351540 <_ZN13CameraManager6updateEi+0x25c>)
  35147e:	f72d edae 	blx	27efdc <_stack+0x1fefdc>
  351482:	60b8      	str	r0, [r7, #8]
  351484:	e798      	b.n	3513b8 <_ZN13CameraManager6updateEi+0xd4>
  351486:	6d23      	ldr	r3, [r4, #80]
  351488:	2b01      	cmp	r3, #1
  35148a:	d000      	beq.n	35148e <_ZN13CameraManager6updateEi+0x1aa>
  35148c:	e749      	b.n	351322 <_ZN13CameraManager6updateEi+0x3e>
  35148e:	21fe      	movs	r1, #254
  351490:	6ce0      	ldr	r0, [r4, #76]
  351492:	0589      	lsls	r1, r1, #22
  351494:	f72d ea72 	blx	27e97c <_stack+0x1fe97c>
  351498:	2800      	cmp	r0, #0
  35149a:	d100      	bne.n	35149e <_ZN13CameraManager6updateEi+0x1ba>
  35149c:	e741      	b.n	351322 <_ZN13CameraManager6updateEi+0x3e>
  35149e:	2384      	movs	r3, #132
  3514a0:	58e3      	ldr	r3, [r4, r3]
  3514a2:	2b01      	cmp	r3, #1
  3514a4:	d000      	beq.n	3514a8 <_ZN13CameraManager6updateEi+0x1c4>
  3514a6:	e73c      	b.n	351322 <_ZN13CameraManager6updateEi+0x3e>
  3514a8:	2380      	movs	r3, #128
  3514aa:	21fe      	movs	r1, #254
  3514ac:	58e0      	ldr	r0, [r4, r3]
  3514ae:	0589      	lsls	r1, r1, #22
  3514b0:	f72d ea64 	blx	27e97c <_stack+0x1fe97c>
  3514b4:	2800      	cmp	r0, #0
  3514b6:	d100      	bne.n	3514ba <_ZN13CameraManager6updateEi+0x1d6>
  3514b8:	e733      	b.n	351322 <_ZN13CameraManager6updateEi+0x3e>
  3514ba:	68a0      	ldr	r0, [r4, #8]
  3514bc:	6803      	ldr	r3, [r0, #0]
  3514be:	68db      	ldr	r3, [r3, #12]
  3514c0:	4798      	blx	r3
  3514c2:	2300      	movs	r3, #0
  3514c4:	5563      	strb	r3, [r4, r5]
  3514c6:	e72c      	b.n	351322 <_ZN13CameraManager6updateEi+0x3e>
  3514c8:	f733 fd68 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  3514cc:	4b1d      	ldr	r3, [pc, #116]	(351544 <_ZN13CameraManager6updateEi+0x260>)
  3514ce:	ac04      	add	r4, sp, #16
  3514d0:	4680      	mov	r8, r0
  3514d2:	58f3      	ldr	r3, [r6, r3]
  3514d4:	1c20      	adds	r0, r4, #0
  3514d6:	681b      	ldr	r3, [r3, #0]
  3514d8:	1d19      	adds	r1, r3, #4
  3514da:	685b      	ldr	r3, [r3, #4]
  3514dc:	6ddb      	ldr	r3, [r3, #92]
  3514de:	4798      	blx	r3
  3514e0:	22fe      	movs	r2, #254
  3514e2:	ab01      	add	r3, sp, #4
  3514e4:	0592      	lsls	r2, r2, #22
  3514e6:	609a      	str	r2, [r3, #8]
  3514e8:	605f      	str	r7, [r3, #4]
  3514ea:	4640      	mov	r0, r8
  3514ec:	1c21      	adds	r1, r4, #0
  3514ee:	1c2a      	adds	r2, r5, #0
  3514f0:	9701      	str	r7, [sp, #4]
  3514f2:	f01e f84b 	bl	36f58c <_ZN12SoundManager14setListenerPosERKN6glitch4core8vector3dIfEES5_S5_>
  3514f6:	e7ad      	b.n	351454 <_ZN13CameraManager6updateEi+0x170>
  3514f8:	68a0      	ldr	r0, [r4, #8]
  3514fa:	f7fe fd4d 	bl	34ff98 <_ZNK6Camera11getPositionEv>
  3514fe:	6803      	ldr	r3, [r0, #0]
  351500:	a919      	add	r1, sp, #100
  351502:	4a11      	ldr	r2, [pc, #68]	(351548 <_ZN13CameraManager6updateEi+0x264>)
  351504:	9319      	str	r3, [sp, #100]
  351506:	6843      	ldr	r3, [r0, #4]
  351508:	604b      	str	r3, [r1, #4]
  35150a:	6883      	ldr	r3, [r0, #8]
  35150c:	1c20      	adds	r0, r4, #0
  35150e:	608b      	str	r3, [r1, #8]
  351510:	f7fe ff04 	bl	35031c <_ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf>
  351514:	68a0      	ldr	r0, [r4, #8]
  351516:	f7fe fd41 	bl	34ff9c <_ZNK6Camera9getLookAtEv>
  35151a:	6803      	ldr	r3, [r0, #0]
  35151c:	a916      	add	r1, sp, #88
  35151e:	4a0a      	ldr	r2, [pc, #40]	(351548 <_ZN13CameraManager6updateEi+0x264>)
  351520:	9316      	str	r3, [sp, #88]
  351522:	6843      	ldr	r3, [r0, #4]
  351524:	604b      	str	r3, [r1, #4]
  351526:	6883      	ldr	r3, [r0, #8]
  351528:	1c20      	adds	r0, r4, #0
  35152a:	608b      	str	r3, [r1, #8]
  35152c:	f7fe ff70 	bl	350410 <_ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf>
  351530:	e700      	b.n	351334 <_ZN13CameraManager6updateEi+0x50>
  351532:	46c0      	nop			(mov r8, r8)
  351534:	00322890 	.word	0x00322890
  351538:	3a83126f 	.word	0x3a83126f
  35153c:	41c80000 	.word	0x41c80000
  351540:	42480000 	.word	0x42480000
  351544:	00002844 	.word	0x00002844
  351548:	3dcccccd 	.word	0x3dcccccd
