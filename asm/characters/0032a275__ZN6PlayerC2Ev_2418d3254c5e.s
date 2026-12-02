/* _ZN6PlayerC2Ev
 * Player::Player()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66143
 * Address: 0x0032a275  Size: 0x37c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66143
 * Status: analysis listing
 */

0032a274 <_ZN6PlayerC2Ev>:
  32a274:	b5f0      	push	{r4, r5, r6, r7, lr}
  32a276:	465f      	mov	r7, fp
  32a278:	4656      	mov	r6, sl
  32a27a:	464d      	mov	r5, r9
  32a27c:	4644      	mov	r4, r8
  32a27e:	b4f0      	push	{r4, r5, r6, r7}
  32a280:	4fae      	ldr	r7, [pc, #696]	(32a53c <_ZN6PlayerC2Ev+0x2c8>)
  32a282:	4baf      	ldr	r3, [pc, #700]	(32a540 <_ZN6PlayerC2Ev+0x2cc>)
  32a284:	1c04      	adds	r4, r0, #0
  32a286:	447f      	add	r7, pc
  32a288:	58fb      	ldr	r3, [r7, r3]
  32a28a:	b09d      	sub	sp, #116
  32a28c:	2600      	movs	r6, #0
  32a28e:	3308      	adds	r3, #8
  32a290:	c008      	stmia	r0!, {r3}
  32a292:	f7e8 fc49 	bl	312b28 <_ZN9CharacterC2Ev>
  32a296:	4bab      	ldr	r3, [pc, #684]	(32a544 <_ZN6PlayerC2Ev+0x2d0>)
  32a298:	2196      	movs	r1, #150
  32a29a:	0089      	lsls	r1, r1, #2
  32a29c:	58fb      	ldr	r3, [r7, r3]
  32a29e:	2500      	movs	r5, #0
  32a2a0:	1c1a      	adds	r2, r3, #0
  32a2a2:	3208      	adds	r2, #8
  32a2a4:	6022      	str	r2, [r4, #0]
  32a2a6:	32b0      	adds	r2, #176
  32a2a8:	6062      	str	r2, [r4, #4]
  32a2aa:	22f5      	movs	r2, #245
  32a2ac:	185b      	adds	r3, r3, r1
  32a2ae:	0092      	lsls	r2, r2, #2
  32a2b0:	50a3      	str	r3, [r4, r2]
  32a2b2:	23e0      	movs	r3, #224
  32a2b4:	00db      	lsls	r3, r3, #3
  32a2b6:	50e6      	str	r6, [r4, r3]
  32a2b8:	4ba3      	ldr	r3, [pc, #652]	(32a548 <_ZN6PlayerC2Ev+0x2d4>)
  32a2ba:	2201      	movs	r2, #1
  32a2bc:	4690      	mov	r8, r2
  32a2be:	50e5      	str	r5, [r4, r3]
  32a2c0:	23e1      	movs	r3, #225
  32a2c2:	00db      	lsls	r3, r3, #3
  32a2c4:	50e5      	str	r5, [r4, r3]
  32a2c6:	4ba1      	ldr	r3, [pc, #644]	(32a54c <_ZN6PlayerC2Ev+0x2d8>)
  32a2c8:	50e5      	str	r5, [r4, r3]
  32a2ca:	23e2      	movs	r3, #226
  32a2cc:	00db      	lsls	r3, r3, #3
  32a2ce:	50e5      	str	r5, [r4, r3]
  32a2d0:	4b9f      	ldr	r3, [pc, #636]	(32a550 <_ZN6PlayerC2Ev+0x2dc>)
  32a2d2:	54e2      	strb	r2, [r4, r3]
  32a2d4:	3301      	adds	r3, #1
  32a2d6:	54e5      	strb	r5, [r4, r3]
  32a2d8:	3301      	adds	r3, #1
  32a2da:	54e5      	strb	r5, [r4, r3]
  32a2dc:	23e3      	movs	r3, #227
  32a2de:	00db      	lsls	r3, r3, #3
  32a2e0:	50e6      	str	r6, [r4, r3]
  32a2e2:	4b9c      	ldr	r3, [pc, #624]	(32a554 <_ZN6PlayerC2Ev+0x2e0>)
  32a2e4:	54e5      	strb	r5, [r4, r3]
  32a2e6:	23e4      	movs	r3, #228
  32a2e8:	00db      	lsls	r3, r3, #3
  32a2ea:	50e5      	str	r5, [r4, r3]
  32a2ec:	4b9a      	ldr	r3, [pc, #616]	(32a558 <_ZN6PlayerC2Ev+0x2e4>)
  32a2ee:	50e2      	str	r2, [r4, r3]
  32a2f0:	23e5      	movs	r3, #229
  32a2f2:	00db      	lsls	r3, r3, #3
  32a2f4:	50e5      	str	r5, [r4, r3]
  32a2f6:	4b99      	ldr	r3, [pc, #612]	(32a55c <_ZN6PlayerC2Ev+0x2e8>)
  32a2f8:	4a99      	ldr	r2, [pc, #612]	(32a560 <_ZN6PlayerC2Ev+0x2ec>)
  32a2fa:	50e6      	str	r6, [r4, r3]
  32a2fc:	23e9      	movs	r3, #233
  32a2fe:	00db      	lsls	r3, r3, #3
  32a300:	54e5      	strb	r5, [r4, r3]
  32a302:	4b98      	ldr	r3, [pc, #608]	(32a564 <_ZN6PlayerC2Ev+0x2f0>)
  32a304:	54e5      	strb	r5, [r4, r3]
  32a306:	3303      	adds	r3, #3
  32a308:	50e2      	str	r2, [r4, r3]
  32a30a:	23ea      	movs	r3, #234
  32a30c:	00db      	lsls	r3, r3, #3
  32a30e:	54e5      	strb	r5, [r4, r3]
  32a310:	2301      	movs	r3, #1
  32a312:	4259      	negs	r1, r3
  32a314:	4b94      	ldr	r3, [pc, #592]	(32a568 <_ZN6PlayerC2Ev+0x2f4>)
  32a316:	4a95      	ldr	r2, [pc, #596]	(32a56c <_ZN6PlayerC2Ev+0x2f8>)
  32a318:	4689      	mov	r9, r1
  32a31a:	50e1      	str	r1, [r4, r3]
  32a31c:	23ec      	movs	r3, #236
  32a31e:	00db      	lsls	r3, r3, #3
  32a320:	50e5      	str	r5, [r4, r3]
  32a322:	4b93      	ldr	r3, [pc, #588]	(32a570 <_ZN6PlayerC2Ev+0x2fc>)
  32a324:	4641      	mov	r1, r8
  32a326:	50e5      	str	r5, [r4, r3]
  32a328:	23ed      	movs	r3, #237
  32a32a:	00db      	lsls	r3, r3, #3
  32a32c:	50e5      	str	r5, [r4, r3]
  32a32e:	4b91      	ldr	r3, [pc, #580]	(32a574 <_ZN6PlayerC2Ev+0x300>)
  32a330:	50e5      	str	r5, [r4, r3]
  32a332:	23ef      	movs	r3, #239
  32a334:	00db      	lsls	r3, r3, #3
  32a336:	50e5      	str	r5, [r4, r3]
  32a338:	18a3      	adds	r3, r4, r2
  32a33a:	601d      	str	r5, [r3, #0]
  32a33c:	605d      	str	r5, [r3, #4]
  32a33e:	609d      	str	r5, [r3, #8]
  32a340:	615d      	str	r5, [r3, #20]
  32a342:	619d      	str	r5, [r3, #24]
  32a344:	23f3      	movs	r3, #243
  32a346:	00db      	lsls	r3, r3, #3
  32a348:	50e1      	str	r1, [r4, r3]
  32a34a:	4b8b      	ldr	r3, [pc, #556]	(32a578 <_ZN6PlayerC2Ev+0x304>)
  32a34c:	2204      	movs	r2, #4
  32a34e:	50e2      	str	r2, [r4, r3]
  32a350:	23f4      	movs	r3, #244
  32a352:	00db      	lsls	r3, r3, #3
  32a354:	50e5      	str	r5, [r4, r3]
  32a356:	4b89      	ldr	r3, [pc, #548]	(32a57c <_ZN6PlayerC2Ev+0x308>)
  32a358:	2200      	movs	r2, #0
  32a35a:	4692      	mov	sl, r2
  32a35c:	50e5      	str	r5, [r4, r3]
  32a35e:	23f5      	movs	r3, #245
  32a360:	00db      	lsls	r3, r3, #3
  32a362:	50e5      	str	r5, [r4, r3]
  32a364:	4b86      	ldr	r3, [pc, #536]	(32a580 <_ZN6PlayerC2Ev+0x30c>)
  32a366:	50e5      	str	r5, [r4, r3]
  32a368:	23f6      	movs	r3, #246
  32a36a:	00db      	lsls	r3, r3, #3
  32a36c:	50e5      	str	r5, [r4, r3]
  32a36e:	4b85      	ldr	r3, [pc, #532]	(32a584 <_ZN6PlayerC2Ev+0x310>)
  32a370:	50e5      	str	r5, [r4, r3]
  32a372:	23f7      	movs	r3, #247
  32a374:	00db      	lsls	r3, r3, #3
  32a376:	50e5      	str	r5, [r4, r3]
  32a378:	4b83      	ldr	r3, [pc, #524]	(32a588 <_ZN6PlayerC2Ev+0x314>)
  32a37a:	50e6      	str	r6, [r4, r3]
  32a37c:	23f8      	movs	r3, #248
  32a37e:	00db      	lsls	r3, r3, #3
  32a380:	50e6      	str	r6, [r4, r3]
  32a382:	4b82      	ldr	r3, [pc, #520]	(32a58c <_ZN6PlayerC2Ev+0x318>)
  32a384:	50e6      	str	r6, [r4, r3]
  32a386:	23f9      	movs	r3, #249
  32a388:	00db      	lsls	r3, r3, #3
  32a38a:	54e5      	strb	r5, [r4, r3]
  32a38c:	4b80      	ldr	r3, [pc, #512]	(32a590 <_ZN6PlayerC2Ev+0x31c>)
  32a38e:	50e6      	str	r6, [r4, r3]
  32a390:	23fa      	movs	r3, #250
  32a392:	00db      	lsls	r3, r3, #3
  32a394:	50e6      	str	r6, [r4, r3]
  32a396:	4b7f      	ldr	r3, [pc, #508]	(32a594 <_ZN6PlayerC2Ev+0x320>)
  32a398:	50e6      	str	r6, [r4, r3]
  32a39a:	23fb      	movs	r3, #251
  32a39c:	00db      	lsls	r3, r3, #3
  32a39e:	52e5      	strh	r5, [r4, r3]
  32a3a0:	4b7d      	ldr	r3, [pc, #500]	(32a598 <_ZN6PlayerC2Ev+0x324>)
  32a3a2:	52e5      	strh	r5, [r4, r3]
  32a3a4:	3302      	adds	r3, #2
  32a3a6:	50e5      	str	r5, [r4, r3]
  32a3a8:	23fc      	movs	r3, #252
  32a3aa:	00db      	lsls	r3, r3, #3
  32a3ac:	50e5      	str	r5, [r4, r3]
  32a3ae:	4b7b      	ldr	r3, [pc, #492]	(32a59c <_ZN6PlayerC2Ev+0x328>)
  32a3b0:	50e5      	str	r5, [r4, r3]
  32a3b2:	23fd      	movs	r3, #253
  32a3b4:	00db      	lsls	r3, r3, #3
  32a3b6:	54e2      	strb	r2, [r4, r3]
  32a3b8:	4b79      	ldr	r3, [pc, #484]	(32a5a0 <_ZN6PlayerC2Ev+0x32c>)
  32a3ba:	58fb      	ldr	r3, [r7, r3]
  32a3bc:	6818      	ldr	r0, [r3, #0]
  32a3be:	f79d fd87 	bl	2c7ed0 <_ZN13WeaponManager14getWeaponInfosEv>
  32a3c2:	4b78      	ldr	r3, [pc, #480]	(32a5a4 <_ZN6PlayerC2Ev+0x330>)
  32a3c4:	22eb      	movs	r2, #235
  32a3c6:	00d2      	lsls	r2, r2, #3
  32a3c8:	50e0      	str	r0, [r4, r3]
  32a3ca:	18a3      	adds	r3, r4, r2
  32a3cc:	601d      	str	r5, [r3, #0]
  32a3ce:	605d      	str	r5, [r3, #4]
  32a3d0:	4b75      	ldr	r3, [pc, #468]	(32a5a8 <_ZN6PlayerC2Ev+0x334>)
  32a3d2:	58fb      	ldr	r3, [r7, r3]
  32a3d4:	601c      	str	r4, [r3, #0]
  32a3d6:	f758 f817 	bl	282408 <_ZN11Application11GetInstanceEv>
  32a3da:	4b74      	ldr	r3, [pc, #464]	(32a5ac <_ZN6PlayerC2Ev+0x338>)
  32a3dc:	4641      	mov	r1, r8
  32a3de:	58c3      	ldr	r3, [r0, r3]
  32a3e0:	2058      	movs	r0, #88
  32a3e2:	9301      	str	r3, [sp, #4]
  32a3e4:	23b1      	movs	r3, #177
  32a3e6:	00db      	lsls	r3, r3, #3
  32a3e8:	58e2      	ldr	r2, [r4, r3]
  32a3ea:	1212      	asrs	r2, r2, #8
  32a3ec:	0212      	lsls	r2, r2, #8
  32a3ee:	430a      	orrs	r2, r1
  32a3f0:	496f      	ldr	r1, [pc, #444]	(32a5b0 <_ZN6PlayerC2Ev+0x33c>)
  32a3f2:	50e2      	str	r2, [r4, r3]
  32a3f4:	4a6f      	ldr	r2, [pc, #444]	(32a5b4 <_ZN6PlayerC2Ev+0x340>)
  32a3f6:	1879      	adds	r1, r7, r1
  32a3f8:	2301      	movs	r3, #1
  32a3fa:	f757 f891 	bl	281520 <_Z11CustomAllocjPKcii>
  32a3fe:	2301      	movs	r3, #1
  32a400:	4683      	mov	fp, r0
  32a402:	2101      	movs	r1, #1
  32a404:	2200      	movs	r2, #0
  32a406:	f77e f8f3 	bl	2a85f0 <_ZN16PhysicAttributesC1EiP6b2Bodyb>
  32a40a:	465a      	mov	r2, fp
  32a40c:	61e2      	str	r2, [r4, #28]
  32a40e:	1c20      	adds	r0, r4, #0
  32a410:	2100      	movs	r1, #0
  32a412:	2200      	movs	r2, #0
  32a414:	f7ff fb0c 	bl	329a30 <_ZN6Player10_SetTargetEP11LevelObjectb>
  32a418:	a90d      	add	r1, sp, #52
  32a41a:	4642      	mov	r2, r8
  32a41c:	2328      	movs	r3, #40
  32a41e:	54ca      	strb	r2, [r1, r3]
  32a420:	4652      	mov	r2, sl
  32a422:	2329      	movs	r3, #41
  32a424:	54ca      	strb	r2, [r1, r3]
  32a426:	232a      	movs	r3, #42
  32a428:	54ca      	strb	r2, [r1, r3]
  32a42a:	232b      	movs	r3, #43
  32a42c:	54ca      	strb	r2, [r1, r3]
  32a42e:	4b62      	ldr	r3, [pc, #392]	(32a5b8 <_ZN6PlayerC2Ev+0x344>)
  32a430:	604e      	str	r6, [r1, #4]
  32a432:	608e      	str	r6, [r1, #8]
  32a434:	58fb      	ldr	r3, [r7, r3]
  32a436:	60ce      	str	r6, [r1, #12]
  32a438:	610d      	str	r5, [r1, #16]
  32a43a:	614e      	str	r6, [r1, #20]
  32a43c:	618e      	str	r6, [r1, #24]
  32a43e:	61ce      	str	r6, [r1, #28]
  32a440:	620e      	str	r6, [r1, #32]
  32a442:	624e      	str	r6, [r1, #36]
  32a444:	6818      	ldr	r0, [r3, #0]
  32a446:	960d      	str	r6, [sp, #52]
  32a448:	f242 fbf0 	bl	56cc2c <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  32a44c:	4b5b      	ldr	r3, [pc, #364]	(32a5bc <_ZN6PlayerC2Ev+0x348>)
  32a44e:	a902      	add	r1, sp, #8
  32a450:	464a      	mov	r2, r9
  32a452:	50e0      	str	r0, [r4, r3]
  32a454:	469b      	mov	fp, r3
  32a456:	4653      	mov	r3, sl
  32a458:	760b      	strb	r3, [r1, #24]
  32a45a:	4b59      	ldr	r3, [pc, #356]	(32a5c0 <_ZN6PlayerC2Ev+0x34c>)
  32a45c:	838a      	strh	r2, [r1, #28]
  32a45e:	22fe      	movs	r2, #254
  32a460:	58fb      	ldr	r3, [r7, r3]
  32a462:	0592      	lsls	r2, r2, #22
  32a464:	83cd      	strh	r5, [r1, #30]
  32a466:	3308      	adds	r3, #8
  32a468:	9302      	str	r3, [sp, #8]
  32a46a:	4b56      	ldr	r3, [pc, #344]	(32a5c4 <_ZN6PlayerC2Ev+0x350>)
  32a46c:	608d      	str	r5, [r1, #8]
  32a46e:	610e      	str	r6, [r1, #16]
  32a470:	628b      	str	r3, [r1, #40]
  32a472:	60cb      	str	r3, [r1, #12]
  32a474:	2302      	movs	r3, #2
  32a476:	604d      	str	r5, [r1, #4]
  32a478:	620e      	str	r6, [r1, #32]
  32a47a:	624e      	str	r6, [r1, #36]
  32a47c:	614a      	str	r2, [r1, #20]
  32a47e:	834b      	strh	r3, [r1, #26]
  32a480:	69e3      	ldr	r3, [r4, #28]
  32a482:	466a      	mov	r2, sp
  32a484:	3222      	adds	r2, #34
  32a486:	681b      	ldr	r3, [r3, #0]
  32a488:	8812      	ldrh	r2, [r2, #0]
  32a48a:	269f      	movs	r6, #159
  32a48c:	3301      	adds	r3, #1
  32a48e:	00f6      	lsls	r6, r6, #3
  32a490:	83cb      	strh	r3, [r1, #30]
  32a492:	19a3      	adds	r3, r4, r6
  32a494:	801a      	strh	r2, [r3, #0]
  32a496:	4a4c      	ldr	r2, [pc, #304]	(32a5c8 <_ZN6PlayerC2Ev+0x354>)
  32a498:	3604      	adds	r6, #4
  32a49a:	18a3      	adds	r3, r4, r2
  32a49c:	aa09      	add	r2, sp, #36
  32a49e:	8812      	ldrh	r2, [r2, #0]
  32a4a0:	801a      	strh	r2, [r3, #0]
  32a4a2:	466a      	mov	r2, sp
  32a4a4:	3226      	adds	r2, #38
  32a4a6:	8812      	ldrh	r2, [r2, #0]
  32a4a8:	19a3      	adds	r3, r4, r6
  32a4aa:	2628      	movs	r6, #40
  32a4ac:	801a      	strh	r2, [r3, #0]
  32a4ae:	f23d fabb 	bl	567a28 <_ZN6b2Body11CreateShapeEP10b2ShapeDef>
  32a4b2:	4659      	mov	r1, fp
  32a4b4:	5860      	ldr	r0, [r4, r1]
  32a4b6:	f23d f8eb 	bl	567690 <_ZN6b2Body17SetMassFromShapesEv>
  32a4ba:	465a      	mov	r2, fp
  32a4bc:	58a0      	ldr	r0, [r4, r2]
  32a4be:	a918      	add	r1, sp, #96
  32a4c0:	6fc3      	ldr	r3, [r0, #124]
  32a4c2:	60cb      	str	r3, [r1, #12]
  32a4c4:	69c3      	ldr	r3, [r0, #28]
  32a4c6:	604b      	str	r3, [r1, #4]
  32a4c8:	6a03      	ldr	r3, [r0, #32]
  32a4ca:	608b      	str	r3, [r1, #8]
  32a4cc:	4b3f      	ldr	r3, [pc, #252]	(32a5cc <_ZN6PlayerC2Ev+0x358>)
  32a4ce:	9318      	str	r3, [sp, #96]
  32a4d0:	f23d f9e2 	bl	567898 <_ZN6b2Body7SetMassEPK10b2MassData>
  32a4d4:	9b01      	ldr	r3, [sp, #4]
  32a4d6:	6a18      	ldr	r0, [r3, #32]
  32a4d8:	6803      	ldr	r3, [r0, #0]
  32a4da:	68db      	ldr	r3, [r3, #12]
  32a4dc:	4798      	blx	r3
  32a4de:	4b3c      	ldr	r3, [pc, #240]	(32a5d0 <_ZN6PlayerC2Ev+0x35c>)
  32a4e0:	22af      	movs	r2, #175
  32a4e2:	00d2      	lsls	r2, r2, #3
  32a4e4:	50e0      	str	r0, [r4, r3]
  32a4e6:	2396      	movs	r3, #150
  32a4e8:	005b      	lsls	r3, r3, #1
  32a4ea:	50a3      	str	r3, [r4, r2]
  32a4ec:	4a39      	ldr	r2, [pc, #228]	(32a5d4 <_ZN6PlayerC2Ev+0x360>)
  32a4ee:	210b      	movs	r1, #11
  32a4f0:	50a3      	str	r3, [r4, r2]
  32a4f2:	2303      	movs	r3, #3
  32a4f4:	8123      	strh	r3, [r4, #8]
  32a4f6:	2302      	movs	r3, #2
  32a4f8:	425b      	negs	r3, r3
  32a4fa:	55a3      	strb	r3, [r4, r6]
  32a4fc:	4b36      	ldr	r3, [pc, #216]	(32a5d8 <_ZN6PlayerC2Ev+0x364>)
  32a4fe:	58fa      	ldr	r2, [r7, r3]
  32a500:	23fe      	movs	r3, #254
  32a502:	54d1      	strb	r1, [r2, r3]
  32a504:	4b35      	ldr	r3, [pc, #212]	(32a5dc <_ZN6PlayerC2Ev+0x368>)
  32a506:	4641      	mov	r1, r8
  32a508:	54e1      	strb	r1, [r4, r3]
  32a50a:	336b      	adds	r3, #107
  32a50c:	58e0      	ldr	r0, [r4, r3]
  32a50e:	4b34      	ldr	r3, [pc, #208]	(32a5e0 <_ZN6PlayerC2Ev+0x36c>)
  32a510:	58fb      	ldr	r3, [r7, r3]
  32a512:	6819      	ldr	r1, [r3, #0]
  32a514:	f79d fe2a 	bl	2c816c <_ZN12AIController11setBehaviorEPK8Behavior>
  32a518:	4b32      	ldr	r3, [pc, #200]	(32a5e4 <_ZN6PlayerC2Ev+0x370>)
  32a51a:	50e5      	str	r5, [r4, r3]
  32a51c:	f7e3 f9ac 	bl	30d878 <_ZN19CharacterSFXManager11getInstanceEv>
  32a520:	4931      	ldr	r1, [pc, #196]	(32a5e8 <_ZN6PlayerC2Ev+0x374>)
  32a522:	1879      	adds	r1, r7, r1
  32a524:	f041 fb10 	bl	36bb48 <_ZNK19CharacterSFXManager11getSoundSetEPKc>
  32a528:	4b30      	ldr	r3, [pc, #192]	(32a5ec <_ZN6PlayerC2Ev+0x378>)
  32a52a:	b01d      	add	sp, #116
  32a52c:	50e0      	str	r0, [r4, r3]
  32a52e:	1c20      	adds	r0, r4, #0
  32a530:	bc3c      	pop	{r2, r3, r4, r5}
  32a532:	4690      	mov	r8, r2
  32a534:	4699      	mov	r9, r3
  32a536:	46a2      	mov	sl, r4
  32a538:	46ab      	mov	fp, r5
  32a53a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32a53c:	003498fe 	.word	0x003498fe
  32a540:	00000efc 	.word	0x00000efc
  32a544:	00001fcc 	.word	0x00001fcc
  32a548:	00000704 	.word	0x00000704
  32a54c:	0000070c 	.word	0x0000070c
  32a550:	00000714 	.word	0x00000714
  32a554:	0000071c 	.word	0x0000071c
  32a558:	00000724 	.word	0x00000724
  32a55c:	00000744 	.word	0x00000744
  32a560:	00002710 	.word	0x00002710
  32a564:	00000749 	.word	0x00000749
  32a568:	00000754 	.word	0x00000754
  32a56c:	0000077c 	.word	0x0000077c
  32a570:	00000764 	.word	0x00000764
  32a574:	00000774 	.word	0x00000774
  32a578:	0000079c 	.word	0x0000079c
  32a57c:	000007a4 	.word	0x000007a4
  32a580:	000007ac 	.word	0x000007ac
  32a584:	000007b4 	.word	0x000007b4
  32a588:	000007bc 	.word	0x000007bc
  32a58c:	000007c4 	.word	0x000007c4
  32a590:	000007cc 	.word	0x000007cc
  32a594:	000007d4 	.word	0x000007d4
  32a598:	000007da 	.word	0x000007da
  32a59c:	000007e4 	.word	0x000007e4
  32a5a0:	00001224 	.word	0x00001224
  32a5a4:	000007ec 	.word	0x000007ec
  32a5a8:	00002844 	.word	0x00002844
  32a5ac:	000179bc 	.word	0x000179bc
  32a5b0:	fff4a3f4 	.word	0xfff4a3f4
  32a5b4:	000004c6 	.word	0x000004c6
  32a5b8:	000012ac 	.word	0x000012ac
  32a5bc:	00000554 	.word	0x00000554
  32a5c0:	00002cec 	.word	0x00002cec
  32a5c4:	3e99999a 	.word	0x3e99999a
  32a5c8:	000004fa 	.word	0x000004fa
  32a5cc:	3c23d70a 	.word	0x3c23d70a
  32a5d0:	0000072c 	.word	0x0000072c
  32a5d4:	0000057c 	.word	0x0000057c
  32a5d8:	000005a4 	.word	0x000005a4
  32a5dc:	00000481 	.word	0x00000481
  32a5e0:	000020c8 	.word	0x000020c8
  32a5e4:	0000059c 	.word	0x0000059c
  32a5e8:	fff4a430 	.word	0xfff4a430
  32a5ec:	000005dc 	.word	0x000005dc
