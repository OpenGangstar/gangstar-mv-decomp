/* _ZN18WantedLevelManagerC2Ev
 * WantedLevelManager::WantedLevelManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58214
 * Address: 0x002ca479  Size: 0x164
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58214
 * Status: analysis listing
 */

002ca478 <_ZN18WantedLevelManagerC2Ev>:
  2ca478:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ca47a:	465f      	mov	r7, fp
  2ca47c:	4656      	mov	r6, sl
  2ca47e:	464d      	mov	r5, r9
  2ca480:	4644      	mov	r4, r8
  2ca482:	b4f0      	push	{r4, r5, r6, r7}
  2ca484:	494c      	ldr	r1, [pc, #304]	(2ca5b8 <_ZN18WantedLevelManagerC2Ev+0x140>)
  2ca486:	4a4d      	ldr	r2, [pc, #308]	(2ca5bc <_ZN18WantedLevelManagerC2Ev+0x144>)
  2ca488:	4c4d      	ldr	r4, [pc, #308]	(2ca5c0 <_ZN18WantedLevelManagerC2Ev+0x148>)
  2ca48a:	4689      	mov	r9, r1
  2ca48c:	44f9      	add	r9, pc
  2ca48e:	4649      	mov	r1, r9
  2ca490:	588b      	ldr	r3, [r1, r2]
  2ca492:	44a5      	add	sp, r4
  2ca494:	9201      	str	r2, [sp, #4]
  2ca496:	4a4b      	ldr	r2, [pc, #300]	(2ca5c4 <_ZN18WantedLevelManagerC2Ev+0x14c>)
  2ca498:	681b      	ldr	r3, [r3, #0]
  2ca49a:	1c06      	adds	r6, r0, #0
  2ca49c:	446a      	add	r2, sp
  2ca49e:	6013      	str	r3, [r2, #0]
  2ca4a0:	4b49      	ldr	r3, [pc, #292]	(2ca5c8 <_ZN18WantedLevelManagerC2Ev+0x150>)
  2ca4a2:	1c05      	adds	r5, r0, #0
  2ca4a4:	240e      	movs	r4, #14
  2ca4a6:	58cb      	ldr	r3, [r1, r3]
  2ca4a8:	4a3e      	ldr	r2, [pc, #248]	(2ca5a4 <_ZN18WantedLevelManagerC2Ev+0x12c>)
  2ca4aa:	493d      	ldr	r1, [pc, #244]	(2ca5a0 <_ZN18WantedLevelManagerC2Ev+0x128>)
  2ca4ac:	6201      	str	r1, [r0, #32]
  2ca4ae:	6242      	str	r2, [r0, #36]
  2ca4b0:	493d      	ldr	r1, [pc, #244]	(2ca5a8 <_ZN18WantedLevelManagerC2Ev+0x130>)
  2ca4b2:	4a3e      	ldr	r2, [pc, #248]	(2ca5ac <_ZN18WantedLevelManagerC2Ev+0x134>)
  2ca4b4:	3308      	adds	r3, #8
  2ca4b6:	6003      	str	r3, [r0, #0]
  2ca4b8:	6501      	str	r1, [r0, #80]
  2ca4ba:	6542      	str	r2, [r0, #84]
  2ca4bc:	2300      	movs	r3, #0
  2ca4be:	6581      	str	r1, [r0, #88]
  2ca4c0:	65c2      	str	r2, [r0, #92]
  2ca4c2:	2260      	movs	r2, #96
  2ca4c4:	5483      	strb	r3, [r0, r2]
  2ca4c6:	2261      	movs	r2, #97
  2ca4c8:	5483      	strb	r3, [r0, r2]
  2ca4ca:	2262      	movs	r2, #98
  2ca4cc:	6043      	str	r3, [r0, #4]
  2ca4ce:	6083      	str	r3, [r0, #8]
  2ca4d0:	60c3      	str	r3, [r0, #12]
  2ca4d2:	6183      	str	r3, [r0, #24]
  2ca4d4:	61c3      	str	r3, [r0, #28]
  2ca4d6:	5483      	strb	r3, [r0, r2]
  2ca4d8:	1c20      	adds	r0, r4, #0
  2ca4da:	f7b4 ee3a 	blx	27f150 <_stack+0x1ff150>
  2ca4de:	4a34      	ldr	r2, [pc, #208]	(2ca5b0 <_ZN18WantedLevelManagerC2Ev+0x138>)
  2ca4e0:	4b34      	ldr	r3, [pc, #208]	(2ca5b4 <_ZN18WantedLevelManagerC2Ev+0x13c>)
  2ca4e2:	f7b4 ece6 	blx	27eeb0 <_stack+0x1feeb0>
  2ca4e6:	3409      	adds	r4, #9
  2ca4e8:	62a8      	str	r0, [r5, #40]
  2ca4ea:	62e9      	str	r1, [r5, #44]
  2ca4ec:	3508      	adds	r5, #8
  2ca4ee:	2c3b      	cmp	r4, #59
  2ca4f0:	d1f2      	bne.n	2ca4d8 <_ZN18WantedLevelManagerC2Ev+0x60>
  2ca4f2:	4936      	ldr	r1, [pc, #216]	(2ca5cc <_ZN18WantedLevelManagerC2Ev+0x154>)
  2ca4f4:	ab07      	add	r3, sp, #28
  2ca4f6:	1c18      	adds	r0, r3, #0
  2ca4f8:	4449      	add	r1, r9
  2ca4fa:	2201      	movs	r2, #1
  2ca4fc:	469b      	mov	fp, r3
  2ca4fe:	f09f fcf9 	bl	369ef4 <_ZN9ResStreamC1EPKci>
  2ca502:	a903      	add	r1, sp, #12
  2ca504:	2200      	movs	r2, #0
  2ca506:	4688      	mov	r8, r1
  2ca508:	1c08      	adds	r0, r1, #0
  2ca50a:	4659      	mov	r1, fp
  2ca50c:	f09f fa1e 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  2ca510:	4640      	mov	r0, r8
  2ca512:	f09f f8a7 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2ca516:	4c2e      	ldr	r4, [pc, #184]	(2ca5d0 <_ZN18WantedLevelManagerC2Ev+0x158>)
  2ca518:	6130      	str	r0, [r6, #16]
  2ca51a:	2302      	movs	r3, #2
  2ca51c:	444c      	add	r4, r9
  2ca51e:	0080      	lsls	r0, r0, #2
  2ca520:	1c21      	adds	r1, r4, #0
  2ca522:	2253      	movs	r2, #83
  2ca524:	f7b6 fffc 	bl	281520 <_Z11CustomAllocjPKcii>
  2ca528:	6933      	ldr	r3, [r6, #16]
  2ca52a:	6170      	str	r0, [r6, #20]
  2ca52c:	2b00      	cmp	r3, #0
  2ca52e:	dd15      	ble.n	2ca55c <_ZN18WantedLevelManagerC2Ev+0xe4>
  2ca530:	2500      	movs	r5, #0
  2ca532:	46a2      	mov	sl, r4
  2ca534:	2700      	movs	r7, #0
  2ca536:	2258      	movs	r2, #88
  2ca538:	2301      	movs	r3, #1
  2ca53a:	4651      	mov	r1, sl
  2ca53c:	2008      	movs	r0, #8
  2ca53e:	f7b6 ffef 	bl	281520 <_Z11CustomAllocjPKcii>
  2ca542:	4641      	mov	r1, r8
  2ca544:	6007      	str	r7, [r0, #0]
  2ca546:	6047      	str	r7, [r0, #4]
  2ca548:	1c04      	adds	r4, r0, #0
  2ca54a:	f7ff febb 	bl	2ca2c4 <_ZN7Structs12MayhemAction4ReadER10DataStream>
  2ca54e:	6973      	ldr	r3, [r6, #20]
  2ca550:	00aa      	lsls	r2, r5, #2
  2ca552:	3501      	adds	r5, #1
  2ca554:	50d4      	str	r4, [r2, r3]
  2ca556:	6933      	ldr	r3, [r6, #16]
  2ca558:	42ab      	cmp	r3, r5
  2ca55a:	dcec      	bgt.n	2ca536 <_ZN18WantedLevelManagerC2Ev+0xbe>
  2ca55c:	4640      	mov	r0, r8
  2ca55e:	f09f fd7f 	bl	36a060 <_ZN6Stream5CloseEv>
  2ca562:	4658      	mov	r0, fp
  2ca564:	f09e fdb0 	bl	3690c8 <_ZN12BufferStream5CloseEv>
  2ca568:	4b1a      	ldr	r3, [pc, #104]	(2ca5d4 <_ZN18WantedLevelManagerC2Ev+0x15c>)
  2ca56a:	464a      	mov	r2, r9
  2ca56c:	4658      	mov	r0, fp
  2ca56e:	58d3      	ldr	r3, [r2, r3]
  2ca570:	3308      	adds	r3, #8
  2ca572:	9303      	str	r3, [sp, #12]
  2ca574:	f09f fd24 	bl	369fc0 <_ZN9ResStreamD1Ev>
  2ca578:	9a01      	ldr	r2, [sp, #4]
  2ca57a:	4649      	mov	r1, r9
  2ca57c:	1c30      	adds	r0, r6, #0
  2ca57e:	588b      	ldr	r3, [r1, r2]
  2ca580:	4910      	ldr	r1, [pc, #64]	(2ca5c4 <_ZN18WantedLevelManagerC2Ev+0x14c>)
  2ca582:	4469      	add	r1, sp
  2ca584:	680a      	ldr	r2, [r1, #0]
  2ca586:	681b      	ldr	r3, [r3, #0]
  2ca588:	429a      	cmp	r2, r3
  2ca58a:	d107      	bne.n	2ca59c <_ZN18WantedLevelManagerC2Ev+0x124>
  2ca58c:	4b12      	ldr	r3, [pc, #72]	(2ca5d8 <_ZN18WantedLevelManagerC2Ev+0x160>)
  2ca58e:	449d      	add	sp, r3
  2ca590:	bc3c      	pop	{r2, r3, r4, r5}
  2ca592:	4690      	mov	r8, r2
  2ca594:	4699      	mov	r9, r3
  2ca596:	46a2      	mov	sl, r4
  2ca598:	46ab      	mov	fp, r5
  2ca59a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ca59c:	f7b4 e958 	blx	27e850 <_stack+0x1fe850>
  2ca5a0:	00000000 	.word	0x00000000
  2ca5a4:	40cd4c00 	.word	0x40cd4c00
  2ca5a8:	00000000 	.word	0x00000000
  2ca5ac:	00000000 	.word	0x00000000
  2ca5b0:	00000000 	.word	0x00000000
  2ca5b4:	408f4000 	.word	0x408f4000
  2ca5b8:	003a96f8 	.word	0x003a96f8
  2ca5bc:	00002ec8 	.word	0x00002ec8
  2ca5c0:	fffffbbc 	.word	0xfffffbbc
  2ca5c4:	0000043c 	.word	0x0000043c
  2ca5c8:	000014c4 	.word	0x000014c4
  2ca5cc:	fff46ee8 	.word	0xfff46ee8
  2ca5d0:	fff46ef8 	.word	0xfff46ef8
  2ca5d4:	00002348 	.word	0x00002348
  2ca5d8:	00000444 	.word	0x00000444
