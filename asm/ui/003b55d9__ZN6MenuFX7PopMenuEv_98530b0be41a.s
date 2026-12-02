/* _ZN6MenuFX7PopMenuEv
 * MenuFX::PopMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71164
 * Address: 0x003b55d9  Size: 0x3a8
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFX
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71164
 * Status: analysis listing
 */

003b55d8 <_ZN6MenuFX7PopMenuEv>:
  3b55d8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b55da:	4647      	mov	r7, r8
  3b55dc:	b480      	push	{r7}
  3b55de:	268c      	movs	r6, #140
  3b55e0:	0076      	lsls	r6, r6, #1
  3b55e2:	5982      	ldr	r2, [r0, r6]
  3b55e4:	258a      	movs	r5, #138
  3b55e6:	006d      	lsls	r5, r5, #1
  3b55e8:	5943      	ldr	r3, [r0, r5]
  3b55ea:	3a01      	subs	r2, #1
  3b55ec:	0092      	lsls	r2, r2, #2
  3b55ee:	1c04      	adds	r4, r0, #0
  3b55f0:	58d0      	ldr	r0, [r2, r3]
  3b55f2:	4fcb      	ldr	r7, [pc, #812]	(3b5920 <_ZN6MenuFX7PopMenuEv+0x348>)
  3b55f4:	6803      	ldr	r3, [r0, #0]
  3b55f6:	447f      	add	r7, pc
  3b55f8:	699b      	ldr	r3, [r3, #24]
  3b55fa:	4798      	blx	r3
  3b55fc:	59a2      	ldr	r2, [r4, r6]
  3b55fe:	5963      	ldr	r3, [r4, r5]
  3b5600:	3a01      	subs	r2, #1
  3b5602:	0092      	lsls	r2, r2, #2
  3b5604:	58d0      	ldr	r0, [r2, r3]
  3b5606:	6803      	ldr	r3, [r0, #0]
  3b5608:	691b      	ldr	r3, [r3, #16]
  3b560a:	4798      	blx	r3
  3b560c:	23f8      	movs	r3, #248
  3b560e:	58e3      	ldr	r3, [r4, r3]
  3b5610:	0658      	lsls	r0, r3, #25
  3b5612:	d400      	bmi.n	3b5616 <_ZN6MenuFX7PopMenuEv+0x3e>
  3b5614:	e098      	b.n	3b5748 <_ZN6MenuFX7PopMenuEv+0x170>
  3b5616:	228c      	movs	r2, #140
  3b5618:	0052      	lsls	r2, r2, #1
  3b561a:	58a0      	ldr	r0, [r4, r2]
  3b561c:	238a      	movs	r3, #138
  3b561e:	005b      	lsls	r3, r3, #1
  3b5620:	58e1      	ldr	r1, [r4, r3]
  3b5622:	3801      	subs	r0, #1
  3b5624:	0080      	lsls	r0, r0, #2
  3b5626:	5841      	ldr	r1, [r0, r1]
  3b5628:	2002      	movs	r0, #2
  3b562a:	6588      	str	r0, [r1, #88]
  3b562c:	21f8      	movs	r1, #248
  3b562e:	5861      	ldr	r1, [r4, r1]
  3b5630:	0708      	lsls	r0, r1, #28
  3b5632:	d45e      	bmi.n	3b56f2 <_ZN6MenuFX7PopMenuEv+0x11a>
  3b5634:	6be3      	ldr	r3, [r4, #60]
  3b5636:	1c20      	adds	r0, r4, #0
  3b5638:	6919      	ldr	r1, [r3, #16]
  3b563a:	f7fb fa6b 	bl	3b0b14 <_ZN8RenderFX10SetContextEPN7gameswf9characterE>
  3b563e:	238c      	movs	r3, #140
  3b5640:	005b      	lsls	r3, r3, #1
  3b5642:	58e5      	ldr	r5, [r4, r3]
  3b5644:	3d01      	subs	r5, #1
  3b5646:	2d00      	cmp	r5, #0
  3b5648:	d051      	beq.n	3b56ee <_ZN6MenuFX7PopMenuEv+0x116>
  3b564a:	238e      	movs	r3, #142
  3b564c:	005b      	lsls	r3, r3, #1
  3b564e:	58e3      	ldr	r3, [r4, r3]
  3b5650:	429d      	cmp	r5, r3
  3b5652:	dd00      	ble.n	3b5656 <_ZN6MenuFX7PopMenuEv+0x7e>
  3b5654:	e141      	b.n	3b58da <_ZN6MenuFX7PopMenuEv+0x302>
  3b5656:	238c      	movs	r3, #140
  3b5658:	005b      	lsls	r3, r3, #1
  3b565a:	50e5      	str	r5, [r4, r3]
  3b565c:	2d00      	cmp	r5, #0
  3b565e:	dd43      	ble.n	3b56e8 <_ZN6MenuFX7PopMenuEv+0x110>
  3b5660:	238a      	movs	r3, #138
  3b5662:	005b      	lsls	r3, r3, #1
  3b5664:	58e3      	ldr	r3, [r4, r3]
  3b5666:	3d01      	subs	r5, #1
  3b5668:	00ad      	lsls	r5, r5, #2
  3b566a:	58ed      	ldr	r5, [r5, r3]
  3b566c:	6ceb      	ldr	r3, [r5, #76]
  3b566e:	2b00      	cmp	r3, #0
  3b5670:	d004      	beq.n	3b567c <_ZN6MenuFX7PopMenuEv+0xa4>
  3b5672:	6ca8      	ldr	r0, [r5, #72]
  3b5674:	7902      	ldrb	r2, [r0, #4]
  3b5676:	2a00      	cmp	r2, #0
  3b5678:	d100      	bne.n	3b567c <_ZN6MenuFX7PopMenuEv+0xa4>
  3b567a:	e08e      	b.n	3b579a <_ZN6MenuFX7PopMenuEv+0x1c2>
  3b567c:	2101      	movs	r1, #1
  3b567e:	22ab      	movs	r2, #171
  3b5680:	5499      	strb	r1, [r3, r2]
  3b5682:	23f8      	movs	r3, #248
  3b5684:	58e3      	ldr	r3, [r4, r3]
  3b5686:	0718      	lsls	r0, r3, #28
  3b5688:	d500      	bpl.n	3b568c <_ZN6MenuFX7PopMenuEv+0xb4>
  3b568a:	e099      	b.n	3b57c0 <_ZN6MenuFX7PopMenuEv+0x1e8>
  3b568c:	238c      	movs	r3, #140
  3b568e:	005b      	lsls	r3, r3, #1
  3b5690:	58e2      	ldr	r2, [r4, r3]
  3b5692:	238a      	movs	r3, #138
  3b5694:	005b      	lsls	r3, r3, #1
  3b5696:	58e3      	ldr	r3, [r4, r3]
  3b5698:	3a01      	subs	r2, #1
  3b569a:	0092      	lsls	r2, r2, #2
  3b569c:	58d5      	ldr	r5, [r2, r3]
  3b569e:	6ce9      	ldr	r1, [r5, #76]
  3b56a0:	2900      	cmp	r1, #0
  3b56a2:	d003      	beq.n	3b56ac <_ZN6MenuFX7PopMenuEv+0xd4>
  3b56a4:	6ca8      	ldr	r0, [r5, #72]
  3b56a6:	7903      	ldrb	r3, [r0, #4]
  3b56a8:	2b00      	cmp	r3, #0
  3b56aa:	d061      	beq.n	3b5770 <_ZN6MenuFX7PopMenuEv+0x198>
  3b56ac:	1c20      	adds	r0, r4, #0
  3b56ae:	f7fb fa31 	bl	3b0b14 <_ZN8RenderFX10SetContextEPN7gameswf9characterE>
  3b56b2:	23f8      	movs	r3, #248
  3b56b4:	58e3      	ldr	r3, [r4, r3]
  3b56b6:	065a      	lsls	r2, r3, #25
  3b56b8:	d400      	bmi.n	3b56bc <_ZN6MenuFX7PopMenuEv+0xe4>
  3b56ba:	e0bc      	b.n	3b5836 <_ZN6MenuFX7PopMenuEv+0x25e>
  3b56bc:	07d8      	lsls	r0, r3, #31
  3b56be:	d500      	bpl.n	3b56c2 <_ZN6MenuFX7PopMenuEv+0xea>
  3b56c0:	e0dd      	b.n	3b587e <_ZN6MenuFX7PopMenuEv+0x2a6>
  3b56c2:	268c      	movs	r6, #140
  3b56c4:	0076      	lsls	r6, r6, #1
  3b56c6:	59a2      	ldr	r2, [r4, r6]
  3b56c8:	258a      	movs	r5, #138
  3b56ca:	006d      	lsls	r5, r5, #1
  3b56cc:	5963      	ldr	r3, [r4, r5]
  3b56ce:	3a01      	subs	r2, #1
  3b56d0:	0092      	lsls	r2, r2, #2
  3b56d2:	58d0      	ldr	r0, [r2, r3]
  3b56d4:	6803      	ldr	r3, [r0, #0]
  3b56d6:	695b      	ldr	r3, [r3, #20]
  3b56d8:	4798      	blx	r3
  3b56da:	59a2      	ldr	r2, [r4, r6]
  3b56dc:	5963      	ldr	r3, [r4, r5]
  3b56de:	3a01      	subs	r2, #1
  3b56e0:	0092      	lsls	r2, r2, #2
  3b56e2:	58d3      	ldr	r3, [r2, r3]
  3b56e4:	2203      	movs	r2, #3
  3b56e6:	659a      	str	r2, [r3, #88]
  3b56e8:	bc04      	pop	{r2}
  3b56ea:	4690      	mov	r8, r2
  3b56ec:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b56ee:	50e5      	str	r5, [r4, r3]
  3b56f0:	e7fa      	b.n	3b56e8 <_ZN6MenuFX7PopMenuEv+0x110>
  3b56f2:	58a2      	ldr	r2, [r4, r2]
  3b56f4:	58e3      	ldr	r3, [r4, r3]
  3b56f6:	3a01      	subs	r2, #1
  3b56f8:	0092      	lsls	r2, r2, #2
  3b56fa:	58d5      	ldr	r5, [r2, r3]
  3b56fc:	6ce8      	ldr	r0, [r5, #76]
  3b56fe:	2800      	cmp	r0, #0
  3b5700:	d004      	beq.n	3b570c <_ZN6MenuFX7PopMenuEv+0x134>
  3b5702:	6cab      	ldr	r3, [r5, #72]
  3b5704:	791a      	ldrb	r2, [r3, #4]
  3b5706:	2a00      	cmp	r2, #0
  3b5708:	d100      	bne.n	3b570c <_ZN6MenuFX7PopMenuEv+0x134>
  3b570a:	e0ee      	b.n	3b58ea <_ZN6MenuFX7PopMenuEv+0x312>
  3b570c:	6803      	ldr	r3, [r0, #0]
  3b570e:	2102      	movs	r1, #2
  3b5710:	689b      	ldr	r3, [r3, #8]
  3b5712:	4798      	blx	r3
  3b5714:	2800      	cmp	r0, #0
  3b5716:	d100      	bne.n	3b571a <_ZN6MenuFX7PopMenuEv+0x142>
  3b5718:	e78c      	b.n	3b5634 <_ZN6MenuFX7PopMenuEv+0x5c>
  3b571a:	238c      	movs	r3, #140
  3b571c:	005b      	lsls	r3, r3, #1
  3b571e:	58e2      	ldr	r2, [r4, r3]
  3b5720:	238a      	movs	r3, #138
  3b5722:	005b      	lsls	r3, r3, #1
  3b5724:	58e3      	ldr	r3, [r4, r3]
  3b5726:	3a01      	subs	r2, #1
  3b5728:	0092      	lsls	r2, r2, #2
  3b572a:	58d5      	ldr	r5, [r2, r3]
  3b572c:	2300      	movs	r3, #0
  3b572e:	6cea      	ldr	r2, [r5, #76]
  3b5730:	2a00      	cmp	r2, #0
  3b5732:	d005      	beq.n	3b5740 <_ZN6MenuFX7PopMenuEv+0x168>
  3b5734:	6ca8      	ldr	r0, [r5, #72]
  3b5736:	1c13      	adds	r3, r2, #0
  3b5738:	7901      	ldrb	r1, [r0, #4]
  3b573a:	2900      	cmp	r1, #0
  3b573c:	d100      	bne.n	3b5740 <_ZN6MenuFX7PopMenuEv+0x168>
  3b573e:	e0f5      	b.n	3b592c <_ZN6MenuFX7PopMenuEv+0x354>
  3b5740:	2100      	movs	r1, #0
  3b5742:	22fa      	movs	r2, #250
  3b5744:	5499      	strb	r1, [r3, r2]
  3b5746:	e775      	b.n	3b5634 <_ZN6MenuFX7PopMenuEv+0x5c>
  3b5748:	59a2      	ldr	r2, [r4, r6]
  3b574a:	5963      	ldr	r3, [r4, r5]
  3b574c:	3a01      	subs	r2, #1
  3b574e:	0092      	lsls	r2, r2, #2
  3b5750:	58d5      	ldr	r5, [r2, r3]
  3b5752:	6ce9      	ldr	r1, [r5, #76]
  3b5754:	2900      	cmp	r1, #0
  3b5756:	d004      	beq.n	3b5762 <_ZN6MenuFX7PopMenuEv+0x18a>
  3b5758:	6ca8      	ldr	r0, [r5, #72]
  3b575a:	7903      	ldrb	r3, [r0, #4]
  3b575c:	2b00      	cmp	r3, #0
  3b575e:	d100      	bne.n	3b5762 <_ZN6MenuFX7PopMenuEv+0x18a>
  3b5760:	e0d1      	b.n	3b5906 <_ZN6MenuFX7PopMenuEv+0x32e>
  3b5762:	4a70      	ldr	r2, [pc, #448]	(3b5924 <_ZN6MenuFX7PopMenuEv+0x34c>)
  3b5764:	1c20      	adds	r0, r4, #0
  3b5766:	2300      	movs	r3, #0
  3b5768:	18ba      	adds	r2, r7, r2
  3b576a:	f7fd ffa1 	bl	3b36b0 <_ZN8RenderFX8PlayAnimEPN7gameswf9characterEPKci>
  3b576e:	e752      	b.n	3b5616 <_ZN6MenuFX7PopMenuEv+0x3e>
  3b5770:	6803      	ldr	r3, [r0, #0]
  3b5772:	3b01      	subs	r3, #1
  3b5774:	6003      	str	r3, [r0, #0]
  3b5776:	2b00      	cmp	r3, #0
  3b5778:	d102      	bne.n	3b5780 <_ZN6MenuFX7PopMenuEv+0x1a8>
  3b577a:	2100      	movs	r1, #0
  3b577c:	f7c2 f872 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b5780:	2300      	movs	r3, #0
  3b5782:	64ab      	str	r3, [r5, #72]
  3b5784:	64eb      	str	r3, [r5, #76]
  3b5786:	2100      	movs	r1, #0
  3b5788:	1c20      	adds	r0, r4, #0
  3b578a:	f7fb f9c3 	bl	3b0b14 <_ZN8RenderFX10SetContextEPN7gameswf9characterE>
  3b578e:	23f8      	movs	r3, #248
  3b5790:	58e3      	ldr	r3, [r4, r3]
  3b5792:	065a      	lsls	r2, r3, #25
  3b5794:	d500      	bpl.n	3b5798 <_ZN6MenuFX7PopMenuEv+0x1c0>
  3b5796:	e791      	b.n	3b56bc <_ZN6MenuFX7PopMenuEv+0xe4>
  3b5798:	e04d      	b.n	3b5836 <_ZN6MenuFX7PopMenuEv+0x25e>
  3b579a:	6803      	ldr	r3, [r0, #0]
  3b579c:	3b01      	subs	r3, #1
  3b579e:	6003      	str	r3, [r0, #0]
  3b57a0:	2b00      	cmp	r3, #0
  3b57a2:	d102      	bne.n	3b57aa <_ZN6MenuFX7PopMenuEv+0x1d2>
  3b57a4:	2100      	movs	r1, #0
  3b57a6:	f7c2 f85d 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b57aa:	2300      	movs	r3, #0
  3b57ac:	2101      	movs	r1, #1
  3b57ae:	22ab      	movs	r2, #171
  3b57b0:	64ab      	str	r3, [r5, #72]
  3b57b2:	64eb      	str	r3, [r5, #76]
  3b57b4:	5499      	strb	r1, [r3, r2]
  3b57b6:	23f8      	movs	r3, #248
  3b57b8:	58e3      	ldr	r3, [r4, r3]
  3b57ba:	0718      	lsls	r0, r3, #28
  3b57bc:	d400      	bmi.n	3b57c0 <_ZN6MenuFX7PopMenuEv+0x1e8>
  3b57be:	e765      	b.n	3b568c <_ZN6MenuFX7PopMenuEv+0xb4>
  3b57c0:	238c      	movs	r3, #140
  3b57c2:	005b      	lsls	r3, r3, #1
  3b57c4:	58e2      	ldr	r2, [r4, r3]
  3b57c6:	238a      	movs	r3, #138
  3b57c8:	005b      	lsls	r3, r3, #1
  3b57ca:	58e3      	ldr	r3, [r4, r3]
  3b57cc:	3a01      	subs	r2, #1
  3b57ce:	0092      	lsls	r2, r2, #2
  3b57d0:	58d5      	ldr	r5, [r2, r3]
  3b57d2:	6ce8      	ldr	r0, [r5, #76]
  3b57d4:	2800      	cmp	r0, #0
  3b57d6:	d00a      	beq.n	3b57ee <_ZN6MenuFX7PopMenuEv+0x216>
  3b57d8:	6cab      	ldr	r3, [r5, #72]
  3b57da:	791e      	ldrb	r6, [r3, #4]
  3b57dc:	2e00      	cmp	r6, #0
  3b57de:	d106      	bne.n	3b57ee <_ZN6MenuFX7PopMenuEv+0x216>
  3b57e0:	1c28      	adds	r0, r5, #0
  3b57e2:	3048      	adds	r0, #72
  3b57e4:	2100      	movs	r1, #0
  3b57e6:	f7c2 f97d 	bl	377ae4 <_ZN7gameswf15smart_ptr_proxyaSEPNS_10weak_proxyE>
  3b57ea:	64ee      	str	r6, [r5, #76]
  3b57ec:	2000      	movs	r0, #0
  3b57ee:	6803      	ldr	r3, [r0, #0]
  3b57f0:	2102      	movs	r1, #2
  3b57f2:	689b      	ldr	r3, [r3, #8]
  3b57f4:	4798      	blx	r3
  3b57f6:	2800      	cmp	r0, #0
  3b57f8:	d100      	bne.n	3b57fc <_ZN6MenuFX7PopMenuEv+0x224>
  3b57fa:	e747      	b.n	3b568c <_ZN6MenuFX7PopMenuEv+0xb4>
  3b57fc:	238c      	movs	r3, #140
  3b57fe:	005b      	lsls	r3, r3, #1
  3b5800:	58e2      	ldr	r2, [r4, r3]
  3b5802:	238a      	movs	r3, #138
  3b5804:	005b      	lsls	r3, r3, #1
  3b5806:	58e3      	ldr	r3, [r4, r3]
  3b5808:	3a01      	subs	r2, #1
  3b580a:	0092      	lsls	r2, r2, #2
  3b580c:	58d5      	ldr	r5, [r2, r3]
  3b580e:	2300      	movs	r3, #0
  3b5810:	6cea      	ldr	r2, [r5, #76]
  3b5812:	2a00      	cmp	r2, #0
  3b5814:	d00b      	beq.n	3b582e <_ZN6MenuFX7PopMenuEv+0x256>
  3b5816:	6cab      	ldr	r3, [r5, #72]
  3b5818:	791e      	ldrb	r6, [r3, #4]
  3b581a:	1c13      	adds	r3, r2, #0
  3b581c:	2e00      	cmp	r6, #0
  3b581e:	d106      	bne.n	3b582e <_ZN6MenuFX7PopMenuEv+0x256>
  3b5820:	1c28      	adds	r0, r5, #0
  3b5822:	3048      	adds	r0, #72
  3b5824:	2100      	movs	r1, #0
  3b5826:	f7c2 f95d 	bl	377ae4 <_ZN7gameswf15smart_ptr_proxyaSEPNS_10weak_proxyE>
  3b582a:	64ee      	str	r6, [r5, #76]
  3b582c:	2300      	movs	r3, #0
  3b582e:	2101      	movs	r1, #1
  3b5830:	22fa      	movs	r2, #250
  3b5832:	5499      	strb	r1, [r3, r2]
  3b5834:	e72a      	b.n	3b568c <_ZN6MenuFX7PopMenuEv+0xb4>
  3b5836:	238c      	movs	r3, #140
  3b5838:	005b      	lsls	r3, r3, #1
  3b583a:	58e2      	ldr	r2, [r4, r3]
  3b583c:	238a      	movs	r3, #138
  3b583e:	005b      	lsls	r3, r3, #1
  3b5840:	58e3      	ldr	r3, [r4, r3]
  3b5842:	3a01      	subs	r2, #1
  3b5844:	0092      	lsls	r2, r2, #2
  3b5846:	58d5      	ldr	r5, [r2, r3]
  3b5848:	6ce9      	ldr	r1, [r5, #76]
  3b584a:	2900      	cmp	r1, #0
  3b584c:	d00a      	beq.n	3b5864 <_ZN6MenuFX7PopMenuEv+0x28c>
  3b584e:	6cab      	ldr	r3, [r5, #72]
  3b5850:	791e      	ldrb	r6, [r3, #4]
  3b5852:	2e00      	cmp	r6, #0
  3b5854:	d106      	bne.n	3b5864 <_ZN6MenuFX7PopMenuEv+0x28c>
  3b5856:	1c28      	adds	r0, r5, #0
  3b5858:	2100      	movs	r1, #0
  3b585a:	3048      	adds	r0, #72
  3b585c:	f7c2 f942 	bl	377ae4 <_ZN7gameswf15smart_ptr_proxyaSEPNS_10weak_proxyE>
  3b5860:	64ee      	str	r6, [r5, #76]
  3b5862:	2100      	movs	r1, #0
  3b5864:	4a30      	ldr	r2, [pc, #192]	(3b5928 <_ZN6MenuFX7PopMenuEv+0x350>)
  3b5866:	1c20      	adds	r0, r4, #0
  3b5868:	2300      	movs	r3, #0
  3b586a:	18ba      	adds	r2, r7, r2
  3b586c:	f7fd ff20 	bl	3b36b0 <_ZN8RenderFX8PlayAnimEPN7gameswf9characterEPKci>
  3b5870:	2800      	cmp	r0, #0
  3b5872:	d06e      	beq.n	3b5952 <_ZN6MenuFX7PopMenuEv+0x37a>
  3b5874:	23f8      	movs	r3, #248
  3b5876:	58e3      	ldr	r3, [r4, r3]
  3b5878:	07d8      	lsls	r0, r3, #31
  3b587a:	d400      	bmi.n	3b587e <_ZN6MenuFX7PopMenuEv+0x2a6>
  3b587c:	e721      	b.n	3b56c2 <_ZN6MenuFX7PopMenuEv+0xea>
  3b587e:	258c      	movs	r5, #140
  3b5880:	006d      	lsls	r5, r5, #1
  3b5882:	5962      	ldr	r2, [r4, r5]
  3b5884:	278a      	movs	r7, #138
  3b5886:	007f      	lsls	r7, r7, #1
  3b5888:	59e3      	ldr	r3, [r4, r7]
  3b588a:	3a01      	subs	r2, #1
  3b588c:	0092      	lsls	r2, r2, #2
  3b588e:	58d6      	ldr	r6, [r2, r3]
  3b5890:	6d73      	ldr	r3, [r6, #84]
  3b5892:	2b00      	cmp	r3, #0
  3b5894:	d100      	bne.n	3b5898 <_ZN6MenuFX7PopMenuEv+0x2c0>
  3b5896:	e714      	b.n	3b56c2 <_ZN6MenuFX7PopMenuEv+0xea>
  3b5898:	6d33      	ldr	r3, [r6, #80]
  3b589a:	791b      	ldrb	r3, [r3, #4]
  3b589c:	4698      	mov	r8, r3
  3b589e:	2b00      	cmp	r3, #0
  3b58a0:	d04f      	beq.n	3b5942 <_ZN6MenuFX7PopMenuEv+0x36a>
  3b58a2:	2100      	movs	r1, #0
  3b58a4:	1c20      	adds	r0, r4, #0
  3b58a6:	f7fe f9eb 	bl	3b3c80 <_ZN8RenderFX10ResetFocusEi>
  3b58aa:	5962      	ldr	r2, [r4, r5]
  3b58ac:	59e3      	ldr	r3, [r4, r7]
  3b58ae:	3a01      	subs	r2, #1
  3b58b0:	0092      	lsls	r2, r2, #2
  3b58b2:	58d5      	ldr	r5, [r2, r3]
  3b58b4:	6d69      	ldr	r1, [r5, #84]
  3b58b6:	2900      	cmp	r1, #0
  3b58b8:	d00a      	beq.n	3b58d0 <_ZN6MenuFX7PopMenuEv+0x2f8>
  3b58ba:	6d2b      	ldr	r3, [r5, #80]
  3b58bc:	791e      	ldrb	r6, [r3, #4]
  3b58be:	2e00      	cmp	r6, #0
  3b58c0:	d106      	bne.n	3b58d0 <_ZN6MenuFX7PopMenuEv+0x2f8>
  3b58c2:	1c28      	adds	r0, r5, #0
  3b58c4:	2100      	movs	r1, #0
  3b58c6:	3050      	adds	r0, #80
  3b58c8:	f7c2 f90c 	bl	377ae4 <_ZN7gameswf15smart_ptr_proxyaSEPNS_10weak_proxyE>
  3b58cc:	656e      	str	r6, [r5, #84]
  3b58ce:	2100      	movs	r1, #0
  3b58d0:	1c20      	adds	r0, r4, #0
  3b58d2:	2200      	movs	r2, #0
  3b58d4:	f7fe f922 	bl	3b3b1c <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi>
  3b58d8:	e6f3      	b.n	3b56c2 <_ZN6MenuFX7PopMenuEv+0xea>
  3b58da:	228a      	movs	r2, #138
  3b58dc:	0052      	lsls	r2, r2, #1
  3b58de:	1069      	asrs	r1, r5, #1
  3b58e0:	18a0      	adds	r0, r4, r2
  3b58e2:	1949      	adds	r1, r1, r5
  3b58e4:	f7fb f988 	bl	3b0bf8 <_ZN7gameswf5arrayIPN6MenuFX5StateEE7reserveEi>
  3b58e8:	e6b5      	b.n	3b5656 <_ZN6MenuFX7PopMenuEv+0x7e>
  3b58ea:	681a      	ldr	r2, [r3, #0]
  3b58ec:	3a01      	subs	r2, #1
  3b58ee:	601a      	str	r2, [r3, #0]
  3b58f0:	2a00      	cmp	r2, #0
  3b58f2:	d103      	bne.n	3b58fc <_ZN6MenuFX7PopMenuEv+0x324>
  3b58f4:	1c18      	adds	r0, r3, #0
  3b58f6:	2100      	movs	r1, #0
  3b58f8:	f7c1 ffb4 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b58fc:	2300      	movs	r3, #0
  3b58fe:	64ab      	str	r3, [r5, #72]
  3b5900:	64eb      	str	r3, [r5, #76]
  3b5902:	2000      	movs	r0, #0
  3b5904:	e702      	b.n	3b570c <_ZN6MenuFX7PopMenuEv+0x134>
  3b5906:	6803      	ldr	r3, [r0, #0]
  3b5908:	3b01      	subs	r3, #1
  3b590a:	6003      	str	r3, [r0, #0]
  3b590c:	2b00      	cmp	r3, #0
  3b590e:	d102      	bne.n	3b5916 <_ZN6MenuFX7PopMenuEv+0x33e>
  3b5910:	2100      	movs	r1, #0
  3b5912:	f7c1 ffa7 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b5916:	2300      	movs	r3, #0
  3b5918:	64ab      	str	r3, [r5, #72]
  3b591a:	64eb      	str	r3, [r5, #76]
  3b591c:	2100      	movs	r1, #0
  3b591e:	e720      	b.n	3b5762 <_ZN6MenuFX7PopMenuEv+0x18a>
  3b5920:	002be58e 	.word	0x002be58e
  3b5924:	fff50fb4 	.word	0xfff50fb4
  3b5928:	fff5461c 	.word	0xfff5461c
  3b592c:	6803      	ldr	r3, [r0, #0]
  3b592e:	3b01      	subs	r3, #1
  3b5930:	6003      	str	r3, [r0, #0]
  3b5932:	2b00      	cmp	r3, #0
  3b5934:	d101      	bne.n	3b593a <_ZN6MenuFX7PopMenuEv+0x362>
  3b5936:	f7c1 ff95 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b593a:	2300      	movs	r3, #0
  3b593c:	64ab      	str	r3, [r5, #72]
  3b593e:	64eb      	str	r3, [r5, #76]
  3b5940:	e6fe      	b.n	3b5740 <_ZN6MenuFX7PopMenuEv+0x168>
  3b5942:	1c30      	adds	r0, r6, #0
  3b5944:	3050      	adds	r0, #80
  3b5946:	2100      	movs	r1, #0
  3b5948:	f7c2 f8cc 	bl	377ae4 <_ZN7gameswf15smart_ptr_proxyaSEPNS_10weak_proxyE>
  3b594c:	4642      	mov	r2, r8
  3b594e:	6572      	str	r2, [r6, #84]
  3b5950:	e6b7      	b.n	3b56c2 <_ZN6MenuFX7PopMenuEv+0xea>
  3b5952:	238c      	movs	r3, #140
  3b5954:	005b      	lsls	r3, r3, #1
  3b5956:	58e2      	ldr	r2, [r4, r3]
  3b5958:	238a      	movs	r3, #138
  3b595a:	005b      	lsls	r3, r3, #1
  3b595c:	58e3      	ldr	r3, [r4, r3]
  3b595e:	3a01      	subs	r2, #1
  3b5960:	0092      	lsls	r2, r2, #2
  3b5962:	58d0      	ldr	r0, [r2, r3]
  3b5964:	3048      	adds	r0, #72
  3b5966:	f7c2 ff87 	bl	378878 <_ZNK7gameswf8weak_ptrINS_9characterEE7get_ptrEv>
  3b596a:	4a04      	ldr	r2, [pc, #16]	(3b597c <_ZN6MenuFX7PopMenuEv+0x3a4>)
  3b596c:	1c01      	adds	r1, r0, #0
  3b596e:	2300      	movs	r3, #0
  3b5970:	18ba      	adds	r2, r7, r2
  3b5972:	1c20      	adds	r0, r4, #0
  3b5974:	f7fd fe9c 	bl	3b36b0 <_ZN8RenderFX8PlayAnimEPN7gameswf9characterEPKci>
  3b5978:	e77c      	b.n	3b5874 <_ZN6MenuFX7PopMenuEv+0x29c>
  3b597a:	46c0      	nop			(mov r8, r8)
  3b597c:	fff50fbc 	.word	0xfff50fbc
