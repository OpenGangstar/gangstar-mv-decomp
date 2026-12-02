/* _ZN18WantedLevelManagerC1Ev
 * WantedLevelManager::WantedLevelManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52719
 * Address: 0x002ca311  Size: 0x164
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52719
 * Status: analysis listing
 */

002ca310 <_ZN18WantedLevelManagerC1Ev>:
  2ca310:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ca312:	465f      	mov	r7, fp
  2ca314:	4656      	mov	r6, sl
  2ca316:	464d      	mov	r5, r9
  2ca318:	4644      	mov	r4, r8
  2ca31a:	b4f0      	push	{r4, r5, r6, r7}
  2ca31c:	494c      	ldr	r1, [pc, #304]	(2ca450 <_ZN18WantedLevelManagerC1Ev+0x140>)
  2ca31e:	4a4d      	ldr	r2, [pc, #308]	(2ca454 <_ZN18WantedLevelManagerC1Ev+0x144>)
  2ca320:	4c4d      	ldr	r4, [pc, #308]	(2ca458 <_ZN18WantedLevelManagerC1Ev+0x148>)
  2ca322:	4689      	mov	r9, r1
  2ca324:	44f9      	add	r9, pc
  2ca326:	4649      	mov	r1, r9
  2ca328:	588b      	ldr	r3, [r1, r2]
  2ca32a:	44a5      	add	sp, r4
  2ca32c:	9201      	str	r2, [sp, #4]
  2ca32e:	4a4b      	ldr	r2, [pc, #300]	(2ca45c <_ZN18WantedLevelManagerC1Ev+0x14c>)
  2ca330:	681b      	ldr	r3, [r3, #0]
  2ca332:	1c06      	adds	r6, r0, #0
  2ca334:	446a      	add	r2, sp
  2ca336:	6013      	str	r3, [r2, #0]
  2ca338:	4b49      	ldr	r3, [pc, #292]	(2ca460 <_ZN18WantedLevelManagerC1Ev+0x150>)
  2ca33a:	1c05      	adds	r5, r0, #0
  2ca33c:	240e      	movs	r4, #14
  2ca33e:	58cb      	ldr	r3, [r1, r3]
  2ca340:	4a3e      	ldr	r2, [pc, #248]	(2ca43c <_ZN18WantedLevelManagerC1Ev+0x12c>)
  2ca342:	493d      	ldr	r1, [pc, #244]	(2ca438 <_ZN18WantedLevelManagerC1Ev+0x128>)
  2ca344:	6201      	str	r1, [r0, #32]
  2ca346:	6242      	str	r2, [r0, #36]
  2ca348:	493d      	ldr	r1, [pc, #244]	(2ca440 <_ZN18WantedLevelManagerC1Ev+0x130>)
  2ca34a:	4a3e      	ldr	r2, [pc, #248]	(2ca444 <_ZN18WantedLevelManagerC1Ev+0x134>)
  2ca34c:	3308      	adds	r3, #8
  2ca34e:	6003      	str	r3, [r0, #0]
  2ca350:	6501      	str	r1, [r0, #80]
  2ca352:	6542      	str	r2, [r0, #84]
  2ca354:	2300      	movs	r3, #0
  2ca356:	6581      	str	r1, [r0, #88]
  2ca358:	65c2      	str	r2, [r0, #92]
  2ca35a:	2260      	movs	r2, #96
  2ca35c:	5483      	strb	r3, [r0, r2]
  2ca35e:	2261      	movs	r2, #97
  2ca360:	5483      	strb	r3, [r0, r2]
  2ca362:	2262      	movs	r2, #98
  2ca364:	6043      	str	r3, [r0, #4]
  2ca366:	6083      	str	r3, [r0, #8]
  2ca368:	60c3      	str	r3, [r0, #12]
  2ca36a:	6183      	str	r3, [r0, #24]
  2ca36c:	61c3      	str	r3, [r0, #28]
  2ca36e:	5483      	strb	r3, [r0, r2]
  2ca370:	1c20      	adds	r0, r4, #0
  2ca372:	f7b4 eeee 	blx	27f150 <_stack+0x1ff150>
  2ca376:	4a34      	ldr	r2, [pc, #208]	(2ca448 <_ZN18WantedLevelManagerC1Ev+0x138>)
  2ca378:	4b34      	ldr	r3, [pc, #208]	(2ca44c <_ZN18WantedLevelManagerC1Ev+0x13c>)
  2ca37a:	f7b4 ed9a 	blx	27eeb0 <_stack+0x1feeb0>
  2ca37e:	3409      	adds	r4, #9
  2ca380:	62a8      	str	r0, [r5, #40]
  2ca382:	62e9      	str	r1, [r5, #44]
  2ca384:	3508      	adds	r5, #8
  2ca386:	2c3b      	cmp	r4, #59
  2ca388:	d1f2      	bne.n	2ca370 <_ZN18WantedLevelManagerC1Ev+0x60>
  2ca38a:	4936      	ldr	r1, [pc, #216]	(2ca464 <_ZN18WantedLevelManagerC1Ev+0x154>)
  2ca38c:	ab07      	add	r3, sp, #28
  2ca38e:	1c18      	adds	r0, r3, #0
  2ca390:	4449      	add	r1, r9
  2ca392:	2201      	movs	r2, #1
  2ca394:	469b      	mov	fp, r3
  2ca396:	f09f fdad 	bl	369ef4 <_ZN9ResStreamC1EPKci>
  2ca39a:	a903      	add	r1, sp, #12
  2ca39c:	2200      	movs	r2, #0
  2ca39e:	4688      	mov	r8, r1
  2ca3a0:	1c08      	adds	r0, r1, #0
  2ca3a2:	4659      	mov	r1, fp
  2ca3a4:	f09f fad2 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  2ca3a8:	4640      	mov	r0, r8
  2ca3aa:	f09f f95b 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2ca3ae:	4c2e      	ldr	r4, [pc, #184]	(2ca468 <_ZN18WantedLevelManagerC1Ev+0x158>)
  2ca3b0:	6130      	str	r0, [r6, #16]
  2ca3b2:	2302      	movs	r3, #2
  2ca3b4:	444c      	add	r4, r9
  2ca3b6:	0080      	lsls	r0, r0, #2
  2ca3b8:	1c21      	adds	r1, r4, #0
  2ca3ba:	2253      	movs	r2, #83
  2ca3bc:	f7b7 f8b0 	bl	281520 <_Z11CustomAllocjPKcii>
  2ca3c0:	6933      	ldr	r3, [r6, #16]
  2ca3c2:	6170      	str	r0, [r6, #20]
  2ca3c4:	2b00      	cmp	r3, #0
  2ca3c6:	dd15      	ble.n	2ca3f4 <_ZN18WantedLevelManagerC1Ev+0xe4>
  2ca3c8:	2500      	movs	r5, #0
  2ca3ca:	46a2      	mov	sl, r4
  2ca3cc:	2700      	movs	r7, #0
  2ca3ce:	2258      	movs	r2, #88
  2ca3d0:	2301      	movs	r3, #1
  2ca3d2:	4651      	mov	r1, sl
  2ca3d4:	2008      	movs	r0, #8
  2ca3d6:	f7b7 f8a3 	bl	281520 <_Z11CustomAllocjPKcii>
  2ca3da:	4641      	mov	r1, r8
  2ca3dc:	6007      	str	r7, [r0, #0]
  2ca3de:	6047      	str	r7, [r0, #4]
  2ca3e0:	1c04      	adds	r4, r0, #0
  2ca3e2:	f7ff ff6f 	bl	2ca2c4 <_ZN7Structs12MayhemAction4ReadER10DataStream>
  2ca3e6:	6973      	ldr	r3, [r6, #20]
  2ca3e8:	00aa      	lsls	r2, r5, #2
  2ca3ea:	3501      	adds	r5, #1
  2ca3ec:	50d4      	str	r4, [r2, r3]
  2ca3ee:	6933      	ldr	r3, [r6, #16]
  2ca3f0:	42ab      	cmp	r3, r5
  2ca3f2:	dcec      	bgt.n	2ca3ce <_ZN18WantedLevelManagerC1Ev+0xbe>
  2ca3f4:	4640      	mov	r0, r8
  2ca3f6:	f09f fe33 	bl	36a060 <_ZN6Stream5CloseEv>
  2ca3fa:	4658      	mov	r0, fp
  2ca3fc:	f09e fe64 	bl	3690c8 <_ZN12BufferStream5CloseEv>
  2ca400:	4b1a      	ldr	r3, [pc, #104]	(2ca46c <_ZN18WantedLevelManagerC1Ev+0x15c>)
  2ca402:	464a      	mov	r2, r9
  2ca404:	4658      	mov	r0, fp
  2ca406:	58d3      	ldr	r3, [r2, r3]
  2ca408:	3308      	adds	r3, #8
  2ca40a:	9303      	str	r3, [sp, #12]
  2ca40c:	f09f fdd8 	bl	369fc0 <_ZN9ResStreamD1Ev>
  2ca410:	9a01      	ldr	r2, [sp, #4]
  2ca412:	4649      	mov	r1, r9
  2ca414:	1c30      	adds	r0, r6, #0
  2ca416:	588b      	ldr	r3, [r1, r2]
  2ca418:	4910      	ldr	r1, [pc, #64]	(2ca45c <_ZN18WantedLevelManagerC1Ev+0x14c>)
  2ca41a:	4469      	add	r1, sp
  2ca41c:	680a      	ldr	r2, [r1, #0]
  2ca41e:	681b      	ldr	r3, [r3, #0]
  2ca420:	429a      	cmp	r2, r3
  2ca422:	d107      	bne.n	2ca434 <_ZN18WantedLevelManagerC1Ev+0x124>
  2ca424:	4b12      	ldr	r3, [pc, #72]	(2ca470 <_ZN18WantedLevelManagerC1Ev+0x160>)
  2ca426:	449d      	add	sp, r3
  2ca428:	bc3c      	pop	{r2, r3, r4, r5}
  2ca42a:	4690      	mov	r8, r2
  2ca42c:	4699      	mov	r9, r3
  2ca42e:	46a2      	mov	sl, r4
  2ca430:	46ab      	mov	fp, r5
  2ca432:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ca434:	f7b4 ea0c 	blx	27e850 <_stack+0x1fe850>
  2ca438:	00000000 	.word	0x00000000
  2ca43c:	40cd4c00 	.word	0x40cd4c00
  2ca440:	00000000 	.word	0x00000000
  2ca444:	00000000 	.word	0x00000000
  2ca448:	00000000 	.word	0x00000000
  2ca44c:	408f4000 	.word	0x408f4000
  2ca450:	003a9860 	.word	0x003a9860
  2ca454:	00002ec8 	.word	0x00002ec8
  2ca458:	fffffbbc 	.word	0xfffffbbc
  2ca45c:	0000043c 	.word	0x0000043c
  2ca460:	000014c4 	.word	0x000014c4
  2ca464:	fff46ee8 	.word	0xfff46ee8
  2ca468:	fff46ef8 	.word	0xfff46ef8
  2ca46c:	00002348 	.word	0x00002348
  2ca470:	00000444 	.word	0x00000444
