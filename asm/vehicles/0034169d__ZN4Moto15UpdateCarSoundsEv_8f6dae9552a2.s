/* _ZN4Moto15UpdateCarSoundsEv
 * Moto::UpdateCarSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65607
 * Address: 0x0034169d  Size: 0x1d0
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65607
 * Status: analysis listing
 */

0034169c <_ZN4Moto15UpdateCarSoundsEv>:
  34169c:	b570      	push	{r4, r5, r6, lr}
  34169e:	23ea      	movs	r3, #234
  3416a0:	25f2      	movs	r5, #242
  3416a2:	006d      	lsls	r5, r5, #1
  3416a4:	005b      	lsls	r3, r3, #1
  3416a6:	58c2      	ldr	r2, [r0, r3]
  3416a8:	5941      	ldr	r1, [r0, r5]
  3416aa:	1c04      	adds	r4, r0, #0
  3416ac:	6011      	str	r1, [r2, #0]
  3416ae:	5942      	ldr	r2, [r0, r5]
  3416b0:	2a01      	cmp	r2, #1
  3416b2:	d003      	beq.n	3416bc <_ZN4Moto15UpdateCarSoundsEv+0x20>
  3416b4:	2a02      	cmp	r2, #2
  3416b6:	d100      	bne.n	3416ba <_ZN4Moto15UpdateCarSoundsEv+0x1e>
  3416b8:	e0a2      	b.n	341800 <_ZN4Moto15UpdateCarSoundsEv+0x164>
  3416ba:	bd70      	pop	{r4, r5, r6, pc}
  3416bc:	218a      	movs	r1, #138
  3416be:	00c9      	lsls	r1, r1, #3
  3416c0:	5c41      	ldrb	r1, [r0, r1]
  3416c2:	2900      	cmp	r1, #0
  3416c4:	d000      	beq.n	3416c8 <_ZN4Moto15UpdateCarSoundsEv+0x2c>
  3416c6:	e08a      	b.n	3417de <_ZN4Moto15UpdateCarSoundsEv+0x142>
  3416c8:	58c5      	ldr	r5, [r0, r3]
  3416ca:	22fc      	movs	r2, #252
  3416cc:	23fe      	movs	r3, #254
  3416ce:	0052      	lsls	r2, r2, #1
  3416d0:	005b      	lsls	r3, r3, #1
  3416d2:	5880      	ldr	r0, [r0, r2]
  3416d4:	58e1      	ldr	r1, [r4, r3]
  3416d6:	f73d ecee 	blx	27f0b4 <_stack+0x1ff0b4>
  3416da:	23f8      	movs	r3, #248
  3416dc:	005b      	lsls	r3, r3, #1
  3416de:	1c06      	adds	r6, r0, #0
  3416e0:	58e0      	ldr	r0, [r4, r3]
  3416e2:	f73d eb56 	blx	27ed90 <_stack+0x1fed90>
  3416e6:	1c01      	adds	r1, r0, #0
  3416e8:	1c30      	adds	r0, r6, #0
  3416ea:	f73d ed50 	blx	27f18c <_stack+0x1ff18c>
  3416ee:	f73d e952 	blx	27e994 <_stack+0x1fe994>
  3416f2:	23f6      	movs	r3, #246
  3416f4:	005b      	lsls	r3, r3, #1
  3416f6:	58e3      	ldr	r3, [r4, r3]
  3416f8:	18c0      	adds	r0, r0, r3
  3416fa:	60a8      	str	r0, [r5, #8]
  3416fc:	23ea      	movs	r3, #234
  3416fe:	22f4      	movs	r2, #244
  341700:	005b      	lsls	r3, r3, #1
  341702:	0052      	lsls	r2, r2, #1
  341704:	5ca2      	ldrb	r2, [r4, r2]
  341706:	58e1      	ldr	r1, [r4, r3]
  341708:	710a      	strb	r2, [r1, #4]
  34170a:	22ca      	movs	r2, #202
  34170c:	0052      	lsls	r2, r2, #1
  34170e:	58a2      	ldr	r2, [r4, r2]
  341710:	1c51      	adds	r1, r2, #1
  341712:	d07e      	beq.n	341812 <_ZN4Moto15UpdateCarSoundsEv+0x176>
  341714:	58e3      	ldr	r3, [r4, r3]
  341716:	611a      	str	r2, [r3, #16]
  341718:	2382      	movs	r3, #130
  34171a:	009b      	lsls	r3, r3, #2
  34171c:	58e3      	ldr	r3, [r4, r3]
  34171e:	2b00      	cmp	r3, #0
  341720:	d166      	bne.n	3417f0 <_ZN4Moto15UpdateCarSoundsEv+0x154>
  341722:	238a      	movs	r3, #138
  341724:	00db      	lsls	r3, r3, #3
  341726:	5ce3      	ldrb	r3, [r4, r3]
  341728:	2b00      	cmp	r3, #0
  34172a:	d161      	bne.n	3417f0 <_ZN4Moto15UpdateCarSoundsEv+0x154>
  34172c:	23ca      	movs	r3, #202
  34172e:	005b      	lsls	r3, r3, #1
  341730:	58e0      	ldr	r0, [r4, r3]
  341732:	f73d eb2e 	blx	27ed90 <_stack+0x1fed90>
  341736:	2583      	movs	r5, #131
  341738:	00ad      	lsls	r5, r5, #2
  34173a:	1c01      	adds	r1, r0, #0
  34173c:	5960      	ldr	r0, [r4, r5]
  34173e:	f73c ef20 	blx	27e580 <_stack+0x1fe580>
  341742:	2800      	cmp	r0, #0
  341744:	d177      	bne.n	341836 <_ZN4Moto15UpdateCarSoundsEv+0x19a>
  341746:	23ea      	movs	r3, #234
  341748:	005b      	lsls	r3, r3, #1
  34174a:	58e3      	ldr	r3, [r4, r3]
  34174c:	2200      	movs	r2, #0
  34174e:	60da      	str	r2, [r3, #12]
  341750:	22ea      	movs	r2, #234
  341752:	0052      	lsls	r2, r2, #1
  341754:	58a1      	ldr	r1, [r4, r2]
  341756:	2380      	movs	r3, #128
  341758:	009b      	lsls	r3, r3, #2
  34175a:	58e2      	ldr	r2, [r4, r3]
  34175c:	68cb      	ldr	r3, [r1, #12]
  34175e:	429a      	cmp	r2, r3
  341760:	d005      	beq.n	34176e <_ZN4Moto15UpdateCarSoundsEv+0xd2>
  341762:	2281      	movs	r2, #129
  341764:	0092      	lsls	r2, r2, #2
  341766:	58a2      	ldr	r2, [r4, r2]
  341768:	2382      	movs	r3, #130
  34176a:	009b      	lsls	r3, r3, #2
  34176c:	50e2      	str	r2, [r4, r3]
  34176e:	23ca      	movs	r3, #202
  341770:	005b      	lsls	r3, r3, #1
  341772:	58e3      	ldr	r3, [r4, r3]
  341774:	3301      	adds	r3, #1
  341776:	d055      	beq.n	341824 <_ZN4Moto15UpdateCarSoundsEv+0x188>
  341778:	2382      	movs	r3, #130
  34177a:	009b      	lsls	r3, r3, #2
  34177c:	58e2      	ldr	r2, [r4, r3]
  34177e:	3a01      	subs	r2, #1
  341780:	50e2      	str	r2, [r4, r3]
  341782:	2a00      	cmp	r2, #0
  341784:	db54      	blt.n	341830 <_ZN4Moto15UpdateCarSoundsEv+0x194>
  341786:	25ea      	movs	r5, #234
  341788:	006d      	lsls	r5, r5, #1
  34178a:	5963      	ldr	r3, [r4, r5]
  34178c:	22fe      	movs	r2, #254
  34178e:	0592      	lsls	r2, r2, #22
  341790:	615a      	str	r2, [r3, #20]
  341792:	5963      	ldr	r3, [r4, r5]
  341794:	2683      	movs	r6, #131
  341796:	00b6      	lsls	r6, r6, #2
  341798:	689a      	ldr	r2, [r3, #8]
  34179a:	61da      	str	r2, [r3, #28]
  34179c:	5963      	ldr	r3, [r4, r5]
  34179e:	689a      	ldr	r2, [r3, #8]
  3417a0:	619a      	str	r2, [r3, #24]
  3417a2:	23e8      	movs	r3, #232
  3417a4:	005b      	lsls	r3, r3, #1
  3417a6:	58e0      	ldr	r0, [r4, r3]
  3417a8:	5961      	ldr	r1, [r4, r5]
  3417aa:	f029 fb91 	bl	36aed0 <_ZN9CarSounds6UpdateEP18CarSoundParameters>
  3417ae:	23ca      	movs	r3, #202
  3417b0:	005b      	lsls	r3, r3, #1
  3417b2:	58e0      	ldr	r0, [r4, r3]
  3417b4:	f73d eaec 	blx	27ed90 <_stack+0x1fed90>
  3417b8:	5962      	ldr	r2, [r4, r5]
  3417ba:	51a0      	str	r0, [r4, r6]
  3417bc:	23f0      	movs	r3, #240
  3417be:	6891      	ldr	r1, [r2, #8]
  3417c0:	005b      	lsls	r3, r3, #1
  3417c2:	50e1      	str	r1, [r4, r3]
  3417c4:	68d2      	ldr	r2, [r2, #12]
  3417c6:	2380      	movs	r3, #128
  3417c8:	009b      	lsls	r3, r3, #2
  3417ca:	50e2      	str	r2, [r4, r3]
  3417cc:	23f4      	movs	r3, #244
  3417ce:	005b      	lsls	r3, r3, #1
  3417d0:	5ce2      	ldrb	r2, [r4, r3]
  3417d2:	2a00      	cmp	r2, #0
  3417d4:	d100      	bne.n	3417d8 <_ZN4Moto15UpdateCarSoundsEv+0x13c>
  3417d6:	e770      	b.n	3416ba <_ZN4Moto15UpdateCarSoundsEv+0x1e>
  3417d8:	2200      	movs	r2, #0
  3417da:	54e2      	strb	r2, [r4, r3]
  3417dc:	e76d      	b.n	3416ba <_ZN4Moto15UpdateCarSoundsEv+0x1e>
  3417de:	58c1      	ldr	r1, [r0, r3]
  3417e0:	23ec      	movs	r3, #236
  3417e2:	005b      	lsls	r3, r3, #1
  3417e4:	58c3      	ldr	r3, [r0, r3]
  3417e6:	608b      	str	r3, [r1, #8]
  3417e8:	2380      	movs	r3, #128
  3417ea:	009b      	lsls	r3, r3, #2
  3417ec:	50c2      	str	r2, [r0, r3]
  3417ee:	e785      	b.n	3416fc <_ZN4Moto15UpdateCarSoundsEv+0x60>
  3417f0:	23ea      	movs	r3, #234
  3417f2:	005b      	lsls	r3, r3, #1
  3417f4:	58e2      	ldr	r2, [r4, r3]
  3417f6:	2380      	movs	r3, #128
  3417f8:	009b      	lsls	r3, r3, #2
  3417fa:	58e3      	ldr	r3, [r4, r3]
  3417fc:	60d3      	str	r3, [r2, #12]
  3417fe:	e7b6      	b.n	34176e <_ZN4Moto15UpdateCarSoundsEv+0xd2>
  341800:	22e8      	movs	r2, #232
  341802:	0052      	lsls	r2, r2, #1
  341804:	58e1      	ldr	r1, [r4, r3]
  341806:	5880      	ldr	r0, [r0, r2]
  341808:	f029 fb62 	bl	36aed0 <_ZN9CarSounds6UpdateEP18CarSoundParameters>
  34180c:	2300      	movs	r3, #0
  34180e:	5163      	str	r3, [r4, r5]
  341810:	e753      	b.n	3416ba <_ZN4Moto15UpdateCarSoundsEv+0x1e>
  341812:	58e2      	ldr	r2, [r4, r3]
  341814:	2101      	movs	r1, #1
  341816:	6111      	str	r1, [r2, #16]
  341818:	58e2      	ldr	r2, [r4, r3]
  34181a:	23f0      	movs	r3, #240
  34181c:	005b      	lsls	r3, r3, #1
  34181e:	58e3      	ldr	r3, [r4, r3]
  341820:	6093      	str	r3, [r2, #8]
  341822:	e779      	b.n	341718 <_ZN4Moto15UpdateCarSoundsEv+0x7c>
  341824:	23ea      	movs	r3, #234
  341826:	005b      	lsls	r3, r3, #1
  341828:	58e3      	ldr	r3, [r4, r3]
  34182a:	2200      	movs	r2, #0
  34182c:	60da      	str	r2, [r3, #12]
  34182e:	e7a3      	b.n	341778 <_ZN4Moto15UpdateCarSoundsEv+0xdc>
  341830:	2200      	movs	r2, #0
  341832:	50e2      	str	r2, [r4, r3]
  341834:	e7a7      	b.n	341786 <_ZN4Moto15UpdateCarSoundsEv+0xea>
  341836:	23c0      	movs	r3, #192
  341838:	005b      	lsls	r3, r3, #1
  34183a:	58e3      	ldr	r3, [r4, r3]
  34183c:	2201      	movs	r2, #1
  34183e:	1c18      	adds	r0, r3, #0
  341840:	4010      	ands	r0, r2
  341842:	d080      	beq.n	341746 <_ZN4Moto15UpdateCarSoundsEv+0xaa>
  341844:	21ea      	movs	r1, #234
  341846:	0049      	lsls	r1, r1, #1
  341848:	5863      	ldr	r3, [r4, r1]
  34184a:	6899      	ldr	r1, [r3, #8]
  34184c:	2900      	cmp	r1, #0
  34184e:	d100      	bne.n	341852 <_ZN4Moto15UpdateCarSoundsEv+0x1b6>
  341850:	e77c      	b.n	34174c <_ZN4Moto15UpdateCarSoundsEv+0xb0>
  341852:	21f4      	movs	r1, #244
  341854:	0049      	lsls	r1, r1, #1
  341856:	5c61      	ldrb	r1, [r4, r1]
  341858:	2900      	cmp	r1, #0
  34185a:	d000      	beq.n	34185e <_ZN4Moto15UpdateCarSoundsEv+0x1c2>
  34185c:	e776      	b.n	34174c <_ZN4Moto15UpdateCarSoundsEv+0xb0>
  34185e:	2800      	cmp	r0, #0
  341860:	d102      	bne.n	341868 <_ZN4Moto15UpdateCarSoundsEv+0x1cc>
  341862:	2280      	movs	r2, #128
  341864:	0092      	lsls	r2, r2, #2
  341866:	58a2      	ldr	r2, [r4, r2]
  341868:	60da      	str	r2, [r3, #12]
  34186a:	e771      	b.n	341750 <_ZN4Moto15UpdateCarSoundsEv+0xb4>
