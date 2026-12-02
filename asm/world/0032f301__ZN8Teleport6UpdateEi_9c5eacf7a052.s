/* _ZN8Teleport6UpdateEi
 * Teleport::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47927
 * Address: 0x0032f301  Size: 0x258
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Teleport
 * Source file candidate: Teleport.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47927
 * Status: analysis listing
 */

0032f300 <_ZN8Teleport6UpdateEi>:
  32f300:	b5f0      	push	{r4, r5, r6, r7, lr}
  32f302:	465f      	mov	r7, fp
  32f304:	4656      	mov	r6, sl
  32f306:	464d      	mov	r5, r9
  32f308:	4644      	mov	r4, r8
  32f30a:	b4f0      	push	{r4, r5, r6, r7}
  32f30c:	6803      	ldr	r3, [r0, #0]
  32f30e:	b08d      	sub	sp, #52
  32f310:	ae09      	add	r6, sp, #36
  32f312:	1c04      	adds	r4, r0, #0
  32f314:	6ddb      	ldr	r3, [r3, #92]
  32f316:	1c30      	adds	r0, r6, #0
  32f318:	4689      	mov	r9, r1
  32f31a:	1c21      	adds	r1, r4, #0
  32f31c:	4798      	blx	r3
  32f31e:	f021 fda5 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  32f322:	6800      	ldr	r0, [r0, #0]
  32f324:	23a0      	movs	r3, #160
  32f326:	4d85      	ldr	r5, [pc, #532]	(32f53c <_ZN8Teleport6UpdateEi+0x23c>)
  32f328:	6802      	ldr	r2, [r0, #0]
  32f32a:	447d      	add	r5, pc
  32f32c:	58d3      	ldr	r3, [r2, r3]
  32f32e:	4798      	blx	r3
  32f330:	1c07      	adds	r7, r0, #0
  32f332:	6839      	ldr	r1, [r7, #0]
  32f334:	9809      	ldr	r0, [sp, #36]
  32f336:	f74f eab6 	blx	27e8a4 <_stack+0x1fe8a4>
  32f33a:	6879      	ldr	r1, [r7, #4]
  32f33c:	4680      	mov	r8, r0
  32f33e:	6870      	ldr	r0, [r6, #4]
  32f340:	f74f eab0 	blx	27e8a4 <_stack+0x1fe8a4>
  32f344:	68b9      	ldr	r1, [r7, #8]
  32f346:	4682      	mov	sl, r0
  32f348:	68b0      	ldr	r0, [r6, #8]
  32f34a:	f74f eaac 	blx	27e8a4 <_stack+0x1fe8a4>
  32f34e:	4641      	mov	r1, r8
  32f350:	1c06      	adds	r6, r0, #0
  32f352:	4640      	mov	r0, r8
  32f354:	f74f ef1a 	blx	27f18c <_stack+0x1ff18c>
  32f358:	4651      	mov	r1, sl
  32f35a:	1c07      	adds	r7, r0, #0
  32f35c:	4650      	mov	r0, sl
  32f35e:	f74f ef16 	blx	27f18c <_stack+0x1ff18c>
  32f362:	1c01      	adds	r1, r0, #0
  32f364:	1c38      	adds	r0, r7, #0
  32f366:	f74f ee3a 	blx	27efdc <_stack+0x1fefdc>
  32f36a:	1c31      	adds	r1, r6, #0
  32f36c:	1c07      	adds	r7, r0, #0
  32f36e:	1c30      	adds	r0, r6, #0
  32f370:	f74f ef0c 	blx	27f18c <_stack+0x1ff18c>
  32f374:	1c01      	adds	r1, r0, #0
  32f376:	1c38      	adds	r0, r7, #0
  32f378:	f74f ee30 	blx	27efdc <_stack+0x1fefdc>
  32f37c:	88a6      	ldrh	r6, [r4, #4]
  32f37e:	2702      	movs	r7, #2
  32f380:	423e      	tst	r6, r7
  32f382:	d11b      	bne.n	32f3bc <_ZN8Teleport6UpdateEi+0xbc>
  32f384:	496e      	ldr	r1, [pc, #440]	(32f540 <_ZN8Teleport6UpdateEi+0x240>)
  32f386:	f74f ed22 	blx	27edcc <_stack+0x1fedcc>
  32f38a:	2800      	cmp	r0, #0
  32f38c:	d00f      	beq.n	32f3ae <_ZN8Teleport6UpdateEi+0xae>
  32f38e:	2302      	movs	r3, #2
  32f390:	431e      	orrs	r6, r3
  32f392:	80a6      	strh	r6, [r4, #4]
  32f394:	f753 f838 	bl	282408 <_ZN11Application11GetInstanceEv>
  32f398:	4b6a      	ldr	r3, [pc, #424]	(32f544 <_ZN8Teleport6UpdateEi+0x244>)
  32f39a:	6921      	ldr	r1, [r4, #16]
  32f39c:	58c3      	ldr	r3, [r0, r3]
  32f39e:	69db      	ldr	r3, [r3, #28]
  32f3a0:	6858      	ldr	r0, [r3, #4]
  32f3a2:	6803      	ldr	r3, [r0, #0]
  32f3a4:	6ddb      	ldr	r3, [r3, #92]
  32f3a6:	4798      	blx	r3
  32f3a8:	88a3      	ldrh	r3, [r4, #4]
  32f3aa:	0799      	lsls	r1, r3, #30
  32f3ac:	d41a      	bmi.n	32f3e4 <_ZN8Teleport6UpdateEi+0xe4>
  32f3ae:	b00d      	add	sp, #52
  32f3b0:	bc3c      	pop	{r2, r3, r4, r5}
  32f3b2:	4690      	mov	r8, r2
  32f3b4:	4699      	mov	r9, r3
  32f3b6:	46a2      	mov	sl, r4
  32f3b8:	46ab      	mov	fp, r5
  32f3ba:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32f3bc:	4960      	ldr	r1, [pc, #384]	(32f540 <_ZN8Teleport6UpdateEi+0x240>)
  32f3be:	f74f ea3c 	blx	27e838 <_stack+0x1fe838>
  32f3c2:	2800      	cmp	r0, #0
  32f3c4:	d00e      	beq.n	32f3e4 <_ZN8Teleport6UpdateEi+0xe4>
  32f3c6:	43be      	bics	r6, r7
  32f3c8:	80a6      	strh	r6, [r4, #4]
  32f3ca:	f753 f81d 	bl	282408 <_ZN11Application11GetInstanceEv>
  32f3ce:	4b5d      	ldr	r3, [pc, #372]	(32f544 <_ZN8Teleport6UpdateEi+0x244>)
  32f3d0:	6921      	ldr	r1, [r4, #16]
  32f3d2:	58c3      	ldr	r3, [r0, r3]
  32f3d4:	69db      	ldr	r3, [r3, #28]
  32f3d6:	6858      	ldr	r0, [r3, #4]
  32f3d8:	6803      	ldr	r3, [r0, #0]
  32f3da:	6e1b      	ldr	r3, [r3, #96]
  32f3dc:	4798      	blx	r3
  32f3de:	88a3      	ldrh	r3, [r4, #4]
  32f3e0:	0799      	lsls	r1, r3, #30
  32f3e2:	d5e4      	bpl.n	32f3ae <_ZN8Teleport6UpdateEi+0xae>
  32f3e4:	4649      	mov	r1, r9
  32f3e6:	1c20      	adds	r0, r4, #0
  32f3e8:	f7ee fc60 	bl	31dcac <_ZN10Checkpoint6UpdateEi>
  32f3ec:	4b56      	ldr	r3, [pc, #344]	(32f548 <_ZN8Teleport6UpdateEi+0x248>)
  32f3ee:	af06      	add	r7, sp, #24
  32f3f0:	1c38      	adds	r0, r7, #0
  32f3f2:	58ee      	ldr	r6, [r5, r3]
  32f3f4:	6833      	ldr	r3, [r6, #0]
  32f3f6:	1d19      	adds	r1, r3, #4
  32f3f8:	685b      	ldr	r3, [r3, #4]
  32f3fa:	6ddb      	ldr	r3, [r3, #92]
  32f3fc:	4798      	blx	r3
  32f3fe:	6823      	ldr	r3, [r4, #0]
  32f400:	aa03      	add	r2, sp, #12
  32f402:	1c10      	adds	r0, r2, #0
  32f404:	6ddb      	ldr	r3, [r3, #92]
  32f406:	1c21      	adds	r1, r4, #0
  32f408:	4690      	mov	r8, r2
  32f40a:	4798      	blx	r3
  32f40c:	9b06      	ldr	r3, [sp, #24]
  32f40e:	9903      	ldr	r1, [sp, #12]
  32f410:	469b      	mov	fp, r3
  32f412:	9101      	str	r1, [sp, #4]
  32f414:	4643      	mov	r3, r8
  32f416:	685b      	ldr	r3, [r3, #4]
  32f418:	687a      	ldr	r2, [r7, #4]
  32f41a:	68b8      	ldr	r0, [r7, #8]
  32f41c:	4699      	mov	r9, r3
  32f41e:	88a3      	ldrh	r3, [r4, #4]
  32f420:	4692      	mov	sl, r2
  32f422:	4642      	mov	r2, r8
  32f424:	6891      	ldr	r1, [r2, #8]
  32f426:	079a      	lsls	r2, r3, #30
  32f428:	d532      	bpl.n	32f490 <_ZN8Teleport6UpdateEi+0x190>
  32f42a:	f74f ea3c 	blx	27e8a4 <_stack+0x1fe8a4>
  32f42e:	4649      	mov	r1, r9
  32f430:	4680      	mov	r8, r0
  32f432:	4650      	mov	r0, sl
  32f434:	f74f ea36 	blx	27e8a4 <_stack+0x1fe8a4>
  32f438:	9901      	ldr	r1, [sp, #4]
  32f43a:	1c07      	adds	r7, r0, #0
  32f43c:	4658      	mov	r0, fp
  32f43e:	f74f ea32 	blx	27e8a4 <_stack+0x1fe8a4>
  32f442:	1c01      	adds	r1, r0, #0
  32f444:	f74f eea2 	blx	27f18c <_stack+0x1ff18c>
  32f448:	1c39      	adds	r1, r7, #0
  32f44a:	4682      	mov	sl, r0
  32f44c:	1c38      	adds	r0, r7, #0
  32f44e:	f74f ee9e 	blx	27f18c <_stack+0x1ff18c>
  32f452:	1c01      	adds	r1, r0, #0
  32f454:	4650      	mov	r0, sl
  32f456:	f74f edc2 	blx	27efdc <_stack+0x1fefdc>
  32f45a:	4641      	mov	r1, r8
  32f45c:	1c07      	adds	r7, r0, #0
  32f45e:	4640      	mov	r0, r8
  32f460:	f74f ee94 	blx	27f18c <_stack+0x1ff18c>
  32f464:	1c01      	adds	r1, r0, #0
  32f466:	1c38      	adds	r0, r7, #0
  32f468:	f74f edb8 	blx	27efdc <_stack+0x1fefdc>
  32f46c:	f74f ea92 	blx	27e994 <_stack+0x1fe994>
  32f470:	6ce3      	ldr	r3, [r4, #76]
  32f472:	2800      	cmp	r0, #0
  32f474:	dd28      	ble.n	32f4c8 <_ZN8Teleport6UpdateEi+0x1c8>
  32f476:	1c19      	adds	r1, r3, #0
  32f478:	434b      	muls	r3, r1
  32f47a:	4283      	cmp	r3, r0
  32f47c:	dd24      	ble.n	32f4c8 <_ZN8Teleport6UpdateEi+0x1c8>
  32f47e:	6e63      	ldr	r3, [r4, #100]
  32f480:	2261      	movs	r2, #97
  32f482:	4690      	mov	r8, r2
  32f484:	4641      	mov	r1, r8
  32f486:	2200      	movs	r2, #0
  32f488:	545a      	strb	r2, [r3, r1]
  32f48a:	5c63      	ldrb	r3, [r4, r1]
  32f48c:	2b00      	cmp	r3, #0
  32f48e:	d11f      	bne.n	32f4d0 <_ZN8Teleport6UpdateEi+0x1d0>
  32f490:	4f2e      	ldr	r7, [pc, #184]	(32f54c <_ZN8Teleport6UpdateEi+0x24c>)
  32f492:	59eb      	ldr	r3, [r5, r7]
  32f494:	781b      	ldrb	r3, [r3, #0]
  32f496:	2b00      	cmp	r3, #0
  32f498:	d103      	bne.n	32f4a2 <_ZN8Teleport6UpdateEi+0x1a2>
  32f49a:	59eb      	ldr	r3, [r5, r7]
  32f49c:	2200      	movs	r2, #0
  32f49e:	701a      	strb	r2, [r3, #0]
  32f4a0:	e785      	b.n	32f3ae <_ZN8Teleport6UpdateEi+0xae>
  32f4a2:	f752 ffb1 	bl	282408 <_ZN11Application11GetInstanceEv>
  32f4a6:	4b27      	ldr	r3, [pc, #156]	(32f544 <_ZN8Teleport6UpdateEi+0x244>)
  32f4a8:	58c3      	ldr	r3, [r0, r3]
  32f4aa:	6a18      	ldr	r0, [r3, #32]
  32f4ac:	6803      	ldr	r3, [r0, #0]
  32f4ae:	691b      	ldr	r3, [r3, #16]
  32f4b0:	4798      	blx	r3
  32f4b2:	4b27      	ldr	r3, [pc, #156]	(32f550 <_ZN8Teleport6UpdateEi+0x250>)
  32f4b4:	58eb      	ldr	r3, [r5, r3]
  32f4b6:	681b      	ldr	r3, [r3, #0]
  32f4b8:	1ac0      	subs	r0, r0, r3
  32f4ba:	4b26      	ldr	r3, [pc, #152]	(32f554 <_ZN8Teleport6UpdateEi+0x254>)
  32f4bc:	58eb      	ldr	r3, [r5, r3]
  32f4be:	681b      	ldr	r3, [r3, #0]
  32f4c0:	4298      	cmp	r0, r3
  32f4c2:	d200      	bcs.n	32f4c6 <_ZN8Teleport6UpdateEi+0x1c6>
  32f4c4:	e773      	b.n	32f3ae <_ZN8Teleport6UpdateEi+0xae>
  32f4c6:	e7e8      	b.n	32f49a <_ZN8Teleport6UpdateEi+0x19a>
  32f4c8:	2201      	movs	r2, #1
  32f4ca:	2361      	movs	r3, #97
  32f4cc:	54e2      	strb	r2, [r4, r3]
  32f4ce:	e7df      	b.n	32f490 <_ZN8Teleport6UpdateEi+0x190>
  32f4d0:	6830      	ldr	r0, [r6, #0]
  32f4d2:	3004      	adds	r0, #4
  32f4d4:	f75f f93c 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  32f4d8:	4682      	mov	sl, r0
  32f4da:	2800      	cmp	r0, #0
  32f4dc:	d1d8      	bne.n	32f490 <_ZN8Teleport6UpdateEi+0x190>
  32f4de:	6832      	ldr	r2, [r6, #0]
  32f4e0:	23b1      	movs	r3, #177
  32f4e2:	00db      	lsls	r3, r3, #3
  32f4e4:	58d3      	ldr	r3, [r2, r3]
  32f4e6:	03da      	lsls	r2, r3, #15
  32f4e8:	d4d2      	bmi.n	32f490 <_ZN8Teleport6UpdateEi+0x190>
  32f4ea:	4f18      	ldr	r7, [pc, #96]	(32f54c <_ZN8Teleport6UpdateEi+0x24c>)
  32f4ec:	2201      	movs	r2, #1
  32f4ee:	59eb      	ldr	r3, [r5, r7]
  32f4f0:	701a      	strb	r2, [r3, #0]
  32f4f2:	f752 ff89 	bl	282408 <_ZN11Application11GetInstanceEv>
  32f4f6:	4b13      	ldr	r3, [pc, #76]	(32f544 <_ZN8Teleport6UpdateEi+0x244>)
  32f4f8:	58c3      	ldr	r3, [r0, r3]
  32f4fa:	6a18      	ldr	r0, [r3, #32]
  32f4fc:	6803      	ldr	r3, [r0, #0]
  32f4fe:	691b      	ldr	r3, [r3, #16]
  32f500:	4798      	blx	r3
  32f502:	4b13      	ldr	r3, [pc, #76]	(32f550 <_ZN8Teleport6UpdateEi+0x250>)
  32f504:	4651      	mov	r1, sl
  32f506:	58eb      	ldr	r3, [r5, r3]
  32f508:	6018      	str	r0, [r3, #0]
  32f50a:	4643      	mov	r3, r8
  32f50c:	54e1      	strb	r1, [r4, r3]
  32f50e:	6830      	ldr	r0, [r6, #0]
  32f510:	6803      	ldr	r3, [r0, #0]
  32f512:	6a1b      	ldr	r3, [r3, #32]
  32f514:	4798      	blx	r3
  32f516:	6832      	ldr	r2, [r6, #0]
  32f518:	6e61      	ldr	r1, [r4, #100]
  32f51a:	23e5      	movs	r3, #229
  32f51c:	00db      	lsls	r3, r3, #3
  32f51e:	50d1      	str	r1, [r2, r3]
  32f520:	f7d9 fc32 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  32f524:	216a      	movs	r1, #106
  32f526:	2200      	movs	r2, #0
  32f528:	f7d7 fbfc 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  32f52c:	f7b8 fb58 	bl	2e7be0 <_ZN6Script3runEv>
  32f530:	6830      	ldr	r0, [r6, #0]
  32f532:	6803      	ldr	r3, [r0, #0]
  32f534:	6a1b      	ldr	r3, [r3, #32]
  32f536:	4798      	blx	r3
  32f538:	e7ab      	b.n	32f492 <_ZN8Teleport6UpdateEi+0x192>
  32f53a:	46c0      	nop			(mov r8, r8)
  32f53c:	0034485a 	.word	0x0034485a
  32f540:	4bbebc20 	.word	0x4bbebc20
  32f544:	000179bc 	.word	0x000179bc
  32f548:	00002844 	.word	0x00002844
  32f54c:	000021d0 	.word	0x000021d0
  32f550:	000024a8 	.word	0x000024a8
  32f554:	00001aac 	.word	0x00001aac
