/* _ZN9Character16checkDestinationEv
 * Character::checkDestination()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51926
 * Address: 0x0031c299  Size: 0x1c4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51926
 * Status: analysis listing
 */

0031c298 <_ZN9Character16checkDestinationEv>:
  31c298:	b5f0      	push	{r4, r5, r6, r7, lr}
  31c29a:	465f      	mov	r7, fp
  31c29c:	4656      	mov	r6, sl
  31c29e:	464d      	mov	r5, r9
  31c2a0:	4644      	mov	r4, r8
  31c2a2:	b4f0      	push	{r4, r5, r6, r7}
  31c2a4:	6803      	ldr	r3, [r0, #0]
  31c2a6:	b0a3      	sub	sp, #140
  31c2a8:	1c04      	adds	r4, r0, #0
  31c2aa:	6a1b      	ldr	r3, [r3, #32]
  31c2ac:	4798      	blx	r3
  31c2ae:	1e01      	subs	r1, r0, #0
  31c2b0:	d002      	beq.n	31c2b8 <_ZN9Character16checkDestinationEv+0x20>
  31c2b2:	1c20      	adds	r0, r4, #0
  31c2b4:	f7f1 fd6a 	bl	30dd8c <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject>
  31c2b8:	2300      	movs	r3, #0
  31c2ba:	af1f      	add	r7, sp, #124
  31c2bc:	ae1c      	add	r6, sp, #112
  31c2be:	607b      	str	r3, [r7, #4]
  31c2c0:	60bb      	str	r3, [r7, #8]
  31c2c2:	931f      	str	r3, [sp, #124]
  31c2c4:	931c      	str	r3, [sp, #112]
  31c2c6:	6073      	str	r3, [r6, #4]
  31c2c8:	60b3      	str	r3, [r6, #8]
  31c2ca:	4b60      	ldr	r3, [pc, #384]	(31c44c <_ZN9Character16checkDestinationEv+0x1b4>)
  31c2cc:	58e3      	ldr	r3, [r4, r3]
  31c2ce:	055a      	lsls	r2, r3, #21
  31c2d0:	d500      	bpl.n	31c2d4 <_ZN9Character16checkDestinationEv+0x3c>
  31c2d2:	e077      	b.n	31c3c4 <_ZN9Character16checkDestinationEv+0x12c>
  31c2d4:	23ba      	movs	r3, #186
  31c2d6:	ad10      	add	r5, sp, #64
  31c2d8:	009b      	lsls	r3, r3, #2
  31c2da:	58e1      	ldr	r1, [r4, r3]
  31c2dc:	1c28      	adds	r0, r5, #0
  31c2de:	f0cd f95f 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  31c2e2:	ab0d      	add	r3, sp, #52
  31c2e4:	4698      	mov	r8, r3
  31c2e6:	6823      	ldr	r3, [r4, #0]
  31c2e8:	68aa      	ldr	r2, [r5, #8]
  31c2ea:	4640      	mov	r0, r8
  31c2ec:	6ddb      	ldr	r3, [r3, #92]
  31c2ee:	1c21      	adds	r1, r4, #0
  31c2f0:	4692      	mov	sl, r2
  31c2f2:	4798      	blx	r3
  31c2f4:	4642      	mov	r2, r8
  31c2f6:	6891      	ldr	r1, [r2, #8]
  31c2f8:	4650      	mov	r0, sl
  31c2fa:	f762 ead4 	blx	27e8a4 <_stack+0x1fe8a4>
  31c2fe:	21bf      	movs	r1, #191
  31c300:	0609      	lsls	r1, r1, #24
  31c302:	f762 ef44 	blx	27f18c <_stack+0x1ff18c>
  31c306:	1c01      	adds	r1, r0, #0
  31c308:	4650      	mov	r0, sl
  31c30a:	f762 ee68 	blx	27efdc <_stack+0x1fefdc>
  31c30e:	23a3      	movs	r3, #163
  31c310:	00db      	lsls	r3, r3, #3
  31c312:	6869      	ldr	r1, [r5, #4]
  31c314:	4680      	mov	r8, r0
  31c316:	60a8      	str	r0, [r5, #8]
  31c318:	58e0      	ldr	r0, [r4, r3]
  31c31a:	f762 eac4 	blx	27e8a4 <_stack+0x1fe8a4>
  31c31e:	4b4c      	ldr	r3, [pc, #304]	(31c450 <_ZN9Character16checkDestinationEv+0x1b8>)
  31c320:	4641      	mov	r1, r8
  31c322:	4681      	mov	r9, r0
  31c324:	58e0      	ldr	r0, [r4, r3]
  31c326:	f762 eabe 	blx	27e8a4 <_stack+0x1fe8a4>
  31c32a:	ab0a      	add	r3, sp, #40
  31c32c:	4698      	mov	r8, r3
  31c32e:	4b49      	ldr	r3, [pc, #292]	(31c454 <_ZN9Character16checkDestinationEv+0x1bc>)
  31c330:	4682      	mov	sl, r0
  31c332:	9910      	ldr	r1, [sp, #64]
  31c334:	58e0      	ldr	r0, [r4, r3]
  31c336:	f762 eab6 	blx	27e8a4 <_stack+0x1fe8a4>
  31c33a:	4642      	mov	r2, r8
  31c33c:	464b      	mov	r3, r9
  31c33e:	6053      	str	r3, [r2, #4]
  31c340:	4653      	mov	r3, sl
  31c342:	6093      	str	r3, [r2, #8]
  31c344:	2201      	movs	r2, #1
  31c346:	2300      	movs	r3, #0
  31c348:	900a      	str	r0, [sp, #40]
  31c34a:	9201      	str	r2, [sp, #4]
  31c34c:	1c20      	adds	r0, r4, #0
  31c34e:	1c29      	adds	r1, r5, #0
  31c350:	4642      	mov	r2, r8
  31c352:	9300      	str	r3, [sp, #0]
  31c354:	9702      	str	r7, [sp, #8]
  31c356:	9303      	str	r3, [sp, #12]
  31c358:	9304      	str	r3, [sp, #16]
  31c35a:	9605      	str	r6, [sp, #20]
  31c35c:	f783 fc4a 	bl	29fbf4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_>
  31c360:	2800      	cmp	r0, #0
  31c362:	d023      	beq.n	31c3ac <_ZN9Character16checkDestinationEv+0x114>
  31c364:	4a3b      	ldr	r2, [pc, #236]	(31c454 <_ZN9Character16checkDestinationEv+0x1bc>)
  31c366:	23a4      	movs	r3, #164
  31c368:	00db      	lsls	r3, r3, #3
  31c36a:	58a2      	ldr	r2, [r4, r2]
  31c36c:	50e2      	str	r2, [r4, r3]
  31c36e:	23a3      	movs	r3, #163
  31c370:	00db      	lsls	r3, r3, #3
  31c372:	58e2      	ldr	r2, [r4, r3]
  31c374:	4b38      	ldr	r3, [pc, #224]	(31c458 <_ZN9Character16checkDestinationEv+0x1c0>)
  31c376:	50e2      	str	r2, [r4, r3]
  31c378:	4a35      	ldr	r2, [pc, #212]	(31c450 <_ZN9Character16checkDestinationEv+0x1b8>)
  31c37a:	23a5      	movs	r3, #165
  31c37c:	00db      	lsls	r3, r3, #3
  31c37e:	58a2      	ldr	r2, [r4, r2]
  31c380:	50e2      	str	r2, [r4, r3]
  31c382:	4b34      	ldr	r3, [pc, #208]	(31c454 <_ZN9Character16checkDestinationEv+0x1bc>)
  31c384:	a907      	add	r1, sp, #28
  31c386:	1c20      	adds	r0, r4, #0
  31c388:	58e3      	ldr	r3, [r4, r3]
  31c38a:	9307      	str	r3, [sp, #28]
  31c38c:	23a3      	movs	r3, #163
  31c38e:	00db      	lsls	r3, r3, #3
  31c390:	58e3      	ldr	r3, [r4, r3]
  31c392:	604b      	str	r3, [r1, #4]
  31c394:	4b2e      	ldr	r3, [pc, #184]	(31c450 <_ZN9Character16checkDestinationEv+0x1b8>)
  31c396:	58e3      	ldr	r3, [r4, r3]
  31c398:	608b      	str	r3, [r1, #8]
  31c39a:	f7ff ff1f 	bl	31c1dc <_ZN9Character13checkDistanceEN6glitch4core8vector3dIfEE>
  31c39e:	b023      	add	sp, #140
  31c3a0:	bc3c      	pop	{r2, r3, r4, r5}
  31c3a2:	4690      	mov	r8, r2
  31c3a4:	4699      	mov	r9, r3
  31c3a6:	46a2      	mov	sl, r4
  31c3a8:	46ab      	mov	fp, r5
  31c3aa:	bdf0      	pop	{r4, r5, r6, r7, pc}
  31c3ac:	9a1c      	ldr	r2, [sp, #112]
  31c3ae:	23a4      	movs	r3, #164
  31c3b0:	00db      	lsls	r3, r3, #3
  31c3b2:	50e2      	str	r2, [r4, r3]
  31c3b4:	6872      	ldr	r2, [r6, #4]
  31c3b6:	4b28      	ldr	r3, [pc, #160]	(31c458 <_ZN9Character16checkDestinationEv+0x1c0>)
  31c3b8:	50e2      	str	r2, [r4, r3]
  31c3ba:	68b2      	ldr	r2, [r6, #8]
  31c3bc:	23a5      	movs	r3, #165
  31c3be:	00db      	lsls	r3, r3, #3
  31c3c0:	50e2      	str	r2, [r4, r3]
  31c3c2:	e7de      	b.n	31c382 <_ZN9Character16checkDestinationEv+0xea>
  31c3c4:	6822      	ldr	r2, [r4, #0]
  31c3c6:	2386      	movs	r3, #134
  31c3c8:	005b      	lsls	r3, r3, #1
  31c3ca:	58d3      	ldr	r3, [r2, r3]
  31c3cc:	1c20      	adds	r0, r4, #0
  31c3ce:	4798      	blx	r3
  31c3d0:	2800      	cmp	r0, #0
  31c3d2:	d100      	bne.n	31c3d6 <_ZN9Character16checkDestinationEv+0x13e>
  31c3d4:	e77e      	b.n	31c2d4 <_ZN9Character16checkDestinationEv+0x3c>
  31c3d6:	25ab      	movs	r5, #171
  31c3d8:	00ed      	lsls	r5, r5, #3
  31c3da:	5961      	ldr	r1, [r4, r5]
  31c3dc:	ab19      	add	r3, sp, #100
  31c3de:	469a      	mov	sl, r3
  31c3e0:	680b      	ldr	r3, [r1, #0]
  31c3e2:	4650      	mov	r0, sl
  31c3e4:	6ddb      	ldr	r3, [r3, #92]
  31c3e6:	4798      	blx	r3
  31c3e8:	5965      	ldr	r5, [r4, r5]
  31c3ea:	aa16      	add	r2, sp, #88
  31c3ec:	1c10      	adds	r0, r2, #0
  31c3ee:	682b      	ldr	r3, [r5, #0]
  31c3f0:	1c29      	adds	r1, r5, #0
  31c3f2:	4690      	mov	r8, r2
  31c3f4:	6ddb      	ldr	r3, [r3, #92]
  31c3f6:	4798      	blx	r3
  31c3f8:	23a3      	movs	r3, #163
  31c3fa:	00db      	lsls	r3, r3, #3
  31c3fc:	58e0      	ldr	r0, [r4, r3]
  31c3fe:	4643      	mov	r3, r8
  31c400:	6859      	ldr	r1, [r3, #4]
  31c402:	f762 ea50 	blx	27e8a4 <_stack+0x1fe8a4>
  31c406:	4b12      	ldr	r3, [pc, #72]	(31c450 <_ZN9Character16checkDestinationEv+0x1b8>)
  31c408:	4642      	mov	r2, r8
  31c40a:	6891      	ldr	r1, [r2, #8]
  31c40c:	4683      	mov	fp, r0
  31c40e:	58e0      	ldr	r0, [r4, r3]
  31c410:	f762 ea48 	blx	27e8a4 <_stack+0x1fe8a4>
  31c414:	ab13      	add	r3, sp, #76
  31c416:	4698      	mov	r8, r3
  31c418:	4b0e      	ldr	r3, [pc, #56]	(31c454 <_ZN9Character16checkDestinationEv+0x1bc>)
  31c41a:	4681      	mov	r9, r0
  31c41c:	9916      	ldr	r1, [sp, #88]
  31c41e:	58e0      	ldr	r0, [r4, r3]
  31c420:	f762 ea40 	blx	27e8a4 <_stack+0x1fe8a4>
  31c424:	4642      	mov	r2, r8
  31c426:	465b      	mov	r3, fp
  31c428:	6053      	str	r3, [r2, #4]
  31c42a:	464b      	mov	r3, r9
  31c42c:	6093      	str	r3, [r2, #8]
  31c42e:	2201      	movs	r2, #1
  31c430:	2300      	movs	r3, #0
  31c432:	9013      	str	r0, [sp, #76]
  31c434:	9201      	str	r2, [sp, #4]
  31c436:	1c28      	adds	r0, r5, #0
  31c438:	4651      	mov	r1, sl
  31c43a:	4642      	mov	r2, r8
  31c43c:	9300      	str	r3, [sp, #0]
  31c43e:	9702      	str	r7, [sp, #8]
  31c440:	9303      	str	r3, [sp, #12]
  31c442:	9304      	str	r3, [sp, #16]
  31c444:	9605      	str	r6, [sp, #20]
  31c446:	f783 fbd5 	bl	29fbf4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_>
  31c44a:	e789      	b.n	31c360 <_ZN9Character16checkDestinationEv+0xc8>
  31c44c:	00000584 	.word	0x00000584
  31c450:	0000051c 	.word	0x0000051c
  31c454:	00000514 	.word	0x00000514
  31c458:	00000524 	.word	0x00000524
