/* _ZN26CustomSceneNodeAnimatorSet20applyAnimationValuesEj
 * CustomSceneNodeAnimatorSet::applyAnimationValues(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69436
 * Address: 0x002dc879  Size: 0x126
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorSet
 * Source file candidate: CustomSceneNodeAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69436
 * Status: analysis listing
 */

002dc878 <_ZN26CustomSceneNodeAnimatorSet20applyAnimationValuesEj>:
  2dc878:	b5f0      	push	{r4, r5, r6, r7, lr}
  2dc87a:	465f      	mov	r7, fp
  2dc87c:	4656      	mov	r6, sl
  2dc87e:	464d      	mov	r5, r9
  2dc880:	4644      	mov	r4, r8
  2dc882:	b4f0      	push	{r4, r5, r6, r7}
  2dc884:	6e03      	ldr	r3, [r0, #96]
  2dc886:	b08f      	sub	sp, #60
  2dc888:	1c05      	adds	r5, r0, #0
  2dc88a:	1c0c      	adds	r4, r1, #0
  2dc88c:	2b00      	cmp	r3, #0
  2dc88e:	dd66      	ble.n	2dc95e <_ZN26CustomSceneNodeAnimatorSet20applyAnimationValuesEj+0xe6>
  2dc890:	6803      	ldr	r3, [r0, #0]
  2dc892:	6f1b      	ldr	r3, [r3, #112]
  2dc894:	4798      	blx	r3
  2dc896:	2800      	cmp	r0, #0
  2dc898:	d05d      	beq.n	2dc956 <_ZN26CustomSceneNodeAnimatorSet20applyAnimationValuesEj+0xde>
  2dc89a:	1c28      	adds	r0, r5, #0
  2dc89c:	1c21      	adds	r1, r4, #0
  2dc89e:	f1bf ff1d 	bl	49c6dc <_ZN6glitch7collada18ISceneNodeAnimator10updateTimeEj>
  2dc8a2:	682b      	ldr	r3, [r5, #0]
  2dc8a4:	1c28      	adds	r0, r5, #0
  2dc8a6:	6c5b      	ldr	r3, [r3, #68]
  2dc8a8:	4798      	blx	r3
  2dc8aa:	2800      	cmp	r0, #0
  2dc8ac:	d100      	bne.n	2dc8b0 <_ZN26CustomSceneNodeAnimatorSet20applyAnimationValuesEj+0x38>
  2dc8ae:	e070      	b.n	2dc992 <_ZN26CustomSceneNodeAnimatorSet20applyAnimationValuesEj+0x11a>
  2dc8b0:	6840      	ldr	r0, [r0, #4]
  2dc8b2:	9004      	str	r0, [sp, #16]
  2dc8b4:	68eb      	ldr	r3, [r5, #12]
  2dc8b6:	6d29      	ldr	r1, [r5, #80]
  2dc8b8:	6a68      	ldr	r0, [r5, #36]
  2dc8ba:	3b01      	subs	r3, #1
  2dc8bc:	1c1a      	adds	r2, r3, #0
  2dc8be:	1e53      	subs	r3, r2, #1
  2dc8c0:	419a      	sbcs	r2, r3
  2dc8c2:	9205      	str	r2, [sp, #20]
  2dc8c4:	f1bc f952 	bl	498b6c <_ZN6glitch7collada13CAnimationSet11getDatabaseEi>
  2dc8c8:	466b      	mov	r3, sp
  2dc8ca:	331c      	adds	r3, #28
  2dc8cc:	9303      	str	r3, [sp, #12]
  2dc8ce:	6803      	ldr	r3, [r0, #0]
  2dc8d0:	1c28      	adds	r0, r5, #0
  2dc8d2:	6a5b      	ldr	r3, [r3, #36]
  2dc8d4:	6a1b      	ldr	r3, [r3, #32]
  2dc8d6:	695b      	ldr	r3, [r3, #20]
  2dc8d8:	1e5a      	subs	r2, r3, #1
  2dc8da:	4193      	sbcs	r3, r2
  2dc8dc:	9a03      	ldr	r2, [sp, #12]
  2dc8de:	7353      	strb	r3, [r2, #13]
  2dc8e0:	682b      	ldr	r3, [r5, #0]
  2dc8e2:	6f1b      	ldr	r3, [r3, #112]
  2dc8e4:	4798      	blx	r3
  2dc8e6:	4682      	mov	sl, r0
  2dc8e8:	2800      	cmp	r0, #0
  2dc8ea:	d02d      	beq.n	2dc948 <_ZN26CustomSceneNodeAnimatorSet20applyAnimationValuesEj+0xd0>
  2dc8ec:	2358      	movs	r3, #88
  2dc8ee:	195b      	adds	r3, r3, r5
  2dc8f0:	aa0b      	add	r2, sp, #44
  2dc8f2:	4699      	mov	r9, r3
  2dc8f4:	2400      	movs	r4, #0
  2dc8f6:	4693      	mov	fp, r2
  2dc8f8:	4648      	mov	r0, r9
  2dc8fa:	1c21      	adds	r1, r4, #0
  2dc8fc:	f7ff fb5a 	bl	2dbfb4 <_ZNK29CustomSceneNodeAnimatorFilter10isFilteredEi>
  2dc900:	2800      	cmp	r0, #0
  2dc902:	d11e      	bne.n	2dc942 <_ZN26CustomSceneNodeAnimatorSet20applyAnimationValuesEj+0xca>
  2dc904:	6aab      	ldr	r3, [r5, #40]
  2dc906:	00a7      	lsls	r7, r4, #2
  2dc908:	59db      	ldr	r3, [r3, r7]
  2dc90a:	4698      	mov	r8, r3
  2dc90c:	2b00      	cmp	r3, #0
  2dc90e:	d018      	beq.n	2dc942 <_ZN26CustomSceneNodeAnimatorSet20applyAnimationValuesEj+0xca>
  2dc910:	6ce9      	ldr	r1, [r5, #76]
  2dc912:	6a68      	ldr	r0, [r5, #36]
  2dc914:	1861      	adds	r1, r4, r1
  2dc916:	f1bc f92d 	bl	498b74 <_ZNK6glitch7collada13CAnimationSet10getBindingEi>
  2dc91a:	6843      	ldr	r3, [r0, #4]
  2dc91c:	1c06      	adds	r6, r0, #0
  2dc91e:	2b00      	cmp	r3, #0
  2dc920:	d00c      	beq.n	2dc93c <_ZN26CustomSceneNodeAnimatorSet20applyAnimationValuesEj+0xc4>
  2dc922:	6a68      	ldr	r0, [r5, #36]
  2dc924:	1c21      	adds	r1, r4, #0
  2dc926:	6803      	ldr	r3, [r0, #0]
  2dc928:	6a5b      	ldr	r3, [r3, #36]
  2dc92a:	4798      	blx	r3
  2dc92c:	6802      	ldr	r2, [r0, #0]
  2dc92e:	6b6b      	ldr	r3, [r5, #52]
  2dc930:	6871      	ldr	r1, [r6, #4]
  2dc932:	6f12      	ldr	r2, [r2, #112]
  2dc934:	59db      	ldr	r3, [r3, r7]
  2dc936:	4694      	mov	ip, r2
  2dc938:	4642      	mov	r2, r8
  2dc93a:	47e0      	blx	ip
  2dc93c:	6833      	ldr	r3, [r6, #0]
  2dc93e:	2b02      	cmp	r3, #2
  2dc940:	d010      	beq.n	2dc964 <_ZN26CustomSceneNodeAnimatorSet20applyAnimationValuesEj+0xec>
  2dc942:	3401      	adds	r4, #1
  2dc944:	45a2      	cmp	sl, r4
  2dc946:	d8d7      	bhi.n	2dc8f8 <_ZN26CustomSceneNodeAnimatorSet20applyAnimationValuesEj+0x80>
  2dc948:	b00f      	add	sp, #60
  2dc94a:	bc3c      	pop	{r2, r3, r4, r5}
  2dc94c:	4690      	mov	r8, r2
  2dc94e:	4699      	mov	r9, r3
  2dc950:	46a2      	mov	sl, r4
  2dc952:	46ab      	mov	fp, r5
  2dc954:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2dc956:	69ab      	ldr	r3, [r5, #24]
  2dc958:	2b00      	cmp	r3, #0
  2dc95a:	d19e      	bne.n	2dc89a <_ZN26CustomSceneNodeAnimatorSet20applyAnimationValuesEj+0x22>
  2dc95c:	e7f4      	b.n	2dc948 <_ZN26CustomSceneNodeAnimatorSet20applyAnimationValuesEj+0xd0>
  2dc95e:	f1bc fb07 	bl	498f70 <_ZN6glitch7collada21CSceneNodeAnimatorSet20applyAnimationValuesEj>
  2dc962:	e7f1      	b.n	2dc948 <_ZN26CustomSceneNodeAnimatorSet20applyAnimationValuesEj+0xd0>
  2dc964:	9904      	ldr	r1, [sp, #16]
  2dc966:	1c28      	adds	r0, r5, #0
  2dc968:	68b6      	ldr	r6, [r6, #8]
  2dc96a:	f1bc fac7 	bl	498efc <_ZN6glitch7collada21CSceneNodeAnimatorSet16getAnimationDataEi>
  2dc96e:	9a03      	ldr	r2, [sp, #12]
  2dc970:	465b      	mov	r3, fp
  2dc972:	601e      	str	r6, [r3, #0]
  2dc974:	6058      	str	r0, [r3, #4]
  2dc976:	609a      	str	r2, [r3, #8]
  2dc978:	6c2a      	ldr	r2, [r5, #64]
  2dc97a:	6b6b      	ldr	r3, [r5, #52]
  2dc97c:	4658      	mov	r0, fp
  2dc97e:	9904      	ldr	r1, [sp, #16]
  2dc980:	59db      	ldr	r3, [r3, r7]
  2dc982:	19d7      	adds	r7, r2, r7
  2dc984:	9a05      	ldr	r2, [sp, #20]
  2dc986:	9700      	str	r7, [sp, #0]
  2dc988:	9201      	str	r2, [sp, #4]
  2dc98a:	4642      	mov	r2, r8
  2dc98c:	f1c0 fe2c 	bl	49d5e8 <_ZNK6glitch7collada18SAnimationAccessor10applyValueEiPvPNS0_15animation_track15CApplicatorInfoERib>
  2dc990:	e7d7      	b.n	2dc942 <_ZN26CustomSceneNodeAnimatorSet20applyAnimationValuesEj+0xca>
  2dc992:	1c20      	adds	r0, r4, #0
  2dc994:	6969      	ldr	r1, [r5, #20]
  2dc996:	f7a2 eada 	blx	27ef4c <_stack+0x1fef4c>
  2dc99a:	9104      	str	r1, [sp, #16]
  2dc99c:	e78a      	b.n	2dc8b4 <_ZN26CustomSceneNodeAnimatorSet20applyAnimationValuesEj+0x3c>
