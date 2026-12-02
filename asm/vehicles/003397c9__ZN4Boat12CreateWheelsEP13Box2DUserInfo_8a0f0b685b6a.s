/* _ZN4Boat12CreateWheelsEP13Box2DUserInfo
 * Boat::CreateWheels(Box2DUserInfo*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51630
 * Address: 0x003397c9  Size: 0x114
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51630
 * Status: analysis listing
 */

003397c8 <_ZN4Boat12CreateWheelsEP13Box2DUserInfo>:
  3397c8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3397ca:	465f      	mov	r7, fp
  3397cc:	4656      	mov	r6, sl
  3397ce:	464d      	mov	r5, r9
  3397d0:	4644      	mov	r4, r8
  3397d2:	b4f0      	push	{r4, r5, r6, r7}
  3397d4:	2288      	movs	r2, #136
  3397d6:	5884      	ldr	r4, [r0, r2]
  3397d8:	1c05      	adds	r5, r0, #0
  3397da:	b083      	sub	sp, #12
  3397dc:	6820      	ldr	r0, [r4, #0]
  3397de:	4691      	mov	r9, r2
  3397e0:	2800      	cmp	r0, #0
  3397e2:	d06d      	beq.n	3398c0 <_ZN4Boat12CreateWheelsEP13Box2DUserInfo+0xf8>
  3397e4:	23d8      	movs	r3, #216
  3397e6:	191b      	adds	r3, r3, r4
  3397e8:	469a      	mov	sl, r3
  3397ea:	6803      	ldr	r3, [r0, #0]
  3397ec:	22a0      	movs	r2, #160
  3397ee:	1c26      	adds	r6, r4, #0
  3397f0:	589b      	ldr	r3, [r3, r2]
  3397f2:	4798      	blx	r3
  3397f4:	4a36      	ldr	r2, [pc, #216]	(3398d0 <_ZN4Boat12CreateWheelsEP13Box2DUserInfo+0x108>)
  3397f6:	6843      	ldr	r3, [r0, #4]
  3397f8:	3648      	adds	r6, #72
  3397fa:	61a2      	str	r2, [r4, #24]
  3397fc:	4693      	mov	fp, r2
  3397fe:	4a35      	ldr	r2, [pc, #212]	(3398d4 <_ZN4Boat12CreateWheelsEP13Box2DUserInfo+0x10c>)
  339800:	61e3      	str	r3, [r4, #28]
  339802:	61f3      	str	r3, [r6, #28]
  339804:	4690      	mov	r8, r2
  339806:	6222      	str	r2, [r4, #32]
  339808:	4a33      	ldr	r2, [pc, #204]	(3398d8 <_ZN4Boat12CreateWheelsEP13Box2DUserInfo+0x110>)
  33980a:	4643      	mov	r3, r8
  33980c:	6233      	str	r3, [r6, #32]
  33980e:	61b2      	str	r2, [r6, #24]
  339810:	464b      	mov	r3, r9
  339812:	58ea      	ldr	r2, [r5, r3]
  339814:	2390      	movs	r3, #144
  339816:	1c27      	adds	r7, r4, #0
  339818:	58d0      	ldr	r0, [r2, r3]
  33981a:	22a0      	movs	r2, #160
  33981c:	3790      	adds	r7, #144
  33981e:	6803      	ldr	r3, [r0, #0]
  339820:	589b      	ldr	r3, [r3, r2]
  339822:	4798      	blx	r3
  339824:	4642      	mov	r2, r8
  339826:	623a      	str	r2, [r7, #32]
  339828:	4a2b      	ldr	r2, [pc, #172]	(3398d8 <_ZN4Boat12CreateWheelsEP13Box2DUserInfo+0x110>)
  33982a:	6840      	ldr	r0, [r0, #4]
  33982c:	465b      	mov	r3, fp
  33982e:	61bb      	str	r3, [r7, #24]
  339830:	4653      	mov	r3, sl
  339832:	619a      	str	r2, [r3, #24]
  339834:	4642      	mov	r2, r8
  339836:	621a      	str	r2, [r3, #32]
  339838:	61f8      	str	r0, [r7, #28]
  33983a:	61d8      	str	r0, [r3, #28]
  33983c:	2384      	movs	r3, #132
  33983e:	4681      	mov	r9, r0
  339840:	58e8      	ldr	r0, [r5, r3]
  339842:	f745 eaa6 	blx	27ed90 <_stack+0x1fed90>
  339846:	1c01      	adds	r1, r0, #0
  339848:	20fe      	movs	r0, #254
  33984a:	0580      	lsls	r0, r0, #22
  33984c:	f745 ec32 	blx	27f0b4 <_stack+0x1ff0b4>
  339850:	69f1      	ldr	r1, [r6, #28]
  339852:	4682      	mov	sl, r0
  339854:	69e0      	ldr	r0, [r4, #28]
  339856:	f745 ebc2 	blx	27efdc <_stack+0x1fefdc>
  33985a:	69f9      	ldr	r1, [r7, #28]
  33985c:	f745 ebbe 	blx	27efdc <_stack+0x1fefdc>
  339860:	1c01      	adds	r1, r0, #0
  339862:	4648      	mov	r0, r9
  339864:	f745 ebba 	blx	27efdc <_stack+0x1fefdc>
  339868:	4651      	mov	r1, sl
  33986a:	f745 ec90 	blx	27f18c <_stack+0x1ff18c>
  33986e:	9001      	str	r0, [sp, #4]
  339870:	6a31      	ldr	r1, [r6, #32]
  339872:	6a20      	ldr	r0, [r4, #32]
  339874:	f745 ebb2 	blx	27efdc <_stack+0x1fefdc>
  339878:	6a39      	ldr	r1, [r7, #32]
  33987a:	f745 ebb0 	blx	27efdc <_stack+0x1fefdc>
  33987e:	4641      	mov	r1, r8
  339880:	f745 ebac 	blx	27efdc <_stack+0x1fefdc>
  339884:	4651      	mov	r1, sl
  339886:	f745 ec82 	blx	27f18c <_stack+0x1ff18c>
  33988a:	238e      	movs	r3, #142
  33988c:	009a      	lsls	r2, r3, #2
  33988e:	69b1      	ldr	r1, [r6, #24]
  339890:	4681      	mov	r9, r0
  339892:	69a0      	ldr	r0, [r4, #24]
  339894:	4690      	mov	r8, r2
  339896:	f745 eba2 	blx	27efdc <_stack+0x1fefdc>
  33989a:	69b9      	ldr	r1, [r7, #24]
  33989c:	f745 eb9e 	blx	27efdc <_stack+0x1fefdc>
  3398a0:	4659      	mov	r1, fp
  3398a2:	f745 e800 	blx	27e8a4 <_stack+0x1fe8a4>
  3398a6:	4651      	mov	r1, sl
  3398a8:	f745 ec70 	blx	27f18c <_stack+0x1ff18c>
  3398ac:	4643      	mov	r3, r8
  3398ae:	9a01      	ldr	r2, [sp, #4]
  3398b0:	50e8      	str	r0, [r5, r3]
  3398b2:	238f      	movs	r3, #143
  3398b4:	009b      	lsls	r3, r3, #2
  3398b6:	50ea      	str	r2, [r5, r3]
  3398b8:	2390      	movs	r3, #144
  3398ba:	009b      	lsls	r3, r3, #2
  3398bc:	464a      	mov	r2, r9
  3398be:	50ea      	str	r2, [r5, r3]
  3398c0:	b003      	add	sp, #12
  3398c2:	bc3c      	pop	{r2, r3, r4, r5}
  3398c4:	4690      	mov	r8, r2
  3398c6:	4699      	mov	r9, r3
  3398c8:	46a2      	mov	sl, r4
  3398ca:	46ab      	mov	fp, r5
  3398cc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3398ce:	46c0      	nop			(mov r8, r8)
  3398d0:	42480000 	.word	0x42480000
  3398d4:	41f00000 	.word	0x41f00000
  3398d8:	c2480000 	.word	0xc2480000
