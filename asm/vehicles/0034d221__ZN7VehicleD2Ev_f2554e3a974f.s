/* _ZN7VehicleD2Ev
 * Vehicle::~Vehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59378
 * Address: 0x0034d221  Size: 0x298
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59378
 * Status: analysis listing
 */

0034d220 <_ZN7VehicleD2Ev>:
  34d220:	b5f0      	push	{r4, r5, r6, r7, lr}
  34d222:	4647      	mov	r7, r8
  34d224:	b480      	push	{r7}
  34d226:	4d99      	ldr	r5, [pc, #612]	(34d48c <_ZN7VehicleD2Ev+0x26c>)
  34d228:	4b99      	ldr	r3, [pc, #612]	(34d490 <_ZN7VehicleD2Ev+0x270>)
  34d22a:	4f9a      	ldr	r7, [pc, #616]	(34d494 <_ZN7VehicleD2Ev+0x274>)
  34d22c:	447d      	add	r5, pc
  34d22e:	58eb      	ldr	r3, [r5, r3]
  34d230:	1c04      	adds	r4, r0, #0
  34d232:	2101      	movs	r1, #1
  34d234:	1c1a      	adds	r2, r3, #0
  34d236:	33a5      	adds	r3, #165
  34d238:	33ff      	adds	r3, #255
  34d23a:	3208      	adds	r2, #8
  34d23c:	62c3      	str	r3, [r0, #44]
  34d23e:	6002      	str	r2, [r0, #0]
  34d240:	b084      	sub	sp, #16
  34d242:	f7fe ff05 	bl	34c050 <_ZN7Vehicle14_cleanupSoundsEb>
  34d246:	1c20      	adds	r0, r4, #0
  34d248:	f7ff f816 	bl	34c278 <_ZN7Vehicle9stopSirenEv>
  34d24c:	59ee      	ldr	r6, [r5, r7]
  34d24e:	23c0      	movs	r3, #192
  34d250:	005b      	lsls	r3, r3, #1
  34d252:	6831      	ldr	r1, [r6, #0]
  34d254:	58e3      	ldr	r3, [r4, r3]
  34d256:	4688      	mov	r8, r1
  34d258:	1c08      	adds	r0, r1, #0
  34d25a:	03da      	lsls	r2, r3, #15
  34d25c:	d500      	bpl.n	34d260 <_ZN7VehicleD2Ev+0x40>
  34d25e:	e0d9      	b.n	34d414 <_ZN7VehicleD2Ev+0x1f4>
  34d260:	2800      	cmp	r0, #0
  34d262:	d00d      	beq.n	34d280 <_ZN7VehicleD2Ev+0x60>
  34d264:	6803      	ldr	r3, [r0, #0]
  34d266:	6c5b      	ldr	r3, [r3, #68]
  34d268:	4798      	blx	r3
  34d26a:	4284      	cmp	r4, r0
  34d26c:	d100      	bne.n	34d270 <_ZN7VehicleD2Ev+0x50>
  34d26e:	e0ef      	b.n	34d450 <_ZN7VehicleD2Ev+0x230>
  34d270:	59eb      	ldr	r3, [r5, r7]
  34d272:	681a      	ldr	r2, [r3, #0]
  34d274:	23e2      	movs	r3, #226
  34d276:	00db      	lsls	r3, r3, #3
  34d278:	58d3      	ldr	r3, [r2, r3]
  34d27a:	429c      	cmp	r4, r3
  34d27c:	d100      	bne.n	34d280 <_ZN7VehicleD2Ev+0x60>
  34d27e:	e0fa      	b.n	34d476 <_ZN7VehicleD2Ev+0x256>
  34d280:	2794      	movs	r7, #148
  34d282:	00bf      	lsls	r7, r7, #2
  34d284:	59e3      	ldr	r3, [r4, r7]
  34d286:	2b00      	cmp	r3, #0
  34d288:	d01c      	beq.n	34d2c4 <_ZN7VehicleD2Ev+0xa4>
  34d28a:	1c20      	adds	r0, r4, #0
  34d28c:	f7f8 fc16 	bl	345abc <_ZN7Vehicle13DestroyWheelsEv>
  34d290:	59e1      	ldr	r1, [r4, r7]
  34d292:	2390      	movs	r3, #144
  34d294:	4698      	mov	r8, r3
  34d296:	58ce      	ldr	r6, [r1, r3]
  34d298:	2e00      	cmp	r6, #0
  34d29a:	d00a      	beq.n	34d2b2 <_ZN7VehicleD2Ev+0x92>
  34d29c:	1c30      	adds	r0, r6, #0
  34d29e:	f741 fa79 	bl	28e794 <_ZN13Box2DUserInfoD1Ev>
  34d2a2:	1c30      	adds	r0, r6, #0
  34d2a4:	f742 f988 	bl	28f5b8 <_ZN13Box2DUserInfo4FreeEPv>
  34d2a8:	59e3      	ldr	r3, [r4, r7]
  34d2aa:	4641      	mov	r1, r8
  34d2ac:	2200      	movs	r2, #0
  34d2ae:	505a      	str	r2, [r3, r1]
  34d2b0:	59e1      	ldr	r1, [r4, r7]
  34d2b2:	4b79      	ldr	r3, [pc, #484]	(34d498 <_ZN7VehicleD2Ev+0x278>)
  34d2b4:	58eb      	ldr	r3, [r5, r3]
  34d2b6:	6818      	ldr	r0, [r3, #0]
  34d2b8:	f21f fc52 	bl	56cb60 <_ZN7b2World11DestroyBodyEP6b2Body>
  34d2bc:	2394      	movs	r3, #148
  34d2be:	009b      	lsls	r3, r3, #2
  34d2c0:	2200      	movs	r2, #0
  34d2c2:	50e2      	str	r2, [r4, r3]
  34d2c4:	69a6      	ldr	r6, [r4, #24]
  34d2c6:	2e00      	cmp	r6, #0
  34d2c8:	d005      	beq.n	34d2d6 <_ZN7VehicleD2Ev+0xb6>
  34d2ca:	1c30      	adds	r0, r6, #0
  34d2cc:	f75f f816 	bl	2ac2fc <_ZN16PhysicAttributesD1Ev>
  34d2d0:	1c30      	adds	r0, r6, #0
  34d2d2:	f734 f8a7 	bl	281424 <_ZdlPv>
  34d2d6:	2300      	movs	r3, #0
  34d2d8:	61a3      	str	r3, [r4, #24]
  34d2da:	4b70      	ldr	r3, [pc, #448]	(34d49c <_ZN7VehicleD2Ev+0x27c>)
  34d2dc:	a901      	add	r1, sp, #4
  34d2de:	608c      	str	r4, [r1, #8]
  34d2e0:	58eb      	ldr	r3, [r5, r3]
  34d2e2:	6818      	ldr	r0, [r3, #0]
  34d2e4:	2315      	movs	r3, #21
  34d2e6:	604b      	str	r3, [r1, #4]
  34d2e8:	4b6d      	ldr	r3, [pc, #436]	(34d4a0 <_ZN7VehicleD2Ev+0x280>)
  34d2ea:	58eb      	ldr	r3, [r5, r3]
  34d2ec:	3308      	adds	r3, #8
  34d2ee:	9301      	str	r3, [sp, #4]
  34d2f0:	f023 fe84 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  34d2f4:	4b6b      	ldr	r3, [pc, #428]	(34d4a4 <_ZN7VehicleD2Ev+0x284>)
  34d2f6:	58eb      	ldr	r3, [r5, r3]
  34d2f8:	3308      	adds	r3, #8
  34d2fa:	9301      	str	r3, [sp, #4]
  34d2fc:	23e8      	movs	r3, #232
  34d2fe:	005b      	lsls	r3, r3, #1
  34d300:	58e6      	ldr	r6, [r4, r3]
  34d302:	2e00      	cmp	r6, #0
  34d304:	d005      	beq.n	34d312 <_ZN7VehicleD2Ev+0xf2>
  34d306:	1c30      	adds	r0, r6, #0
  34d308:	f01e fb7e 	bl	36ba08 <_ZN9CarSoundsD1Ev>
  34d30c:	1c30      	adds	r0, r6, #0
  34d30e:	f734 f889 	bl	281424 <_ZdlPv>
  34d312:	23ea      	movs	r3, #234
  34d314:	005b      	lsls	r3, r3, #1
  34d316:	58e6      	ldr	r6, [r4, r3]
  34d318:	2e00      	cmp	r6, #0
  34d31a:	d005      	beq.n	34d328 <_ZN7VehicleD2Ev+0x108>
  34d31c:	1c30      	adds	r0, r6, #0
  34d31e:	f01c ff49 	bl	36a1b4 <_ZN18CarSoundParametersD1Ev>
  34d322:	1c30      	adds	r0, r6, #0
  34d324:	f734 f87e 	bl	281424 <_ZdlPv>
  34d328:	23a5      	movs	r3, #165
  34d32a:	009b      	lsls	r3, r3, #2
  34d32c:	58e0      	ldr	r0, [r4, r3]
  34d32e:	2800      	cmp	r0, #0
  34d330:	d001      	beq.n	34d336 <_ZN7VehicleD2Ev+0x116>
  34d332:	f734 f871 	bl	281418 <_ZdaPv>
  34d336:	23a5      	movs	r3, #165
  34d338:	009b      	lsls	r3, r3, #2
  34d33a:	2200      	movs	r2, #0
  34d33c:	50e2      	str	r2, [r4, r3]
  34d33e:	23a6      	movs	r3, #166
  34d340:	009b      	lsls	r3, r3, #2
  34d342:	58e0      	ldr	r0, [r4, r3]
  34d344:	2800      	cmp	r0, #0
  34d346:	d001      	beq.n	34d34c <_ZN7VehicleD2Ev+0x12c>
  34d348:	f734 f866 	bl	281418 <_ZdaPv>
  34d34c:	23a6      	movs	r3, #166
  34d34e:	009b      	lsls	r3, r3, #2
  34d350:	2200      	movs	r2, #0
  34d352:	50e2      	str	r2, [r4, r3]
  34d354:	23f1      	movs	r3, #241
  34d356:	009b      	lsls	r3, r3, #2
  34d358:	58e3      	ldr	r3, [r4, r3]
  34d35a:	2b00      	cmp	r3, #0
  34d35c:	d005      	beq.n	34d36a <_ZN7VehicleD2Ev+0x14a>
  34d35e:	681a      	ldr	r2, [r3, #0]
  34d360:	3a0c      	subs	r2, #12
  34d362:	6810      	ldr	r0, [r2, #0]
  34d364:	1818      	adds	r0, r3, r0
  34d366:	f734 fec1 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  34d36a:	4b4f      	ldr	r3, [pc, #316]	(34d4a8 <_ZN7VehicleD2Ev+0x288>)
  34d36c:	58ea      	ldr	r2, [r5, r3]
  34d36e:	2324      	movs	r3, #36
  34d370:	5ce3      	ldrb	r3, [r4, r3]
  34d372:	5cd3      	ldrb	r3, [r2, r3]
  34d374:	2bff      	cmp	r3, #255
  34d376:	d059      	beq.n	34d42c <_ZN7VehicleD2Ev+0x20c>
  34d378:	2384      	movs	r3, #132
  34d37a:	58e3      	ldr	r3, [r4, r3]
  34d37c:	2b00      	cmp	r3, #0
  34d37e:	dd08      	ble.n	34d392 <_ZN7VehicleD2Ev+0x172>
  34d380:	2388      	movs	r3, #136
  34d382:	58e0      	ldr	r0, [r4, r3]
  34d384:	2800      	cmp	r0, #0
  34d386:	d001      	beq.n	34d38c <_ZN7VehicleD2Ev+0x16c>
  34d388:	f734 f846 	bl	281418 <_ZdaPv>
  34d38c:	2200      	movs	r2, #0
  34d38e:	2388      	movs	r3, #136
  34d390:	50e2      	str	r2, [r4, r3]
  34d392:	23ce      	movs	r3, #206
  34d394:	009b      	lsls	r3, r3, #2
  34d396:	58e2      	ldr	r2, [r4, r3]
  34d398:	23cf      	movs	r3, #207
  34d39a:	009b      	lsls	r3, r3, #2
  34d39c:	58e1      	ldr	r1, [r4, r3]
  34d39e:	428a      	cmp	r2, r1
  34d3a0:	d000      	beq.n	34d3a4 <_ZN7VehicleD2Ev+0x184>
  34d3a2:	50e2      	str	r2, [r4, r3]
  34d3a4:	4a41      	ldr	r2, [pc, #260]	(34d4ac <_ZN7VehicleD2Ev+0x28c>)
  34d3a6:	2382      	movs	r3, #130
  34d3a8:	00db      	lsls	r3, r3, #3
  34d3aa:	58e3      	ldr	r3, [r4, r3]
  34d3ac:	58a1      	ldr	r1, [r4, r2]
  34d3ae:	428b      	cmp	r3, r1
  34d3b0:	d001      	beq.n	34d3b6 <_ZN7VehicleD2Ev+0x196>
  34d3b2:	50a3      	str	r3, [r4, r2]
  34d3b4:	1c19      	adds	r1, r3, #0
  34d3b6:	2900      	cmp	r1, #0
  34d3b8:	d009      	beq.n	34d3ce <_ZN7VehicleD2Ev+0x1ae>
  34d3ba:	2383      	movs	r3, #131
  34d3bc:	2283      	movs	r2, #131
  34d3be:	00d2      	lsls	r2, r2, #3
  34d3c0:	00db      	lsls	r3, r3, #3
  34d3c2:	18a0      	adds	r0, r4, r2
  34d3c4:	58e2      	ldr	r2, [r4, r3]
  34d3c6:	1a52      	subs	r2, r2, r1
  34d3c8:	1092      	asrs	r2, r2, #2
  34d3ca:	f7fb fabf 	bl	34894c <_ZNSaIP9CharacterE10deallocateEPS0_j>
  34d3ce:	23d2      	movs	r3, #210
  34d3d0:	009b      	lsls	r3, r3, #2
  34d3d2:	18e0      	adds	r0, r4, r3
  34d3d4:	f75b fbf4 	bl	2a8bc0 <_ZN13CollisionMeshD1Ev>
  34d3d8:	23ce      	movs	r3, #206
  34d3da:	009b      	lsls	r3, r3, #2
  34d3dc:	58e0      	ldr	r0, [r4, r3]
  34d3de:	2800      	cmp	r0, #0
  34d3e0:	d002      	beq.n	34d3e8 <_ZN7VehicleD2Ev+0x1c8>
  34d3e2:	2100      	movs	r1, #0
  34d3e4:	f733 ffe8 	bl	2813b8 <_Z10CustomFreePvi>
  34d3e8:	23e0      	movs	r3, #224
  34d3ea:	005b      	lsls	r3, r3, #1
  34d3ec:	58e0      	ldr	r0, [r4, r3]
  34d3ee:	2800      	cmp	r0, #0
  34d3f0:	d001      	beq.n	34d3f6 <_ZN7VehicleD2Ev+0x1d6>
  34d3f2:	f734 fe7b 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  34d3f6:	23de      	movs	r3, #222
  34d3f8:	005b      	lsls	r3, r3, #1
  34d3fa:	58e0      	ldr	r0, [r4, r3]
  34d3fc:	2800      	cmp	r0, #0
  34d3fe:	d001      	beq.n	34d404 <_ZN7VehicleD2Ev+0x1e4>
  34d400:	f734 fe74 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  34d404:	1c20      	adds	r0, r4, #0
  34d406:	f754 ff8d 	bl	2a2324 <_ZN11LevelObjectD2Ev>
  34d40a:	b004      	add	sp, #16
  34d40c:	1c20      	adds	r0, r4, #0
  34d40e:	bc04      	pop	{r2}
  34d410:	4690      	mov	r8, r2
  34d412:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34d414:	2101      	movs	r1, #1
  34d416:	1c20      	adds	r0, r4, #0
  34d418:	4249      	negs	r1, r1
  34d41a:	f754 fc59 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  34d41e:	1c20      	adds	r0, r4, #0
  34d420:	2100      	movs	r1, #0
  34d422:	2201      	movs	r2, #1
  34d424:	f769 fa8a 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  34d428:	6830      	ldr	r0, [r6, #0]
  34d42a:	e719      	b.n	34d260 <_ZN7VehicleD2Ev+0x40>
  34d42c:	259c      	movs	r5, #156
  34d42e:	00ad      	lsls	r5, r5, #2
  34d430:	5963      	ldr	r3, [r4, r5]
  34d432:	2b00      	cmp	r3, #0
  34d434:	d0a0      	beq.n	34d378 <_ZN7VehicleD2Ev+0x158>
  34d436:	f734 ffe7 	bl	282408 <_ZN11Application11GetInstanceEv>
  34d43a:	4b1d      	ldr	r3, [pc, #116]	(34d4b0 <_ZN7VehicleD2Ev+0x290>)
  34d43c:	5961      	ldr	r1, [r4, r5]
  34d43e:	58c3      	ldr	r3, [r0, r3]
  34d440:	69db      	ldr	r3, [r3, #28]
  34d442:	6858      	ldr	r0, [r3, #4]
  34d444:	6803      	ldr	r3, [r0, #0]
  34d446:	6e1b      	ldr	r3, [r3, #96]
  34d448:	4798      	blx	r3
  34d44a:	2300      	movs	r3, #0
  34d44c:	5163      	str	r3, [r4, r5]
  34d44e:	e793      	b.n	34d378 <_ZN7VehicleD2Ev+0x158>
  34d450:	4640      	mov	r0, r8
  34d452:	2101      	movs	r1, #1
  34d454:	f7dc f82a 	bl	3294ac <_ZN6Player11stopDrivingEb>
  34d458:	4641      	mov	r1, r8
  34d45a:	680b      	ldr	r3, [r1, #0]
  34d45c:	4640      	mov	r0, r8
  34d45e:	2100      	movs	r1, #0
  34d460:	6a5b      	ldr	r3, [r3, #36]
  34d462:	4798      	blx	r3
  34d464:	4b13      	ldr	r3, [pc, #76]	(34d4b4 <_ZN7VehicleD2Ev+0x294>)
  34d466:	4641      	mov	r1, r8
  34d468:	2200      	movs	r2, #0
  34d46a:	50ca      	str	r2, [r1, r3]
  34d46c:	4640      	mov	r0, r8
  34d46e:	2100      	movs	r1, #0
  34d470:	f7dd f8be 	bl	32a5f0 <_ZN6Player18setLastUsedVehicleEP7Vehicle>
  34d474:	e6fc      	b.n	34d270 <_ZN7VehicleD2Ev+0x50>
  34d476:	4640      	mov	r0, r8
  34d478:	2100      	movs	r1, #0
  34d47a:	f7da f8c1 	bl	327600 <_ZN6Player10initMoveToEPK7Vehicle>
  34d47e:	4642      	mov	r2, r8
  34d480:	6813      	ldr	r3, [r2, #0]
  34d482:	4640      	mov	r0, r8
  34d484:	6a1b      	ldr	r3, [r3, #32]
  34d486:	4798      	blx	r3
  34d488:	e6fa      	b.n	34d280 <_ZN7VehicleD2Ev+0x60>
  34d48a:	46c0      	nop			(mov r8, r8)
  34d48c:	00326958 	.word	0x00326958
  34d490:	00001eb4 	.word	0x00001eb4
  34d494:	00002844 	.word	0x00002844
  34d498:	000012ac 	.word	0x000012ac
  34d49c:	00000504 	.word	0x00000504
  34d4a0:	000034c0 	.word	0x000034c0
  34d4a4:	0000092c 	.word	0x0000092c
  34d4a8:	00001e74 	.word	0x00001e74
  34d4ac:	00000414 	.word	0x00000414
  34d4b0:	000179bc 	.word	0x000179bc
  34d4b4:	00000704 	.word	0x00000704
