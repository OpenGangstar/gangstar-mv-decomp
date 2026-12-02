/* _ZN9Character12pollForCoverEv
 * Character::pollForCover()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57793
 * Address: 0x00311735  Size: 0xa38
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57793
 * Status: analysis listing
 */

00311734 <_ZN9Character12pollForCoverEv>:
  311734:	b5f0      	push	{r4, r5, r6, r7, lr}
  311736:	465f      	mov	r7, fp
  311738:	4656      	mov	r6, sl
  31173a:	464d      	mov	r5, r9
  31173c:	4644      	mov	r4, r8
  31173e:	b4f0      	push	{r4, r5, r6, r7}
  311740:	4c7a      	ldr	r4, [pc, #488]	(31192c <_ZN9Character12pollForCoverEv+0x1f8>)
  311742:	497b      	ldr	r1, [pc, #492]	(311930 <_ZN9Character12pollForCoverEv+0x1fc>)
  311744:	1c05      	adds	r5, r0, #0
  311746:	44a5      	add	sp, r4
  311748:	4479      	add	r1, pc
  31174a:	910c      	str	r1, [sp, #48]
  31174c:	f7fa fe90 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  311750:	2800      	cmp	r0, #0
  311752:	d100      	bne.n	311756 <_ZN9Character12pollForCoverEv+0x22>
  311754:	e318      	b.n	311d88 <_ZN9Character12pollForCoverEv+0x654>
  311756:	23aa      	movs	r3, #170
  311758:	00db      	lsls	r3, r3, #3
  31175a:	58eb      	ldr	r3, [r5, r3]
  31175c:	2b00      	cmp	r3, #0
  31175e:	d100      	bne.n	311762 <_ZN9Character12pollForCoverEv+0x2e>
  311760:	e0db      	b.n	31191a <_ZN9Character12pollForCoverEv+0x1e6>
  311762:	685e      	ldr	r6, [r3, #4]
  311764:	4973      	ldr	r1, [pc, #460]	(311934 <_ZN9Character12pollForCoverEv+0x200>)
  311766:	689f      	ldr	r7, [r3, #8]
  311768:	1c30      	adds	r0, r6, #0
  31176a:	f76d e89c 	blx	27e8a4 <_stack+0x1fe8a4>
  31176e:	4971      	ldr	r1, [pc, #452]	(311934 <_ZN9Character12pollForCoverEv+0x200>)
  311770:	9083      	str	r0, [sp, #524]
  311772:	1c38      	adds	r0, r7, #0
  311774:	f76d e896 	blx	27e8a4 <_stack+0x1fe8a4>
  311778:	ac83      	add	r4, sp, #524
  31177a:	6060      	str	r0, [r4, #4]
  31177c:	496d      	ldr	r1, [pc, #436]	(311934 <_ZN9Character12pollForCoverEv+0x200>)
  31177e:	1c30      	adds	r0, r6, #0
  311780:	f76d ec2c 	blx	27efdc <_stack+0x1fefdc>
  311784:	496b      	ldr	r1, [pc, #428]	(311934 <_ZN9Character12pollForCoverEv+0x200>)
  311786:	60a0      	str	r0, [r4, #8]
  311788:	1c38      	adds	r0, r7, #0
  31178a:	f76d ec28 	blx	27efdc <_stack+0x1fefdc>
  31178e:	496a      	ldr	r1, [pc, #424]	(311938 <_ZN9Character12pollForCoverEv+0x204>)
  311790:	9a0c      	ldr	r2, [sp, #48]
  311792:	60e0      	str	r0, [r4, #12]
  311794:	9112      	str	r1, [sp, #72]
  311796:	5853      	ldr	r3, [r2, r1]
  311798:	781b      	ldrb	r3, [r3, #0]
  31179a:	2b00      	cmp	r3, #0
  31179c:	d000      	beq.n	3117a0 <_ZN9Character12pollForCoverEv+0x6c>
  31179e:	e3d6      	b.n	311f4e <_ZN9Character12pollForCoverEv+0x81a>
  3117a0:	4b66      	ldr	r3, [pc, #408]	(31193c <_ZN9Character12pollForCoverEv+0x208>)
  3117a2:	980c      	ldr	r0, [sp, #48]
  3117a4:	58c3      	ldr	r3, [r0, r3]
  3117a6:	781b      	ldrb	r3, [r3, #0]
  3117a8:	2b00      	cmp	r3, #0
  3117aa:	d001      	beq.n	3117b0 <_ZN9Character12pollForCoverEv+0x7c>
  3117ac:	f000 fc25 	bl	311ffa <_ZN9Character12pollForCoverEv+0x8c6>
  3117b0:	26aa      	movs	r6, #170
  3117b2:	00f6      	lsls	r6, r6, #3
  3117b4:	59ab      	ldr	r3, [r5, r6]
  3117b6:	a91b      	add	r1, sp, #108
  3117b8:	468b      	mov	fp, r1
  3117ba:	6d98      	ldr	r0, [r3, #88]
  3117bc:	1c21      	adds	r1, r4, #0
  3117be:	465a      	mov	r2, fp
  3117c0:	2364      	movs	r3, #100
  3117c2:	f25a ff65 	bl	56c690 <_ZN7b2World5QueryERK6b2AABBPP7b2Shapei>
  3117c6:	9008      	str	r0, [sp, #32]
  3117c8:	2801      	cmp	r0, #1
  3117ca:	dc01      	bgt.n	3117d0 <_ZN9Character12pollForCoverEv+0x9c>
  3117cc:	f000 fbea 	bl	311fa4 <_ZN9Character12pollForCoverEv+0x870>
  3117d0:	4b5b      	ldr	r3, [pc, #364]	(311940 <_ZN9Character12pollForCoverEv+0x20c>)
  3117d2:	2200      	movs	r2, #0
  3117d4:	2400      	movs	r4, #0
  3117d6:	46b0      	mov	r8, r6
  3117d8:	9213      	str	r2, [sp, #76]
  3117da:	9214      	str	r2, [sp, #80]
  3117dc:	9411      	str	r4, [sp, #68]
  3117de:	930e      	str	r3, [sp, #56]
  3117e0:	1c26      	adds	r6, r4, #0
  3117e2:	e027      	b.n	311834 <_ZN9Character12pollForCoverEv+0x100>
  3117e4:	6821      	ldr	r1, [r4, #0]
  3117e6:	468a      	mov	sl, r1
  3117e8:	2900      	cmp	r1, #0
  3117ea:	d042      	beq.n	311872 <_ZN9Character12pollForCoverEv+0x13e>
  3117ec:	680b      	ldr	r3, [r1, #0]
  3117ee:	22a2      	movs	r2, #162
  3117f0:	0092      	lsls	r2, r2, #2
  3117f2:	446a      	add	r2, sp
  3117f4:	4691      	mov	r9, r2
  3117f6:	6ddb      	ldr	r3, [r3, #92]
  3117f8:	1c10      	adds	r0, r2, #0
  3117fa:	4798      	blx	r3
  3117fc:	464b      	mov	r3, r9
  3117fe:	689b      	ldr	r3, [r3, #8]
  311800:	9307      	str	r3, [sp, #28]
  311802:	682b      	ldr	r3, [r5, #0]
  311804:	219f      	movs	r1, #159
  311806:	0089      	lsls	r1, r1, #2
  311808:	4469      	add	r1, sp
  31180a:	1c08      	adds	r0, r1, #0
  31180c:	4689      	mov	r9, r1
  31180e:	6ddb      	ldr	r3, [r3, #92]
  311810:	1c29      	adds	r1, r5, #0
  311812:	4798      	blx	r3
  311814:	494b      	ldr	r1, [pc, #300]	(311944 <_ZN9Character12pollForCoverEv+0x210>)
  311816:	9807      	ldr	r0, [sp, #28]
  311818:	f76d ebe0 	blx	27efdc <_stack+0x1fefdc>
  31181c:	464a      	mov	r2, r9
  31181e:	1c01      	adds	r1, r0, #0
  311820:	6890      	ldr	r0, [r2, #8]
  311822:	f76d e80a 	blx	27e838 <_stack+0x1fe838>
  311826:	2800      	cmp	r0, #0
  311828:	d100      	bne.n	31182c <_ZN9Character12pollForCoverEv+0xf8>
  31182a:	e095      	b.n	311958 <_ZN9Character12pollForCoverEv+0x224>
  31182c:	9908      	ldr	r1, [sp, #32]
  31182e:	3601      	adds	r6, #1
  311830:	42b1      	cmp	r1, r6
  311832:	dd21      	ble.n	311878 <_ZN9Character12pollForCoverEv+0x144>
  311834:	00b3      	lsls	r3, r6, #2
  311836:	4658      	mov	r0, fp
  311838:	58c7      	ldr	r7, [r0, r3]
  31183a:	4641      	mov	r1, r8
  31183c:	586a      	ldr	r2, [r5, r1]
  31183e:	68fb      	ldr	r3, [r7, #12]
  311840:	429a      	cmp	r2, r3
  311842:	d0f3      	beq.n	31182c <_ZN9Character12pollForCoverEv+0xf8>
  311844:	2028      	movs	r0, #40
  311846:	5c3a      	ldrb	r2, [r7, r0]
  311848:	2a00      	cmp	r2, #0
  31184a:	d1ef      	bne.n	31182c <_ZN9Character12pollForCoverEv+0xf8>
  31184c:	2290      	movs	r2, #144
  31184e:	589c      	ldr	r4, [r3, r2]
  311850:	2c00      	cmp	r4, #0
  311852:	d0eb      	beq.n	31182c <_ZN9Character12pollForCoverEv+0xf8>
  311854:	682a      	ldr	r2, [r5, #0]
  311856:	2388      	movs	r3, #136
  311858:	005b      	lsls	r3, r3, #1
  31185a:	58d3      	ldr	r3, [r2, r3]
  31185c:	1c28      	adds	r0, r5, #0
  31185e:	4798      	blx	r3
  311860:	2800      	cmp	r0, #0
  311862:	d1bf      	bne.n	3117e4 <_ZN9Character12pollForCoverEv+0xb0>
  311864:	7d23      	ldrb	r3, [r4, #20]
  311866:	2b00      	cmp	r3, #0
  311868:	d1e0      	bne.n	31182c <_ZN9Character12pollForCoverEv+0xf8>
  31186a:	6821      	ldr	r1, [r4, #0]
  31186c:	468a      	mov	sl, r1
  31186e:	2900      	cmp	r1, #0
  311870:	d1bc      	bne.n	3117ec <_ZN9Character12pollForCoverEv+0xb8>
  311872:	6860      	ldr	r0, [r4, #4]
  311874:	9007      	str	r0, [sp, #28]
  311876:	e7c4      	b.n	311802 <_ZN9Character12pollForCoverEv+0xce>
  311878:	9a11      	ldr	r2, [sp, #68]
  31187a:	2a00      	cmp	r2, #0
  31187c:	d100      	bne.n	311880 <_ZN9Character12pollForCoverEv+0x14c>
  31187e:	e391      	b.n	311fa4 <_ZN9Character12pollForCoverEv+0x870>
  311880:	4b31      	ldr	r3, [pc, #196]	(311948 <_ZN9Character12pollForCoverEv+0x214>)
  311882:	2485      	movs	r4, #133
  311884:	00e4      	lsls	r4, r4, #3
  311886:	50ea      	str	r2, [r5, r3]
  311888:	9b18      	ldr	r3, [sp, #96]
  31188a:	4830      	ldr	r0, [pc, #192]	(31194c <_ZN9Character12pollForCoverEv+0x218>)
  31188c:	2700      	movs	r7, #0
  31188e:	512b      	str	r3, [r5, r4]
  311890:	9919      	ldr	r1, [sp, #100]
  311892:	23fd      	movs	r3, #253
  311894:	009b      	lsls	r3, r3, #2
  311896:	5029      	str	r1, [r5, r0]
  311898:	9a15      	ldr	r2, [sp, #84]
  31189a:	4680      	mov	r8, r0
  31189c:	492c      	ldr	r1, [pc, #176]	(311950 <_ZN9Character12pollForCoverEv+0x21c>)
  31189e:	50ea      	str	r2, [r5, r3]
  3118a0:	9816      	ldr	r0, [sp, #88]
  3118a2:	23fe      	movs	r3, #254
  3118a4:	009b      	lsls	r3, r3, #2
  3118a6:	50e8      	str	r0, [r5, r3]
  3118a8:	23ff      	movs	r3, #255
  3118aa:	009b      	lsls	r3, r3, #2
  3118ac:	50ef      	str	r7, [r5, r3]
  3118ae:	9815      	ldr	r0, [sp, #84]
  3118b0:	f76d ec6c 	blx	27f18c <_stack+0x1ff18c>
  3118b4:	1c01      	adds	r1, r0, #0
  3118b6:	9814      	ldr	r0, [sp, #80]
  3118b8:	f76d eb90 	blx	27efdc <_stack+0x1fefdc>
  3118bc:	26fa      	movs	r6, #250
  3118be:	00b6      	lsls	r6, r6, #2
  3118c0:	51a8      	str	r0, [r5, r6]
  3118c2:	9816      	ldr	r0, [sp, #88]
  3118c4:	4922      	ldr	r1, [pc, #136]	(311950 <_ZN9Character12pollForCoverEv+0x21c>)
  3118c6:	f76d ec62 	blx	27f18c <_stack+0x1ff18c>
  3118ca:	1c01      	adds	r1, r0, #0
  3118cc:	9813      	ldr	r0, [sp, #76]
  3118ce:	f76d eb86 	blx	27efdc <_stack+0x1fefdc>
  3118d2:	26fb      	movs	r6, #251
  3118d4:	23fc      	movs	r3, #252
  3118d6:	009b      	lsls	r3, r3, #2
  3118d8:	00b6      	lsls	r6, r6, #2
  3118da:	51a8      	str	r0, [r5, r6]
  3118dc:	50ef      	str	r7, [r5, r3]
  3118de:	9911      	ldr	r1, [sp, #68]
  3118e0:	684b      	ldr	r3, [r1, #4]
  3118e2:	2b00      	cmp	r3, #0
  3118e4:	d100      	bne.n	3118e8 <_ZN9Character12pollForCoverEv+0x1b4>
  3118e6:	e2d1      	b.n	311e8c <_ZN9Character12pollForCoverEv+0x758>
  3118e8:	2b01      	cmp	r3, #1
  3118ea:	d100      	bne.n	3118ee <_ZN9Character12pollForCoverEv+0x1ba>
  3118ec:	e38d      	b.n	31200a <_ZN9Character12pollForCoverEv+0x8d6>
  3118ee:	4b19      	ldr	r3, [pc, #100]	(311954 <_ZN9Character12pollForCoverEv+0x220>)
  3118f0:	2201      	movs	r2, #1
  3118f2:	2402      	movs	r4, #2
  3118f4:	54ea      	strb	r2, [r5, r3]
  3118f6:	9817      	ldr	r0, [sp, #92]
  3118f8:	23f8      	movs	r3, #248
  3118fa:	009b      	lsls	r3, r3, #2
  3118fc:	50e8      	str	r0, [r5, r3]
  3118fe:	1c28      	adds	r0, r5, #0
  311900:	f7fa fdb6 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  311904:	2800      	cmp	r0, #0
  311906:	d008      	beq.n	31191a <_ZN9Character12pollForCoverEv+0x1e6>
  311908:	2c00      	cmp	r4, #0
  31190a:	d000      	beq.n	31190e <_ZN9Character12pollForCoverEv+0x1da>
  31190c:	e340      	b.n	311f90 <_ZN9Character12pollForCoverEv+0x85c>
  31190e:	682a      	ldr	r2, [r5, #0]
  311910:	238e      	movs	r3, #142
  311912:	005b      	lsls	r3, r3, #1
  311914:	58d3      	ldr	r3, [r2, r3]
  311916:	1c28      	adds	r0, r5, #0
  311918:	4798      	blx	r3
  31191a:	23af      	movs	r3, #175
  31191c:	009b      	lsls	r3, r3, #2
  31191e:	449d      	add	sp, r3
  311920:	bc3c      	pop	{r2, r3, r4, r5}
  311922:	4690      	mov	r8, r2
  311924:	4699      	mov	r9, r3
  311926:	46a2      	mov	sl, r4
  311928:	46ab      	mov	fp, r5
  31192a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  31192c:	fffffd44 	.word	0xfffffd44
  311930:	0036243c 	.word	0x0036243c
  311934:	40600000 	.word	0x40600000
  311938:	000020fc 	.word	0x000020fc
  31193c:	00003014 	.word	0x00003014
  311940:	bf800000 	.word	0xbf800000
  311944:	42480000 	.word	0x42480000
  311948:	0000042c 	.word	0x0000042c
  31194c:	00000424 	.word	0x00000424
  311950:	41f00000 	.word	0x41f00000
  311954:	000003d5 	.word	0x000003d5
  311958:	239c      	movs	r3, #156
  31195a:	009b      	lsls	r3, r3, #2
  31195c:	446b      	add	r3, sp
  31195e:	4699      	mov	r9, r3
  311960:	682b      	ldr	r3, [r5, #0]
  311962:	4648      	mov	r0, r9
  311964:	1c29      	adds	r1, r5, #0
  311966:	6ddb      	ldr	r3, [r3, #92]
  311968:	4798      	blx	r3
  31196a:	49ea      	ldr	r1, [pc, #936]	(311d14 <_ZN9Character12pollForCoverEv+0x5e0>)
  31196c:	9807      	ldr	r0, [sp, #28]
  31196e:	f76c ef9a 	blx	27e8a4 <_stack+0x1fe8a4>
  311972:	464a      	mov	r2, r9
  311974:	1c01      	adds	r1, r0, #0
  311976:	6890      	ldr	r0, [r2, #8]
  311978:	f76d e932 	blx	27ebe0 <_stack+0x1febe0>
  31197c:	2800      	cmp	r0, #0
  31197e:	d000      	beq.n	311982 <_ZN9Character12pollForCoverEv+0x24e>
  311980:	e754      	b.n	31182c <_ZN9Character12pollForCoverEv+0xf8>
  311982:	f770 fd41 	bl	282408 <_ZN11Application11GetInstanceEv>
  311986:	4be4      	ldr	r3, [pc, #912]	(311d18 <_ZN9Character12pollForCoverEv+0x5e4>)
  311988:	990c      	ldr	r1, [sp, #48]
  31198a:	58cb      	ldr	r3, [r1, r3]
  31198c:	681b      	ldr	r3, [r3, #0]
  31198e:	4699      	mov	r9, r3
  311990:	2b00      	cmp	r3, #0
  311992:	d003      	beq.n	31199c <_ZN9Character12pollForCoverEv+0x268>
  311994:	4648      	mov	r0, r9
  311996:	6843      	ldr	r3, [r0, #4]
  311998:	3301      	adds	r3, #1
  31199a:	6043      	str	r3, [r0, #4]
  31199c:	69a3      	ldr	r3, [r4, #24]
  31199e:	1c59      	adds	r1, r3, #1
  3119a0:	d010      	beq.n	3119c4 <_ZN9Character12pollForCoverEv+0x290>
  3119a2:	4648      	mov	r0, r9
  3119a4:	6f02      	ldr	r2, [r0, #112]
  3119a6:	4353      	muls	r3, r2
  3119a8:	6882      	ldr	r2, [r0, #8]
  3119aa:	18d3      	adds	r3, r2, r3
  3119ac:	6adb      	ldr	r3, [r3, #44]
  3119ae:	2b00      	cmp	r3, #0
  3119b0:	d008      	beq.n	3119c4 <_ZN9Character12pollForCoverEv+0x290>
  3119b2:	881b      	ldrh	r3, [r3, #0]
  3119b4:	041b      	lsls	r3, r3, #16
  3119b6:	141b      	asrs	r3, r3, #16
  3119b8:	2b05      	cmp	r3, #5
  3119ba:	d100      	bne.n	3119be <_ZN9Character12pollForCoverEv+0x28a>
  3119bc:	e1c6      	b.n	311d4c <_ZN9Character12pollForCoverEv+0x618>
  3119be:	2b04      	cmp	r3, #4
  3119c0:	d100      	bne.n	3119c4 <_ZN9Character12pollForCoverEv+0x290>
  3119c2:	e1c3      	b.n	311d4c <_ZN9Character12pollForCoverEv+0x618>
  3119c4:	4652      	mov	r2, sl
  3119c6:	2a00      	cmp	r2, #0
  3119c8:	d100      	bne.n	3119cc <_ZN9Character12pollForCoverEv+0x298>
  3119ca:	e1ca      	b.n	311d62 <_ZN9Character12pollForCoverEv+0x62e>
  3119cc:	1c28      	adds	r0, r5, #0
  3119ce:	f7fa fd4f 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  3119d2:	2800      	cmp	r0, #0
  3119d4:	d100      	bne.n	3119d8 <_ZN9Character12pollForCoverEv+0x2a4>
  3119d6:	e1cd      	b.n	311d74 <_ZN9Character12pollForCoverEv+0x640>
  3119d8:	4650      	mov	r0, sl
  3119da:	f78b fecb 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  3119de:	2800      	cmp	r0, #0
  3119e0:	d000      	beq.n	3119e4 <_ZN9Character12pollForCoverEv+0x2b0>
  3119e2:	e1b5      	b.n	311d50 <_ZN9Character12pollForCoverEv+0x61c>
  3119e4:	4653      	mov	r3, sl
  3119e6:	889c      	ldrh	r4, [r3, #4]
  3119e8:	04a4      	lsls	r4, r4, #18
  3119ea:	0fe4      	lsrs	r4, r4, #31
  3119ec:	4649      	mov	r1, r9
  3119ee:	2900      	cmp	r1, #0
  3119f0:	d002      	beq.n	3119f8 <_ZN9Character12pollForCoverEv+0x2c4>
  3119f2:	4648      	mov	r0, r9
  3119f4:	f770 fb7a 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  3119f8:	2c00      	cmp	r4, #0
  3119fa:	d100      	bne.n	3119fe <_ZN9Character12pollForCoverEv+0x2ca>
  3119fc:	e716      	b.n	31182c <_ZN9Character12pollForCoverEv+0xf8>
  3119fe:	1c28      	adds	r0, r5, #0
  311a00:	f7fa fd36 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  311a04:	2800      	cmp	r0, #0
  311a06:	d000      	beq.n	311a0a <_ZN9Character12pollForCoverEv+0x2d6>
  311a08:	e197      	b.n	311d3a <_ZN9Character12pollForCoverEv+0x606>
  311a0a:	4cc4      	ldr	r4, [pc, #784]	(311d1c <_ZN9Character12pollForCoverEv+0x5e8>)
  311a0c:	592b      	ldr	r3, [r5, r4]
  311a0e:	2b00      	cmp	r3, #0
  311a10:	d100      	bne.n	311a14 <_ZN9Character12pollForCoverEv+0x2e0>
  311a12:	e192      	b.n	311d3a <_ZN9Character12pollForCoverEv+0x606>
  311a14:	682a      	ldr	r2, [r5, #0]
  311a16:	2388      	movs	r3, #136
  311a18:	005b      	lsls	r3, r3, #1
  311a1a:	58d3      	ldr	r3, [r2, r3]
  311a1c:	1c28      	adds	r0, r5, #0
  311a1e:	4798      	blx	r3
  311a20:	2800      	cmp	r0, #0
  311a22:	d000      	beq.n	311a26 <_ZN9Character12pollForCoverEv+0x2f2>
  311a24:	e189      	b.n	311d3a <_ZN9Character12pollForCoverEv+0x606>
  311a26:	5928      	ldr	r0, [r5, r4]
  311a28:	ac7f      	add	r4, sp, #508
  311a2a:	6803      	ldr	r3, [r0, #0]
  311a2c:	6fdb      	ldr	r3, [r3, #124]
  311a2e:	4798      	blx	r3
  311a30:	6843      	ldr	r3, [r0, #4]
  311a32:	2201      	movs	r2, #1
  311a34:	937f      	str	r3, [sp, #508]
  311a36:	6883      	ldr	r3, [r0, #8]
  311a38:	6063      	str	r3, [r4, #4]
  311a3a:	23f5      	movs	r3, #245
  311a3c:	009b      	lsls	r3, r3, #2
  311a3e:	5ce9      	ldrb	r1, [r5, r3]
  311a40:	2300      	movs	r3, #0
  311a42:	2900      	cmp	r1, #0
  311a44:	d007      	beq.n	311a56 <_ZN9Character12pollForCoverEv+0x322>
  311a46:	4bb6      	ldr	r3, [pc, #728]	(311d20 <_ZN9Character12pollForCoverEv+0x5ec>)
  311a48:	48b5      	ldr	r0, [pc, #724]	(311d20 <_ZN9Character12pollForCoverEv+0x5ec>)
  311a4a:	58eb      	ldr	r3, [r5, r3]
  311a4c:	60a3      	str	r3, [r4, #8]
  311a4e:	182b      	adds	r3, r5, r0
  311a50:	685b      	ldr	r3, [r3, #4]
  311a52:	60e3      	str	r3, [r4, #12]
  311a54:	1c0b      	adds	r3, r1, #0
  311a56:	21a5      	movs	r1, #165
  311a58:	0089      	lsls	r1, r1, #2
  311a5a:	4469      	add	r1, sp
  311a5c:	468a      	mov	sl, r1
  311a5e:	9300      	str	r3, [sp, #0]
  311a60:	9201      	str	r2, [sp, #4]
  311a62:	1c38      	adds	r0, r7, #0
  311a64:	a9ac      	add	r1, sp, #688
  311a66:	4652      	mov	r2, sl
  311a68:	1c23      	adds	r3, r4, #0
  311a6a:	f7ff fd03 	bl	311474 <_ZN9Character13getCoverPointEP7b2ShapeRfR6b2Vec2R9b2Segmentbb>
  311a6e:	900d      	str	r0, [sp, #52]
  311a70:	3001      	adds	r0, #1
  311a72:	d100      	bne.n	311a76 <_ZN9Character12pollForCoverEv+0x342>
  311a74:	e6da      	b.n	31182c <_ZN9Character12pollForCoverEv+0xf8>
  311a76:	20fe      	movs	r0, #254
  311a78:	99ac      	ldr	r1, [sp, #688]
  311a7a:	0580      	lsls	r0, r0, #22
  311a7c:	f76c ef12 	blx	27e8a4 <_stack+0x1fe8a4>
  311a80:	6821      	ldr	r1, [r4, #0]
  311a82:	4681      	mov	r9, r0
  311a84:	f76d eb82 	blx	27f18c <_stack+0x1ff18c>
  311a88:	6861      	ldr	r1, [r4, #4]
  311a8a:	900b      	str	r0, [sp, #44]
  311a8c:	4648      	mov	r0, r9
  311a8e:	f76d eb7e 	blx	27f18c <_stack+0x1ff18c>
  311a92:	68a1      	ldr	r1, [r4, #8]
  311a94:	9009      	str	r0, [sp, #36]
  311a96:	98ac      	ldr	r0, [sp, #688]
  311a98:	f76d eb78 	blx	27f18c <_stack+0x1ff18c>
  311a9c:	68e1      	ldr	r1, [r4, #12]
  311a9e:	900a      	str	r0, [sp, #40]
  311aa0:	98ac      	ldr	r0, [sp, #688]
  311aa2:	f76d eb74 	blx	27f18c <_stack+0x1ff18c>
  311aa6:	990a      	ldr	r1, [sp, #40]
  311aa8:	4681      	mov	r9, r0
  311aaa:	980b      	ldr	r0, [sp, #44]
  311aac:	f76d ea96 	blx	27efdc <_stack+0x1fefdc>
  311ab0:	4649      	mov	r1, r9
  311ab2:	9007      	str	r0, [sp, #28]
  311ab4:	9809      	ldr	r0, [sp, #36]
  311ab6:	f76d ea92 	blx	27efdc <_stack+0x1fefdc>
  311aba:	499a      	ldr	r1, [pc, #616]	(311d24 <_ZN9Character12pollForCoverEv+0x5f0>)
  311abc:	4681      	mov	r9, r0
  311abe:	9807      	ldr	r0, [sp, #28]
  311ac0:	f76d eb64 	blx	27f18c <_stack+0x1ff18c>
  311ac4:	4997      	ldr	r1, [pc, #604]	(311d24 <_ZN9Character12pollForCoverEv+0x5f0>)
  311ac6:	9007      	str	r0, [sp, #28]
  311ac8:	4648      	mov	r0, r9
  311aca:	f76d eb60 	blx	27f18c <_stack+0x1ff18c>
  311ace:	900b      	str	r0, [sp, #44]
  311ad0:	682a      	ldr	r2, [r5, #0]
  311ad2:	2388      	movs	r3, #136
  311ad4:	005b      	lsls	r3, r3, #1
  311ad6:	58d3      	ldr	r3, [r2, r3]
  311ad8:	1c28      	adds	r0, r5, #0
  311ada:	4798      	blx	r3
  311adc:	4681      	mov	r9, r0
  311ade:	2800      	cmp	r0, #0
  311ae0:	d15b      	bne.n	311b9a <_ZN9Character12pollForCoverEv+0x466>
  311ae2:	4652      	mov	r2, sl
  311ae4:	6810      	ldr	r0, [r2, #0]
  311ae6:	4990      	ldr	r1, [pc, #576]	(311d28 <_ZN9Character12pollForCoverEv+0x5f4>)
  311ae8:	f76d eb50 	blx	27f18c <_stack+0x1ff18c>
  311aec:	1c01      	adds	r1, r0, #0
  311aee:	9807      	ldr	r0, [sp, #28]
  311af0:	f76d ea74 	blx	27efdc <_stack+0x1fefdc>
  311af4:	4653      	mov	r3, sl
  311af6:	900a      	str	r0, [sp, #40]
  311af8:	498b      	ldr	r1, [pc, #556]	(311d28 <_ZN9Character12pollForCoverEv+0x5f4>)
  311afa:	6858      	ldr	r0, [r3, #4]
  311afc:	f76d eb46 	blx	27f18c <_stack+0x1ff18c>
  311b00:	1c01      	adds	r1, r0, #0
  311b02:	980b      	ldr	r0, [sp, #44]
  311b04:	f76d ea6a 	blx	27efdc <_stack+0x1fefdc>
  311b08:	900f      	str	r0, [sp, #60]
  311b0a:	2099      	movs	r0, #153
  311b0c:	0080      	lsls	r0, r0, #2
  311b0e:	4468      	add	r0, sp
  311b10:	9009      	str	r0, [sp, #36]
  311b12:	682b      	ldr	r3, [r5, #0]
  311b14:	1c29      	adds	r1, r5, #0
  311b16:	6ddb      	ldr	r3, [r3, #92]
  311b18:	4798      	blx	r3
  311b1a:	9909      	ldr	r1, [sp, #36]
  311b1c:	6888      	ldr	r0, [r1, #8]
  311b1e:	497d      	ldr	r1, [pc, #500]	(311d14 <_ZN9Character12pollForCoverEv+0x5e0>)
  311b20:	f76d ea5c 	blx	27efdc <_stack+0x1fefdc>
  311b24:	2296      	movs	r2, #150
  311b26:	0092      	lsls	r2, r2, #2
  311b28:	446a      	add	r2, sp
  311b2a:	9010      	str	r0, [sp, #64]
  311b2c:	2100      	movs	r1, #0
  311b2e:	980a      	ldr	r0, [sp, #40]
  311b30:	9209      	str	r2, [sp, #36]
  311b32:	f76d ea54 	blx	27efdc <_stack+0x1fefdc>
  311b36:	2100      	movs	r1, #0
  311b38:	9096      	str	r0, [sp, #600]
  311b3a:	980f      	ldr	r0, [sp, #60]
  311b3c:	f76d ea4e 	blx	27efdc <_stack+0x1fefdc>
  311b40:	9b09      	ldr	r3, [sp, #36]
  311b42:	2100      	movs	r1, #0
  311b44:	6058      	str	r0, [r3, #4]
  311b46:	9810      	ldr	r0, [sp, #64]
  311b48:	f76d ea48 	blx	27efdc <_stack+0x1fefdc>
  311b4c:	9909      	ldr	r1, [sp, #36]
  311b4e:	2300      	movs	r3, #0
  311b50:	aa93      	add	r2, sp, #588
  311b52:	6088      	str	r0, [r1, #8]
  311b54:	6053      	str	r3, [r2, #4]
  311b56:	6093      	str	r3, [r2, #8]
  311b58:	4648      	mov	r0, r9
  311b5a:	9393      	str	r3, [sp, #588]
  311b5c:	abab      	add	r3, sp, #684
  311b5e:	9000      	str	r0, [sp, #0]
  311b60:	9001      	str	r0, [sp, #4]
  311b62:	9002      	str	r0, [sp, #8]
  311b64:	9003      	str	r0, [sp, #12]
  311b66:	9304      	str	r3, [sp, #16]
  311b68:	9005      	str	r0, [sp, #20]
  311b6a:	9909      	ldr	r1, [sp, #36]
  311b6c:	1c28      	adds	r0, r5, #0
  311b6e:	2300      	movs	r3, #0
  311b70:	f78e f840 	bl	29fbf4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_>
  311b74:	2800      	cmp	r0, #0
  311b76:	d110      	bne.n	311b9a <_ZN9Character12pollForCoverEv+0x466>
  311b78:	9bab      	ldr	r3, [sp, #684]
  311b7a:	2b00      	cmp	r3, #0
  311b7c:	d100      	bne.n	311b80 <_ZN9Character12pollForCoverEv+0x44c>
  311b7e:	e655      	b.n	31182c <_ZN9Character12pollForCoverEv+0xf8>
  311b80:	68da      	ldr	r2, [r3, #12]
  311b82:	2390      	movs	r3, #144
  311b84:	58d3      	ldr	r3, [r2, r3]
  311b86:	2b00      	cmp	r3, #0
  311b88:	d007      	beq.n	311b9a <_ZN9Character12pollForCoverEv+0x466>
  311b8a:	6818      	ldr	r0, [r3, #0]
  311b8c:	2800      	cmp	r0, #0
  311b8e:	d004      	beq.n	311b9a <_ZN9Character12pollForCoverEv+0x466>
  311b90:	f78b fe56 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  311b94:	2800      	cmp	r0, #0
  311b96:	d100      	bne.n	311b9a <_ZN9Character12pollForCoverEv+0x466>
  311b98:	e648      	b.n	31182c <_ZN9Character12pollForCoverEv+0xf8>
  311b9a:	682b      	ldr	r3, [r5, #0]
  311b9c:	2190      	movs	r1, #144
  311b9e:	0089      	lsls	r1, r1, #2
  311ba0:	4469      	add	r1, sp
  311ba2:	4689      	mov	r9, r1
  311ba4:	6ddb      	ldr	r3, [r3, #92]
  311ba6:	1c08      	adds	r0, r1, #0
  311ba8:	1c29      	adds	r1, r5, #0
  311baa:	4798      	blx	r3
  311bac:	9990      	ldr	r1, [sp, #576]
  311bae:	9807      	ldr	r0, [sp, #28]
  311bb0:	f76c ee78 	blx	27e8a4 <_stack+0x1fe8a4>
  311bb4:	464a      	mov	r2, r9
  311bb6:	9009      	str	r0, [sp, #36]
  311bb8:	6851      	ldr	r1, [r2, #4]
  311bba:	980b      	ldr	r0, [sp, #44]
  311bbc:	f76c ee72 	blx	27e8a4 <_stack+0x1fe8a4>
  311bc0:	464b      	mov	r3, r9
  311bc2:	900a      	str	r0, [sp, #40]
  311bc4:	6899      	ldr	r1, [r3, #8]
  311bc6:	2000      	movs	r0, #0
  311bc8:	f76c ee6c 	blx	27e8a4 <_stack+0x1fe8a4>
  311bcc:	4681      	mov	r9, r0
  311bce:	9809      	ldr	r0, [sp, #36]
  311bd0:	1c01      	adds	r1, r0, #0
  311bd2:	f76d eadc 	blx	27f18c <_stack+0x1ff18c>
  311bd6:	9009      	str	r0, [sp, #36]
  311bd8:	980a      	ldr	r0, [sp, #40]
  311bda:	1c01      	adds	r1, r0, #0
  311bdc:	f76d ead6 	blx	27f18c <_stack+0x1ff18c>
  311be0:	1c01      	adds	r1, r0, #0
  311be2:	9809      	ldr	r0, [sp, #36]
  311be4:	f76d e9fa 	blx	27efdc <_stack+0x1fefdc>
  311be8:	4649      	mov	r1, r9
  311bea:	9009      	str	r0, [sp, #36]
  311bec:	4648      	mov	r0, r9
  311bee:	f76d eace 	blx	27f18c <_stack+0x1ff18c>
  311bf2:	1c01      	adds	r1, r0, #0
  311bf4:	9809      	ldr	r0, [sp, #36]
  311bf6:	f76d e9f2 	blx	27efdc <_stack+0x1fefdc>
  311bfa:	2100      	movs	r1, #0
  311bfc:	4681      	mov	r9, r0
  311bfe:	980e      	ldr	r0, [sp, #56]
  311c00:	f76c efee 	blx	27ebe0 <_stack+0x1febe0>
  311c04:	2800      	cmp	r0, #0
  311c06:	d105      	bne.n	311c14 <_ZN9Character12pollForCoverEv+0x4e0>
  311c08:	980e      	ldr	r0, [sp, #56]
  311c0a:	4649      	mov	r1, r9
  311c0c:	f76c ee14 	blx	27e838 <_stack+0x1fe838>
  311c10:	2800      	cmp	r0, #0
  311c12:	d012      	beq.n	311c3a <_ZN9Character12pollForCoverEv+0x506>
  311c14:	68e0      	ldr	r0, [r4, #12]
  311c16:	4652      	mov	r2, sl
  311c18:	68a1      	ldr	r1, [r4, #8]
  311c1a:	6852      	ldr	r2, [r2, #4]
  311c1c:	9018      	str	r0, [sp, #96]
  311c1e:	4653      	mov	r3, sl
  311c20:	9807      	ldr	r0, [sp, #28]
  311c22:	9119      	str	r1, [sp, #100]
  311c24:	9216      	str	r2, [sp, #88]
  311c26:	681b      	ldr	r3, [r3, #0]
  311c28:	990b      	ldr	r1, [sp, #44]
  311c2a:	9a0d      	ldr	r2, [sp, #52]
  311c2c:	9014      	str	r0, [sp, #80]
  311c2e:	4648      	mov	r0, r9
  311c30:	9315      	str	r3, [sp, #84]
  311c32:	9113      	str	r1, [sp, #76]
  311c34:	9217      	str	r2, [sp, #92]
  311c36:	9711      	str	r7, [sp, #68]
  311c38:	900e      	str	r0, [sp, #56]
  311c3a:	990c      	ldr	r1, [sp, #48]
  311c3c:	9a12      	ldr	r2, [sp, #72]
  311c3e:	588b      	ldr	r3, [r1, r2]
  311c40:	781b      	ldrb	r3, [r3, #0]
  311c42:	2b00      	cmp	r3, #0
  311c44:	d000      	beq.n	311c48 <_ZN9Character12pollForCoverEv+0x514>
  311c46:	e08e      	b.n	311d66 <_ZN9Character12pollForCoverEv+0x632>
  311c48:	4b38      	ldr	r3, [pc, #224]	(311d2c <_ZN9Character12pollForCoverEv+0x5f8>)
  311c4a:	980c      	ldr	r0, [sp, #48]
  311c4c:	58c3      	ldr	r3, [r0, r3]
  311c4e:	781b      	ldrb	r3, [r3, #0]
  311c50:	2b00      	cmp	r3, #0
  311c52:	d100      	bne.n	311c56 <_ZN9Character12pollForCoverEv+0x522>
  311c54:	e5ea      	b.n	31182c <_ZN9Character12pollForCoverEv+0xf8>
  311c56:	1c28      	adds	r0, r5, #0
  311c58:	f7fa fc0a 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  311c5c:	2800      	cmp	r0, #0
  311c5e:	d000      	beq.n	311c62 <_ZN9Character12pollForCoverEv+0x52e>
  311c60:	e5e4      	b.n	31182c <_ZN9Character12pollForCoverEv+0xf8>
  311c62:	2101      	movs	r1, #1
  311c64:	424a      	negs	r2, r1
  311c66:	abaa      	add	r3, sp, #680
  311c68:	701a      	strb	r2, [r3, #0]
  311c6a:	705a      	strb	r2, [r3, #1]
  311c6c:	709a      	strb	r2, [r3, #2]
  311c6e:	70da      	strb	r2, [r3, #3]
  311c70:	4691      	mov	r9, r2
  311c72:	1c38      	adds	r0, r7, #0
  311c74:	99aa      	ldr	r1, [sp, #680]
  311c76:	f781 fba7 	bl	2933c8 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE>
  311c7a:	aba9      	add	r3, sp, #676
  311c7c:	4649      	mov	r1, r9
  311c7e:	7019      	strb	r1, [r3, #0]
  311c80:	7059      	strb	r1, [r3, #1]
  311c82:	7099      	strb	r1, [r3, #2]
  311c84:	70d9      	strb	r1, [r3, #3]
  311c86:	4f2a      	ldr	r7, [pc, #168]	(311d30 <_ZN9Character12pollForCoverEv+0x5fc>)
  311c88:	9ba9      	ldr	r3, [sp, #676]
  311c8a:	9700      	str	r7, [sp, #0]
  311c8c:	9301      	str	r3, [sp, #4]
  311c8e:	6820      	ldr	r0, [r4, #0]
  311c90:	6861      	ldr	r1, [r4, #4]
  311c92:	68a2      	ldr	r2, [r4, #8]
  311c94:	68e3      	ldr	r3, [r4, #12]
  311c96:	f780 fec7 	bl	292a28 <_ZN9GS3DStuff11drawSegmentE9b2SegmentfN6glitch5video6SColorE>
  311c9a:	9a07      	ldr	r2, [sp, #28]
  311c9c:	9b0b      	ldr	r3, [sp, #44]
  311c9e:	a88d      	add	r0, sp, #564
  311ca0:	928d      	str	r2, [sp, #564]
  311ca2:	6043      	str	r3, [r0, #4]
  311ca4:	464a      	mov	r2, r9
  311ca6:	aba8      	add	r3, sp, #672
  311ca8:	701a      	strb	r2, [r3, #0]
  311caa:	705a      	strb	r2, [r3, #1]
  311cac:	709a      	strb	r2, [r3, #2]
  311cae:	70da      	strb	r2, [r3, #3]
  311cb0:	2100      	movs	r1, #0
  311cb2:	4a20      	ldr	r2, [pc, #128]	(311d34 <_ZN9Character12pollForCoverEv+0x600>)
  311cb4:	6081      	str	r1, [r0, #8]
  311cb6:	9ba8      	ldr	r3, [sp, #672]
  311cb8:	1c39      	adds	r1, r7, #0
  311cba:	f780 fe35 	bl	292928 <_ZN9GS3DStuff9drawPointEN6glitch4core8vector3dIfEEffNS0_5video6SColorE>
  311cbe:	4653      	mov	r3, sl
  311cc0:	6818      	ldr	r0, [r3, #0]
  311cc2:	4918      	ldr	r1, [pc, #96]	(311d24 <_ZN9Character12pollForCoverEv+0x5f0>)
  311cc4:	f76d ea62 	blx	27f18c <_stack+0x1ff18c>
  311cc8:	1c01      	adds	r1, r0, #0
  311cca:	9807      	ldr	r0, [sp, #28]
  311ccc:	f76d e986 	blx	27efdc <_stack+0x1fefdc>
  311cd0:	4651      	mov	r1, sl
  311cd2:	1c04      	adds	r4, r0, #0
  311cd4:	6848      	ldr	r0, [r1, #4]
  311cd6:	4913      	ldr	r1, [pc, #76]	(311d24 <_ZN9Character12pollForCoverEv+0x5f0>)
  311cd8:	f76d ea58 	blx	27f18c <_stack+0x1ff18c>
  311cdc:	1c01      	adds	r1, r0, #0
  311cde:	980b      	ldr	r0, [sp, #44]
  311ce0:	f76d e97c 	blx	27efdc <_stack+0x1fefdc>
  311ce4:	9a07      	ldr	r2, [sp, #28]
  311ce6:	990b      	ldr	r1, [sp, #44]
  311ce8:	ab8a      	add	r3, sp, #552
  311cea:	928a      	str	r2, [sp, #552]
  311cec:	6059      	str	r1, [r3, #4]
  311cee:	2200      	movs	r2, #0
  311cf0:	a987      	add	r1, sp, #540
  311cf2:	609a      	str	r2, [r3, #8]
  311cf4:	6048      	str	r0, [r1, #4]
  311cf6:	608a      	str	r2, [r1, #8]
  311cf8:	4648      	mov	r0, r9
  311cfa:	aaa7      	add	r2, sp, #668
  311cfc:	7010      	strb	r0, [r2, #0]
  311cfe:	7050      	strb	r0, [r2, #1]
  311d00:	7090      	strb	r0, [r2, #2]
  311d02:	70d0      	strb	r0, [r2, #3]
  311d04:	1c18      	adds	r0, r3, #0
  311d06:	1c3a      	adds	r2, r7, #0
  311d08:	9ba7      	ldr	r3, [sp, #668]
  311d0a:	9487      	str	r4, [sp, #540]
  311d0c:	f780 fe72 	bl	2929f4 <_ZN9GS3DStuff8drawLineEN6glitch4core8vector3dIfEES3_fNS0_5video6SColorE>
  311d10:	e012      	b.n	311d38 <_ZN9Character12pollForCoverEv+0x604>
  311d12:	46c0      	nop			(mov r8, r8)
  311d14:	42480000 	.word	0x42480000
  311d18:	00000b24 	.word	0x00000b24
  311d1c:	0000064c 	.word	0x0000064c
  311d20:	00000424 	.word	0x00000424
  311d24:	42c80000 	.word	0x42c80000
  311d28:	41f00000 	.word	0x41f00000
  311d2c:	00003014 	.word	0x00003014
  311d30:	43c80000 	.word	0x43c80000
  311d34:	40a00000 	.word	0x40a00000
  311d38:	e578      	b.n	31182c <_ZN9Character12pollForCoverEv+0xf8>
  311d3a:	4640      	mov	r0, r8
  311d3c:	582b      	ldr	r3, [r5, r0]
  311d3e:	ac7f      	add	r4, sp, #508
  311d40:	685a      	ldr	r2, [r3, #4]
  311d42:	927f      	str	r2, [sp, #508]
  311d44:	689b      	ldr	r3, [r3, #8]
  311d46:	2200      	movs	r2, #0
  311d48:	6063      	str	r3, [r4, #4]
  311d4a:	e676      	b.n	311a3a <_ZN9Character12pollForCoverEv+0x306>
  311d4c:	2401      	movs	r4, #1
  311d4e:	e64d      	b.n	3119ec <_ZN9Character12pollForCoverEv+0x2b8>
  311d50:	4651      	mov	r1, sl
  311d52:	680a      	ldr	r2, [r1, #0]
  311d54:	2388      	movs	r3, #136
  311d56:	4650      	mov	r0, sl
  311d58:	58d3      	ldr	r3, [r2, r3]
  311d5a:	4798      	blx	r3
  311d5c:	2800      	cmp	r0, #0
  311d5e:	d100      	bne.n	311d62 <_ZN9Character12pollForCoverEv+0x62e>
  311d60:	e1dd      	b.n	31211e <_ZN9Character12pollForCoverEv+0x9ea>
  311d62:	2400      	movs	r4, #0
  311d64:	e642      	b.n	3119ec <_ZN9Character12pollForCoverEv+0x2b8>
  311d66:	1c28      	adds	r0, r5, #0
  311d68:	f7fa fb82 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  311d6c:	2800      	cmp	r0, #0
  311d6e:	d000      	beq.n	311d72 <_ZN9Character12pollForCoverEv+0x63e>
  311d70:	e777      	b.n	311c62 <_ZN9Character12pollForCoverEv+0x52e>
  311d72:	e769      	b.n	311c48 <_ZN9Character12pollForCoverEv+0x514>
  311d74:	4650      	mov	r0, sl
  311d76:	f78b fcfd 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  311d7a:	2800      	cmp	r0, #0
  311d7c:	d1f1      	bne.n	311d62 <_ZN9Character12pollForCoverEv+0x62e>
  311d7e:	4650      	mov	r0, sl
  311d80:	8884      	ldrh	r4, [r0, #4]
  311d82:	04a4      	lsls	r4, r4, #18
  311d84:	0fe4      	lsrs	r4, r4, #31
  311d86:	e631      	b.n	3119ec <_ZN9Character12pollForCoverEv+0x2b8>
  311d88:	682a      	ldr	r2, [r5, #0]
  311d8a:	2388      	movs	r3, #136
  311d8c:	005b      	lsls	r3, r3, #1
  311d8e:	58d3      	ldr	r3, [r2, r3]
  311d90:	1c28      	adds	r0, r5, #0
  311d92:	4798      	blx	r3
  311d94:	2800      	cmp	r0, #0
  311d96:	d100      	bne.n	311d9a <_ZN9Character12pollForCoverEv+0x666>
  311d98:	e4dd      	b.n	311756 <_ZN9Character12pollForCoverEv+0x22>
  311d9a:	2490      	movs	r4, #144
  311d9c:	00e4      	lsls	r4, r4, #3
  311d9e:	5929      	ldr	r1, [r5, r4]
  311da0:	2900      	cmp	r1, #0
  311da2:	d000      	beq.n	311da6 <_ZN9Character12pollForCoverEv+0x672>
  311da4:	e0e9      	b.n	311f7a <_ZN9Character12pollForCoverEv+0x846>
  311da6:	4be9      	ldr	r3, [pc, #932]	(31214c <_ZN9Character12pollForCoverEv+0xa18>)
  311da8:	9a0c      	ldr	r2, [sp, #48]
  311daa:	58d3      	ldr	r3, [r2, r3]
  311dac:	781b      	ldrb	r3, [r3, #0]
  311dae:	2b00      	cmp	r3, #0
  311db0:	d100      	bne.n	311db4 <_ZN9Character12pollForCoverEv+0x680>
  311db2:	e5b2      	b.n	31191a <_ZN9Character12pollForCoverEv+0x1e6>
  311db4:	2301      	movs	r3, #1
  311db6:	aaa5      	add	r2, sp, #660
  311db8:	425b      	negs	r3, r3
  311dba:	7013      	strb	r3, [r2, #0]
  311dbc:	7053      	strb	r3, [r2, #1]
  311dbe:	7093      	strb	r3, [r2, #2]
  311dc0:	70d3      	strb	r3, [r2, #3]
  311dc2:	4be3      	ldr	r3, [pc, #908]	(312150 <_ZN9Character12pollForCoverEv+0xa1c>)
  311dc4:	99a5      	ldr	r1, [sp, #660]
  311dc6:	58e8      	ldr	r0, [r5, r3]
  311dc8:	f781 fafe 	bl	2933c8 <_ZN9GS3DStuff9drawShapeEP7b2ShapeN6glitch5video6SColorE>
  311dcc:	23aa      	movs	r3, #170
  311dce:	00db      	lsls	r3, r3, #3
  311dd0:	58eb      	ldr	r3, [r5, r3]
  311dd2:	689f      	ldr	r7, [r3, #8]
  311dd4:	685e      	ldr	r6, [r3, #4]
  311dd6:	23fd      	movs	r3, #253
  311dd8:	009b      	lsls	r3, r3, #2
  311dda:	58ec      	ldr	r4, [r5, r3]
  311ddc:	23fe      	movs	r3, #254
  311dde:	009b      	lsls	r3, r3, #2
  311de0:	1c21      	adds	r1, r4, #0
  311de2:	1c30      	adds	r0, r6, #0
  311de4:	58ed      	ldr	r5, [r5, r3]
  311de6:	f76c ed5e 	blx	27e8a4 <_stack+0x1fe8a4>
  311dea:	1c29      	adds	r1, r5, #0
  311dec:	4680      	mov	r8, r0
  311dee:	1c38      	adds	r0, r7, #0
  311df0:	f76c ed58 	blx	27e8a4 <_stack+0x1fe8a4>
  311df4:	2380      	movs	r3, #128
  311df6:	061b      	lsls	r3, r3, #24
  311df8:	18ed      	adds	r5, r5, r3
  311dfa:	4681      	mov	r9, r0
  311dfc:	1c29      	adds	r1, r5, #0
  311dfe:	1c30      	adds	r0, r6, #0
  311e00:	f76c ed50 	blx	27e8a4 <_stack+0x1fe8a4>
  311e04:	1c21      	adds	r1, r4, #0
  311e06:	4683      	mov	fp, r0
  311e08:	1c38      	adds	r0, r7, #0
  311e0a:	f76c ed4c 	blx	27e8a4 <_stack+0x1fe8a4>
  311e0e:	1c29      	adds	r1, r5, #0
  311e10:	1c07      	adds	r7, r0, #0
  311e12:	4640      	mov	r0, r8
  311e14:	f76c ed46 	blx	27e8a4 <_stack+0x1fe8a4>
  311e18:	1c21      	adds	r1, r4, #0
  311e1a:	4682      	mov	sl, r0
  311e1c:	4648      	mov	r0, r9
  311e1e:	f76c ed42 	blx	27e8a4 <_stack+0x1fe8a4>
  311e22:	9ba5      	ldr	r3, [sp, #660]
  311e24:	4acb      	ldr	r2, [pc, #812]	(312154 <_ZN9Character12pollForCoverEv+0xa20>)
  311e26:	ae83      	add	r6, sp, #524
  311e28:	60f0      	str	r0, [r6, #12]
  311e2a:	4680      	mov	r8, r0
  311e2c:	4659      	mov	r1, fp
  311e2e:	4650      	mov	r0, sl
  311e30:	60b0      	str	r0, [r6, #8]
  311e32:	6077      	str	r7, [r6, #4]
  311e34:	9183      	str	r1, [sp, #524]
  311e36:	9200      	str	r2, [sp, #0]
  311e38:	9301      	str	r3, [sp, #4]
  311e3a:	68f3      	ldr	r3, [r6, #12]
  311e3c:	4691      	mov	r9, r2
  311e3e:	9883      	ldr	r0, [sp, #524]
  311e40:	68b2      	ldr	r2, [r6, #8]
  311e42:	6871      	ldr	r1, [r6, #4]
  311e44:	f780 fdf0 	bl	292a28 <_ZN9GS3DStuff11drawSegmentE9b2SegmentfN6glitch5video6SColorE>
  311e48:	4659      	mov	r1, fp
  311e4a:	1c28      	adds	r0, r5, #0
  311e4c:	f76d e8c6 	blx	27efdc <_stack+0x1fefdc>
  311e50:	1c39      	adds	r1, r7, #0
  311e52:	4683      	mov	fp, r0
  311e54:	1c20      	adds	r0, r4, #0
  311e56:	f76d e8c2 	blx	27efdc <_stack+0x1fefdc>
  311e5a:	4641      	mov	r1, r8
  311e5c:	1c07      	adds	r7, r0, #0
  311e5e:	1c20      	adds	r0, r4, #0
  311e60:	f76d e8bc 	blx	27efdc <_stack+0x1fefdc>
  311e64:	4651      	mov	r1, sl
  311e66:	60f0      	str	r0, [r6, #12]
  311e68:	1c28      	adds	r0, r5, #0
  311e6a:	f76d e8b8 	blx	27efdc <_stack+0x1fefdc>
  311e6e:	465b      	mov	r3, fp
  311e70:	9383      	str	r3, [sp, #524]
  311e72:	9ba5      	ldr	r3, [sp, #660]
  311e74:	60b0      	str	r0, [r6, #8]
  311e76:	4648      	mov	r0, r9
  311e78:	6077      	str	r7, [r6, #4]
  311e7a:	9000      	str	r0, [sp, #0]
  311e7c:	9301      	str	r3, [sp, #4]
  311e7e:	9883      	ldr	r0, [sp, #524]
  311e80:	6871      	ldr	r1, [r6, #4]
  311e82:	68b2      	ldr	r2, [r6, #8]
  311e84:	68f3      	ldr	r3, [r6, #12]
  311e86:	f780 fdcf 	bl	292a28 <_ZN9GS3DStuff11drawSegmentE9b2SegmentfN6glitch5video6SColorE>
  311e8a:	e546      	b.n	31191a <_ZN9Character12pollForCoverEv+0x1e6>
  311e8c:	22f5      	movs	r2, #245
  311e8e:	0092      	lsls	r2, r2, #2
  311e90:	5caa      	ldrb	r2, [r5, r2]
  311e92:	2a00      	cmp	r2, #0
  311e94:	d100      	bne.n	311e98 <_ZN9Character12pollForCoverEv+0x764>
  311e96:	e52a      	b.n	3118ee <_ZN9Character12pollForCoverEv+0x1ba>
  311e98:	22f8      	movs	r2, #248
  311e9a:	0092      	lsls	r2, r2, #2
  311e9c:	58aa      	ldr	r2, [r5, r2]
  311e9e:	3202      	adds	r2, #2
  311ea0:	d010      	beq.n	311ec4 <_ZN9Character12pollForCoverEv+0x790>
  311ea2:	9815      	ldr	r0, [sp, #84]
  311ea4:	4aac      	ldr	r2, [pc, #688]	(312158 <_ZN9Character12pollForCoverEv+0xa24>)
  311ea6:	50a8      	str	r0, [r5, r2]
  311ea8:	9916      	ldr	r1, [sp, #88]
  311eaa:	2282      	movs	r2, #130
  311eac:	00d2      	lsls	r2, r2, #3
  311eae:	50a9      	str	r1, [r5, r2]
  311eb0:	49aa      	ldr	r1, [pc, #680]	(31215c <_ZN9Character12pollForCoverEv+0xa28>)
  311eb2:	22f9      	movs	r2, #249
  311eb4:	0092      	lsls	r2, r2, #2
  311eb6:	50a9      	str	r1, [r5, r2]
  311eb8:	22f6      	movs	r2, #246
  311eba:	0092      	lsls	r2, r2, #2
  311ebc:	2101      	movs	r1, #1
  311ebe:	54a9      	strb	r1, [r5, r2]
  311ec0:	4aa7      	ldr	r2, [pc, #668]	(312160 <_ZN9Character12pollForCoverEv+0xa2c>)
  311ec2:	54ab      	strb	r3, [r5, r2]
  311ec4:	23f5      	movs	r3, #245
  311ec6:	009b      	lsls	r3, r3, #2
  311ec8:	5ceb      	ldrb	r3, [r5, r3]
  311eca:	2b00      	cmp	r3, #0
  311ecc:	d100      	bne.n	311ed0 <_ZN9Character12pollForCoverEv+0x79c>
  311ece:	e50e      	b.n	3118ee <_ZN9Character12pollForCoverEv+0x1ba>
  311ed0:	26f7      	movs	r6, #247
  311ed2:	00b6      	lsls	r6, r6, #2
  311ed4:	59ab      	ldr	r3, [r5, r6]
  311ed6:	2b01      	cmp	r3, #1
  311ed8:	dc00      	bgt.n	311edc <_ZN9Character12pollForCoverEv+0x7a8>
  311eda:	e508      	b.n	3118ee <_ZN9Character12pollForCoverEv+0x1ba>
  311edc:	4a9e      	ldr	r2, [pc, #632]	(312158 <_ZN9Character12pollForCoverEv+0xa24>)
  311ede:	23fd      	movs	r3, #253
  311ee0:	009b      	lsls	r3, r3, #2
  311ee2:	58a8      	ldr	r0, [r5, r2]
  311ee4:	58e9      	ldr	r1, [r5, r3]
  311ee6:	4690      	mov	r8, r2
  311ee8:	f76d e950 	blx	27f18c <_stack+0x1ff18c>
  311eec:	2482      	movs	r4, #130
  311eee:	23fe      	movs	r3, #254
  311ef0:	009b      	lsls	r3, r3, #2
  311ef2:	00e4      	lsls	r4, r4, #3
  311ef4:	58e9      	ldr	r1, [r5, r3]
  311ef6:	4682      	mov	sl, r0
  311ef8:	5928      	ldr	r0, [r5, r4]
  311efa:	f76d e948 	blx	27f18c <_stack+0x1ff18c>
  311efe:	1c01      	adds	r1, r0, #0
  311f00:	4650      	mov	r0, sl
  311f02:	f76d e86c 	blx	27efdc <_stack+0x1fefdc>
  311f06:	4a97      	ldr	r2, [pc, #604]	(312164 <_ZN9Character12pollForCoverEv+0xa30>)
  311f08:	23ff      	movs	r3, #255
  311f0a:	009b      	lsls	r3, r3, #2
  311f0c:	58e9      	ldr	r1, [r5, r3]
  311f0e:	4682      	mov	sl, r0
  311f10:	58a8      	ldr	r0, [r5, r2]
  311f12:	f76d e93c 	blx	27f18c <_stack+0x1ff18c>
  311f16:	1c01      	adds	r1, r0, #0
  311f18:	4650      	mov	r0, sl
  311f1a:	f76d e860 	blx	27efdc <_stack+0x1fefdc>
  311f1e:	27f9      	movs	r7, #249
  311f20:	00bf      	lsls	r7, r7, #2
  311f22:	1c01      	adds	r1, r0, #0
  311f24:	59e8      	ldr	r0, [r5, r7]
  311f26:	f76c ed2a 	blx	27e97c <_stack+0x1fe97c>
  311f2a:	2800      	cmp	r0, #0
  311f2c:	d100      	bne.n	311f30 <_ZN9Character12pollForCoverEv+0x7fc>
  311f2e:	e4de      	b.n	3118ee <_ZN9Character12pollForCoverEv+0x1ba>
  311f30:	2300      	movs	r3, #0
  311f32:	51ab      	str	r3, [r5, r6]
  311f34:	9815      	ldr	r0, [sp, #84]
  311f36:	4643      	mov	r3, r8
  311f38:	2201      	movs	r2, #1
  311f3a:	50e8      	str	r0, [r5, r3]
  311f3c:	9916      	ldr	r1, [sp, #88]
  311f3e:	2300      	movs	r3, #0
  311f40:	51eb      	str	r3, [r5, r7]
  311f42:	4b87      	ldr	r3, [pc, #540]	(312160 <_ZN9Character12pollForCoverEv+0xa2c>)
  311f44:	5129      	str	r1, [r5, r4]
  311f46:	5ce9      	ldrb	r1, [r5, r3]
  311f48:	404a      	eors	r2, r1
  311f4a:	54ea      	strb	r2, [r5, r3]
  311f4c:	e4cf      	b.n	3118ee <_ZN9Character12pollForCoverEv+0x1ba>
  311f4e:	1c28      	adds	r0, r5, #0
  311f50:	f7fa fa8e 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  311f54:	2800      	cmp	r0, #0
  311f56:	d100      	bne.n	311f5a <_ZN9Character12pollForCoverEv+0x826>
  311f58:	e422      	b.n	3117a0 <_ZN9Character12pollForCoverEv+0x6c>
  311f5a:	abad      	add	r3, sp, #692
  311f5c:	2114      	movs	r1, #20
  311f5e:	7059      	strb	r1, [r3, #1]
  311f60:	2201      	movs	r2, #1
  311f62:	216d      	movs	r1, #109
  311f64:	4252      	negs	r2, r2
  311f66:	4249      	negs	r1, r1
  311f68:	701a      	strb	r2, [r3, #0]
  311f6a:	7099      	strb	r1, [r3, #2]
  311f6c:	70da      	strb	r2, [r3, #3]
  311f6e:	1c20      	adds	r0, r4, #0
  311f70:	99ad      	ldr	r1, [sp, #692]
  311f72:	f780 fe07 	bl	292b84 <_ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE>
  311f76:	f7ff fc1b 	bl	3117b0 <_ZN9Character12pollForCoverEv+0x7c>
  311f7a:	3901      	subs	r1, #1
  311f7c:	424b      	negs	r3, r1
  311f7e:	4159      	adcs	r1, r3
  311f80:	1c28      	adds	r0, r5, #0
  311f82:	f7ff fb2f 	bl	3115e4 <_ZNK9Character14canMoveInCoverEb>
  311f86:	2800      	cmp	r0, #0
  311f88:	d000      	beq.n	311f8c <_ZN9Character12pollForCoverEv+0x858>
  311f8a:	e70c      	b.n	311da6 <_ZN9Character12pollForCoverEv+0x672>
  311f8c:	5128      	str	r0, [r5, r4]
  311f8e:	e70a      	b.n	311da6 <_ZN9Character12pollForCoverEv+0x672>
  311f90:	2c02      	cmp	r4, #2
  311f92:	d000      	beq.n	311f96 <_ZN9Character12pollForCoverEv+0x862>
  311f94:	e4c1      	b.n	31191a <_ZN9Character12pollForCoverEv+0x1e6>
  311f96:	682a      	ldr	r2, [r5, #0]
  311f98:	238c      	movs	r3, #140
  311f9a:	005b      	lsls	r3, r3, #1
  311f9c:	58d3      	ldr	r3, [r2, r3]
  311f9e:	1c28      	adds	r0, r5, #0
  311fa0:	4798      	blx	r3
  311fa2:	e4ba      	b.n	31191a <_ZN9Character12pollForCoverEv+0x1e6>
  311fa4:	23f5      	movs	r3, #245
  311fa6:	009b      	lsls	r3, r3, #2
  311fa8:	5ceb      	ldrb	r3, [r5, r3]
  311faa:	2b00      	cmp	r3, #0
  311fac:	d008      	beq.n	311fc0 <_ZN9Character12pollForCoverEv+0x88c>
  311fae:	4b68      	ldr	r3, [pc, #416]	(312150 <_ZN9Character12pollForCoverEv+0xa1c>)
  311fb0:	58eb      	ldr	r3, [r5, r3]
  311fb2:	2b00      	cmp	r3, #0
  311fb4:	d004      	beq.n	311fc0 <_ZN9Character12pollForCoverEv+0x88c>
  311fb6:	68da      	ldr	r2, [r3, #12]
  311fb8:	2390      	movs	r3, #144
  311fba:	58d3      	ldr	r3, [r2, r3]
  311fbc:	2200      	movs	r2, #0
  311fbe:	751a      	strb	r2, [r3, #20]
  311fc0:	22f5      	movs	r2, #245
  311fc2:	2300      	movs	r3, #0
  311fc4:	0092      	lsls	r2, r2, #2
  311fc6:	54ab      	strb	r3, [r5, r2]
  311fc8:	4a67      	ldr	r2, [pc, #412]	(312168 <_ZN9Character12pollForCoverEv+0xa34>)
  311fca:	2101      	movs	r1, #1
  311fcc:	2400      	movs	r4, #0
  311fce:	54a9      	strb	r1, [r5, r2]
  311fd0:	22f6      	movs	r2, #246
  311fd2:	0092      	lsls	r2, r2, #2
  311fd4:	54ab      	strb	r3, [r5, r2]
  311fd6:	4a62      	ldr	r2, [pc, #392]	(312160 <_ZN9Character12pollForCoverEv+0xa2c>)
  311fd8:	2104      	movs	r1, #4
  311fda:	54ab      	strb	r3, [r5, r2]
  311fdc:	22f7      	movs	r2, #247
  311fde:	0092      	lsls	r2, r2, #2
  311fe0:	50a9      	str	r1, [r5, r2]
  311fe2:	22f8      	movs	r2, #248
  311fe4:	2101      	movs	r1, #1
  311fe6:	0092      	lsls	r2, r2, #2
  311fe8:	4249      	negs	r1, r1
  311fea:	50a9      	str	r1, [r5, r2]
  311fec:	22f9      	movs	r2, #249
  311fee:	0092      	lsls	r2, r2, #2
  311ff0:	2100      	movs	r1, #0
  311ff2:	50a9      	str	r1, [r5, r2]
  311ff4:	4a56      	ldr	r2, [pc, #344]	(312150 <_ZN9Character12pollForCoverEv+0xa1c>)
  311ff6:	50ab      	str	r3, [r5, r2]
  311ff8:	e481      	b.n	3118fe <_ZN9Character12pollForCoverEv+0x1ca>
  311ffa:	1c28      	adds	r0, r5, #0
  311ffc:	f7fa fa38 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  312000:	2800      	cmp	r0, #0
  312002:	d001      	beq.n	312008 <_ZN9Character12pollForCoverEv+0x8d4>
  312004:	f7ff fbd4 	bl	3117b0 <_ZN9Character12pollForCoverEv+0x7c>
  312008:	e7a7      	b.n	311f5a <_ZN9Character12pollForCoverEv+0x826>
  31200a:	23f8      	movs	r3, #248
  31200c:	009b      	lsls	r3, r3, #2
  31200e:	58eb      	ldr	r3, [r5, r3]
  312010:	9a17      	ldr	r2, [sp, #92]
  312012:	469b      	mov	fp, r3
  312014:	4593      	cmp	fp, r2
  312016:	d100      	bne.n	31201a <_ZN9Character12pollForCoverEv+0x8e6>
  312018:	e469      	b.n	3118ee <_ZN9Character12pollForCoverEv+0x1ba>
  31201a:	9811      	ldr	r0, [sp, #68]
  31201c:	1c13      	adds	r3, r2, #0
  31201e:	330b      	adds	r3, #11
  312020:	00db      	lsls	r3, r3, #3
  312022:	18c2      	adds	r2, r0, r3
  312024:	6852      	ldr	r2, [r2, #4]
  312026:	581e      	ldr	r6, [r3, r0]
  312028:	9817      	ldr	r0, [sp, #92]
  31202a:	4692      	mov	sl, r2
  31202c:	9a11      	ldr	r2, [sp, #68]
  31202e:	23b8      	movs	r3, #184
  312030:	3001      	adds	r0, #1
  312032:	58d1      	ldr	r1, [r2, r3]
  312034:	f76c ee7c 	blx	27ed30 <_stack+0x1fed30>
  312038:	9811      	ldr	r0, [sp, #68]
  31203a:	1c0b      	adds	r3, r1, #0
  31203c:	330b      	adds	r3, #11
  31203e:	00db      	lsls	r3, r3, #3
  312040:	18c2      	adds	r2, r0, r3
  312042:	1c31      	adds	r1, r6, #0
  312044:	5818      	ldr	r0, [r3, r0]
  312046:	6857      	ldr	r7, [r2, #4]
  312048:	f76c ec2c 	blx	27e8a4 <_stack+0x1fe8a4>
  31204c:	21fc      	movs	r1, #252
  31204e:	0589      	lsls	r1, r1, #22
  312050:	f76d e89c 	blx	27f18c <_stack+0x1ff18c>
  312054:	4651      	mov	r1, sl
  312056:	4681      	mov	r9, r0
  312058:	1c38      	adds	r0, r7, #0
  31205a:	f76c ec24 	blx	27e8a4 <_stack+0x1fe8a4>
  31205e:	21fc      	movs	r1, #252
  312060:	0589      	lsls	r1, r1, #22
  312062:	f76d e894 	blx	27f18c <_stack+0x1ff18c>
  312066:	2280      	movs	r2, #128
  312068:	0612      	lsls	r2, r2, #24
  31206a:	1882      	adds	r2, r0, r2
  31206c:	1c07      	adds	r7, r0, #0
  31206e:	1c31      	adds	r1, r6, #0
  312070:	4648      	mov	r0, r9
  312072:	9208      	str	r2, [sp, #32]
  312074:	f76c efb2 	blx	27efdc <_stack+0x1fefdc>
  312078:	4651      	mov	r1, sl
  31207a:	9007      	str	r0, [sp, #28]
  31207c:	1c38      	adds	r0, r7, #0
  31207e:	f76c efae 	blx	27efdc <_stack+0x1fefdc>
  312082:	9907      	ldr	r1, [sp, #28]
  312084:	1c06      	adds	r6, r0, #0
  312086:	9808      	ldr	r0, [sp, #32]
  312088:	f76c efa8 	blx	27efdc <_stack+0x1fefdc>
  31208c:	1c31      	adds	r1, r6, #0
  31208e:	1c07      	adds	r7, r0, #0
  312090:	4648      	mov	r0, r9
  312092:	f76c efa4 	blx	27efdc <_stack+0x1fefdc>
  312096:	4643      	mov	r3, r8
  312098:	50ef      	str	r7, [r5, r3]
  31209a:	5128      	str	r0, [r5, r4]
  31209c:	4682      	mov	sl, r0
  31209e:	9811      	ldr	r0, [sp, #68]
  3120a0:	68c6      	ldr	r6, [r0, #12]
  3120a2:	1c38      	adds	r0, r7, #0
  3120a4:	68f1      	ldr	r1, [r6, #12]
  3120a6:	f76d e872 	blx	27f18c <_stack+0x1ff18c>
  3120aa:	6971      	ldr	r1, [r6, #20]
  3120ac:	4681      	mov	r9, r0
  3120ae:	4650      	mov	r0, sl
  3120b0:	f76d e86c 	blx	27f18c <_stack+0x1ff18c>
  3120b4:	1c01      	adds	r1, r0, #0
  3120b6:	4648      	mov	r0, r9
  3120b8:	f76c ef90 	blx	27efdc <_stack+0x1fefdc>
  3120bc:	6931      	ldr	r1, [r6, #16]
  3120be:	4681      	mov	r9, r0
  3120c0:	1c38      	adds	r0, r7, #0
  3120c2:	f76d e864 	blx	27f18c <_stack+0x1ff18c>
  3120c6:	69b1      	ldr	r1, [r6, #24]
  3120c8:	1c07      	adds	r7, r0, #0
  3120ca:	4650      	mov	r0, sl
  3120cc:	f76d e85e 	blx	27f18c <_stack+0x1ff18c>
  3120d0:	1c01      	adds	r1, r0, #0
  3120d2:	1c38      	adds	r0, r7, #0
  3120d4:	f76c ef82 	blx	27efdc <_stack+0x1fefdc>
  3120d8:	6871      	ldr	r1, [r6, #4]
  3120da:	1c07      	adds	r7, r0, #0
  3120dc:	4648      	mov	r0, r9
  3120de:	f76c ef7e 	blx	27efdc <_stack+0x1fefdc>
  3120e2:	68b1      	ldr	r1, [r6, #8]
  3120e4:	4682      	mov	sl, r0
  3120e6:	1c38      	adds	r0, r7, #0
  3120e8:	f76c ef78 	blx	27efdc <_stack+0x1fefdc>
  3120ec:	4652      	mov	r2, sl
  3120ee:	4641      	mov	r1, r8
  3120f0:	23f5      	movs	r3, #245
  3120f2:	5128      	str	r0, [r5, r4]
  3120f4:	009b      	lsls	r3, r3, #2
  3120f6:	506a      	str	r2, [r5, r1]
  3120f8:	5ceb      	ldrb	r3, [r5, r3]
  3120fa:	2b00      	cmp	r3, #0
  3120fc:	d101      	bne.n	312102 <_ZN9Character12pollForCoverEv+0x9ce>
  3120fe:	f7ff fbf6 	bl	3118ee <_ZN9Character12pollForCoverEv+0x1ba>
  312102:	465b      	mov	r3, fp
  312104:	3302      	adds	r3, #2
  312106:	d019      	beq.n	31213c <_ZN9Character12pollForCoverEv+0xa08>
  312108:	23f6      	movs	r3, #246
  31210a:	2200      	movs	r2, #0
  31210c:	009b      	lsls	r3, r3, #2
  31210e:	54ea      	strb	r2, [r5, r3]
  312110:	4b13      	ldr	r3, [pc, #76]	(312160 <_ZN9Character12pollForCoverEv+0xa2c>)
  312112:	54ea      	strb	r2, [r5, r3]
  312114:	23f7      	movs	r3, #247
  312116:	009b      	lsls	r3, r3, #2
  312118:	50ea      	str	r2, [r5, r3]
  31211a:	f7ff fbe8 	bl	3118ee <_ZN9Character12pollForCoverEv+0x1ba>
  31211e:	4653      	mov	r3, sl
  312120:	681a      	ldr	r2, [r3, #0]
  312122:	238c      	movs	r3, #140
  312124:	4650      	mov	r0, sl
  312126:	58d3      	ldr	r3, [r2, r3]
  312128:	4798      	blx	r3
  31212a:	21fe      	movs	r1, #254
  31212c:	0589      	lsls	r1, r1, #22
  31212e:	f76c eb84 	blx	27e838 <_stack+0x1fe838>
  312132:	2800      	cmp	r0, #0
  312134:	d100      	bne.n	312138 <_ZN9Character12pollForCoverEv+0xa04>
  312136:	e455      	b.n	3119e4 <_ZN9Character12pollForCoverEv+0x2b0>
  312138:	2400      	movs	r4, #0
  31213a:	e457      	b.n	3119ec <_ZN9Character12pollForCoverEv+0x2b8>
  31213c:	4b08      	ldr	r3, [pc, #32]	(312160 <_ZN9Character12pollForCoverEv+0xa2c>)
  31213e:	5ceb      	ldrb	r3, [r5, r3]
  312140:	2b00      	cmp	r3, #0
  312142:	d101      	bne.n	312148 <_ZN9Character12pollForCoverEv+0xa14>
  312144:	f7ff fbd3 	bl	3118ee <_ZN9Character12pollForCoverEv+0x1ba>
  312148:	e7de      	b.n	312108 <_ZN9Character12pollForCoverEv+0x9d4>
  31214a:	46c0      	nop			(mov r8, r8)
  31214c:	00003014 	.word	0x00003014
  312150:	0000042c 	.word	0x0000042c
  312154:	43c80000 	.word	0x43c80000
  312158:	0000040c 	.word	0x0000040c
  31215c:	3f333333 	.word	0x3f333333
  312160:	000003d9 	.word	0x000003d9
  312164:	00000414 	.word	0x00000414
  312168:	000003d7 	.word	0x000003d7
