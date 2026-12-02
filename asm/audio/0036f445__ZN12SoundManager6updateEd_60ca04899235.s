/* _ZN12SoundManager6updateEd
 * SoundManager::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56669
 * Address: 0x0036f445  Size: 0x148
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56669
 * Status: analysis listing
 */

0036f444 <_ZN12SoundManager6updateEd>:
  36f444:	b5f0      	push	{r4, r5, r6, r7, lr}
  36f446:	4657      	mov	r7, sl
  36f448:	4646      	mov	r6, r8
  36f44a:	b4c0      	push	{r6, r7}
  36f44c:	4e44      	ldr	r6, [pc, #272]	(36f560 <_ZN12SoundManager6updateEd+0x11c>)
  36f44e:	4b45      	ldr	r3, [pc, #276]	(36f564 <_ZN12SoundManager6updateEd+0x120>)
  36f450:	b083      	sub	sp, #12
  36f452:	447e      	add	r6, pc
  36f454:	58f3      	ldr	r3, [r6, r3]
  36f456:	1c05      	adds	r5, r0, #0
  36f458:	781b      	ldrb	r3, [r3, #0]
  36f45a:	2b00      	cmp	r3, #0
  36f45c:	d104      	bne.n	36f468 <_ZN12SoundManager6updateEd+0x24>
  36f45e:	b003      	add	sp, #12
  36f460:	bc0c      	pop	{r2, r3}
  36f462:	4690      	mov	r8, r2
  36f464:	469a      	mov	sl, r3
  36f466:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36f468:	2100      	movs	r1, #0
  36f46a:	4668      	mov	r0, sp
  36f46c:	f70f ebbe 	blx	27ebec <_stack+0x1febec>
  36f470:	4b3d      	ldr	r3, [pc, #244]	(36f568 <_ZN12SoundManager6updateEd+0x124>)
  36f472:	9800      	ldr	r0, [sp, #0]
  36f474:	21fa      	movs	r1, #250
  36f476:	0089      	lsls	r1, r1, #2
  36f478:	4358      	muls	r0, r3
  36f47a:	9b01      	ldr	r3, [sp, #4]
  36f47c:	18c0      	adds	r0, r0, r3
  36f47e:	f70f e9be 	blx	27e7fc <_stack+0x1fe7fc>
  36f482:	68e9      	ldr	r1, [r5, #12]
  36f484:	68ac      	ldr	r4, [r5, #8]
  36f486:	6168      	str	r0, [r5, #20]
  36f488:	468c      	mov	ip, r1
  36f48a:	45a4      	cmp	ip, r4
  36f48c:	d027      	beq.n	36f4de <_ZN12SoundManager6updateEd+0x9a>
  36f48e:	4a37      	ldr	r2, [pc, #220]	(36f56c <_ZN12SoundManager6updateEd+0x128>)
  36f490:	4b37      	ldr	r3, [pc, #220]	(36f570 <_ZN12SoundManager6updateEd+0x12c>)
  36f492:	4692      	mov	sl, r2
  36f494:	4698      	mov	r8, r3
  36f496:	e003      	b.n	36f4a0 <_ZN12SoundManager6updateEd+0x5c>
  36f498:	3404      	adds	r4, #4
  36f49a:	4564      	cmp	r4, ip
  36f49c:	d01f      	beq.n	36f4de <_ZN12SoundManager6updateEd+0x9a>
  36f49e:	6968      	ldr	r0, [r5, #20]
  36f4a0:	6823      	ldr	r3, [r4, #0]
  36f4a2:	6899      	ldr	r1, [r3, #8]
  36f4a4:	685a      	ldr	r2, [r3, #4]
  36f4a6:	188a      	adds	r2, r1, r2
  36f4a8:	4282      	cmp	r2, r0
  36f4aa:	daf5      	bge.n	36f498 <_ZN12SoundManager6updateEd+0x54>
  36f4ac:	6818      	ldr	r0, [r3, #0]
  36f4ae:	2100      	movs	r1, #0
  36f4b0:	f004 fd3c 	bl	373f2c <nativeStopSound>
  36f4b4:	6823      	ldr	r3, [r4, #0]
  36f4b6:	4657      	mov	r7, sl
  36f4b8:	6818      	ldr	r0, [r3, #0]
  36f4ba:	59f3      	ldr	r3, [r6, r7]
  36f4bc:	0042      	lsls	r2, r0, #1
  36f4be:	5ed1      	ldrsh	r1, [r2, r3]
  36f4c0:	4642      	mov	r2, r8
  36f4c2:	58b3      	ldr	r3, [r6, r2]
  36f4c4:	0082      	lsls	r2, r0, #2
  36f4c6:	58d3      	ldr	r3, [r2, r3]
  36f4c8:	4a2a      	ldr	r2, [pc, #168]	(36f574 <_ZN12SoundManager6updateEd+0x130>)
  36f4ca:	f004 fc4d 	bl	373d68 <nativePlaySound>
  36f4ce:	6823      	ldr	r3, [r4, #0]
  36f4d0:	696a      	ldr	r2, [r5, #20]
  36f4d2:	3404      	adds	r4, #4
  36f4d4:	609a      	str	r2, [r3, #8]
  36f4d6:	68eb      	ldr	r3, [r5, #12]
  36f4d8:	469c      	mov	ip, r3
  36f4da:	4564      	cmp	r4, ip
  36f4dc:	d1df      	bne.n	36f49e <_ZN12SoundManager6updateEd+0x5a>
  36f4de:	4b26      	ldr	r3, [pc, #152]	(36f578 <_ZN12SoundManager6updateEd+0x134>)
  36f4e0:	58f2      	ldr	r2, [r6, r3]
  36f4e2:	6813      	ldr	r3, [r2, #0]
  36f4e4:	1c5f      	adds	r7, r3, #1
  36f4e6:	d013      	beq.n	36f510 <_ZN12SoundManager6updateEd+0xcc>
  36f4e8:	4824      	ldr	r0, [pc, #144]	(36f57c <_ZN12SoundManager6updateEd+0x138>)
  36f4ea:	4925      	ldr	r1, [pc, #148]	(36f580 <_ZN12SoundManager6updateEd+0x13c>)
  36f4ec:	009b      	lsls	r3, r3, #2
  36f4ee:	5834      	ldr	r4, [r6, r0]
  36f4f0:	5871      	ldr	r1, [r6, r1]
  36f4f2:	5858      	ldr	r0, [r3, r1]
  36f4f4:	591b      	ldr	r3, [r3, r4]
  36f4f6:	18c0      	adds	r0, r0, r3
  36f4f8:	696b      	ldr	r3, [r5, #20]
  36f4fa:	4298      	cmp	r0, r3
  36f4fc:	da08      	bge.n	36f510 <_ZN12SoundManager6updateEd+0xcc>
  36f4fe:	4b21      	ldr	r3, [pc, #132]	(36f584 <_ZN12SoundManager6updateEd+0x140>)
  36f500:	2001      	movs	r0, #1
  36f502:	3904      	subs	r1, #4
  36f504:	58f3      	ldr	r3, [r6, r3]
  36f506:	7018      	strb	r0, [r3, #0]
  36f508:	2301      	movs	r3, #1
  36f50a:	425b      	negs	r3, r3
  36f50c:	6013      	str	r3, [r2, #0]
  36f50e:	600b      	str	r3, [r1, #0]
  36f510:	238c      	movs	r3, #140
  36f512:	009b      	lsls	r3, r3, #2
  36f514:	58eb      	ldr	r3, [r5, r3]
  36f516:	07d9      	lsls	r1, r3, #31
  36f518:	d5a1      	bpl.n	36f45e <_ZN12SoundManager6updateEd+0x1a>
  36f51a:	22a0      	movs	r2, #160
  36f51c:	4213      	tst	r3, r2
  36f51e:	d19e      	bne.n	36f45e <_ZN12SoundManager6updateEd+0x1a>
  36f520:	238a      	movs	r3, #138
  36f522:	009b      	lsls	r3, r3, #2
  36f524:	58e9      	ldr	r1, [r5, r3]
  36f526:	1c28      	adds	r0, r5, #0
  36f528:	f7ff fc98 	bl	36ee5c <_ZN12SoundManager14isSoundPlayingEi>
  36f52c:	2800      	cmp	r0, #0
  36f52e:	d000      	beq.n	36f532 <_ZN12SoundManager6updateEd+0xee>
  36f530:	e795      	b.n	36f45e <_ZN12SoundManager6updateEd+0x1a>
  36f532:	238f      	movs	r3, #143
  36f534:	009b      	lsls	r3, r3, #2
  36f536:	5ceb      	ldrb	r3, [r5, r3]
  36f538:	2b00      	cmp	r3, #0
  36f53a:	d000      	beq.n	36f53e <_ZN12SoundManager6updateEd+0xfa>
  36f53c:	e78f      	b.n	36f45e <_ZN12SoundManager6updateEd+0x1a>
  36f53e:	4b12      	ldr	r3, [pc, #72]	(36f588 <_ZN12SoundManager6updateEd+0x144>)
  36f540:	58f3      	ldr	r3, [r6, r3]
  36f542:	6818      	ldr	r0, [r3, #0]
  36f544:	6803      	ldr	r3, [r0, #0]
  36f546:	6c5b      	ldr	r3, [r3, #68]
  36f548:	4798      	blx	r3
  36f54a:	2800      	cmp	r0, #0
  36f54c:	d100      	bne.n	36f550 <_ZN12SoundManager6updateEd+0x10c>
  36f54e:	e786      	b.n	36f45e <_ZN12SoundManager6updateEd+0x1a>
  36f550:	238b      	movs	r3, #139
  36f552:	009b      	lsls	r3, r3, #2
  36f554:	58e9      	ldr	r1, [r5, r3]
  36f556:	1c28      	adds	r0, r5, #0
  36f558:	f7ff fd48 	bl	36efec <_ZN12SoundManager9playRadioEi>
  36f55c:	e77f      	b.n	36f45e <_ZN12SoundManager6updateEd+0x1a>
  36f55e:	46c0      	nop			(mov r8, r8)
  36f560:	00304732 	.word	0x00304732
  36f564:	00000a90 	.word	0x00000a90
  36f568:	000f4240 	.word	0x000f4240
  36f56c:	000012a4 	.word	0x000012a4
  36f570:	000012b4 	.word	0x000012b4
  36f574:	42480000 	.word	0x42480000
  36f578:	000013d4 	.word	0x000013d4
  36f57c:	00002ccc 	.word	0x00002ccc
  36f580:	00001c7c 	.word	0x00001c7c
  36f584:	0000272c 	.word	0x0000272c
  36f588:	00002844 	.word	0x00002844
