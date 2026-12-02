/* _ZN9Character14detectIntruderEv
 * Character::detectIntruder()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54942
 * Address: 0x0031c515  Size: 0x280
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54942
 * Status: analysis listing
 */

0031c514 <_ZN9Character14detectIntruderEv>:
  31c514:	b5f0      	push	{r4, r5, r6, r7, lr}
  31c516:	465f      	mov	r7, fp
  31c518:	4656      	mov	r6, sl
  31c51a:	464d      	mov	r5, r9
  31c51c:	4644      	mov	r4, r8
  31c51e:	b4f0      	push	{r4, r5, r6, r7}
  31c520:	4d96      	ldr	r5, [pc, #600]	(31c77c <_ZN9Character14detectIntruderEv+0x268>)
  31c522:	4997      	ldr	r1, [pc, #604]	(31c780 <_ZN9Character14detectIntruderEv+0x26c>)
  31c524:	b0a5      	sub	sp, #148
  31c526:	447d      	add	r5, pc
  31c528:	586e      	ldr	r6, [r5, r1]
  31c52a:	468b      	mov	fp, r1
  31c52c:	af20      	add	r7, sp, #128
  31c52e:	6833      	ldr	r3, [r6, #0]
  31c530:	1c04      	adds	r4, r0, #0
  31c532:	1c38      	adds	r0, r7, #0
  31c534:	1d19      	adds	r1, r3, #4
  31c536:	685b      	ldr	r3, [r3, #4]
  31c538:	6ddb      	ldr	r3, [r3, #92]
  31c53a:	4798      	blx	r3
  31c53c:	6823      	ldr	r3, [r4, #0]
  31c53e:	aa1d      	add	r2, sp, #116
  31c540:	1c10      	adds	r0, r2, #0
  31c542:	6ddb      	ldr	r3, [r3, #92]
  31c544:	1c21      	adds	r1, r4, #0
  31c546:	4690      	mov	r8, r2
  31c548:	4798      	blx	r3
  31c54a:	991d      	ldr	r1, [sp, #116]
  31c54c:	9820      	ldr	r0, [sp, #128]
  31c54e:	f762 e9aa 	blx	27e8a4 <_stack+0x1fe8a4>
  31c552:	4643      	mov	r3, r8
  31c554:	6859      	ldr	r1, [r3, #4]
  31c556:	4682      	mov	sl, r0
  31c558:	6878      	ldr	r0, [r7, #4]
  31c55a:	f762 e9a4 	blx	27e8a4 <_stack+0x1fe8a4>
  31c55e:	4642      	mov	r2, r8
  31c560:	6891      	ldr	r1, [r2, #8]
  31c562:	4681      	mov	r9, r0
  31c564:	68b8      	ldr	r0, [r7, #8]
  31c566:	f762 e99e 	blx	27e8a4 <_stack+0x1fe8a4>
  31c56a:	4651      	mov	r1, sl
  31c56c:	1c07      	adds	r7, r0, #0
  31c56e:	4650      	mov	r0, sl
  31c570:	f762 ee0c 	blx	27f18c <_stack+0x1ff18c>
  31c574:	4649      	mov	r1, r9
  31c576:	4680      	mov	r8, r0
  31c578:	4648      	mov	r0, r9
  31c57a:	f762 ee08 	blx	27f18c <_stack+0x1ff18c>
  31c57e:	1c01      	adds	r1, r0, #0
  31c580:	4640      	mov	r0, r8
  31c582:	f762 ed2c 	blx	27efdc <_stack+0x1fefdc>
  31c586:	1c39      	adds	r1, r7, #0
  31c588:	4680      	mov	r8, r0
  31c58a:	1c38      	adds	r0, r7, #0
  31c58c:	f762 edfe 	blx	27f18c <_stack+0x1ff18c>
  31c590:	1c01      	adds	r1, r0, #0
  31c592:	4640      	mov	r0, r8
  31c594:	f762 ed22 	blx	27efdc <_stack+0x1fefdc>
  31c598:	23c8      	movs	r3, #200
  31c59a:	00db      	lsls	r3, r3, #3
  31c59c:	58e1      	ldr	r1, [r4, r3]
  31c59e:	1c07      	adds	r7, r0, #0
  31c5a0:	1c08      	adds	r0, r1, #0
  31c5a2:	f762 edf4 	blx	27f18c <_stack+0x1ff18c>
  31c5a6:	1c39      	adds	r1, r7, #0
  31c5a8:	f762 e9e8 	blx	27e97c <_stack+0x1fe97c>
  31c5ac:	2800      	cmp	r0, #0
  31c5ae:	d000      	beq.n	31c5b2 <_ZN9Character14detectIntruderEv+0x9e>
  31c5b0:	e073      	b.n	31c69a <_ZN9Character14detectIntruderEv+0x186>
  31c5b2:	4b74      	ldr	r3, [pc, #464]	(31c784 <_ZN9Character14detectIntruderEv+0x270>)
  31c5b4:	58e1      	ldr	r1, [r4, r3]
  31c5b6:	1c08      	adds	r0, r1, #0
  31c5b8:	f762 ede8 	blx	27f18c <_stack+0x1ff18c>
  31c5bc:	1c39      	adds	r1, r7, #0
  31c5be:	f762 e9de 	blx	27e97c <_stack+0x1fe97c>
  31c5c2:	2800      	cmp	r0, #0
  31c5c4:	d107      	bne.n	31c5d6 <_ZN9Character14detectIntruderEv+0xc2>
  31c5c6:	2000      	movs	r0, #0
  31c5c8:	b025      	add	sp, #148
  31c5ca:	bc3c      	pop	{r2, r3, r4, r5}
  31c5cc:	4690      	mov	r8, r2
  31c5ce:	4699      	mov	r9, r3
  31c5d0:	46a2      	mov	sl, r4
  31c5d2:	46ab      	mov	fp, r5
  31c5d4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  31c5d6:	6833      	ldr	r3, [r6, #0]
  31c5d8:	af1a      	add	r7, sp, #104
  31c5da:	1c38      	adds	r0, r7, #0
  31c5dc:	1d19      	adds	r1, r3, #4
  31c5de:	685b      	ldr	r3, [r3, #4]
  31c5e0:	6ddb      	ldr	r3, [r3, #92]
  31c5e2:	4798      	blx	r3
  31c5e4:	6823      	ldr	r3, [r4, #0]
  31c5e6:	aa17      	add	r2, sp, #92
  31c5e8:	4690      	mov	r8, r2
  31c5ea:	1c10      	adds	r0, r2, #0
  31c5ec:	6ddb      	ldr	r3, [r3, #92]
  31c5ee:	1c21      	adds	r1, r4, #0
  31c5f0:	4798      	blx	r3
  31c5f2:	4643      	mov	r3, r8
  31c5f4:	6859      	ldr	r1, [r3, #4]
  31c5f6:	6878      	ldr	r0, [r7, #4]
  31c5f8:	f762 e954 	blx	27e8a4 <_stack+0x1fe8a4>
  31c5fc:	4642      	mov	r2, r8
  31c5fe:	6891      	ldr	r1, [r2, #8]
  31c600:	4682      	mov	sl, r0
  31c602:	68b8      	ldr	r0, [r7, #8]
  31c604:	f762 e94e 	blx	27e8a4 <_stack+0x1fe8a4>
  31c608:	9917      	ldr	r1, [sp, #92]
  31c60a:	4680      	mov	r8, r0
  31c60c:	981a      	ldr	r0, [sp, #104]
  31c60e:	f762 e94a 	blx	27e8a4 <_stack+0x1fe8a4>
  31c612:	af14      	add	r7, sp, #80
  31c614:	4653      	mov	r3, sl
  31c616:	4641      	mov	r1, r8
  31c618:	607b      	str	r3, [r7, #4]
  31c61a:	60b9      	str	r1, [r7, #8]
  31c61c:	9014      	str	r0, [sp, #80]
  31c61e:	1c38      	adds	r0, r7, #0
  31c620:	f773 fc2a 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  31c624:	6843      	ldr	r3, [r0, #4]
  31c626:	6802      	ldr	r2, [r0, #0]
  31c628:	6880      	ldr	r0, [r0, #8]
  31c62a:	469a      	mov	sl, r3
  31c62c:	6823      	ldr	r3, [r4, #0]
  31c62e:	af11      	add	r7, sp, #68
  31c630:	4681      	mov	r9, r0
  31c632:	6e9b      	ldr	r3, [r3, #104]
  31c634:	1c38      	adds	r0, r7, #0
  31c636:	1c21      	adds	r1, r4, #0
  31c638:	4690      	mov	r8, r2
  31c63a:	4798      	blx	r3
  31c63c:	4b52      	ldr	r3, [pc, #328]	(31c788 <_ZN9Character14detectIntruderEv+0x274>)
  31c63e:	4953      	ldr	r1, [pc, #332]	(31c78c <_ZN9Character14detectIntruderEv+0x278>)
  31c640:	58e0      	ldr	r0, [r4, r3]
  31c642:	f762 eda4 	blx	27f18c <_stack+0x1ff18c>
  31c646:	f762 ead8 	blx	27ebf8 <_stack+0x1febf8>
  31c64a:	9911      	ldr	r1, [sp, #68]
  31c64c:	9007      	str	r0, [sp, #28]
  31c64e:	4640      	mov	r0, r8
  31c650:	f762 ed9c 	blx	27f18c <_stack+0x1ff18c>
  31c654:	6879      	ldr	r1, [r7, #4]
  31c656:	4680      	mov	r8, r0
  31c658:	4650      	mov	r0, sl
  31c65a:	f762 ed98 	blx	27f18c <_stack+0x1ff18c>
  31c65e:	1c01      	adds	r1, r0, #0
  31c660:	4640      	mov	r0, r8
  31c662:	f762 ecbc 	blx	27efdc <_stack+0x1fefdc>
  31c666:	68b9      	ldr	r1, [r7, #8]
  31c668:	4680      	mov	r8, r0
  31c66a:	4648      	mov	r0, r9
  31c66c:	f762 ed8e 	blx	27f18c <_stack+0x1ff18c>
  31c670:	1c01      	adds	r1, r0, #0
  31c672:	4640      	mov	r0, r8
  31c674:	f762 ecb2 	blx	27efdc <_stack+0x1fefdc>
  31c678:	1c01      	adds	r1, r0, #0
  31c67a:	9807      	ldr	r0, [sp, #28]
  31c67c:	f762 eba6 	blx	27edcc <_stack+0x1fedcc>
  31c680:	2800      	cmp	r0, #0
  31c682:	d0a0      	beq.n	31c5c6 <_ZN9Character14detectIntruderEv+0xb2>
  31c684:	6830      	ldr	r0, [r6, #0]
  31c686:	3004      	adds	r0, #4
  31c688:	f7ef fcb4 	bl	30bff4 <_ZNK9Character9isDrivingEv>
  31c68c:	2800      	cmp	r0, #0
  31c68e:	d164      	bne.n	31c75a <_ZN9Character14detectIntruderEv+0x246>
  31c690:	6836      	ldr	r6, [r6, #0]
  31c692:	2e00      	cmp	r6, #0
  31c694:	d097      	beq.n	31c5c6 <_ZN9Character14detectIntruderEv+0xb2>
  31c696:	3604      	adds	r6, #4
  31c698:	e009      	b.n	31c6ae <_ZN9Character14detectIntruderEv+0x19a>
  31c69a:	6833      	ldr	r3, [r6, #0]
  31c69c:	22b1      	movs	r2, #177
  31c69e:	00d2      	lsls	r2, r2, #3
  31c6a0:	589a      	ldr	r2, [r3, r2]
  31c6a2:	0551      	lsls	r1, r2, #21
  31c6a4:	d45f      	bmi.n	31c766 <_ZN9Character14detectIntruderEv+0x252>
  31c6a6:	1d1e      	adds	r6, r3, #4
  31c6a8:	2b00      	cmp	r3, #0
  31c6aa:	d100      	bne.n	31c6ae <_ZN9Character14detectIntruderEv+0x19a>
  31c6ac:	e78b      	b.n	31c5c6 <_ZN9Character14detectIntruderEv+0xb2>
  31c6ae:	2e00      	cmp	r6, #0
  31c6b0:	d100      	bne.n	31c6b4 <_ZN9Character14detectIntruderEv+0x1a0>
  31c6b2:	e788      	b.n	31c5c6 <_ZN9Character14detectIntruderEv+0xb2>
  31c6b4:	a90e      	add	r1, sp, #56
  31c6b6:	23bd      	movs	r3, #189
  31c6b8:	468a      	mov	sl, r1
  31c6ba:	009b      	lsls	r3, r3, #2
  31c6bc:	58e1      	ldr	r1, [r4, r3]
  31c6be:	4650      	mov	r0, sl
  31c6c0:	f0cc ff6e 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  31c6c4:	6833      	ldr	r3, [r6, #0]
  31c6c6:	aa0b      	add	r2, sp, #44
  31c6c8:	4690      	mov	r8, r2
  31c6ca:	1c10      	adds	r0, r2, #0
  31c6cc:	6ddb      	ldr	r3, [r3, #92]
  31c6ce:	1c31      	adds	r1, r6, #0
  31c6d0:	4798      	blx	r3
  31c6d2:	4643      	mov	r3, r8
  31c6d4:	6898      	ldr	r0, [r3, #8]
  31c6d6:	492e      	ldr	r1, [pc, #184]	(31c790 <_ZN9Character14detectIntruderEv+0x27c>)
  31c6d8:	f762 ec80 	blx	27efdc <_stack+0x1fefdc>
  31c6dc:	4652      	mov	r2, sl
  31c6de:	4641      	mov	r1, r8
  31c6e0:	2700      	movs	r7, #0
  31c6e2:	4681      	mov	r9, r0
  31c6e4:	6088      	str	r0, [r1, #8]
  31c6e6:	6848      	ldr	r0, [r1, #4]
  31c6e8:	6851      	ldr	r1, [r2, #4]
  31c6ea:	9723      	str	r7, [sp, #140]
  31c6ec:	f762 e8da 	blx	27e8a4 <_stack+0x1fe8a4>
  31c6f0:	4653      	mov	r3, sl
  31c6f2:	6899      	ldr	r1, [r3, #8]
  31c6f4:	9007      	str	r0, [sp, #28]
  31c6f6:	4648      	mov	r0, r9
  31c6f8:	f762 e8d4 	blx	27e8a4 <_stack+0x1fe8a4>
  31c6fc:	a908      	add	r1, sp, #32
  31c6fe:	4681      	mov	r9, r0
  31c700:	4688      	mov	r8, r1
  31c702:	980b      	ldr	r0, [sp, #44]
  31c704:	990e      	ldr	r1, [sp, #56]
  31c706:	f762 e8ce 	blx	27e8a4 <_stack+0x1fe8a4>
  31c70a:	9b07      	ldr	r3, [sp, #28]
  31c70c:	4642      	mov	r2, r8
  31c70e:	4649      	mov	r1, r9
  31c710:	6053      	str	r3, [r2, #4]
  31c712:	ab23      	add	r3, sp, #140
  31c714:	6091      	str	r1, [r2, #8]
  31c716:	9008      	str	r0, [sp, #32]
  31c718:	9304      	str	r3, [sp, #16]
  31c71a:	1c20      	adds	r0, r4, #0
  31c71c:	2300      	movs	r3, #0
  31c71e:	4651      	mov	r1, sl
  31c720:	9700      	str	r7, [sp, #0]
  31c722:	9701      	str	r7, [sp, #4]
  31c724:	9702      	str	r7, [sp, #8]
  31c726:	9703      	str	r7, [sp, #12]
  31c728:	9705      	str	r7, [sp, #20]
  31c72a:	f783 fa63 	bl	29fbf4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_>
  31c72e:	9b23      	ldr	r3, [sp, #140]
  31c730:	2b00      	cmp	r3, #0
  31c732:	d100      	bne.n	31c736 <_ZN9Character14detectIntruderEv+0x222>
  31c734:	e747      	b.n	31c5c6 <_ZN9Character14detectIntruderEv+0xb2>
  31c736:	68da      	ldr	r2, [r3, #12]
  31c738:	2390      	movs	r3, #144
  31c73a:	58d3      	ldr	r3, [r2, r3]
  31c73c:	2b00      	cmp	r3, #0
  31c73e:	d100      	bne.n	31c742 <_ZN9Character14detectIntruderEv+0x22e>
  31c740:	e741      	b.n	31c5c6 <_ZN9Character14detectIntruderEv+0xb2>
  31c742:	681b      	ldr	r3, [r3, #0]
  31c744:	42b3      	cmp	r3, r6
  31c746:	d000      	beq.n	31c74a <_ZN9Character14detectIntruderEv+0x236>
  31c748:	e73d      	b.n	31c5c6 <_ZN9Character14detectIntruderEv+0xb2>
  31c74a:	465a      	mov	r2, fp
  31c74c:	58ab      	ldr	r3, [r5, r2]
  31c74e:	681b      	ldr	r3, [r3, #0]
  31c750:	1d18      	adds	r0, r3, #4
  31c752:	2b00      	cmp	r3, #0
  31c754:	d000      	beq.n	31c758 <_ZN9Character14detectIntruderEv+0x244>
  31c756:	e737      	b.n	31c5c8 <_ZN9Character14detectIntruderEv+0xb4>
  31c758:	e735      	b.n	31c5c6 <_ZN9Character14detectIntruderEv+0xb2>
  31c75a:	6830      	ldr	r0, [r6, #0]
  31c75c:	6803      	ldr	r3, [r0, #0]
  31c75e:	6c5b      	ldr	r3, [r3, #68]
  31c760:	4798      	blx	r3
  31c762:	1c06      	adds	r6, r0, #0
  31c764:	e7a3      	b.n	31c6ae <_ZN9Character14detectIntruderEv+0x19a>
  31c766:	685a      	ldr	r2, [r3, #4]
  31c768:	1d18      	adds	r0, r3, #4
  31c76a:	2386      	movs	r3, #134
  31c76c:	005b      	lsls	r3, r3, #1
  31c76e:	58d3      	ldr	r3, [r2, r3]
  31c770:	4798      	blx	r3
  31c772:	2800      	cmp	r0, #0
  31c774:	d1f1      	bne.n	31c75a <_ZN9Character14detectIntruderEv+0x246>
  31c776:	6833      	ldr	r3, [r6, #0]
  31c778:	e795      	b.n	31c6a6 <_ZN9Character14detectIntruderEv+0x192>
  31c77a:	46c0      	nop			(mov r8, r8)
  31c77c:	0035765e 	.word	0x0035765e
  31c780:	00002844 	.word	0x00002844
  31c784:	0000063c 	.word	0x0000063c
  31c788:	00000644 	.word	0x00000644
  31c78c:	3c8efa35 	.word	0x3c8efa35
  31c790:	42480000 	.word	0x42480000
