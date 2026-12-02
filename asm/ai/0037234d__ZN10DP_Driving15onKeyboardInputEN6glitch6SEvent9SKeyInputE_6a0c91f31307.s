/* _ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE
 * DP_Driving::onKeyboardInput(glitch::SEvent::SKeyInput)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66817
 * Address: 0x0037234d  Size: 0x344
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:DP_Driving; source-marker subsystem differs:core
 * Source file candidate: DebugConsole.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66817
 * Status: analysis listing
 */

0037234c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE>:
  37234c:	b5f0      	push	{r4, r5, r6, r7, lr}
  37234e:	4657      	mov	r7, sl
  372350:	4646      	mov	r6, r8
  372352:	b4c0      	push	{r6, r7}
  372354:	b085      	sub	sp, #20
  372356:	af01      	add	r7, sp, #4
  372358:	60bb      	str	r3, [r7, #8]
  37235a:	9101      	str	r1, [sp, #4]
  37235c:	607a      	str	r2, [r7, #4]
  37235e:	1c16      	adds	r6, r2, #0
  372360:	7a3a      	ldrb	r2, [r7, #8]
  372362:	1c05      	adds	r5, r0, #0
  372364:	4cc1      	ldr	r4, [pc, #772]	(37266c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x320>)
  372366:	4690      	mov	r8, r2
  372368:	1c32      	adds	r2, r6, #0
  37236a:	f000 fc1f 	bl	372bac <_ZN12DebugProfile15onKeyboardInputEN6glitch6SEvent9SKeyInputE>
  37236e:	68ef      	ldr	r7, [r5, #12]
  372370:	447c      	add	r4, pc
  372372:	2f00      	cmp	r7, #0
  372374:	d002      	beq.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  372376:	3e25      	subs	r6, #37
  372378:	2e4a      	cmp	r6, #74
  37237a:	d904      	bls.n	372386 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3a>
  37237c:	b005      	add	sp, #20
  37237e:	bc0c      	pop	{r2, r3}
  372380:	4690      	mov	r8, r2
  372382:	469a      	mov	sl, r3
  372384:	bdf0      	pop	{r4, r5, r6, r7, pc}
  372386:	4bba      	ldr	r3, [pc, #744]	(372670 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x324>)
  372388:	00b6      	lsls	r6, r6, #2
  37238a:	18e3      	adds	r3, r4, r3
  37238c:	599a      	ldr	r2, [r3, r6]
  37238e:	18d3      	adds	r3, r2, r3
  372390:	469f      	mov	pc, r3
  372392:	692b      	ldr	r3, [r5, #16]
  372394:	3b01      	subs	r3, #1
  372396:	612b      	str	r3, [r5, #16]
  372398:	2b00      	cmp	r3, #0
  37239a:	da00      	bge.n	37239e <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x52>
  37239c:	e162      	b.n	372664 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x318>
  37239e:	2b00      	cmp	r3, #0
  3723a0:	d100      	bne.n	3723a4 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x58>
  3723a2:	e0b0      	b.n	372506 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x1ba>
  3723a4:	2b01      	cmp	r3, #1
  3723a6:	d1e9      	bne.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  3723a8:	f7de fd60 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  3723ac:	68ea      	ldr	r2, [r5, #12]
  3723ae:	23ed      	movs	r3, #237
  3723b0:	009b      	lsls	r3, r3, #2
  3723b2:	6904      	ldr	r4, [r0, #16]
  3723b4:	58d0      	ldr	r0, [r2, r3]
  3723b6:	f70c ecec 	blx	27ed90 <_stack+0x1fed90>
  3723ba:	62e0      	str	r0, [r4, #44]
  3723bc:	e7de      	b.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  3723be:	4642      	mov	r2, r8
  3723c0:	2a00      	cmp	r2, #0
  3723c2:	d100      	bne.n	3723c6 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x7a>
  3723c4:	e139      	b.n	37263a <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x2ee>
  3723c6:	23f9      	movs	r3, #249
  3723c8:	009b      	lsls	r3, r3, #2
  3723ca:	2200      	movs	r2, #0
  3723cc:	50fa      	str	r2, [r7, r3]
  3723ce:	68ea      	ldr	r2, [r5, #12]
  3723d0:	49a8      	ldr	r1, [pc, #672]	(372674 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x328>)
  3723d2:	23f8      	movs	r3, #248
  3723d4:	009b      	lsls	r3, r3, #2
  3723d6:	50d1      	str	r1, [r2, r3]
  3723d8:	e7d0      	b.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  3723da:	4643      	mov	r3, r8
  3723dc:	2b00      	cmp	r3, #0
  3723de:	d100      	bne.n	3723e2 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x96>
  3723e0:	e126      	b.n	372630 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x2e4>
  3723e2:	23f7      	movs	r3, #247
  3723e4:	22fe      	movs	r2, #254
  3723e6:	009b      	lsls	r3, r3, #2
  3723e8:	0592      	lsls	r2, r2, #22
  3723ea:	50fa      	str	r2, [r7, r3]
  3723ec:	e7c6      	b.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  3723ee:	4ba2      	ldr	r3, [pc, #648]	(372678 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x32c>)
  3723f0:	58e3      	ldr	r3, [r4, r3]
  3723f2:	6818      	ldr	r0, [r3, #0]
  3723f4:	6803      	ldr	r3, [r0, #0]
  3723f6:	6c5b      	ldr	r3, [r3, #68]
  3723f8:	4798      	blx	r3
  3723fa:	23e7      	movs	r3, #231
  3723fc:	009b      	lsls	r3, r3, #2
  3723fe:	2200      	movs	r2, #0
  372400:	50c2      	str	r2, [r0, r3]
  372402:	e7bb      	b.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  372404:	6968      	ldr	r0, [r5, #20]
  372406:	499d      	ldr	r1, [pc, #628]	(37267c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x330>)
  372408:	f70c ea4c 	blx	27e8a4 <_stack+0x1fe8a4>
  37240c:	2600      	movs	r6, #0
  37240e:	6168      	str	r0, [r5, #20]
  372410:	1c31      	adds	r1, r6, #0
  372412:	1c04      	adds	r4, r0, #0
  372414:	f70c ebe4 	blx	27ebe0 <_stack+0x1febe0>
  372418:	2800      	cmp	r0, #0
  37241a:	d001      	beq.n	372420 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0xd4>
  37241c:	616e      	str	r6, [r5, #20]
  37241e:	1c34      	adds	r4, r6, #0
  372420:	23e3      	movs	r3, #227
  372422:	009b      	lsls	r3, r3, #2
  372424:	58f8      	ldr	r0, [r7, r3]
  372426:	1c21      	adds	r1, r4, #0
  372428:	f767 ff48 	bl	2da2bc <_ZN16CCarMorphingMesh14setFrontWeightEf>
  37242c:	e7a6      	b.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  37242e:	6968      	ldr	r0, [r5, #20]
  372430:	4992      	ldr	r1, [pc, #584]	(37267c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x330>)
  372432:	f70c edd4 	blx	27efdc <_stack+0x1fefdc>
  372436:	26fe      	movs	r6, #254
  372438:	05b6      	lsls	r6, r6, #22
  37243a:	6168      	str	r0, [r5, #20]
  37243c:	1c31      	adds	r1, r6, #0
  37243e:	1c04      	adds	r4, r0, #0
  372440:	f70c e9fa 	blx	27e838 <_stack+0x1fe838>
  372444:	2800      	cmp	r0, #0
  372446:	d1e9      	bne.n	37241c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0xd0>
  372448:	e7ea      	b.n	372420 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0xd4>
  37244a:	69a8      	ldr	r0, [r5, #24]
  37244c:	498b      	ldr	r1, [pc, #556]	(37267c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x330>)
  37244e:	f70c ea2a 	blx	27e8a4 <_stack+0x1fe8a4>
  372452:	2600      	movs	r6, #0
  372454:	61a8      	str	r0, [r5, #24]
  372456:	1c31      	adds	r1, r6, #0
  372458:	1c04      	adds	r4, r0, #0
  37245a:	f70c ebc2 	blx	27ebe0 <_stack+0x1febe0>
  37245e:	2800      	cmp	r0, #0
  372460:	d001      	beq.n	372466 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x11a>
  372462:	61ae      	str	r6, [r5, #24]
  372464:	1c34      	adds	r4, r6, #0
  372466:	23e3      	movs	r3, #227
  372468:	009b      	lsls	r3, r3, #2
  37246a:	58f8      	ldr	r0, [r7, r3]
  37246c:	1c21      	adds	r1, r4, #0
  37246e:	f767 ff41 	bl	2da2f4 <_ZN16CCarMorphingMesh13setBackWeightEf>
  372472:	e783      	b.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  372474:	69a8      	ldr	r0, [r5, #24]
  372476:	4981      	ldr	r1, [pc, #516]	(37267c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x330>)
  372478:	f70c edb0 	blx	27efdc <_stack+0x1fefdc>
  37247c:	26fe      	movs	r6, #254
  37247e:	05b6      	lsls	r6, r6, #22
  372480:	61a8      	str	r0, [r5, #24]
  372482:	1c31      	adds	r1, r6, #0
  372484:	1c04      	adds	r4, r0, #0
  372486:	f70c e9d8 	blx	27e838 <_stack+0x1fe838>
  37248a:	2800      	cmp	r0, #0
  37248c:	d1e9      	bne.n	372462 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x116>
  37248e:	e7ea      	b.n	372466 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x11a>
  372490:	4643      	mov	r3, r8
  372492:	2b00      	cmp	r3, #0
  372494:	d100      	bne.n	372498 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x14c>
  372496:	e0cb      	b.n	372630 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x2e4>
  372498:	4a76      	ldr	r2, [pc, #472]	(372674 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x328>)
  37249a:	23f7      	movs	r3, #247
  37249c:	009b      	lsls	r3, r3, #2
  37249e:	50fa      	str	r2, [r7, r3]
  3724a0:	e76c      	b.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  3724a2:	1c38      	adds	r0, r7, #0
  3724a4:	2100      	movs	r1, #0
  3724a6:	f7db ff5b 	bl	34e360 <_ZN7Vehicle6repairEb>
  3724aa:	e767      	b.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  3724ac:	4642      	mov	r2, r8
  3724ae:	2a00      	cmp	r2, #0
  3724b0:	d100      	bne.n	3724b4 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x168>
  3724b2:	e0c2      	b.n	37263a <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x2ee>
  3724b4:	23f9      	movs	r3, #249
  3724b6:	009b      	lsls	r3, r3, #2
  3724b8:	2200      	movs	r2, #0
  3724ba:	50fa      	str	r2, [r7, r3]
  3724bc:	68ea      	ldr	r2, [r5, #12]
  3724be:	23f8      	movs	r3, #248
  3724c0:	21fe      	movs	r1, #254
  3724c2:	009b      	lsls	r3, r3, #2
  3724c4:	0589      	lsls	r1, r1, #22
  3724c6:	50d1      	str	r1, [r2, r3]
  3724c8:	e758      	b.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  3724ca:	4b6b      	ldr	r3, [pc, #428]	(372678 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x32c>)
  3724cc:	496c      	ldr	r1, [pc, #432]	(372680 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x334>)
  3724ce:	58e5      	ldr	r5, [r4, r3]
  3724d0:	4c6c      	ldr	r4, [pc, #432]	(372684 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x338>)
  3724d2:	682e      	ldr	r6, [r5, #0]
  3724d4:	5930      	ldr	r0, [r6, r4]
  3724d6:	f70c ed82 	blx	27efdc <_stack+0x1fefdc>
  3724da:	5130      	str	r0, [r6, r4]
  3724dc:	682d      	ldr	r5, [r5, #0]
  3724de:	4965      	ldr	r1, [pc, #404]	(372674 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x328>)
  3724e0:	592c      	ldr	r4, [r5, r4]
  3724e2:	1c20      	adds	r0, r4, #0
  3724e4:	f70c eb7c 	blx	27ebe0 <_stack+0x1febe0>
  3724e8:	2800      	cmp	r0, #0
  3724ea:	d100      	bne.n	3724ee <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x1a2>
  3724ec:	e0aa      	b.n	372644 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x2f8>
  3724ee:	4c61      	ldr	r4, [pc, #388]	(372674 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x328>)
  3724f0:	4b64      	ldr	r3, [pc, #400]	(372684 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x338>)
  3724f2:	50ec      	str	r4, [r5, r3]
  3724f4:	e742      	b.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  3724f6:	692b      	ldr	r3, [r5, #16]
  3724f8:	3301      	adds	r3, #1
  3724fa:	612b      	str	r3, [r5, #16]
  3724fc:	2b04      	cmp	r3, #4
  3724fe:	dc00      	bgt.n	372502 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x1b6>
  372500:	e74d      	b.n	37239e <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x52>
  372502:	2300      	movs	r3, #0
  372504:	612b      	str	r3, [r5, #16]
  372506:	f7de fcb1 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  37250a:	68ea      	ldr	r2, [r5, #12]
  37250c:	23ec      	movs	r3, #236
  37250e:	009b      	lsls	r3, r3, #2
  372510:	6904      	ldr	r4, [r0, #16]
  372512:	58d0      	ldr	r0, [r2, r3]
  372514:	f70c ec3c 	blx	27ed90 <_stack+0x1fed90>
  372518:	62e0      	str	r0, [r4, #44]
  37251a:	e72f      	b.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  37251c:	4b56      	ldr	r3, [pc, #344]	(372678 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x32c>)
  37251e:	4958      	ldr	r1, [pc, #352]	(372680 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x334>)
  372520:	58e5      	ldr	r5, [r4, r3]
  372522:	4c58      	ldr	r4, [pc, #352]	(372684 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x338>)
  372524:	682e      	ldr	r6, [r5, #0]
  372526:	5930      	ldr	r0, [r6, r4]
  372528:	f70c e9bc 	blx	27e8a4 <_stack+0x1fe8a4>
  37252c:	e7d5      	b.n	3724da <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x18e>
  37252e:	4b52      	ldr	r3, [pc, #328]	(372678 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x32c>)
  372530:	2100      	movs	r1, #0
  372532:	58e3      	ldr	r3, [r4, r3]
  372534:	681a      	ldr	r2, [r3, #0]
  372536:	4b53      	ldr	r3, [pc, #332]	(372684 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x338>)
  372538:	50d1      	str	r1, [r2, r3]
  37253a:	e71f      	b.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  37253c:	1c38      	adds	r0, r7, #0
  37253e:	f7d3 fabf 	bl	345ac0 <_ZN7Vehicle7getMeshEv>
  372542:	6803      	ldr	r3, [r0, #0]
  372544:	1c06      	adds	r6, r0, #0
  372546:	68e8      	ldr	r0, [r5, #12]
  372548:	6c9b      	ldr	r3, [r3, #72]
  37254a:	278e      	movs	r7, #142
  37254c:	007f      	lsls	r7, r7, #1
  37254e:	469a      	mov	sl, r3
  372550:	f7d3 fab6 	bl	345ac0 <_ZN7Vehicle7getMeshEv>
  372554:	59c1      	ldr	r1, [r0, r7]
  372556:	2301      	movs	r3, #1
  372558:	1c1a      	adds	r2, r3, #0
  37255a:	438a      	bics	r2, r1
  37255c:	1c11      	adds	r1, r2, #0
  37255e:	1c30      	adds	r0, r6, #0
  372560:	4698      	mov	r8, r3
  372562:	47d0      	blx	sl
  372564:	68ed      	ldr	r5, [r5, #12]
  372566:	1c28      	adds	r0, r5, #0
  372568:	f7d3 faaa 	bl	345ac0 <_ZN7Vehicle7getMeshEv>
  37256c:	59c3      	ldr	r3, [r0, r7]
  37256e:	4642      	mov	r2, r8
  372570:	4213      	tst	r3, r2
  372572:	d072      	beq.n	37265a <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30e>
  372574:	88aa      	ldrh	r2, [r5, #4]
  372576:	2302      	movs	r3, #2
  372578:	4313      	orrs	r3, r2
  37257a:	80ab      	strh	r3, [r5, #4]
  37257c:	4b3e      	ldr	r3, [pc, #248]	(372678 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x32c>)
  37257e:	2101      	movs	r1, #1
  372580:	58e3      	ldr	r3, [r4, r3]
  372582:	681b      	ldr	r3, [r3, #0]
  372584:	6958      	ldr	r0, [r3, #20]
  372586:	6803      	ldr	r3, [r0, #0]
  372588:	6c9b      	ldr	r3, [r3, #72]
  37258a:	4798      	blx	r3
  37258c:	e6f6      	b.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  37258e:	692b      	ldr	r3, [r5, #16]
  372590:	2b04      	cmp	r3, #4
  372592:	d900      	bls.n	372596 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x24a>
  372594:	e6f2      	b.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  372596:	4a3c      	ldr	r2, [pc, #240]	(372688 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x33c>)
  372598:	009b      	lsls	r3, r3, #2
  37259a:	18a4      	adds	r4, r4, r2
  37259c:	58e3      	ldr	r3, [r4, r3]
  37259e:	191c      	adds	r4, r3, r4
  3725a0:	46a7      	mov	pc, r4
  3725a2:	692b      	ldr	r3, [r5, #16]
  3725a4:	2b04      	cmp	r3, #4
  3725a6:	d900      	bls.n	3725aa <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x25e>
  3725a8:	e6e8      	b.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  3725aa:	4a38      	ldr	r2, [pc, #224]	(37268c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x340>)
  3725ac:	009b      	lsls	r3, r3, #2
  3725ae:	18a4      	adds	r4, r4, r2
  3725b0:	58e3      	ldr	r3, [r4, r3]
  3725b2:	191c      	adds	r4, r3, r4
  3725b4:	46a7      	mov	pc, r4
  3725b6:	23ef      	movs	r3, #239
  3725b8:	009b      	lsls	r3, r3, #2
  3725ba:	58fa      	ldr	r2, [r7, r3]
  3725bc:	3a01      	subs	r2, #1
  3725be:	50fa      	str	r2, [r7, r3]
  3725c0:	e6dc      	b.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  3725c2:	23ee      	movs	r3, #238
  3725c4:	009b      	lsls	r3, r3, #2
  3725c6:	58fa      	ldr	r2, [r7, r3]
  3725c8:	3a01      	subs	r2, #1
  3725ca:	50fa      	str	r2, [r7, r3]
  3725cc:	e6d6      	b.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  3725ce:	23ed      	movs	r3, #237
  3725d0:	009b      	lsls	r3, r3, #2
  3725d2:	58fc      	ldr	r4, [r7, r3]
  3725d4:	3c01      	subs	r4, #1
  3725d6:	50fc      	str	r4, [r7, r3]
  3725d8:	f7de fc48 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  3725dc:	6905      	ldr	r5, [r0, #16]
  3725de:	1c20      	adds	r0, r4, #0
  3725e0:	f70c ebd6 	blx	27ed90 <_stack+0x1fed90>
  3725e4:	62e8      	str	r0, [r5, #44]
  3725e6:	e6c9      	b.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  3725e8:	23ec      	movs	r3, #236
  3725ea:	009b      	lsls	r3, r3, #2
  3725ec:	58fc      	ldr	r4, [r7, r3]
  3725ee:	3c01      	subs	r4, #1
  3725f0:	e7f1      	b.n	3725d6 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x28a>
  3725f2:	23f0      	movs	r3, #240
  3725f4:	009b      	lsls	r3, r3, #2
  3725f6:	58fa      	ldr	r2, [r7, r3]
  3725f8:	3a01      	subs	r2, #1
  3725fa:	50fa      	str	r2, [r7, r3]
  3725fc:	e6be      	b.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  3725fe:	23ef      	movs	r3, #239
  372600:	009b      	lsls	r3, r3, #2
  372602:	58fa      	ldr	r2, [r7, r3]
  372604:	3201      	adds	r2, #1
  372606:	50fa      	str	r2, [r7, r3]
  372608:	e6b8      	b.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  37260a:	23ee      	movs	r3, #238
  37260c:	009b      	lsls	r3, r3, #2
  37260e:	58fa      	ldr	r2, [r7, r3]
  372610:	3201      	adds	r2, #1
  372612:	50fa      	str	r2, [r7, r3]
  372614:	e6b2      	b.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  372616:	23ed      	movs	r3, #237
  372618:	009b      	lsls	r3, r3, #2
  37261a:	58fc      	ldr	r4, [r7, r3]
  37261c:	3401      	adds	r4, #1
  37261e:	e7da      	b.n	3725d6 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x28a>
  372620:	23ec      	movs	r3, #236
  372622:	e7f9      	b.n	372618 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x2cc>
  372624:	23f0      	movs	r3, #240
  372626:	009b      	lsls	r3, r3, #2
  372628:	58fa      	ldr	r2, [r7, r3]
  37262a:	3201      	adds	r2, #1
  37262c:	50fa      	str	r2, [r7, r3]
  37262e:	e6a5      	b.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  372630:	23f7      	movs	r3, #247
  372632:	009b      	lsls	r3, r3, #2
  372634:	2200      	movs	r2, #0
  372636:	50fa      	str	r2, [r7, r3]
  372638:	e6a0      	b.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  37263a:	23f8      	movs	r3, #248
  37263c:	009b      	lsls	r3, r3, #2
  37263e:	2200      	movs	r2, #0
  372640:	50fa      	str	r2, [r7, r3]
  372642:	e69b      	b.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  372644:	21fe      	movs	r1, #254
  372646:	1c20      	adds	r0, r4, #0
  372648:	0589      	lsls	r1, r1, #22
  37264a:	f70c eaca 	blx	27ebe0 <_stack+0x1febe0>
  37264e:	2800      	cmp	r0, #0
  372650:	d000      	beq.n	372654 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x308>
  372652:	e74d      	b.n	3724f0 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x1a4>
  372654:	24fe      	movs	r4, #254
  372656:	05a4      	lsls	r4, r4, #22
  372658:	e74a      	b.n	3724f0 <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x1a4>
  37265a:	88ab      	ldrh	r3, [r5, #4]
  37265c:	2202      	movs	r2, #2
  37265e:	4393      	bics	r3, r2
  372660:	80ab      	strh	r3, [r5, #4]
  372662:	e78b      	b.n	37257c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x230>
  372664:	2304      	movs	r3, #4
  372666:	612b      	str	r3, [r5, #16]
  372668:	e688      	b.n	37237c <_ZN10DP_Driving15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x30>
  37266a:	46c0      	nop			(mov r8, r8)
  37266c:	00301814 	.word	0x00301814
  372670:	fff51cfc 	.word	0xfff51cfc
  372674:	bf800000 	.word	0xbf800000
  372678:	00002844 	.word	0x00002844
  37267c:	3d4ccccd 	.word	0x3d4ccccd
  372680:	3dcccccd 	.word	0x3dcccccd
  372684:	0000044c 	.word	0x0000044c
  372688:	fff51e28 	.word	0xfff51e28
  37268c:	fff51e3c 	.word	0xfff51e3c
