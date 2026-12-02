/* _ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_
 * CustomSkyBoxSceneNode::setSkyColor(glitch::video::SColor, glitch::video::SColor, glitch::video::SColor, glitch::video::SColor, glitch::video::SColor)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56028
 * Address: 0x002de2d5  Size: 0x250
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56028
 * Status: analysis listing
 */

002de2d4 <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_>:
  2de2d4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2de2d6:	465f      	mov	r7, fp
  2de2d8:	4656      	mov	r6, sl
  2de2da:	464d      	mov	r5, r9
  2de2dc:	4644      	mov	r4, r8
  2de2de:	b4f0      	push	{r4, r5, r6, r7}
  2de2e0:	b09f      	sub	sp, #124
  2de2e2:	911b      	str	r1, [sp, #108]
  2de2e4:	921a      	str	r2, [sp, #104]
  2de2e6:	9319      	str	r3, [sp, #100]
  2de2e8:	1c05      	adds	r5, r0, #0
  2de2ea:	a81b      	add	r0, sp, #108
  2de2ec:	7803      	ldrb	r3, [r0, #0]
  2de2ee:	a91a      	add	r1, sp, #104
  2de2f0:	aa19      	add	r2, sp, #100
  2de2f2:	930c      	str	r3, [sp, #48]
  2de2f4:	7844      	ldrb	r4, [r0, #1]
  2de2f6:	4e89      	ldr	r6, [pc, #548]	(2de51c <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0x248>)
  2de2f8:	940b      	str	r4, [sp, #44]
  2de2fa:	7883      	ldrb	r3, [r0, #2]
  2de2fc:	447e      	add	r6, pc
  2de2fe:	930f      	str	r3, [sp, #60]
  2de300:	78c0      	ldrb	r0, [r0, #3]
  2de302:	900a      	str	r0, [sp, #40]
  2de304:	780c      	ldrb	r4, [r1, #0]
  2de306:	9409      	str	r4, [sp, #36]
  2de308:	7848      	ldrb	r0, [r1, #1]
  2de30a:	9008      	str	r0, [sp, #32]
  2de30c:	788b      	ldrb	r3, [r1, #2]
  2de30e:	930e      	str	r3, [sp, #56]
  2de310:	78c9      	ldrb	r1, [r1, #3]
  2de312:	ab28      	add	r3, sp, #160
  2de314:	9107      	str	r1, [sp, #28]
  2de316:	7814      	ldrb	r4, [r2, #0]
  2de318:	9406      	str	r4, [sp, #24]
  2de31a:	7850      	ldrb	r0, [r2, #1]
  2de31c:	9005      	str	r0, [sp, #20]
  2de31e:	7891      	ldrb	r1, [r2, #2]
  2de320:	9103      	str	r1, [sp, #12]
  2de322:	78d2      	ldrb	r2, [r2, #3]
  2de324:	9204      	str	r2, [sp, #16]
  2de326:	781a      	ldrb	r2, [r3, #0]
  2de328:	9215      	str	r2, [sp, #84]
  2de32a:	785c      	ldrb	r4, [r3, #1]
  2de32c:	9414      	str	r4, [sp, #80]
  2de32e:	7898      	ldrb	r0, [r3, #2]
  2de330:	9013      	str	r0, [sp, #76]
  2de332:	78db      	ldrb	r3, [r3, #3]
  2de334:	a81d      	add	r0, sp, #116
  2de336:	9312      	str	r3, [sp, #72]
  2de338:	ab29      	add	r3, sp, #164
  2de33a:	789b      	ldrb	r3, [r3, #2]
  2de33c:	930d      	str	r3, [sp, #52]
  2de33e:	23ac      	movs	r3, #172
  2de340:	00db      	lsls	r3, r3, #3
  2de342:	58e9      	ldr	r1, [r5, r3]
  2de344:	23f8      	movs	r3, #248
  2de346:	680a      	ldr	r2, [r1, #0]
  2de348:	58d3      	ldr	r3, [r2, r3]
  2de34a:	4798      	blx	r3
  2de34c:	991d      	ldr	r1, [sp, #116]
  2de34e:	a81c      	add	r0, sp, #112
  2de350:	2200      	movs	r2, #0
  2de352:	680b      	ldr	r3, [r1, #0]
  2de354:	695b      	ldr	r3, [r3, #20]
  2de356:	4798      	blx	r3
  2de358:	9b1c      	ldr	r3, [sp, #112]
  2de35a:	689b      	ldr	r3, [r3, #8]
  2de35c:	9316      	str	r3, [sp, #88]
  2de35e:	2b00      	cmp	r3, #0
  2de360:	d003      	beq.n	2de36a <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0x96>
  2de362:	681b      	ldr	r3, [r3, #0]
  2de364:	9916      	ldr	r1, [sp, #88]
  2de366:	3301      	adds	r3, #1
  2de368:	600b      	str	r3, [r1, #0]
  2de36a:	9c16      	ldr	r4, [sp, #88]
  2de36c:	9a16      	ldr	r2, [sp, #88]
  2de36e:	2112      	movs	r1, #18
  2de370:	6923      	ldr	r3, [r4, #16]
  2de372:	3214      	adds	r2, #20
  2de374:	1c20      	adds	r0, r4, #0
  2de376:	f14c fbfd 	bl	42ab74 <_ZN6glitch5video14CVertexStreams9getStreamENS0_18E_VERTEX_ATTRIBUTEEPNS0_13SVertexStreamES4_>
  2de37a:	2105      	movs	r1, #5
  2de37c:	1c04      	adds	r4, r0, #0
  2de37e:	6800      	ldr	r0, [r0, #0]
  2de380:	f14d f8d6 	bl	42b530 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSE>
  2de384:	6863      	ldr	r3, [r4, #4]
  2de386:	990d      	ldr	r1, [sp, #52]
  2de388:	9a0f      	ldr	r2, [sp, #60]
  2de38a:	18c0      	adds	r0, r0, r3
  2de38c:	4b64      	ldr	r3, [pc, #400]	(2de520 <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0x24c>)
  2de38e:	1889      	adds	r1, r1, r2
  2de390:	4682      	mov	sl, r0
  2de392:	18f6      	adds	r6, r6, r3
  2de394:	060b      	lsls	r3, r1, #24
  2de396:	2000      	movs	r0, #0
  2de398:	0e1b      	lsrs	r3, r3, #24
  2de39a:	4681      	mov	r9, r0
  2de39c:	9317      	str	r3, [sp, #92]
  2de39e:	980e      	ldr	r0, [sp, #56]
  2de3a0:	9b0d      	ldr	r3, [sp, #52]
  2de3a2:	3535      	adds	r5, #53
  2de3a4:	35ff      	adds	r5, #255
  2de3a6:	181b      	adds	r3, r3, r0
  2de3a8:	9311      	str	r3, [sp, #68]
  2de3aa:	061b      	lsls	r3, r3, #24
  2de3ac:	0e1b      	lsrs	r3, r3, #24
  2de3ae:	46b3      	mov	fp, r6
  2de3b0:	9110      	str	r1, [sp, #64]
  2de3b2:	9318      	str	r3, [sp, #96]
  2de3b4:	46a0      	mov	r8, r4
  2de3b6:	4649      	mov	r1, r9
  2de3b8:	2906      	cmp	r1, #6
  2de3ba:	d951      	bls.n	2de460 <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0x18c>
  2de3bc:	24ff      	movs	r4, #255
  2de3be:	26ff      	movs	r6, #255
  2de3c0:	27ff      	movs	r7, #255
  2de3c2:	46a4      	mov	ip, r4
  2de3c4:	682b      	ldr	r3, [r5, #0]
  2de3c6:	2b00      	cmp	r3, #0
  2de3c8:	d01d      	beq.n	2de406 <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0x132>
  2de3ca:	681a      	ldr	r2, [r3, #0]
  2de3cc:	685b      	ldr	r3, [r3, #4]
  2de3ce:	1a9b      	subs	r3, r3, r2
  2de3d0:	109b      	asrs	r3, r3, #2
  2de3d2:	2b00      	cmp	r3, #0
  2de3d4:	d017      	beq.n	2de406 <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0x132>
  2de3d6:	2300      	movs	r3, #0
  2de3d8:	9401      	str	r4, [sp, #4]
  2de3da:	0098      	lsls	r0, r3, #2
  2de3dc:	4644      	mov	r4, r8
  2de3de:	89e1      	ldrh	r1, [r4, #14]
  2de3e0:	5882      	ldr	r2, [r0, r2]
  2de3e2:	4660      	mov	r0, ip
  2de3e4:	3301      	adds	r3, #1
  2de3e6:	434a      	muls	r2, r1
  2de3e8:	4669      	mov	r1, sp
  2de3ea:	4452      	add	r2, sl
  2de3ec:	70d0      	strb	r0, [r2, #3]
  2de3ee:	1d0c      	adds	r4, r1, #4
  2de3f0:	7821      	ldrb	r1, [r4, #0]
  2de3f2:	7057      	strb	r7, [r2, #1]
  2de3f4:	7016      	strb	r6, [r2, #0]
  2de3f6:	7091      	strb	r1, [r2, #2]
  2de3f8:	6829      	ldr	r1, [r5, #0]
  2de3fa:	680a      	ldr	r2, [r1, #0]
  2de3fc:	6849      	ldr	r1, [r1, #4]
  2de3fe:	1a89      	subs	r1, r1, r2
  2de400:	1089      	asrs	r1, r1, #2
  2de402:	428b      	cmp	r3, r1
  2de404:	d3e9      	bcc.n	2de3da <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0x106>
  2de406:	2001      	movs	r0, #1
  2de408:	2380      	movs	r3, #128
  2de40a:	4481      	add	r9, r0
  2de40c:	005b      	lsls	r3, r3, #1
  2de40e:	3504      	adds	r5, #4
  2de410:	4599      	cmp	r9, r3
  2de412:	d1d0      	bne.n	2de3b6 <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0xe2>
  2de414:	4651      	mov	r1, sl
  2de416:	4644      	mov	r4, r8
  2de418:	2900      	cmp	r1, #0
  2de41a:	d00a      	beq.n	2de432 <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0x15e>
  2de41c:	6824      	ldr	r4, [r4, #0]
  2de41e:	221f      	movs	r2, #31
  2de420:	7de3      	ldrb	r3, [r4, #23]
  2de422:	1c19      	adds	r1, r3, #0
  2de424:	4011      	ands	r1, r2
  2de426:	2901      	cmp	r1, #1
  2de428:	d967      	bls.n	2de4fa <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0x226>
  2de42a:	3901      	subs	r1, #1
  2de42c:	4393      	bics	r3, r2
  2de42e:	430b      	orrs	r3, r1
  2de430:	75e3      	strb	r3, [r4, #23]
  2de432:	9c16      	ldr	r4, [sp, #88]
  2de434:	6823      	ldr	r3, [r4, #0]
  2de436:	3b01      	subs	r3, #1
  2de438:	6023      	str	r3, [r4, #0]
  2de43a:	2b00      	cmp	r3, #0
  2de43c:	d067      	beq.n	2de50e <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0x23a>
  2de43e:	981c      	ldr	r0, [sp, #112]
  2de440:	2800      	cmp	r0, #0
  2de442:	d001      	beq.n	2de448 <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0x174>
  2de444:	f7a3 fe52 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2de448:	981d      	ldr	r0, [sp, #116]
  2de44a:	2800      	cmp	r0, #0
  2de44c:	d001      	beq.n	2de452 <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0x17e>
  2de44e:	f7a3 fe4d 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2de452:	b01f      	add	sp, #124
  2de454:	bc3c      	pop	{r2, r3, r4, r5}
  2de456:	4690      	mov	r8, r2
  2de458:	4699      	mov	r9, r3
  2de45a:	46a2      	mov	sl, r4
  2de45c:	46ab      	mov	fp, r5
  2de45e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2de460:	008b      	lsls	r3, r1, #2
  2de462:	465a      	mov	r2, fp
  2de464:	58d3      	ldr	r3, [r2, r3]
  2de466:	445b      	add	r3, fp
  2de468:	469f      	mov	pc, r3
  2de46a:	9907      	ldr	r1, [sp, #28]
  2de46c:	9e09      	ldr	r6, [sp, #36]
  2de46e:	9f08      	ldr	r7, [sp, #32]
  2de470:	9c0e      	ldr	r4, [sp, #56]
  2de472:	468c      	mov	ip, r1
  2de474:	e7a6      	b.n	2de3c4 <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0xf0>
  2de476:	9804      	ldr	r0, [sp, #16]
  2de478:	9e06      	ldr	r6, [sp, #24]
  2de47a:	9f05      	ldr	r7, [sp, #20]
  2de47c:	9c03      	ldr	r4, [sp, #12]
  2de47e:	4684      	mov	ip, r0
  2de480:	e7a0      	b.n	2de3c4 <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0xf0>
  2de482:	9b12      	ldr	r3, [sp, #72]
  2de484:	9e15      	ldr	r6, [sp, #84]
  2de486:	9f14      	ldr	r7, [sp, #80]
  2de488:	9c13      	ldr	r4, [sp, #76]
  2de48a:	469c      	mov	ip, r3
  2de48c:	e79a      	b.n	2de3c4 <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0xf0>
  2de48e:	9b0d      	ldr	r3, [sp, #52]
  2de490:	9803      	ldr	r0, [sp, #12]
  2de492:	181c      	adds	r4, r3, r0
  2de494:	2cff      	cmp	r4, #255
  2de496:	d91d      	bls.n	2de4d4 <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0x200>
  2de498:	9904      	ldr	r1, [sp, #16]
  2de49a:	9e06      	ldr	r6, [sp, #24]
  2de49c:	9f05      	ldr	r7, [sp, #20]
  2de49e:	468c      	mov	ip, r1
  2de4a0:	24ff      	movs	r4, #255
  2de4a2:	e78f      	b.n	2de3c4 <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0xf0>
  2de4a4:	9b11      	ldr	r3, [sp, #68]
  2de4a6:	2bff      	cmp	r3, #255
  2de4a8:	d91b      	bls.n	2de4e2 <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0x20e>
  2de4aa:	9c07      	ldr	r4, [sp, #28]
  2de4ac:	9e09      	ldr	r6, [sp, #36]
  2de4ae:	9f08      	ldr	r7, [sp, #32]
  2de4b0:	46a4      	mov	ip, r4
  2de4b2:	24ff      	movs	r4, #255
  2de4b4:	e786      	b.n	2de3c4 <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0xf0>
  2de4b6:	9910      	ldr	r1, [sp, #64]
  2de4b8:	29ff      	cmp	r1, #255
  2de4ba:	d918      	bls.n	2de4ee <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0x21a>
  2de4bc:	9a0a      	ldr	r2, [sp, #40]
  2de4be:	9e0c      	ldr	r6, [sp, #48]
  2de4c0:	9f0b      	ldr	r7, [sp, #44]
  2de4c2:	4694      	mov	ip, r2
  2de4c4:	24ff      	movs	r4, #255
  2de4c6:	e77d      	b.n	2de3c4 <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0xf0>
  2de4c8:	9a0a      	ldr	r2, [sp, #40]
  2de4ca:	9e0c      	ldr	r6, [sp, #48]
  2de4cc:	9f0b      	ldr	r7, [sp, #44]
  2de4ce:	9c0f      	ldr	r4, [sp, #60]
  2de4d0:	4694      	mov	ip, r2
  2de4d2:	e777      	b.n	2de3c4 <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0xf0>
  2de4d4:	9a04      	ldr	r2, [sp, #16]
  2de4d6:	0624      	lsls	r4, r4, #24
  2de4d8:	0e24      	lsrs	r4, r4, #24
  2de4da:	9e06      	ldr	r6, [sp, #24]
  2de4dc:	9f05      	ldr	r7, [sp, #20]
  2de4de:	4694      	mov	ip, r2
  2de4e0:	e770      	b.n	2de3c4 <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0xf0>
  2de4e2:	9807      	ldr	r0, [sp, #28]
  2de4e4:	9c18      	ldr	r4, [sp, #96]
  2de4e6:	9e09      	ldr	r6, [sp, #36]
  2de4e8:	9f08      	ldr	r7, [sp, #32]
  2de4ea:	4684      	mov	ip, r0
  2de4ec:	e76a      	b.n	2de3c4 <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0xf0>
  2de4ee:	9b0a      	ldr	r3, [sp, #40]
  2de4f0:	9c17      	ldr	r4, [sp, #92]
  2de4f2:	9e0c      	ldr	r6, [sp, #48]
  2de4f4:	9f0b      	ldr	r7, [sp, #44]
  2de4f6:	469c      	mov	ip, r3
  2de4f8:	e764      	b.n	2de3c4 <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0xf0>
  2de4fa:	7da3      	ldrb	r3, [r4, #22]
  2de4fc:	069a      	lsls	r2, r3, #26
  2de4fe:	d503      	bpl.n	2de508 <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0x234>
  2de500:	6823      	ldr	r3, [r4, #0]
  2de502:	1c20      	adds	r0, r4, #0
  2de504:	6a5b      	ldr	r3, [r3, #36]
  2de506:	4798      	blx	r3
  2de508:	2300      	movs	r3, #0
  2de50a:	75e3      	strb	r3, [r4, #23]
  2de50c:	e791      	b.n	2de432 <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0x15e>
  2de50e:	9816      	ldr	r0, [sp, #88]
  2de510:	f14c faec 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  2de514:	9816      	ldr	r0, [sp, #88]
  2de516:	f7a2 ff85 	bl	281424 <_ZdlPv>
  2de51a:	e790      	b.n	2de43e <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_+0x16a>
  2de51c:	00395888 	.word	0x00395888
  2de520:	fff47888 	.word	0xfff47888
