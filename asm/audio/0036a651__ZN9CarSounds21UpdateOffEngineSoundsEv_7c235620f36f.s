/* _ZN9CarSounds21UpdateOffEngineSoundsEv
 * CarSounds::UpdateOffEngineSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58647
 * Address: 0x0036a651  Size: 0x260
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58647
 * Status: analysis listing
 */

0036a650 <_ZN9CarSounds21UpdateOffEngineSoundsEv>:
  36a650:	b5f0      	push	{r4, r5, r6, r7, lr}
  36a652:	465f      	mov	r7, fp
  36a654:	4656      	mov	r6, sl
  36a656:	464d      	mov	r5, r9
  36a658:	4644      	mov	r4, r8
  36a65a:	b4f0      	push	{r4, r5, r6, r7}
  36a65c:	4991      	ldr	r1, [pc, #580]	(36a8a4 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x254>)
  36a65e:	b08f      	sub	sp, #60
  36a660:	25d0      	movs	r5, #208
  36a662:	4479      	add	r1, pc
  36a664:	9105      	str	r1, [sp, #20]
  36a666:	006d      	lsls	r5, r5, #1
  36a668:	1c04      	adds	r4, r0, #0
  36a66a:	5940      	ldr	r0, [r0, r5]
  36a66c:	f7ff fe26 	bl	36a2bc <_ZN9SoundFade8GetStateEv>
  36a670:	1c06      	adds	r6, r0, #0
  36a672:	5960      	ldr	r0, [r4, r5]
  36a674:	f7ff fe20 	bl	36a2b8 <_ZN9SoundFade19GetNbRemainingFadesEv>
  36a678:	2800      	cmp	r0, #0
  36a67a:	d101      	bne.n	36a680 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x30>
  36a67c:	2e02      	cmp	r6, #2
  36a67e:	d07c      	beq.n	36a77a <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x12a>
  36a680:	2e01      	cmp	r6, #1
  36a682:	d100      	bne.n	36a686 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x36>
  36a684:	e0da      	b.n	36a83c <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x1ec>
  36a686:	23d2      	movs	r3, #210
  36a688:	005b      	lsls	r3, r3, #1
  36a68a:	58e3      	ldr	r3, [r4, r3]
  36a68c:	2b01      	cmp	r3, #1
  36a68e:	d000      	beq.n	36a692 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x42>
  36a690:	e095      	b.n	36a7be <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x16e>
  36a692:	2e00      	cmp	r6, #0
  36a694:	d000      	beq.n	36a698 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x48>
  36a696:	e0db      	b.n	36a850 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x200>
  36a698:	239e      	movs	r3, #158
  36a69a:	005b      	lsls	r3, r3, #1
  36a69c:	58e0      	ldr	r0, [r4, r3]
  36a69e:	6961      	ldr	r1, [r4, #20]
  36a6a0:	f714 ed74 	blx	27f18c <_stack+0x1ff18c>
  36a6a4:	900d      	str	r0, [sp, #52]
  36a6a6:	23f8      	movs	r3, #248
  36a6a8:	58e3      	ldr	r3, [r4, r3]
  36a6aa:	2b00      	cmp	r3, #0
  36a6ac:	dc00      	bgt.n	36a6b0 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x60>
  36a6ae:	e086      	b.n	36a7be <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x16e>
  36a6b0:	22a0      	movs	r2, #160
  36a6b2:	0052      	lsls	r2, r2, #1
  36a6b4:	497c      	ldr	r1, [pc, #496]	(36a8a8 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x258>)
  36a6b6:	18a5      	adds	r5, r4, r2
  36a6b8:	9a05      	ldr	r2, [sp, #20]
  36a6ba:	2000      	movs	r0, #0
  36a6bc:	2701      	movs	r7, #1
  36a6be:	5852      	ldr	r2, [r2, r1]
  36a6c0:	1c26      	adds	r6, r4, #0
  36a6c2:	9008      	str	r0, [sp, #32]
  36a6c4:	4278      	negs	r0, r7
  36a6c6:	36fc      	adds	r6, #252
  36a6c8:	9109      	str	r1, [sp, #36]
  36a6ca:	4690      	mov	r8, r2
  36a6cc:	900c      	str	r0, [sp, #48]
  36a6ce:	e042      	b.n	36a756 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x106>
  36a6d0:	9707      	str	r7, [sp, #28]
  36a6d2:	6a6b      	ldr	r3, [r5, #36]
  36a6d4:	930b      	str	r3, [sp, #44]
  36a6d6:	6921      	ldr	r1, [r4, #16]
  36a6d8:	4642      	mov	r2, r8
  36a6da:	6813      	ldr	r3, [r2, #0]
  36a6dc:	9102      	str	r1, [sp, #8]
  36a6de:	4648      	mov	r0, r9
  36a6e0:	9903      	ldr	r1, [sp, #12]
  36a6e2:	4798      	blx	r3
  36a6e4:	4683      	mov	fp, r0
  36a6e6:	2800      	cmp	r0, #0
  36a6e8:	d100      	bne.n	36a6ec <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x9c>
  36a6ea:	e06f      	b.n	36a7cc <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x17c>
  36a6ec:	69e3      	ldr	r3, [r4, #28]
  36a6ee:	9806      	ldr	r0, [sp, #24]
  36a6f0:	9902      	ldr	r1, [sp, #8]
  36a6f2:	469a      	mov	sl, r3
  36a6f4:	1a43      	subs	r3, r0, r1
  36a6f6:	4553      	cmp	r3, sl
  36a6f8:	dd00      	ble.n	36a6fc <_ZN9CarSounds21UpdateOffEngineSoundsEv+0xac>
  36a6fa:	e095      	b.n	36a828 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x1d8>
  36a6fc:	9a04      	ldr	r2, [sp, #16]
  36a6fe:	188b      	adds	r3, r1, r2
  36a700:	4553      	cmp	r3, sl
  36a702:	da00      	bge.n	36a706 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0xb6>
  36a704:	e090      	b.n	36a828 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x1d8>
  36a706:	4650      	mov	r0, sl
  36a708:	f714 eb42 	blx	27ed90 <_stack+0x1fed90>
  36a70c:	9002      	str	r0, [sp, #8]
  36a70e:	980a      	ldr	r0, [sp, #40]
  36a710:	f714 eb3e 	blx	27ed90 <_stack+0x1fed90>
  36a714:	1c01      	adds	r1, r0, #0
  36a716:	9802      	ldr	r0, [sp, #8]
  36a718:	f714 eccc 	blx	27f0b4 <_stack+0x1ff0b4>
  36a71c:	9906      	ldr	r1, [sp, #24]
  36a71e:	9002      	str	r0, [sp, #8]
  36a720:	2200      	movs	r2, #0
  36a722:	4551      	cmp	r1, sl
  36a724:	dd66      	ble.n	36a7f4 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x1a4>
  36a726:	9809      	ldr	r0, [sp, #36]
  36a728:	9b05      	ldr	r3, [sp, #20]
  36a72a:	9903      	ldr	r1, [sp, #12]
  36a72c:	581b      	ldr	r3, [r3, r0]
  36a72e:	4648      	mov	r0, r9
  36a730:	469a      	mov	sl, r3
  36a732:	691b      	ldr	r3, [r3, #16]
  36a734:	4798      	blx	r3
  36a736:	4650      	mov	r0, sl
  36a738:	68c3      	ldr	r3, [r0, #12]
  36a73a:	9903      	ldr	r1, [sp, #12]
  36a73c:	4648      	mov	r0, r9
  36a73e:	9a02      	ldr	r2, [sp, #8]
  36a740:	4798      	blx	r3
  36a742:	21f8      	movs	r1, #248
  36a744:	9a04      	ldr	r2, [sp, #16]
  36a746:	5863      	ldr	r3, [r4, r1]
  36a748:	9807      	ldr	r0, [sp, #28]
  36a74a:	3604      	adds	r6, #4
  36a74c:	3504      	adds	r5, #4
  36a74e:	3701      	adds	r7, #1
  36a750:	9208      	str	r2, [sp, #32]
  36a752:	4283      	cmp	r3, r0
  36a754:	dd33      	ble.n	36a7be <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x16e>
  36a756:	6a32      	ldr	r2, [r6, #32]
  36a758:	6831      	ldr	r1, [r6, #0]
  36a75a:	3b01      	subs	r3, #1
  36a75c:	9203      	str	r2, [sp, #12]
  36a75e:	6828      	ldr	r0, [r5, #0]
  36a760:	4689      	mov	r9, r1
  36a762:	900a      	str	r0, [sp, #40]
  36a764:	6a29      	ldr	r1, [r5, #32]
  36a766:	9106      	str	r1, [sp, #24]
  36a768:	6c2a      	ldr	r2, [r5, #64]
  36a76a:	9204      	str	r2, [sp, #16]
  36a76c:	1e7a      	subs	r2, r7, #1
  36a76e:	4293      	cmp	r3, r2
  36a770:	dcae      	bgt.n	36a6d0 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x80>
  36a772:	69a0      	ldr	r0, [r4, #24]
  36a774:	9707      	str	r7, [sp, #28]
  36a776:	900b      	str	r0, [sp, #44]
  36a778:	e7ad      	b.n	36a6d6 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x86>
  36a77a:	23f8      	movs	r3, #248
  36a77c:	58e3      	ldr	r3, [r4, r3]
  36a77e:	2b00      	cmp	r3, #0
  36a780:	dd81      	ble.n	36a686 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x36>
  36a782:	4a49      	ldr	r2, [pc, #292]	(36a8a8 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x258>)
  36a784:	9b05      	ldr	r3, [sp, #20]
  36a786:	2001      	movs	r0, #1
  36a788:	4241      	negs	r1, r0
  36a78a:	589e      	ldr	r6, [r3, r2]
  36a78c:	22d2      	movs	r2, #210
  36a78e:	1c25      	adds	r5, r4, #0
  36a790:	2700      	movs	r7, #0
  36a792:	0053      	lsls	r3, r2, #1
  36a794:	20f8      	movs	r0, #248
  36a796:	35fc      	adds	r5, #252
  36a798:	468a      	mov	sl, r1
  36a79a:	4699      	mov	r9, r3
  36a79c:	46bb      	mov	fp, r7
  36a79e:	4680      	mov	r8, r0
  36a7a0:	6828      	ldr	r0, [r5, #0]
  36a7a2:	6a29      	ldr	r1, [r5, #32]
  36a7a4:	68b3      	ldr	r3, [r6, #8]
  36a7a6:	4798      	blx	r3
  36a7a8:	465b      	mov	r3, fp
  36a7aa:	464a      	mov	r2, r9
  36a7ac:	4640      	mov	r0, r8
  36a7ae:	50a3      	str	r3, [r4, r2]
  36a7b0:	5823      	ldr	r3, [r4, r0]
  36a7b2:	4651      	mov	r1, sl
  36a7b4:	3701      	adds	r7, #1
  36a7b6:	6229      	str	r1, [r5, #32]
  36a7b8:	3504      	adds	r5, #4
  36a7ba:	42bb      	cmp	r3, r7
  36a7bc:	dcf0      	bgt.n	36a7a0 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x150>
  36a7be:	b00f      	add	sp, #60
  36a7c0:	bc3c      	pop	{r2, r3, r4, r5}
  36a7c2:	4690      	mov	r8, r2
  36a7c4:	4699      	mov	r9, r3
  36a7c6:	46a2      	mov	sl, r4
  36a7c8:	46ab      	mov	fp, r5
  36a7ca:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36a7cc:	69e3      	ldr	r3, [r4, #28]
  36a7ce:	9806      	ldr	r0, [sp, #24]
  36a7d0:	469a      	mov	sl, r3
  36a7d2:	4550      	cmp	r0, sl
  36a7d4:	dcb5      	bgt.n	36a742 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0xf2>
  36a7d6:	9904      	ldr	r1, [sp, #16]
  36a7d8:	4551      	cmp	r1, sl
  36a7da:	dbb2      	blt.n	36a742 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0xf2>
  36a7dc:	1c18      	adds	r0, r3, #0
  36a7de:	f714 ead8 	blx	27ed90 <_stack+0x1fed90>
  36a7e2:	9002      	str	r0, [sp, #8]
  36a7e4:	980a      	ldr	r0, [sp, #40]
  36a7e6:	f714 ead4 	blx	27ed90 <_stack+0x1fed90>
  36a7ea:	1c01      	adds	r1, r0, #0
  36a7ec:	9802      	ldr	r0, [sp, #8]
  36a7ee:	f714 ec62 	blx	27f0b4 <_stack+0x1ff0b4>
  36a7f2:	9002      	str	r0, [sp, #8]
  36a7f4:	9a08      	ldr	r2, [sp, #32]
  36a7f6:	4592      	cmp	sl, r2
  36a7f8:	db48      	blt.n	36a88c <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x23c>
  36a7fa:	990b      	ldr	r1, [sp, #44]
  36a7fc:	9a0d      	ldr	r2, [sp, #52]
  36a7fe:	4551      	cmp	r1, sl
  36a800:	dc03      	bgt.n	36a80a <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x1ba>
  36a802:	9a04      	ldr	r2, [sp, #16]
  36a804:	4552      	cmp	r2, sl
  36a806:	dc35      	bgt.n	36a874 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x224>
  36a808:	2200      	movs	r2, #0
  36a80a:	4659      	mov	r1, fp
  36a80c:	2900      	cmp	r1, #0
  36a80e:	d000      	beq.n	36a812 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x1c2>
  36a810:	e789      	b.n	36a726 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0xd6>
  36a812:	9805      	ldr	r0, [sp, #20]
  36a814:	9909      	ldr	r1, [sp, #36]
  36a816:	5843      	ldr	r3, [r0, r1]
  36a818:	4648      	mov	r0, r9
  36a81a:	2101      	movs	r1, #1
  36a81c:	685b      	ldr	r3, [r3, #4]
  36a81e:	469c      	mov	ip, r3
  36a820:	9b02      	ldr	r3, [sp, #8]
  36a822:	47e0      	blx	ip
  36a824:	6230      	str	r0, [r6, #32]
  36a826:	e78c      	b.n	36a742 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0xf2>
  36a828:	9805      	ldr	r0, [sp, #20]
  36a82a:	9909      	ldr	r1, [sp, #36]
  36a82c:	5843      	ldr	r3, [r0, r1]
  36a82e:	4648      	mov	r0, r9
  36a830:	9903      	ldr	r1, [sp, #12]
  36a832:	689b      	ldr	r3, [r3, #8]
  36a834:	4798      	blx	r3
  36a836:	9a0c      	ldr	r2, [sp, #48]
  36a838:	6232      	str	r2, [r6, #32]
  36a83a:	e782      	b.n	36a742 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0xf2>
  36a83c:	4b1b      	ldr	r3, [pc, #108]	(36a8ac <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x25c>)
  36a83e:	9905      	ldr	r1, [sp, #20]
  36a840:	58cb      	ldr	r3, [r1, r3]
  36a842:	681b      	ldr	r3, [r3, #0]
  36a844:	4298      	cmp	r0, r3
  36a846:	d000      	beq.n	36a84a <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x1fa>
  36a848:	e71d      	b.n	36a686 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x36>
  36a84a:	23d2      	movs	r3, #210
  36a84c:	005b      	lsls	r3, r3, #1
  36a84e:	50e6      	str	r6, [r4, r3]
  36a850:	239e      	movs	r3, #158
  36a852:	005b      	lsls	r3, r3, #1
  36a854:	58e0      	ldr	r0, [r4, r3]
  36a856:	6961      	ldr	r1, [r4, #20]
  36a858:	f714 ec98 	blx	27f18c <_stack+0x1ff18c>
  36a85c:	23d0      	movs	r3, #208
  36a85e:	005b      	lsls	r3, r3, #1
  36a860:	1c05      	adds	r5, r0, #0
  36a862:	58e0      	ldr	r0, [r4, r3]
  36a864:	f7ff fd2c 	bl	36a2c0 <_ZN9SoundFade9GetVolumeEv>
  36a868:	1c01      	adds	r1, r0, #0
  36a86a:	1c28      	adds	r0, r5, #0
  36a86c:	f714 ec8e 	blx	27f18c <_stack+0x1ff18c>
  36a870:	900d      	str	r0, [sp, #52]
  36a872:	e718      	b.n	36a6a6 <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x56>
  36a874:	9b0d      	ldr	r3, [sp, #52]
  36a876:	2000      	movs	r0, #0
  36a878:	9001      	str	r0, [sp, #4]
  36a87a:	9300      	str	r3, [sp, #0]
  36a87c:	9a04      	ldr	r2, [sp, #16]
  36a87e:	1c20      	adds	r0, r4, #0
  36a880:	990b      	ldr	r1, [sp, #44]
  36a882:	4653      	mov	r3, sl
  36a884:	f7ff fdc6 	bl	36a414 <_ZN9CarSounds17InterpolateLinearEiiiff>
  36a888:	1c02      	adds	r2, r0, #0
  36a88a:	e7be      	b.n	36a80a <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x1ba>
  36a88c:	980d      	ldr	r0, [sp, #52]
  36a88e:	2300      	movs	r3, #0
  36a890:	9300      	str	r3, [sp, #0]
  36a892:	9001      	str	r0, [sp, #4]
  36a894:	9906      	ldr	r1, [sp, #24]
  36a896:	1c20      	adds	r0, r4, #0
  36a898:	4653      	mov	r3, sl
  36a89a:	f7ff fdbb 	bl	36a414 <_ZN9CarSounds17InterpolateLinearEiiiff>
  36a89e:	1c02      	adds	r2, r0, #0
  36a8a0:	e7b3      	b.n	36a80a <_ZN9CarSounds21UpdateOffEngineSoundsEv+0x1ba>
  36a8a2:	46c0      	nop			(mov r8, r8)
  36a8a4:	00309522 	.word	0x00309522
  36a8a8:	00002e68 	.word	0x00002e68
  36a8ac:	00002c18 	.word	0x00002c18
