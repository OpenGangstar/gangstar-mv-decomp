/* _ZN9CarSounds13StopAllSoundsEv
 * CarSounds::StopAllSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60676
 * Address: 0x0036a459  Size: 0x1b4
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60676
 * Status: analysis listing
 */

0036a458 <_ZN9CarSounds13StopAllSoundsEv>:
  36a458:	b5f0      	push	{r4, r5, r6, r7, lr}
  36a45a:	465f      	mov	r7, fp
  36a45c:	4656      	mov	r6, sl
  36a45e:	464d      	mov	r5, r9
  36a460:	4644      	mov	r4, r8
  36a462:	b4f0      	push	{r4, r5, r6, r7}
  36a464:	4a67      	ldr	r2, [pc, #412]	(36a604 <_ZN9CarSounds13StopAllSoundsEv+0x1ac>)
  36a466:	7903      	ldrb	r3, [r0, #4]
  36a468:	b083      	sub	sp, #12
  36a46a:	4692      	mov	sl, r2
  36a46c:	44fa      	add	sl, pc
  36a46e:	1c04      	adds	r4, r0, #0
  36a470:	2b00      	cmp	r3, #0
  36a472:	d035      	beq.n	36a4e0 <_ZN9CarSounds13StopAllSoundsEv+0x88>
  36a474:	6c83      	ldr	r3, [r0, #72]
  36a476:	2b00      	cmp	r3, #0
  36a478:	dd15      	ble.n	36a4a6 <_ZN9CarSounds13StopAllSoundsEv+0x4e>
  36a47a:	1c05      	adds	r5, r0, #0
  36a47c:	4862      	ldr	r0, [pc, #392]	(36a608 <_ZN9CarSounds13StopAllSoundsEv+0x1b0>)
  36a47e:	2701      	movs	r7, #1
  36a480:	354c      	adds	r5, #76
  36a482:	2600      	movs	r6, #0
  36a484:	4680      	mov	r8, r0
  36a486:	427f      	negs	r7, r7
  36a488:	6a29      	ldr	r1, [r5, #32]
  36a48a:	2900      	cmp	r1, #0
  36a48c:	db07      	blt.n	36a49e <_ZN9CarSounds13StopAllSoundsEv+0x46>
  36a48e:	4652      	mov	r2, sl
  36a490:	4442      	add	r2, r8
  36a492:	6813      	ldr	r3, [r2, #0]
  36a494:	6828      	ldr	r0, [r5, #0]
  36a496:	689b      	ldr	r3, [r3, #8]
  36a498:	4798      	blx	r3
  36a49a:	6ca3      	ldr	r3, [r4, #72]
  36a49c:	622f      	str	r7, [r5, #32]
  36a49e:	3601      	adds	r6, #1
  36a4a0:	3504      	adds	r5, #4
  36a4a2:	42b3      	cmp	r3, r6
  36a4a4:	dcf0      	bgt.n	36a488 <_ZN9CarSounds13StopAllSoundsEv+0x30>
  36a4a6:	23f8      	movs	r3, #248
  36a4a8:	58e3      	ldr	r3, [r4, r3]
  36a4aa:	2b00      	cmp	r3, #0
  36a4ac:	dd18      	ble.n	36a4e0 <_ZN9CarSounds13StopAllSoundsEv+0x88>
  36a4ae:	4b56      	ldr	r3, [pc, #344]	(36a608 <_ZN9CarSounds13StopAllSoundsEv+0x1b0>)
  36a4b0:	2001      	movs	r0, #1
  36a4b2:	1c25      	adds	r5, r4, #0
  36a4b4:	4242      	negs	r2, r0
  36a4b6:	35fc      	adds	r5, #252
  36a4b8:	2600      	movs	r6, #0
  36a4ba:	4699      	mov	r9, r3
  36a4bc:	4690      	mov	r8, r2
  36a4be:	27f8      	movs	r7, #248
  36a4c0:	6a29      	ldr	r1, [r5, #32]
  36a4c2:	2900      	cmp	r1, #0
  36a4c4:	db07      	blt.n	36a4d6 <_ZN9CarSounds13StopAllSoundsEv+0x7e>
  36a4c6:	4650      	mov	r0, sl
  36a4c8:	4448      	add	r0, r9
  36a4ca:	6803      	ldr	r3, [r0, #0]
  36a4cc:	6828      	ldr	r0, [r5, #0]
  36a4ce:	689b      	ldr	r3, [r3, #8]
  36a4d0:	4798      	blx	r3
  36a4d2:	4642      	mov	r2, r8
  36a4d4:	622a      	str	r2, [r5, #32]
  36a4d6:	59e3      	ldr	r3, [r4, r7]
  36a4d8:	3601      	adds	r6, #1
  36a4da:	3504      	adds	r5, #4
  36a4dc:	42b3      	cmp	r3, r6
  36a4de:	dcef      	bgt.n	36a4c0 <_ZN9CarSounds13StopAllSoundsEv+0x68>
  36a4e0:	23e4      	movs	r3, #228
  36a4e2:	005b      	lsls	r3, r3, #1
  36a4e4:	5ce3      	ldrb	r3, [r4, r3]
  36a4e6:	2b00      	cmp	r3, #0
  36a4e8:	d00f      	beq.n	36a50a <_ZN9CarSounds13StopAllSoundsEv+0xb2>
  36a4ea:	25e8      	movs	r5, #232
  36a4ec:	006d      	lsls	r5, r5, #1
  36a4ee:	5961      	ldr	r1, [r4, r5]
  36a4f0:	2900      	cmp	r1, #0
  36a4f2:	db0a      	blt.n	36a50a <_ZN9CarSounds13StopAllSoundsEv+0xb2>
  36a4f4:	4b44      	ldr	r3, [pc, #272]	(36a608 <_ZN9CarSounds13StopAllSoundsEv+0x1b0>)
  36a4f6:	4650      	mov	r0, sl
  36a4f8:	58c2      	ldr	r2, [r0, r3]
  36a4fa:	23e6      	movs	r3, #230
  36a4fc:	005b      	lsls	r3, r3, #1
  36a4fe:	58e0      	ldr	r0, [r4, r3]
  36a500:	6893      	ldr	r3, [r2, #8]
  36a502:	4798      	blx	r3
  36a504:	2301      	movs	r3, #1
  36a506:	425b      	negs	r3, r3
  36a508:	5163      	str	r3, [r4, r5]
  36a50a:	23d4      	movs	r3, #212
  36a50c:	005b      	lsls	r3, r3, #1
  36a50e:	5ce3      	ldrb	r3, [r4, r3]
  36a510:	2b00      	cmp	r3, #0
  36a512:	d00f      	beq.n	36a534 <_ZN9CarSounds13StopAllSoundsEv+0xdc>
  36a514:	25d8      	movs	r5, #216
  36a516:	006d      	lsls	r5, r5, #1
  36a518:	5961      	ldr	r1, [r4, r5]
  36a51a:	2900      	cmp	r1, #0
  36a51c:	db0a      	blt.n	36a534 <_ZN9CarSounds13StopAllSoundsEv+0xdc>
  36a51e:	4b3a      	ldr	r3, [pc, #232]	(36a608 <_ZN9CarSounds13StopAllSoundsEv+0x1b0>)
  36a520:	4650      	mov	r0, sl
  36a522:	58c2      	ldr	r2, [r0, r3]
  36a524:	23d6      	movs	r3, #214
  36a526:	005b      	lsls	r3, r3, #1
  36a528:	58e0      	ldr	r0, [r4, r3]
  36a52a:	6893      	ldr	r3, [r2, #8]
  36a52c:	4798      	blx	r3
  36a52e:	2301      	movs	r3, #1
  36a530:	425b      	negs	r3, r3
  36a532:	5163      	str	r3, [r4, r5]
  36a534:	23ec      	movs	r3, #236
  36a536:	005b      	lsls	r3, r3, #1
  36a538:	5ce3      	ldrb	r3, [r4, r3]
  36a53a:	2b00      	cmp	r3, #0
  36a53c:	d00f      	beq.n	36a55e <_ZN9CarSounds13StopAllSoundsEv+0x106>
  36a53e:	25f0      	movs	r5, #240
  36a540:	006d      	lsls	r5, r5, #1
  36a542:	5961      	ldr	r1, [r4, r5]
  36a544:	2900      	cmp	r1, #0
  36a546:	db0a      	blt.n	36a55e <_ZN9CarSounds13StopAllSoundsEv+0x106>
  36a548:	4b2f      	ldr	r3, [pc, #188]	(36a608 <_ZN9CarSounds13StopAllSoundsEv+0x1b0>)
  36a54a:	4650      	mov	r0, sl
  36a54c:	58c2      	ldr	r2, [r0, r3]
  36a54e:	23ee      	movs	r3, #238
  36a550:	005b      	lsls	r3, r3, #1
  36a552:	58e0      	ldr	r0, [r4, r3]
  36a554:	6893      	ldr	r3, [r2, #8]
  36a556:	4798      	blx	r3
  36a558:	2301      	movs	r3, #1
  36a55a:	425b      	negs	r3, r3
  36a55c:	5163      	str	r3, [r4, r5]
  36a55e:	23f4      	movs	r3, #244
  36a560:	005b      	lsls	r3, r3, #1
  36a562:	5ce3      	ldrb	r3, [r4, r3]
  36a564:	2b00      	cmp	r3, #0
  36a566:	d045      	beq.n	36a5f4 <_ZN9CarSounds13StopAllSoundsEv+0x19c>
  36a568:	25fe      	movs	r5, #254
  36a56a:	006d      	lsls	r5, r5, #1
  36a56c:	5961      	ldr	r1, [r4, r5]
  36a56e:	2900      	cmp	r1, #0
  36a570:	db0a      	blt.n	36a588 <_ZN9CarSounds13StopAllSoundsEv+0x130>
  36a572:	4b25      	ldr	r3, [pc, #148]	(36a608 <_ZN9CarSounds13StopAllSoundsEv+0x1b0>)
  36a574:	4650      	mov	r0, sl
  36a576:	58c2      	ldr	r2, [r0, r3]
  36a578:	23fc      	movs	r3, #252
  36a57a:	005b      	lsls	r3, r3, #1
  36a57c:	58e0      	ldr	r0, [r4, r3]
  36a57e:	6893      	ldr	r3, [r2, #8]
  36a580:	4798      	blx	r3
  36a582:	2301      	movs	r3, #1
  36a584:	425b      	negs	r3, r3
  36a586:	5163      	str	r3, [r4, r5]
  36a588:	2586      	movs	r5, #134
  36a58a:	00ad      	lsls	r5, r5, #2
  36a58c:	5961      	ldr	r1, [r4, r5]
  36a58e:	2900      	cmp	r1, #0
  36a590:	db0a      	blt.n	36a5a8 <_ZN9CarSounds13StopAllSoundsEv+0x150>
  36a592:	4b1d      	ldr	r3, [pc, #116]	(36a608 <_ZN9CarSounds13StopAllSoundsEv+0x1b0>)
  36a594:	4650      	mov	r0, sl
  36a596:	58c2      	ldr	r2, [r0, r3]
  36a598:	2385      	movs	r3, #133
  36a59a:	009b      	lsls	r3, r3, #2
  36a59c:	58e0      	ldr	r0, [r4, r3]
  36a59e:	6893      	ldr	r3, [r2, #8]
  36a5a0:	4798      	blx	r3
  36a5a2:	2301      	movs	r3, #1
  36a5a4:	425b      	negs	r3, r3
  36a5a6:	5163      	str	r3, [r4, r5]
  36a5a8:	238a      	movs	r3, #138
  36a5aa:	009b      	lsls	r3, r3, #2
  36a5ac:	58e2      	ldr	r2, [r4, r3]
  36a5ae:	2a00      	cmp	r2, #0
  36a5b0:	dd20      	ble.n	36a5f4 <_ZN9CarSounds13StopAllSoundsEv+0x19c>
  36a5b2:	4a15      	ldr	r2, [pc, #84]	(36a608 <_ZN9CarSounds13StopAllSoundsEv+0x1b0>)
  36a5b4:	208b      	movs	r0, #139
  36a5b6:	268c      	movs	r6, #140
  36a5b8:	9201      	str	r2, [sp, #4]
  36a5ba:	0082      	lsls	r2, r0, #2
  36a5bc:	2001      	movs	r0, #1
  36a5be:	4691      	mov	r9, r2
  36a5c0:	4242      	negs	r2, r0
  36a5c2:	2500      	movs	r5, #0
  36a5c4:	00b6      	lsls	r6, r6, #2
  36a5c6:	4693      	mov	fp, r2
  36a5c8:	4698      	mov	r8, r3
  36a5ca:	59a3      	ldr	r3, [r4, r6]
  36a5cc:	00af      	lsls	r7, r5, #2
  36a5ce:	59d9      	ldr	r1, [r3, r7]
  36a5d0:	2900      	cmp	r1, #0
  36a5d2:	db0a      	blt.n	36a5ea <_ZN9CarSounds13StopAllSoundsEv+0x192>
  36a5d4:	9a01      	ldr	r2, [sp, #4]
  36a5d6:	4650      	mov	r0, sl
  36a5d8:	5883      	ldr	r3, [r0, r2]
  36a5da:	4648      	mov	r0, r9
  36a5dc:	5822      	ldr	r2, [r4, r0]
  36a5de:	689b      	ldr	r3, [r3, #8]
  36a5e0:	59d0      	ldr	r0, [r2, r7]
  36a5e2:	4798      	blx	r3
  36a5e4:	59a3      	ldr	r3, [r4, r6]
  36a5e6:	465a      	mov	r2, fp
  36a5e8:	51da      	str	r2, [r3, r7]
  36a5ea:	4640      	mov	r0, r8
  36a5ec:	5823      	ldr	r3, [r4, r0]
  36a5ee:	3501      	adds	r5, #1
  36a5f0:	42ab      	cmp	r3, r5
  36a5f2:	dcea      	bgt.n	36a5ca <_ZN9CarSounds13StopAllSoundsEv+0x172>
  36a5f4:	b003      	add	sp, #12
  36a5f6:	bc3c      	pop	{r2, r3, r4, r5}
  36a5f8:	4690      	mov	r8, r2
  36a5fa:	4699      	mov	r9, r3
  36a5fc:	46a2      	mov	sl, r4
  36a5fe:	46ab      	mov	fp, r5
  36a600:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36a602:	46c0      	nop			(mov r8, r8)
  36a604:	00309718 	.word	0x00309718
  36a608:	00002e68 	.word	0x00002e68
