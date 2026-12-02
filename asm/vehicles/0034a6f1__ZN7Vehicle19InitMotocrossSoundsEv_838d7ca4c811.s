/* _ZN7Vehicle19InitMotocrossSoundsEv
 * Vehicle::InitMotocrossSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63010
 * Address: 0x0034a6f1  Size: 0x1a8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63010
 * Status: analysis listing
 */

0034a6f0 <_ZN7Vehicle19InitMotocrossSoundsEv>:
  34a6f0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  34a6f2:	465f      	mov	r7, fp
  34a6f4:	4656      	mov	r6, sl
  34a6f6:	464d      	mov	r5, r9
  34a6f8:	4644      	mov	r4, r8
  34a6fa:	b4f0      	push	{r4, r5, r6, r7}
  34a6fc:	4b5a      	ldr	r3, [pc, #360]	(34a868 <_ZN7Vehicle19InitMotocrossSoundsEv+0x178>)
  34a6fe:	495b      	ldr	r1, [pc, #364]	(34a86c <_ZN7Vehicle19InitMotocrossSoundsEv+0x17c>)
  34a700:	1c05      	adds	r5, r0, #0
  34a702:	447b      	add	r3, pc
  34a704:	20bc      	movs	r0, #188
  34a706:	1859      	adds	r1, r3, r1
  34a708:	4a59      	ldr	r2, [pc, #356]	(34a870 <_ZN7Vehicle19InitMotocrossSoundsEv+0x180>)
  34a70a:	0080      	lsls	r0, r0, #2
  34a70c:	2301      	movs	r3, #1
  34a70e:	f736 ff07 	bl	281520 <_Z11CustomAllocjPKcii>
  34a712:	1c04      	adds	r4, r0, #0
  34a714:	f01f fd5a 	bl	36a1cc <_ZN16CarSoundSettingsC1Ev>
  34a718:	2380      	movs	r3, #128
  34a71a:	2600      	movs	r6, #0
  34a71c:	2001      	movs	r0, #1
  34a71e:	4a55      	ldr	r2, [pc, #340]	(34a874 <_ZN7Vehicle19InitMotocrossSoundsEv+0x184>)
  34a720:	009b      	lsls	r3, r3, #2
  34a722:	60a6      	str	r6, [r4, #8]
  34a724:	50e8      	str	r0, [r5, r3]
  34a726:	23ec      	movs	r3, #236
  34a728:	005b      	lsls	r3, r3, #1
  34a72a:	50ea      	str	r2, [r5, r3]
  34a72c:	4692      	mov	sl, r2
  34a72e:	4a52      	ldr	r2, [pc, #328]	(34a878 <_ZN7Vehicle19InitMotocrossSoundsEv+0x188>)
  34a730:	4952      	ldr	r1, [pc, #328]	(34a87c <_ZN7Vehicle19InitMotocrossSoundsEv+0x18c>)
  34a732:	23f8      	movs	r3, #248
  34a734:	005b      	lsls	r3, r3, #1
  34a736:	27f6      	movs	r7, #246
  34a738:	50ea      	str	r2, [r5, r3]
  34a73a:	007f      	lsls	r7, r7, #1
  34a73c:	4653      	mov	r3, sl
  34a73e:	51e9      	str	r1, [r5, r7]
  34a740:	6023      	str	r3, [r4, #0]
  34a742:	59ea      	ldr	r2, [r5, r7]
  34a744:	23f0      	movs	r3, #240
  34a746:	005b      	lsls	r3, r3, #1
  34a748:	6062      	str	r2, [r4, #4]
  34a74a:	50ea      	str	r2, [r5, r3]
  34a74c:	2301      	movs	r3, #1
  34a74e:	425b      	negs	r3, r3
  34a750:	6123      	str	r3, [r4, #16]
  34a752:	23ca      	movs	r3, #202
  34a754:	6160      	str	r0, [r4, #20]
  34a756:	005b      	lsls	r3, r3, #1
  34a758:	58ea      	ldr	r2, [r5, r3]
  34a75a:	4681      	mov	r9, r0
  34a75c:	2083      	movs	r0, #131
  34a75e:	60e2      	str	r2, [r4, #12]
  34a760:	468b      	mov	fp, r1
  34a762:	0081      	lsls	r1, r0, #2
  34a764:	58e8      	ldr	r0, [r5, r3]
  34a766:	4688      	mov	r8, r1
  34a768:	f734 eb12 	blx	27ed90 <_stack+0x1fed90>
  34a76c:	4642      	mov	r2, r8
  34a76e:	23ba      	movs	r3, #186
  34a770:	50a8      	str	r0, [r5, r2]
  34a772:	009b      	lsls	r3, r3, #2
  34a774:	4648      	mov	r0, r9
  34a776:	4a42      	ldr	r2, [pc, #264]	(34a880 <_ZN7Vehicle19InitMotocrossSoundsEv+0x190>)
  34a778:	54e0      	strb	r0, [r4, r3]
  34a77a:	23bb      	movs	r3, #187
  34a77c:	009b      	lsls	r3, r3, #2
  34a77e:	50e2      	str	r2, [r4, r3]
  34a780:	23ae      	movs	r3, #174
  34a782:	4a40      	ldr	r2, [pc, #256]	(34a884 <_ZN7Vehicle19InitMotocrossSoundsEv+0x194>)
  34a784:	2102      	movs	r1, #2
  34a786:	005b      	lsls	r3, r3, #1
  34a788:	50e1      	str	r1, [r4, r3]
  34a78a:	23c0      	movs	r3, #192
  34a78c:	005b      	lsls	r3, r3, #1
  34a78e:	483e      	ldr	r0, [pc, #248]	(34a888 <_ZN7Vehicle19InitMotocrossSoundsEv+0x198>)
  34a790:	50e2      	str	r2, [r4, r3]
  34a792:	23b0      	movs	r3, #176
  34a794:	468c      	mov	ip, r1
  34a796:	005b      	lsls	r3, r3, #1
  34a798:	493c      	ldr	r1, [pc, #240]	(34a88c <_ZN7Vehicle19InitMotocrossSoundsEv+0x19c>)
  34a79a:	50e0      	str	r0, [r4, r3]
  34a79c:	23b2      	movs	r3, #178
  34a79e:	005b      	lsls	r3, r3, #1
  34a7a0:	50e1      	str	r1, [r4, r3]
  34a7a2:	23c2      	movs	r3, #194
  34a7a4:	4658      	mov	r0, fp
  34a7a6:	005b      	lsls	r3, r3, #1
  34a7a8:	50e0      	str	r0, [r4, r3]
  34a7aa:	21c4      	movs	r1, #196
  34a7ac:	23fa      	movs	r3, #250
  34a7ae:	015b      	lsls	r3, r3, #5
  34a7b0:	0049      	lsls	r1, r1, #1
  34a7b2:	5063      	str	r3, [r4, r1]
  34a7b4:	21d2      	movs	r1, #210
  34a7b6:	0049      	lsls	r1, r1, #1
  34a7b8:	5066      	str	r6, [r4, r1]
  34a7ba:	302d      	adds	r0, #45
  34a7bc:	21d4      	movs	r1, #212
  34a7be:	0049      	lsls	r1, r1, #1
  34a7c0:	30ff      	adds	r0, #255
  34a7c2:	5060      	str	r0, [r4, r1]
  34a7c4:	4832      	ldr	r0, [pc, #200]	(34a890 <_ZN7Vehicle19InitMotocrossSoundsEv+0x1a0>)
  34a7c6:	21e2      	movs	r1, #226
  34a7c8:	0049      	lsls	r1, r1, #1
  34a7ca:	5060      	str	r0, [r4, r1]
  34a7cc:	21e4      	movs	r1, #228
  34a7ce:	4650      	mov	r0, sl
  34a7d0:	0049      	lsls	r1, r1, #1
  34a7d2:	5060      	str	r0, [r4, r1]
  34a7d4:	21f2      	movs	r1, #242
  34a7d6:	4660      	mov	r0, ip
  34a7d8:	0049      	lsls	r1, r1, #1
  34a7da:	5060      	str	r0, [r4, r1]
  34a7dc:	2182      	movs	r1, #130
  34a7de:	0089      	lsls	r1, r1, #2
  34a7e0:	4829      	ldr	r0, [pc, #164]	(34a888 <_ZN7Vehicle19InitMotocrossSoundsEv+0x198>)
  34a7e2:	5062      	str	r2, [r4, r1]
  34a7e4:	21f4      	movs	r1, #244
  34a7e6:	0049      	lsls	r1, r1, #1
  34a7e8:	5060      	str	r0, [r4, r1]
  34a7ea:	4928      	ldr	r1, [pc, #160]	(34a88c <_ZN7Vehicle19InitMotocrossSoundsEv+0x19c>)
  34a7ec:	4640      	mov	r0, r8
  34a7ee:	51e1      	str	r1, [r4, r7]
  34a7f0:	4659      	mov	r1, fp
  34a7f2:	5021      	str	r1, [r4, r0]
  34a7f4:	2184      	movs	r1, #132
  34a7f6:	0089      	lsls	r1, r1, #2
  34a7f8:	5063      	str	r3, [r4, r1]
  34a7fa:	238b      	movs	r3, #139
  34a7fc:	009b      	lsls	r3, r3, #2
  34a7fe:	4825      	ldr	r0, [pc, #148]	(34a894 <_ZN7Vehicle19InitMotocrossSoundsEv+0x1a4>)
  34a800:	50e6      	str	r6, [r4, r3]
  34a802:	238c      	movs	r3, #140
  34a804:	009b      	lsls	r3, r3, #2
  34a806:	4922      	ldr	r1, [pc, #136]	(34a890 <_ZN7Vehicle19InitMotocrossSoundsEv+0x1a0>)
  34a808:	50e0      	str	r0, [r4, r3]
  34a80a:	2393      	movs	r3, #147
  34a80c:	009b      	lsls	r3, r3, #2
  34a80e:	50e1      	str	r1, [r4, r3]
  34a810:	2394      	movs	r3, #148
  34a812:	4650      	mov	r0, sl
  34a814:	009b      	lsls	r3, r3, #2
  34a816:	50e0      	str	r0, [r4, r3]
  34a818:	239b      	movs	r3, #155
  34a81a:	009b      	lsls	r3, r3, #2
  34a81c:	54e6      	strb	r6, [r4, r3]
  34a81e:	23a2      	movs	r3, #162
  34a820:	4649      	mov	r1, r9
  34a822:	009b      	lsls	r3, r3, #2
  34a824:	54e1      	strb	r1, [r4, r3]
  34a826:	23a3      	movs	r3, #163
  34a828:	21ca      	movs	r1, #202
  34a82a:	009b      	lsls	r3, r3, #2
  34a82c:	00c9      	lsls	r1, r1, #3
  34a82e:	50e1      	str	r1, [r4, r3]
  34a830:	23a4      	movs	r3, #164
  34a832:	009b      	lsls	r3, r3, #2
  34a834:	50e2      	str	r2, [r4, r3]
  34a836:	23a5      	movs	r3, #165
  34a838:	009b      	lsls	r3, r3, #2
  34a83a:	54e6      	strb	r6, [r4, r3]
  34a83c:	23a8      	movs	r3, #168
  34a83e:	009b      	lsls	r3, r3, #2
  34a840:	54e6      	strb	r6, [r4, r3]
  34a842:	23e8      	movs	r3, #232
  34a844:	005b      	lsls	r3, r3, #1
  34a846:	58e8      	ldr	r0, [r5, r3]
  34a848:	1c21      	adds	r1, r4, #0
  34a84a:	f020 fdff 	bl	36b44c <_ZN9CarSounds4InitEP16CarSoundSettings>
  34a84e:	1c20      	adds	r0, r4, #0
  34a850:	f021 f88a 	bl	36b968 <_ZN16CarSoundSettingsD1Ev>
  34a854:	1c20      	adds	r0, r4, #0
  34a856:	f736 fde5 	bl	281424 <_ZdlPv>
  34a85a:	bc3c      	pop	{r2, r3, r4, r5}
  34a85c:	4690      	mov	r8, r2
  34a85e:	4699      	mov	r9, r3
  34a860:	46a2      	mov	sl, r4
  34a862:	46ab      	mov	fp, r5
  34a864:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  34a866:	46c0      	nop			(mov r8, r8)
  34a868:	00329482 	.word	0x00329482
  34a86c:	fff4eccc 	.word	0xfff4eccc
  34a870:	000014eb 	.word	0x000014eb
  34a874:	000034bc 	.word	0x000034bc
  34a878:	00002904 	.word	0x00002904
  34a87c:	00000bb8 	.word	0x00000bb8
  34a880:	3dcccccd 	.word	0x3dcccccd
  34a884:	42c80000 	.word	0x42c80000
  34a888:	0000064e 	.word	0x0000064e
  34a88c:	0000064f 	.word	0x0000064f
  34a890:	00002ee0 	.word	0x00002ee0
  34a894:	00000ce4 	.word	0x00000ce4
