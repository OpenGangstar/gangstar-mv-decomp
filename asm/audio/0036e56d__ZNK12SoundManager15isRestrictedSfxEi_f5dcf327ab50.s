/* _ZNK12SoundManager15isRestrictedSfxEi
 * SoundManager::isRestrictedSfx(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59646
 * Address: 0x0036e56d  Size: 0x174
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59646
 * Status: analysis listing
 */

0036e56c <_ZNK12SoundManager15isRestrictedSfxEi>:
  36e56c:	4b55      	ldr	r3, [pc, #340]	(36e6c4 <_ZNK12SoundManager15isRestrictedSfxEi+0x158>)
  36e56e:	4299      	cmp	r1, r3
  36e570:	d100      	bne.n	36e574 <_ZNK12SoundManager15isRestrictedSfxEi+0x8>
  36e572:	e0a5      	b.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e574:	2973      	cmp	r1, #115
  36e576:	d100      	bne.n	36e57a <_ZNK12SoundManager15isRestrictedSfxEi+0xe>
  36e578:	e0a2      	b.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e57a:	238d      	movs	r3, #141
  36e57c:	005b      	lsls	r3, r3, #1
  36e57e:	4299      	cmp	r1, r3
  36e580:	d100      	bne.n	36e584 <_ZNK12SoundManager15isRestrictedSfxEi+0x18>
  36e582:	e09d      	b.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e584:	2390      	movs	r3, #144
  36e586:	005b      	lsls	r3, r3, #1
  36e588:	4299      	cmp	r1, r3
  36e58a:	d100      	bne.n	36e58e <_ZNK12SoundManager15isRestrictedSfxEi+0x22>
  36e58c:	e098      	b.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e58e:	4b4e      	ldr	r3, [pc, #312]	(36e6c8 <_ZNK12SoundManager15isRestrictedSfxEi+0x15c>)
  36e590:	4299      	cmp	r1, r3
  36e592:	d100      	bne.n	36e596 <_ZNK12SoundManager15isRestrictedSfxEi+0x2a>
  36e594:	e094      	b.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e596:	3b01      	subs	r3, #1
  36e598:	4299      	cmp	r1, r3
  36e59a:	d100      	bne.n	36e59e <_ZNK12SoundManager15isRestrictedSfxEi+0x32>
  36e59c:	e090      	b.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e59e:	3303      	adds	r3, #3
  36e5a0:	4299      	cmp	r1, r3
  36e5a2:	d100      	bne.n	36e5a6 <_ZNK12SoundManager15isRestrictedSfxEi+0x3a>
  36e5a4:	e08c      	b.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e5a6:	3b01      	subs	r3, #1
  36e5a8:	4299      	cmp	r1, r3
  36e5aa:	d100      	bne.n	36e5ae <_ZNK12SoundManager15isRestrictedSfxEi+0x42>
  36e5ac:	e088      	b.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e5ae:	3303      	adds	r3, #3
  36e5b0:	4299      	cmp	r1, r3
  36e5b2:	d100      	bne.n	36e5b6 <_ZNK12SoundManager15isRestrictedSfxEi+0x4a>
  36e5b4:	e084      	b.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e5b6:	3b01      	subs	r3, #1
  36e5b8:	4299      	cmp	r1, r3
  36e5ba:	d100      	bne.n	36e5be <_ZNK12SoundManager15isRestrictedSfxEi+0x52>
  36e5bc:	e080      	b.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e5be:	23ce      	movs	r3, #206
  36e5c0:	00db      	lsls	r3, r3, #3
  36e5c2:	4299      	cmp	r1, r3
  36e5c4:	d07c      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e5c6:	4b41      	ldr	r3, [pc, #260]	(36e6cc <_ZNK12SoundManager15isRestrictedSfxEi+0x160>)
  36e5c8:	4299      	cmp	r1, r3
  36e5ca:	d079      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e5cc:	3303      	adds	r3, #3
  36e5ce:	4299      	cmp	r1, r3
  36e5d0:	d076      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e5d2:	3b01      	subs	r3, #1
  36e5d4:	4299      	cmp	r1, r3
  36e5d6:	d073      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e5d8:	3303      	adds	r3, #3
  36e5da:	4299      	cmp	r1, r3
  36e5dc:	d070      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e5de:	3b01      	subs	r3, #1
  36e5e0:	4299      	cmp	r1, r3
  36e5e2:	d06d      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e5e4:	332b      	adds	r3, #43
  36e5e6:	4299      	cmp	r1, r3
  36e5e8:	d06a      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e5ea:	3b01      	subs	r3, #1
  36e5ec:	4299      	cmp	r1, r3
  36e5ee:	d067      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e5f0:	23d4      	movs	r3, #212
  36e5f2:	00db      	lsls	r3, r3, #3
  36e5f4:	4299      	cmp	r1, r3
  36e5f6:	d063      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e5f8:	4b35      	ldr	r3, [pc, #212]	(36e6d0 <_ZNK12SoundManager15isRestrictedSfxEi+0x164>)
  36e5fa:	4299      	cmp	r1, r3
  36e5fc:	d060      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e5fe:	3304      	adds	r3, #4
  36e600:	4299      	cmp	r1, r3
  36e602:	d05d      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e604:	3b02      	subs	r3, #2
  36e606:	4299      	cmp	r1, r3
  36e608:	d05a      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e60a:	3304      	adds	r3, #4
  36e60c:	4299      	cmp	r1, r3
  36e60e:	d057      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e610:	3b01      	subs	r3, #1
  36e612:	4299      	cmp	r1, r3
  36e614:	d054      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e616:	3303      	adds	r3, #3
  36e618:	4299      	cmp	r1, r3
  36e61a:	d051      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e61c:	3b01      	subs	r3, #1
  36e61e:	4299      	cmp	r1, r3
  36e620:	d04e      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e622:	3303      	adds	r3, #3
  36e624:	4299      	cmp	r1, r3
  36e626:	d04b      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e628:	23d5      	movs	r3, #213
  36e62a:	00db      	lsls	r3, r3, #3
  36e62c:	4299      	cmp	r1, r3
  36e62e:	d047      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e630:	4b28      	ldr	r3, [pc, #160]	(36e6d4 <_ZNK12SoundManager15isRestrictedSfxEi+0x168>)
  36e632:	4299      	cmp	r1, r3
  36e634:	d044      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e636:	3b01      	subs	r3, #1
  36e638:	4299      	cmp	r1, r3
  36e63a:	d041      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e63c:	3303      	adds	r3, #3
  36e63e:	4299      	cmp	r1, r3
  36e640:	d03e      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e642:	3b01      	subs	r3, #1
  36e644:	4299      	cmp	r1, r3
  36e646:	d03b      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e648:	3303      	adds	r3, #3
  36e64a:	4299      	cmp	r1, r3
  36e64c:	d038      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e64e:	3b01      	subs	r3, #1
  36e650:	4299      	cmp	r1, r3
  36e652:	d035      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e654:	3303      	adds	r3, #3
  36e656:	4299      	cmp	r1, r3
  36e658:	d032      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e65a:	23d6      	movs	r3, #214
  36e65c:	00db      	lsls	r3, r3, #3
  36e65e:	4299      	cmp	r1, r3
  36e660:	d02e      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e662:	4b1d      	ldr	r3, [pc, #116]	(36e6d8 <_ZNK12SoundManager15isRestrictedSfxEi+0x16c>)
  36e664:	4299      	cmp	r1, r3
  36e666:	d02b      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e668:	3b01      	subs	r3, #1
  36e66a:	4299      	cmp	r1, r3
  36e66c:	d028      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e66e:	3303      	adds	r3, #3
  36e670:	4299      	cmp	r1, r3
  36e672:	d025      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e674:	3b01      	subs	r3, #1
  36e676:	4299      	cmp	r1, r3
  36e678:	d022      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e67a:	3303      	adds	r3, #3
  36e67c:	4299      	cmp	r1, r3
  36e67e:	d01f      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e680:	3b01      	subs	r3, #1
  36e682:	4299      	cmp	r1, r3
  36e684:	d01c      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e686:	3304      	adds	r3, #4
  36e688:	4299      	cmp	r1, r3
  36e68a:	d019      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e68c:	3b01      	subs	r3, #1
  36e68e:	4299      	cmp	r1, r3
  36e690:	d016      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e692:	3305      	adds	r3, #5
  36e694:	4299      	cmp	r1, r3
  36e696:	d013      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e698:	3b01      	subs	r3, #1
  36e69a:	4299      	cmp	r1, r3
  36e69c:	d010      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e69e:	3304      	adds	r3, #4
  36e6a0:	4299      	cmp	r1, r3
  36e6a2:	d00d      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e6a4:	3b02      	subs	r3, #2
  36e6a6:	4299      	cmp	r1, r3
  36e6a8:	d00a      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e6aa:	3305      	adds	r3, #5
  36e6ac:	4299      	cmp	r1, r3
  36e6ae:	d007      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e6b0:	3b01      	subs	r3, #1
  36e6b2:	4299      	cmp	r1, r3
  36e6b4:	d004      	beq.n	36e6c0 <_ZNK12SoundManager15isRestrictedSfxEi+0x154>
  36e6b6:	4b09      	ldr	r3, [pc, #36]	(36e6dc <_ZNK12SoundManager15isRestrictedSfxEi+0x170>)
  36e6b8:	18c9      	adds	r1, r1, r3
  36e6ba:	4248      	negs	r0, r1
  36e6bc:	4148      	adcs	r0, r1
  36e6be:	e000      	b.n	36e6c2 <_ZNK12SoundManager15isRestrictedSfxEi+0x156>
  36e6c0:	2001      	movs	r0, #1
  36e6c2:	4770      	bx	lr
  36e6c4:	0000012b 	.word	0x0000012b
  36e6c8:	0000066a 	.word	0x0000066a
  36e6cc:	0000066f 	.word	0x0000066f
  36e6d0:	0000069f 	.word	0x0000069f
  36e6d4:	000006ab 	.word	0x000006ab
  36e6d8:	000006b3 	.word	0x000006b3
  36e6dc:	fffff93b 	.word	0xfffff93b
