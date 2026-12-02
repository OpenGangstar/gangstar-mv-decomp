/* _ZN7Mission5startEiib
 * Mission::start(int, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67934
 * Address: 0x002e544d  Size: 0x180
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67934
 * Status: analysis listing
 */

002e544c <_ZN7Mission5startEiib>:
  2e544c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e544e:	465f      	mov	r7, fp
  2e5450:	4656      	mov	r6, sl
  2e5452:	464d      	mov	r5, r9
  2e5454:	4644      	mov	r4, r8
  2e5456:	b4f0      	push	{r4, r5, r6, r7}
  2e5458:	4c59      	ldr	r4, [pc, #356]	(2e55c0 <_ZN7Mission5startEiib+0x174>)
  2e545a:	b089      	sub	sp, #36
  2e545c:	1c05      	adds	r5, r0, #0
  2e545e:	447c      	add	r4, pc
  2e5460:	1c0e      	adds	r6, r1, #0
  2e5462:	4692      	mov	sl, r2
  2e5464:	4698      	mov	r8, r3
  2e5466:	2900      	cmp	r1, #0
  2e5468:	db02      	blt.n	2e5470 <_ZN7Mission5startEiib+0x24>
  2e546a:	6d43      	ldr	r3, [r0, #84]
  2e546c:	4299      	cmp	r1, r3
  2e546e:	db07      	blt.n	2e5480 <_ZN7Mission5startEiib+0x34>
  2e5470:	2000      	movs	r0, #0
  2e5472:	b009      	add	sp, #36
  2e5474:	bc3c      	pop	{r2, r3, r4, r5}
  2e5476:	4690      	mov	r8, r2
  2e5478:	4699      	mov	r9, r3
  2e547a:	46a2      	mov	sl, r4
  2e547c:	46ab      	mov	fp, r5
  2e547e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e5480:	466a      	mov	r2, sp
  2e5482:	3218      	adds	r2, #24
  2e5484:	1c10      	adds	r0, r2, #0
  2e5486:	9204      	str	r2, [sp, #16]
  2e5488:	f7e6 fcde 	bl	2cbe48 <_ZN8SaveGameC1Ev>
  2e548c:	f7e5 feb6 	bl	2cb1fc <_ZN8SaveGame18GetDefaultFilenameEv>
  2e5490:	1c01      	adds	r1, r0, #0
  2e5492:	9804      	ldr	r0, [sp, #16]
  2e5494:	f7e6 f946 	bl	2cb724 <_ZN8SaveGame13SampleAndSaveEPKc>
  2e5498:	4b4a      	ldr	r3, [pc, #296]	(2e55c4 <_ZN7Mission5startEiib+0x178>)
  2e549a:	4a4b      	ldr	r2, [pc, #300]	(2e55c8 <_ZN7Mission5startEiib+0x17c>)
  2e549c:	9305      	str	r3, [sp, #20]
  2e549e:	58e3      	ldr	r3, [r4, r3]
  2e54a0:	4693      	mov	fp, r2
  2e54a2:	681b      	ldr	r3, [r3, #0]
  2e54a4:	4699      	mov	r9, r3
  2e54a6:	464f      	mov	r7, r9
  2e54a8:	23c8      	movs	r3, #200
  2e54aa:	58f8      	ldr	r0, [r7, r3]
  2e54ac:	2701      	movs	r7, #1
  2e54ae:	427f      	negs	r7, r7
  2e54b0:	1c39      	adds	r1, r7, #0
  2e54b2:	230b      	movs	r3, #11
  2e54b4:	f7d5 ffbe 	bl	2bb434 <_ZN7Message10setMessageEiiN11MenuManager5eTextE>
  2e54b8:	23c4      	movs	r3, #196
  2e54ba:	464a      	mov	r2, r9
  2e54bc:	58d0      	ldr	r0, [r2, r3]
  2e54be:	1c39      	adds	r1, r7, #0
  2e54c0:	465a      	mov	r2, fp
  2e54c2:	2309      	movs	r3, #9
  2e54c4:	f7d5 ffb6 	bl	2bb434 <_ZN7Message10setMessageEiiN11MenuManager5eTextE>
  2e54c8:	23cc      	movs	r3, #204
  2e54ca:	464a      	mov	r2, r9
  2e54cc:	58d0      	ldr	r0, [r2, r3]
  2e54ce:	1c39      	adds	r1, r7, #0
  2e54d0:	465a      	mov	r2, fp
  2e54d2:	6803      	ldr	r3, [r0, #0]
  2e54d4:	6c5b      	ldr	r3, [r3, #68]
  2e54d6:	469c      	mov	ip, r3
  2e54d8:	230a      	movs	r3, #10
  2e54da:	47e0      	blx	ip
  2e54dc:	606e      	str	r6, [r5, #4]
  2e54de:	67ef      	str	r7, [r5, #124]
  2e54e0:	61af      	str	r7, [r5, #24]
  2e54e2:	4648      	mov	r0, r9
  2e54e4:	f7d1 f928 	bl	2b6738 <_ZN11CHudManager12hideMinisaveEv>
  2e54e8:	4643      	mov	r3, r8
  2e54ea:	2b00      	cmp	r3, #0
  2e54ec:	d00b      	beq.n	2e5506 <_ZN7Mission5startEiib+0xba>
  2e54ee:	2000      	movs	r0, #0
  2e54f0:	f7ff f87c 	bl	2e45ec <_ZN18SideMissionManager4stopEb>
  2e54f4:	f7a3 f892 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  2e54f8:	f7e4 fcd6 	bl	2c9ea8 <_ZN18WantedLevelManager16resetWantedLevelEv>
  2e54fc:	9804      	ldr	r0, [sp, #16]
  2e54fe:	f7e6 fc79 	bl	2cbdf4 <_ZN8SaveGameD1Ev>
  2e5502:	2001      	movs	r0, #1
  2e5504:	e7b5      	b.n	2e5472 <_ZN7Mission5startEiib+0x26>
  2e5506:	2601      	movs	r6, #1
  2e5508:	4657      	mov	r7, sl
  2e550a:	61ee      	str	r6, [r5, #28]
  2e550c:	4648      	mov	r0, r9
  2e550e:	f7d0 f997 	bl	2b5840 <_ZN11CHudManager16deactivateScreenEv>
  2e5512:	60af      	str	r7, [r5, #8]
  2e5514:	60ef      	str	r7, [r5, #12]
  2e5516:	3701      	adds	r7, #1
  2e5518:	d03f      	beq.n	2e559a <_ZN7Mission5startEiib+0x14e>
  2e551a:	686a      	ldr	r2, [r5, #4]
  2e551c:	6d2b      	ldr	r3, [r5, #80]
  2e551e:	1c28      	adds	r0, r5, #0
  2e5520:	0092      	lsls	r2, r2, #2
  2e5522:	58d6      	ldr	r6, [r2, r3]
  2e5524:	6871      	ldr	r1, [r6, #4]
  2e5526:	69f2      	ldr	r2, [r6, #28]
  2e5528:	f7ff ff64 	bl	2e53f4 <_ZNK7Mission14getMissionMaskEii>
  2e552c:	4680      	mov	r8, r0
  2e552e:	f070 fcd5 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e5532:	6a37      	ldr	r7, [r6, #32]
  2e5534:	6871      	ldr	r1, [r6, #4]
  2e5536:	69f2      	ldr	r2, [r6, #28]
  2e5538:	69b3      	ldr	r3, [r6, #24]
  2e553a:	9700      	str	r7, [sp, #0]
  2e553c:	6a76      	ldr	r6, [r6, #36]
  2e553e:	9601      	str	r6, [sp, #4]
  2e5540:	4646      	mov	r6, r8
  2e5542:	9602      	str	r6, [sp, #8]
  2e5544:	f071 f87e 	bl	356644 <_ZN11MenuManager16showChapterIntroEiiiiii>
  2e5548:	f79f fd28 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2e554c:	2201      	movs	r2, #1
  2e554e:	4252      	negs	r2, r2
  2e5550:	1c06      	adds	r6, r0, #0
  2e5552:	210f      	movs	r1, #15
  2e5554:	2300      	movs	r3, #0
  2e5556:	f08a f87b 	bl	36f650 <_ZN12SoundManager4stopEiif>
  2e555a:	1c30      	adds	r0, r6, #0
  2e555c:	f089 fb00 	bl	36eb60 <_ZNK12SoundManager16getJustSfxVolumeEv>
  2e5560:	2388      	movs	r3, #136
  2e5562:	50e8      	str	r0, [r5, r3]
  2e5564:	2100      	movs	r1, #0
  2e5566:	1c30      	adds	r0, r6, #0
  2e5568:	f089 faa6 	bl	36eab8 <_ZN12SoundManager16setJustSfxVolumeEf>
  2e556c:	f79f fd16 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2e5570:	2111      	movs	r1, #17
  2e5572:	2200      	movs	r2, #0
  2e5574:	f08b f944 	bl	370800 <_ZN12SoundManager17playPriorityAudioEib>
  2e5578:	9f05      	ldr	r7, [sp, #20]
  2e557a:	59e3      	ldr	r3, [r4, r7]
  2e557c:	681c      	ldr	r4, [r3, #0]
  2e557e:	1c20      	adds	r0, r4, #0
  2e5580:	f7d0 f8e0 	bl	2b5744 <_ZN11CHudManager4lockEv>
  2e5584:	1c20      	adds	r0, r4, #0
  2e5586:	f7d0 f8d7 	bl	2b5738 <_ZNK11CHudManager9isVisibleEv>
  2e558a:	2384      	movs	r3, #132
  2e558c:	54e8      	strb	r0, [r5, r3]
  2e558e:	2800      	cmp	r0, #0
  2e5590:	d0ad      	beq.n	2e54ee <_ZN7Mission5startEiib+0xa2>
  2e5592:	1c20      	adds	r0, r4, #0
  2e5594:	f7d0 f8ae 	bl	2b56f4 <_ZN11CHudManager4hideEv>
  2e5598:	e7a9      	b.n	2e54ee <_ZN7Mission5startEiib+0xa2>
  2e559a:	2385      	movs	r3, #133
  2e559c:	5cea      	ldrb	r2, [r5, r3]
  2e559e:	2a00      	cmp	r2, #0
  2e55a0:	d105      	bne.n	2e55ae <_ZN7Mission5startEiib+0x162>
  2e55a2:	23fa      	movs	r3, #250
  2e55a4:	005b      	lsls	r3, r3, #1
  2e55a6:	60ab      	str	r3, [r5, #8]
  2e55a8:	60eb      	str	r3, [r5, #12]
  2e55aa:	612e      	str	r6, [r5, #16]
  2e55ac:	e7b5      	b.n	2e551a <_ZN7Mission5startEiib+0xce>
  2e55ae:	4642      	mov	r2, r8
  2e55b0:	54ea      	strb	r2, [r5, r3]
  2e55b2:	465b      	mov	r3, fp
  2e55b4:	60ab      	str	r3, [r5, #8]
  2e55b6:	60eb      	str	r3, [r5, #12]
  2e55b8:	2302      	movs	r3, #2
  2e55ba:	61eb      	str	r3, [r5, #28]
  2e55bc:	e7ad      	b.n	2e551a <_ZN7Mission5startEiib+0xce>
  2e55be:	46c0      	nop			(mov r8, r8)
  2e55c0:	0038e726 	.word	0x0038e726
  2e55c4:	000034a4 	.word	0x000034a4
  2e55c8:	00000bb8 	.word	0x00000bb8
