/* _ZN7Widgets8Controls18UpdateLocalizationEv
 * Widgets::Controls::UpdateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46269
 * Address: 0x0035e431  Size: 0x138
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46269
 * Status: analysis listing
 */

0035e430 <_ZN7Widgets8Controls18UpdateLocalizationEv>:
  35e430:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  35e432:	4657      	mov	r7, sl
  35e434:	4646      	mov	r6, r8
  35e436:	b4c0      	push	{r6, r7}
  35e438:	1c05      	adds	r5, r0, #0
  35e43a:	4c3f      	ldr	r4, [pc, #252]	(35e538 <_ZN7Widgets8Controls18UpdateLocalizationEv+0x108>)
  35e43c:	f7ff fdf6 	bl	35e02c <_ZN10MenuWidget18UpdateLocalizationEv>
  35e440:	f723 ffe2 	bl	282408 <_ZN11Application11GetInstanceEv>
  35e444:	696b      	ldr	r3, [r5, #20]
  35e446:	447c      	add	r4, pc
  35e448:	3301      	adds	r3, #1
  35e44a:	d05d      	beq.n	35e508 <_ZN7Widgets8Controls18UpdateLocalizationEv+0xd8>
  35e44c:	4f3b      	ldr	r7, [pc, #236]	(35e53c <_ZN7Widgets8Controls18UpdateLocalizationEv+0x10c>)
  35e44e:	69ab      	ldr	r3, [r5, #24]
  35e450:	3301      	adds	r3, #1
  35e452:	d045      	beq.n	35e4e0 <_ZN7Widgets8Controls18UpdateLocalizationEv+0xb0>
  35e454:	493a      	ldr	r1, [pc, #232]	(35e540 <_ZN7Widgets8Controls18UpdateLocalizationEv+0x110>)
  35e456:	468a      	mov	sl, r1
  35e458:	f723 ffd6 	bl	282408 <_ZN11Application11GetInstanceEv>
  35e45c:	4b39      	ldr	r3, [pc, #228]	(35e544 <_ZN7Widgets8Controls18UpdateLocalizationEv+0x114>)
  35e45e:	493a      	ldr	r1, [pc, #232]	(35e548 <_ZN7Widgets8Controls18UpdateLocalizationEv+0x118>)
  35e460:	58c6      	ldr	r6, [r0, r3]
  35e462:	68ab      	ldr	r3, [r5, #8]
  35e464:	1c30      	adds	r0, r6, #0
  35e466:	4698      	mov	r8, r3
  35e468:	f008 fa82 	bl	366970 <_ZNK13StringManager9getStringEi>
  35e46c:	4937      	ldr	r1, [pc, #220]	(35e54c <_ZN7Widgets8Controls18UpdateLocalizationEv+0x11c>)
  35e46e:	1c02      	adds	r2, r0, #0
  35e470:	2301      	movs	r3, #1
  35e472:	1861      	adds	r1, r4, r1
  35e474:	4640      	mov	r0, r8
  35e476:	f053 faaf 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35e47a:	696b      	ldr	r3, [r5, #20]
  35e47c:	59e2      	ldr	r2, [r4, r7]
  35e47e:	68a9      	ldr	r1, [r5, #8]
  35e480:	00db      	lsls	r3, r3, #3
  35e482:	18d3      	adds	r3, r2, r3
  35e484:	4688      	mov	r8, r1
  35e486:	1c30      	adds	r0, r6, #0
  35e488:	6859      	ldr	r1, [r3, #4]
  35e48a:	f008 fa71 	bl	366970 <_ZNK13StringManager9getStringEi>
  35e48e:	4930      	ldr	r1, [pc, #192]	(35e550 <_ZN7Widgets8Controls18UpdateLocalizationEv+0x120>)
  35e490:	1c02      	adds	r2, r0, #0
  35e492:	2301      	movs	r3, #1
  35e494:	4640      	mov	r0, r8
  35e496:	1861      	adds	r1, r4, r1
  35e498:	f053 fa9e 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35e49c:	2181      	movs	r1, #129
  35e49e:	1c30      	adds	r0, r6, #0
  35e4a0:	0149      	lsls	r1, r1, #5
  35e4a2:	68af      	ldr	r7, [r5, #8]
  35e4a4:	f008 fa64 	bl	366970 <_ZNK13StringManager9getStringEi>
  35e4a8:	492a      	ldr	r1, [pc, #168]	(35e554 <_ZN7Widgets8Controls18UpdateLocalizationEv+0x124>)
  35e4aa:	1c02      	adds	r2, r0, #0
  35e4ac:	2301      	movs	r3, #1
  35e4ae:	1861      	adds	r1, r4, r1
  35e4b0:	1c38      	adds	r0, r7, #0
  35e4b2:	f053 fa91 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35e4b6:	4653      	mov	r3, sl
  35e4b8:	58e2      	ldr	r2, [r4, r3]
  35e4ba:	69ab      	ldr	r3, [r5, #24]
  35e4bc:	1c30      	adds	r0, r6, #0
  35e4be:	68af      	ldr	r7, [r5, #8]
  35e4c0:	00db      	lsls	r3, r3, #3
  35e4c2:	18d3      	adds	r3, r2, r3
  35e4c4:	6859      	ldr	r1, [r3, #4]
  35e4c6:	f008 fa53 	bl	366970 <_ZNK13StringManager9getStringEi>
  35e4ca:	4923      	ldr	r1, [pc, #140]	(35e558 <_ZN7Widgets8Controls18UpdateLocalizationEv+0x128>)
  35e4cc:	1c02      	adds	r2, r0, #0
  35e4ce:	2301      	movs	r3, #1
  35e4d0:	1c38      	adds	r0, r7, #0
  35e4d2:	1861      	adds	r1, r4, r1
  35e4d4:	f053 fa80 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35e4d8:	bc0c      	pop	{r2, r3}
  35e4da:	4690      	mov	r8, r2
  35e4dc:	469a      	mov	sl, r3
  35e4de:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  35e4e0:	4b1e      	ldr	r3, [pc, #120]	(35e55c <_ZN7Widgets8Controls18UpdateLocalizationEv+0x12c>)
  35e4e2:	4a1f      	ldr	r2, [pc, #124]	(35e560 <_ZN7Widgets8Controls18UpdateLocalizationEv+0x130>)
  35e4e4:	58e3      	ldr	r3, [r4, r3]
  35e4e6:	681b      	ldr	r3, [r3, #0]
  35e4e8:	6a1b      	ldr	r3, [r3, #32]
  35e4ea:	4293      	cmp	r3, r2
  35e4ec:	d021      	beq.n	35e532 <_ZN7Widgets8Controls18UpdateLocalizationEv+0x102>
  35e4ee:	4a14      	ldr	r2, [pc, #80]	(35e540 <_ZN7Widgets8Controls18UpdateLocalizationEv+0x110>)
  35e4f0:	2000      	movs	r0, #0
  35e4f2:	4692      	mov	sl, r2
  35e4f4:	58a2      	ldr	r2, [r4, r2]
  35e4f6:	6811      	ldr	r1, [r2, #0]
  35e4f8:	428b      	cmp	r3, r1
  35e4fa:	d003      	beq.n	35e504 <_ZN7Widgets8Controls18UpdateLocalizationEv+0xd4>
  35e4fc:	6892      	ldr	r2, [r2, #8]
  35e4fe:	4293      	cmp	r3, r2
  35e500:	d1aa      	bne.n	35e458 <_ZN7Widgets8Controls18UpdateLocalizationEv+0x28>
  35e502:	2001      	movs	r0, #1
  35e504:	61a8      	str	r0, [r5, #24]
  35e506:	e7a7      	b.n	35e458 <_ZN7Widgets8Controls18UpdateLocalizationEv+0x28>
  35e508:	4b14      	ldr	r3, [pc, #80]	(35e55c <_ZN7Widgets8Controls18UpdateLocalizationEv+0x12c>)
  35e50a:	4f0c      	ldr	r7, [pc, #48]	(35e53c <_ZN7Widgets8Controls18UpdateLocalizationEv+0x10c>)
  35e50c:	2100      	movs	r1, #0
  35e50e:	58e3      	ldr	r3, [r4, r3]
  35e510:	59e2      	ldr	r2, [r4, r7]
  35e512:	681b      	ldr	r3, [r3, #0]
  35e514:	6810      	ldr	r0, [r2, #0]
  35e516:	69db      	ldr	r3, [r3, #28]
  35e518:	4298      	cmp	r0, r3
  35e51a:	d008      	beq.n	35e52e <_ZN7Widgets8Controls18UpdateLocalizationEv+0xfe>
  35e51c:	6890      	ldr	r0, [r2, #8]
  35e51e:	2101      	movs	r1, #1
  35e520:	4298      	cmp	r0, r3
  35e522:	d004      	beq.n	35e52e <_ZN7Widgets8Controls18UpdateLocalizationEv+0xfe>
  35e524:	6912      	ldr	r2, [r2, #16]
  35e526:	429a      	cmp	r2, r3
  35e528:	d000      	beq.n	35e52c <_ZN7Widgets8Controls18UpdateLocalizationEv+0xfc>
  35e52a:	e790      	b.n	35e44e <_ZN7Widgets8Controls18UpdateLocalizationEv+0x1e>
  35e52c:	2102      	movs	r1, #2
  35e52e:	6169      	str	r1, [r5, #20]
  35e530:	e78d      	b.n	35e44e <_ZN7Widgets8Controls18UpdateLocalizationEv+0x1e>
  35e532:	4b0c      	ldr	r3, [pc, #48]	(35e564 <_ZN7Widgets8Controls18UpdateLocalizationEv+0x134>)
  35e534:	e7db      	b.n	35e4ee <_ZN7Widgets8Controls18UpdateLocalizationEv+0xbe>
  35e536:	46c0      	nop			(mov r8, r8)
  35e538:	0031573e 	.word	0x0031573e
  35e53c:	00002f50 	.word	0x00002f50
  35e540:	000024c8 	.word	0x000024c8
  35e544:	000179e0 	.word	0x000179e0
  35e548:	0000101f 	.word	0x0000101f
  35e54c:	fff500b8 	.word	0xfff500b8
  35e550:	fff500dc 	.word	0xfff500dc
  35e554:	fff50100 	.word	0xfff50100
  35e558:	fff50124 	.word	0xfff50124
  35e55c:	000034a4 	.word	0x000034a4
  35e560:	00300008 	.word	0x00300008
  35e564:	0000c004 	.word	0x0000c004
