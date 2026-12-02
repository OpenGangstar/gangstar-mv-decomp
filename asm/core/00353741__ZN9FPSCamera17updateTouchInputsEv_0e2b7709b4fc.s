/* _ZN9FPSCamera17updateTouchInputsEv
 * FPSCamera::updateTouchInputs()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47779
 * Address: 0x00353741  Size: 0x178
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: FPSCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47779
 * Status: analysis listing
 */

00353740 <_ZN9FPSCamera17updateTouchInputsEv>:
  353740:	b5f0      	push	{r4, r5, r6, r7, lr}
  353742:	4657      	mov	r7, sl
  353744:	464e      	mov	r6, r9
  353746:	4645      	mov	r5, r8
  353748:	b4e0      	push	{r5, r6, r7}
  35374a:	4c59      	ldr	r4, [pc, #356]	(3538b0 <_ZN9FPSCamera17updateTouchInputsEv+0x170>)
  35374c:	b084      	sub	sp, #16
  35374e:	4682      	mov	sl, r0
  353750:	447c      	add	r4, pc
  353752:	f002 fbc3 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  353756:	f001 f917 	bl	354988 <_ZNK11MenuManager15consumedCursorsEv>
  35375a:	2800      	cmp	r0, #0
  35375c:	d005      	beq.n	35376a <_ZN9FPSCamera17updateTouchInputsEv+0x2a>
  35375e:	b004      	add	sp, #16
  353760:	bc1c      	pop	{r2, r3, r4}
  353762:	4690      	mov	r8, r2
  353764:	4699      	mov	r9, r3
  353766:	46a2      	mov	sl, r4
  353768:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35376a:	4b52      	ldr	r3, [pc, #328]	(3538b4 <_ZN9FPSCamera17updateTouchInputsEv+0x174>)
  35376c:	af02      	add	r7, sp, #8
  35376e:	1c38      	adds	r0, r7, #0
  353770:	58e3      	ldr	r3, [r4, r3]
  353772:	466c      	mov	r4, sp
  353774:	681e      	ldr	r6, [r3, #0]
  353776:	6833      	ldr	r3, [r6, #0]
  353778:	1c31      	adds	r1, r6, #0
  35377a:	6d5b      	ldr	r3, [r3, #84]
  35377c:	4798      	blx	r3
  35377e:	9400      	str	r4, [sp, #0]
  353780:	9401      	str	r4, [sp, #4]
  353782:	9d02      	ldr	r5, [sp, #8]
  353784:	e015      	b.n	3537b2 <_ZN9FPSCamera17updateTouchInputsEv+0x72>
  353786:	6833      	ldr	r3, [r6, #0]
  353788:	68a9      	ldr	r1, [r5, #8]
  35378a:	1c30      	adds	r0, r6, #0
  35378c:	6c5b      	ldr	r3, [r3, #68]
  35378e:	4798      	blx	r3
  353790:	6833      	ldr	r3, [r6, #0]
  353792:	68a9      	ldr	r1, [r5, #8]
  353794:	1c30      	adds	r0, r6, #0
  353796:	6c1b      	ldr	r3, [r3, #64]
  353798:	4798      	blx	r3
  35379a:	4680      	mov	r8, r0
  35379c:	200c      	movs	r0, #12
  35379e:	f72d ff83 	bl	2816a8 <_Z11CustomAllocj>
  3537a2:	4641      	mov	r1, r8
  3537a4:	6081      	str	r1, [r0, #8]
  3537a6:	6863      	ldr	r3, [r4, #4]
  3537a8:	6004      	str	r4, [r0, #0]
  3537aa:	6018      	str	r0, [r3, #0]
  3537ac:	682d      	ldr	r5, [r5, #0]
  3537ae:	6043      	str	r3, [r0, #4]
  3537b0:	6060      	str	r0, [r4, #4]
  3537b2:	42bd      	cmp	r5, r7
  3537b4:	d1e7      	bne.n	353786 <_ZN9FPSCamera17updateTouchInputsEv+0x46>
  3537b6:	9900      	ldr	r1, [sp, #0]
  3537b8:	2200      	movs	r2, #0
  3537ba:	1c0d      	adds	r5, r1, #0
  3537bc:	42a1      	cmp	r1, r4
  3537be:	d004      	beq.n	3537ca <_ZN9FPSCamera17updateTouchInputsEv+0x8a>
  3537c0:	1c0b      	adds	r3, r1, #0
  3537c2:	681b      	ldr	r3, [r3, #0]
  3537c4:	3201      	adds	r2, #1
  3537c6:	42a3      	cmp	r3, r4
  3537c8:	d1fb      	bne.n	3537c2 <_ZN9FPSCamera17updateTouchInputsEv+0x82>
  3537ca:	4650      	mov	r0, sl
  3537cc:	6b03      	ldr	r3, [r0, #48]
  3537ce:	4293      	cmp	r3, r2
  3537d0:	d031      	beq.n	353836 <_ZN9FPSCamera17updateTouchInputsEv+0xf6>
  3537d2:	42a1      	cmp	r1, r4
  3537d4:	d062      	beq.n	35389c <_ZN9FPSCamera17updateTouchInputsEv+0x15c>
  3537d6:	2300      	movs	r3, #0
  3537d8:	682d      	ldr	r5, [r5, #0]
  3537da:	3301      	adds	r3, #1
  3537dc:	42a5      	cmp	r5, r4
  3537de:	d1fb      	bne.n	3537d8 <_ZN9FPSCamera17updateTouchInputsEv+0x98>
  3537e0:	4652      	mov	r2, sl
  3537e2:	6313      	str	r3, [r2, #48]
  3537e4:	2b01      	cmp	r3, #1
  3537e6:	d01b      	beq.n	353820 <_ZN9FPSCamera17updateTouchInputsEv+0xe0>
  3537e8:	2b02      	cmp	r3, #2
  3537ea:	d02e      	beq.n	35384a <_ZN9FPSCamera17updateTouchInputsEv+0x10a>
  3537ec:	1c0d      	adds	r5, r1, #0
  3537ee:	1c28      	adds	r0, r5, #0
  3537f0:	42a5      	cmp	r5, r4
  3537f2:	d101      	bne.n	3537f8 <_ZN9FPSCamera17updateTouchInputsEv+0xb8>
  3537f4:	e006      	b.n	353804 <_ZN9FPSCamera17updateTouchInputsEv+0xc4>
  3537f6:	1c30      	adds	r0, r6, #0
  3537f8:	6806      	ldr	r6, [r0, #0]
  3537fa:	2100      	movs	r1, #0
  3537fc:	f72d fddc 	bl	2813b8 <_Z10CustomFreePvi>
  353800:	42a6      	cmp	r6, r4
  353802:	d1f8      	bne.n	3537f6 <_ZN9FPSCamera17updateTouchInputsEv+0xb6>
  353804:	9802      	ldr	r0, [sp, #8]
  353806:	42b8      	cmp	r0, r7
  353808:	d0a9      	beq.n	35375e <_ZN9FPSCamera17updateTouchInputsEv+0x1e>
  35380a:	9400      	str	r4, [sp, #0]
  35380c:	6064      	str	r4, [r4, #4]
  35380e:	e000      	b.n	353812 <_ZN9FPSCamera17updateTouchInputsEv+0xd2>
  353810:	1c20      	adds	r0, r4, #0
  353812:	6804      	ldr	r4, [r0, #0]
  353814:	2100      	movs	r1, #0
  353816:	f72d fdcf 	bl	2813b8 <_Z10CustomFreePvi>
  35381a:	42bc      	cmp	r4, r7
  35381c:	d1f8      	bne.n	353810 <_ZN9FPSCamera17updateTouchInputsEv+0xd0>
  35381e:	e79e      	b.n	35375e <_ZN9FPSCamera17updateTouchInputsEv+0x1e>
  353820:	682b      	ldr	r3, [r5, #0]
  353822:	689b      	ldr	r3, [r3, #8]
  353824:	2006      	movs	r0, #6
  353826:	5e1a      	ldrsh	r2, [r3, r0]
  353828:	2104      	movs	r1, #4
  35382a:	5e5b      	ldrsh	r3, [r3, r1]
  35382c:	4650      	mov	r0, sl
  35382e:	63c2      	str	r2, [r0, #60]
  353830:	6383      	str	r3, [r0, #56]
  353832:	682d      	ldr	r5, [r5, #0]
  353834:	e7db      	b.n	3537ee <_ZN9FPSCamera17updateTouchInputsEv+0xae>
  353836:	2a01      	cmp	r2, #1
  353838:	d034      	beq.n	3538a4 <_ZN9FPSCamera17updateTouchInputsEv+0x164>
  35383a:	2a02      	cmp	r2, #2
  35383c:	d1d7      	bne.n	3537ee <_ZN9FPSCamera17updateTouchInputsEv+0xae>
  35383e:	4650      	mov	r0, sl
  353840:	4669      	mov	r1, sp
  353842:	f7ff fc2f 	bl	3530a4 <_ZN9FPSCamera4zoomERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE>
  353846:	9d00      	ldr	r5, [sp, #0]
  353848:	e7d1      	b.n	3537ee <_ZN9FPSCamera17updateTouchInputsEv+0xae>
  35384a:	682b      	ldr	r3, [r5, #0]
  35384c:	689e      	ldr	r6, [r3, #8]
  35384e:	686b      	ldr	r3, [r5, #4]
  353850:	2106      	movs	r1, #6
  353852:	5e70      	ldrsh	r0, [r6, r1]
  353854:	689b      	ldr	r3, [r3, #8]
  353856:	4698      	mov	r8, r3
  353858:	2206      	movs	r2, #6
  35385a:	5e9b      	ldrsh	r3, [r3, r2]
  35385c:	1ac0      	subs	r0, r0, r3
  35385e:	f72b ea98 	blx	27ed90 <_stack+0x1fed90>
  353862:	4641      	mov	r1, r8
  353864:	4681      	mov	r9, r0
  353866:	2304      	movs	r3, #4
  353868:	5ef0      	ldrsh	r0, [r6, r3]
  35386a:	2204      	movs	r2, #4
  35386c:	5e8b      	ldrsh	r3, [r1, r2]
  35386e:	1ac0      	subs	r0, r0, r3
  353870:	f72b ea8e 	blx	27ed90 <_stack+0x1fed90>
  353874:	1c01      	adds	r1, r0, #0
  353876:	f72b ec8a 	blx	27f18c <_stack+0x1ff18c>
  35387a:	4649      	mov	r1, r9
  35387c:	1c06      	adds	r6, r0, #0
  35387e:	4648      	mov	r0, r9
  353880:	f72b ec84 	blx	27f18c <_stack+0x1ff18c>
  353884:	1c01      	adds	r1, r0, #0
  353886:	1c30      	adds	r0, r6, #0
  353888:	f72b eba8 	blx	27efdc <_stack+0x1fefdc>
  35388c:	f72a ef14 	blx	27e6b8 <_stack+0x1fe6b8>
  353890:	f72b e880 	blx	27e994 <_stack+0x1fe994>
  353894:	4653      	mov	r3, sl
  353896:	6358      	str	r0, [r3, #52]
  353898:	682d      	ldr	r5, [r5, #0]
  35389a:	e7a8      	b.n	3537ee <_ZN9FPSCamera17updateTouchInputsEv+0xae>
  35389c:	2300      	movs	r3, #0
  35389e:	4650      	mov	r0, sl
  3538a0:	6303      	str	r3, [r0, #48]
  3538a2:	e7a3      	b.n	3537ec <_ZN9FPSCamera17updateTouchInputsEv+0xac>
  3538a4:	4650      	mov	r0, sl
  3538a6:	4669      	mov	r1, sp
  3538a8:	f7ff fe5e 	bl	353568 <_ZN9FPSCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE>
  3538ac:	9d00      	ldr	r5, [sp, #0]
  3538ae:	e79e      	b.n	3537ee <_ZN9FPSCamera17updateTouchInputsEv+0xae>
  3538b0:	00320434 	.word	0x00320434
  3538b4:	00000554 	.word	0x00000554
