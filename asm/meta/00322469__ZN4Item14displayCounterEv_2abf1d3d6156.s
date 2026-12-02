/* _ZN4Item14displayCounterEv
 * Item::displayCounter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71082
 * Address: 0x00322469  Size: 0x144
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71082
 * Status: analysis listing
 */

00322468 <_ZN4Item14displayCounterEv>:
  322468:	b5f0      	push	{r4, r5, r6, r7, lr}
  32246a:	4647      	mov	r7, r8
  32246c:	b480      	push	{r7}
  32246e:	4c47      	ldr	r4, [pc, #284]	(32258c <_ZN4Item14displayCounterEv+0x124>)
  322470:	4a47      	ldr	r2, [pc, #284]	(322590 <_ZN4Item14displayCounterEv+0x128>)
  322472:	b094      	sub	sp, #80
  322474:	447c      	add	r4, pc
  322476:	58a3      	ldr	r3, [r4, r2]
  322478:	1c05      	adds	r5, r0, #0
  32247a:	4690      	mov	r8, r2
  32247c:	681b      	ldr	r3, [r3, #0]
  32247e:	9313      	str	r3, [sp, #76]
  322480:	f77f fc0e 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  322484:	281c      	cmp	r0, #28
  322486:	d04d      	beq.n	322524 <_ZN4Item14displayCounterEv+0xbc>
  322488:	1c28      	adds	r0, r5, #0
  32248a:	f77f fc09 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  32248e:	2817      	cmp	r0, #23
  322490:	d017      	beq.n	3224c2 <_ZN4Item14displayCounterEv+0x5a>
  322492:	ad01      	add	r5, sp, #4
  322494:	1c28      	adds	r0, r5, #0
  322496:	f7a9 fcd7 	bl	2cbe48 <_ZN8SaveGameC1Ev>
  32249a:	f7a8 feaf 	bl	2cb1fc <_ZN8SaveGame18GetDefaultFilenameEv>
  32249e:	1c01      	adds	r1, r0, #0
  3224a0:	1c28      	adds	r0, r5, #0
  3224a2:	f7a9 f93f 	bl	2cb724 <_ZN8SaveGame13SampleAndSaveEPKc>
  3224a6:	1c28      	adds	r0, r5, #0
  3224a8:	f7a9 fca4 	bl	2cbdf4 <_ZN8SaveGameD1Ev>
  3224ac:	4642      	mov	r2, r8
  3224ae:	58a3      	ldr	r3, [r4, r2]
  3224b0:	9a13      	ldr	r2, [sp, #76]
  3224b2:	681b      	ldr	r3, [r3, #0]
  3224b4:	429a      	cmp	r2, r3
  3224b6:	d000      	beq.n	3224ba <_ZN4Item14displayCounterEv+0x52>
  3224b8:	e066      	b.n	322588 <_ZN4Item14displayCounterEv+0x120>
  3224ba:	b014      	add	sp, #80
  3224bc:	bc04      	pop	{r2}
  3224be:	4690      	mov	r8, r2
  3224c0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3224c2:	2201      	movs	r2, #1
  3224c4:	2364      	movs	r3, #100
  3224c6:	54ea      	strb	r2, [r5, r3]
  3224c8:	4b32      	ldr	r3, [pc, #200]	(322594 <_ZN4Item14displayCounterEv+0x12c>)
  3224ca:	58e2      	ldr	r2, [r4, r3]
  3224cc:	6813      	ldr	r3, [r2, #0]
  3224ce:	6850      	ldr	r0, [r2, #4]
  3224d0:	2200      	movs	r2, #0
  3224d2:	4283      	cmp	r3, r0
  3224d4:	d007      	beq.n	3224e6 <_ZN4Item14displayCounterEv+0x7e>
  3224d6:	2564      	movs	r5, #100
  3224d8:	cb02      	ldmia	r3!, {r1}
  3224da:	5d49      	ldrb	r1, [r1, r5]
  3224dc:	1e4f      	subs	r7, r1, #1
  3224de:	41b9      	sbcs	r1, r7
  3224e0:	1852      	adds	r2, r2, r1
  3224e2:	4283      	cmp	r3, r0
  3224e4:	d1f8      	bne.n	3224d8 <_ZN4Item14displayCounterEv+0x70>
  3224e6:	492c      	ldr	r1, [pc, #176]	(322598 <_ZN4Item14displayCounterEv+0x130>)
  3224e8:	ad03      	add	r5, sp, #12
  3224ea:	230a      	movs	r3, #10
  3224ec:	1861      	adds	r1, r4, r1
  3224ee:	1c28      	adds	r0, r5, #0
  3224f0:	f75c ecf6 	blx	27eee0 <_stack+0x1feee0>
  3224f4:	f75f ff88 	bl	282408 <_ZN11Application11GetInstanceEv>
  3224f8:	4b28      	ldr	r3, [pc, #160]	(32259c <_ZN4Item14displayCounterEv+0x134>)
  3224fa:	4929      	ldr	r1, [pc, #164]	(3225a0 <_ZN4Item14displayCounterEv+0x138>)
  3224fc:	58c0      	ldr	r0, [r0, r3]
  3224fe:	f044 fa37 	bl	366970 <_ZNK13StringManager9getStringEi>
  322502:	1c01      	adds	r1, r0, #0
  322504:	1c28      	adds	r0, r5, #0
  322506:	f75c ee48 	blx	27f198 <_stack+0x1ff198>
  32250a:	f033 fce7 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  32250e:	1c2a      	adds	r2, r5, #0
  322510:	2300      	movs	r3, #0
  322512:	2113      	movs	r1, #19
  322514:	f032 fc78 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  322518:	4b22      	ldr	r3, [pc, #136]	(3225a4 <_ZN4Item14displayCounterEv+0x13c>)
  32251a:	58e2      	ldr	r2, [r4, r3]
  32251c:	23fa      	movs	r3, #250
  32251e:	009b      	lsls	r3, r3, #2
  322520:	6013      	str	r3, [r2, #0]
  322522:	e7b6      	b.n	322492 <_ZN4Item14displayCounterEv+0x2a>
  322524:	2201      	movs	r2, #1
  322526:	2364      	movs	r3, #100
  322528:	54ea      	strb	r2, [r5, r3]
  32252a:	4b1f      	ldr	r3, [pc, #124]	(3225a8 <_ZN4Item14displayCounterEv+0x140>)
  32252c:	58e2      	ldr	r2, [r4, r3]
  32252e:	6813      	ldr	r3, [r2, #0]
  322530:	6850      	ldr	r0, [r2, #4]
  322532:	2200      	movs	r2, #0
  322534:	4283      	cmp	r3, r0
  322536:	d007      	beq.n	322548 <_ZN4Item14displayCounterEv+0xe0>
  322538:	2764      	movs	r7, #100
  32253a:	cb02      	ldmia	r3!, {r1}
  32253c:	5dc9      	ldrb	r1, [r1, r7]
  32253e:	1e4e      	subs	r6, r1, #1
  322540:	41b1      	sbcs	r1, r6
  322542:	1852      	adds	r2, r2, r1
  322544:	4283      	cmp	r3, r0
  322546:	d1f8      	bne.n	32253a <_ZN4Item14displayCounterEv+0xd2>
  322548:	4913      	ldr	r1, [pc, #76]	(322598 <_ZN4Item14displayCounterEv+0x130>)
  32254a:	af03      	add	r7, sp, #12
  32254c:	230a      	movs	r3, #10
  32254e:	1861      	adds	r1, r4, r1
  322550:	1c38      	adds	r0, r7, #0
  322552:	f75c ecc6 	blx	27eee0 <_stack+0x1feee0>
  322556:	f75f ff57 	bl	282408 <_ZN11Application11GetInstanceEv>
  32255a:	4b10      	ldr	r3, [pc, #64]	(32259c <_ZN4Item14displayCounterEv+0x134>)
  32255c:	21c5      	movs	r1, #197
  32255e:	0189      	lsls	r1, r1, #6
  322560:	58c0      	ldr	r0, [r0, r3]
  322562:	f044 fa05 	bl	366970 <_ZNK13StringManager9getStringEi>
  322566:	1c01      	adds	r1, r0, #0
  322568:	1c38      	adds	r0, r7, #0
  32256a:	f75c ee16 	blx	27f198 <_stack+0x1ff198>
  32256e:	f033 fcb5 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  322572:	1c3a      	adds	r2, r7, #0
  322574:	2300      	movs	r3, #0
  322576:	2113      	movs	r1, #19
  322578:	f032 fc46 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  32257c:	4b09      	ldr	r3, [pc, #36]	(3225a4 <_ZN4Item14displayCounterEv+0x13c>)
  32257e:	58e2      	ldr	r2, [r4, r3]
  322580:	23fa      	movs	r3, #250
  322582:	009b      	lsls	r3, r3, #2
  322584:	6013      	str	r3, [r2, #0]
  322586:	e77f      	b.n	322488 <_ZN4Item14displayCounterEv+0x20>
  322588:	f75c e962 	blx	27e850 <_stack+0x1fe850>
  32258c:	00351710 	.word	0x00351710
  322590:	00002ec8 	.word	0x00002ec8
  322594:	000028c8 	.word	0x000028c8
  322598:	fff49f80 	.word	0xfff49f80
  32259c:	000179e0 	.word	0x000179e0
  3225a0:	0000313e 	.word	0x0000313e
  3225a4:	00002fec 	.word	0x00002fec
  3225a8:	00000f7c 	.word	0x00000f7c
