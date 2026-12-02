/* _ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf
 * CollisionHelpers::Segment2D::getClosestPoint(b2Vec2 const&, float&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48723
 * Address: 0x0029c795  Size: 0x132
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionHelpers
 * Source file candidate: CollisionHelpers.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48723
 * Status: analysis listing
 */

0029c794 <_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf>:
  29c794:	b5f0      	push	{r4, r5, r6, r7, lr}
  29c796:	465f      	mov	r7, fp
  29c798:	4656      	mov	r6, sl
  29c79a:	464d      	mov	r5, r9
  29c79c:	4644      	mov	r4, r8
  29c79e:	b4f0      	push	{r4, r5, r6, r7}
  29c7a0:	b083      	sub	sp, #12
  29c7a2:	9301      	str	r3, [sp, #4]
  29c7a4:	4690      	mov	r8, r2
  29c7a6:	684a      	ldr	r2, [r1, #4]
  29c7a8:	1c0c      	adds	r4, r1, #0
  29c7aa:	1c06      	adds	r6, r0, #0
  29c7ac:	68c8      	ldr	r0, [r1, #12]
  29c7ae:	1c11      	adds	r1, r2, #0
  29c7b0:	4693      	mov	fp, r2
  29c7b2:	f7e2 e878 	blx	27e8a4 <_stack+0x1fe8a4>
  29c7b6:	68a1      	ldr	r1, [r4, #8]
  29c7b8:	1c05      	adds	r5, r0, #0
  29c7ba:	6920      	ldr	r0, [r4, #16]
  29c7bc:	f7e2 e872 	blx	27e8a4 <_stack+0x1fe8a4>
  29c7c0:	1c29      	adds	r1, r5, #0
  29c7c2:	1c07      	adds	r7, r0, #0
  29c7c4:	1c28      	adds	r0, r5, #0
  29c7c6:	f7e2 ece2 	blx	27f18c <_stack+0x1ff18c>
  29c7ca:	1c39      	adds	r1, r7, #0
  29c7cc:	4682      	mov	sl, r0
  29c7ce:	1c38      	adds	r0, r7, #0
  29c7d0:	f7e2 ecdc 	blx	27f18c <_stack+0x1ff18c>
  29c7d4:	1c01      	adds	r1, r0, #0
  29c7d6:	4650      	mov	r0, sl
  29c7d8:	f7e2 ec00 	blx	27efdc <_stack+0x1fefdc>
  29c7dc:	4643      	mov	r3, r8
  29c7de:	4681      	mov	r9, r0
  29c7e0:	4659      	mov	r1, fp
  29c7e2:	6818      	ldr	r0, [r3, #0]
  29c7e4:	f7e2 e85e 	blx	27e8a4 <_stack+0x1fe8a4>
  29c7e8:	1c01      	adds	r1, r0, #0
  29c7ea:	1c28      	adds	r0, r5, #0
  29c7ec:	f7e2 ecce 	blx	27f18c <_stack+0x1ff18c>
  29c7f0:	4642      	mov	r2, r8
  29c7f2:	4682      	mov	sl, r0
  29c7f4:	68a1      	ldr	r1, [r4, #8]
  29c7f6:	6850      	ldr	r0, [r2, #4]
  29c7f8:	f7e2 e854 	blx	27e8a4 <_stack+0x1fe8a4>
  29c7fc:	1c01      	adds	r1, r0, #0
  29c7fe:	1c38      	adds	r0, r7, #0
  29c800:	f7e2 ecc4 	blx	27f18c <_stack+0x1ff18c>
  29c804:	1c01      	adds	r1, r0, #0
  29c806:	4650      	mov	r0, sl
  29c808:	f7e2 ebe8 	blx	27efdc <_stack+0x1fefdc>
  29c80c:	2300      	movs	r3, #0
  29c80e:	4682      	mov	sl, r0
  29c810:	1c19      	adds	r1, r3, #0
  29c812:	4648      	mov	r0, r9
  29c814:	4698      	mov	r8, r3
  29c816:	f7e2 e810 	blx	27e838 <_stack+0x1fe838>
  29c81a:	2800      	cmp	r0, #0
  29c81c:	d02e      	beq.n	29c87c <_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf+0xe8>
  29c81e:	4650      	mov	r0, sl
  29c820:	4641      	mov	r1, r8
  29c822:	f7e2 e9de 	blx	27ebe0 <_stack+0x1febe0>
  29c826:	2800      	cmp	r0, #0
  29c828:	d145      	bne.n	29c8b6 <_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf+0x122>
  29c82a:	4648      	mov	r0, r9
  29c82c:	4651      	mov	r1, sl
  29c82e:	f7e2 e9d8 	blx	27ebe0 <_stack+0x1febe0>
  29c832:	2800      	cmp	r0, #0
  29c834:	d12e      	bne.n	29c894 <_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf+0x100>
  29c836:	4650      	mov	r0, sl
  29c838:	4649      	mov	r1, r9
  29c83a:	f7e2 ec3c 	blx	27f0b4 <_stack+0x1ff0b4>
  29c83e:	9b01      	ldr	r3, [sp, #4]
  29c840:	1c29      	adds	r1, r5, #0
  29c842:	4680      	mov	r8, r0
  29c844:	6018      	str	r0, [r3, #0]
  29c846:	f7e2 eca2 	blx	27f18c <_stack+0x1ff18c>
  29c84a:	1c39      	adds	r1, r7, #0
  29c84c:	4682      	mov	sl, r0
  29c84e:	4640      	mov	r0, r8
  29c850:	f7e2 ec9c 	blx	27f18c <_stack+0x1ff18c>
  29c854:	6861      	ldr	r1, [r4, #4]
  29c856:	1c05      	adds	r5, r0, #0
  29c858:	4650      	mov	r0, sl
  29c85a:	f7e2 ebc0 	blx	27efdc <_stack+0x1fefdc>
  29c85e:	68a1      	ldr	r1, [r4, #8]
  29c860:	1c07      	adds	r7, r0, #0
  29c862:	1c28      	adds	r0, r5, #0
  29c864:	f7e2 ebba 	blx	27efdc <_stack+0x1fefdc>
  29c868:	6037      	str	r7, [r6, #0]
  29c86a:	6070      	str	r0, [r6, #4]
  29c86c:	b003      	add	sp, #12
  29c86e:	1c30      	adds	r0, r6, #0
  29c870:	bc3c      	pop	{r2, r3, r4, r5}
  29c872:	4690      	mov	r8, r2
  29c874:	4699      	mov	r9, r3
  29c876:	46a2      	mov	sl, r4
  29c878:	46ab      	mov	fp, r5
  29c87a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29c87c:	4650      	mov	r0, sl
  29c87e:	4641      	mov	r1, r8
  29c880:	f7e1 efda 	blx	27e838 <_stack+0x1fe838>
  29c884:	2800      	cmp	r0, #0
  29c886:	d10e      	bne.n	29c8a6 <_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf+0x112>
  29c888:	4648      	mov	r0, r9
  29c88a:	4651      	mov	r1, sl
  29c88c:	f7e1 efd4 	blx	27e838 <_stack+0x1fe838>
  29c890:	2800      	cmp	r0, #0
  29c892:	d0d0      	beq.n	29c836 <_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf+0xa2>
  29c894:	9a01      	ldr	r2, [sp, #4]
  29c896:	23fe      	movs	r3, #254
  29c898:	059b      	lsls	r3, r3, #22
  29c89a:	6013      	str	r3, [r2, #0]
  29c89c:	68e3      	ldr	r3, [r4, #12]
  29c89e:	6033      	str	r3, [r6, #0]
  29c8a0:	6923      	ldr	r3, [r4, #16]
  29c8a2:	6073      	str	r3, [r6, #4]
  29c8a4:	e7e2      	b.n	29c86c <_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf+0xd8>
  29c8a6:	9b01      	ldr	r3, [sp, #4]
  29c8a8:	4642      	mov	r2, r8
  29c8aa:	601a      	str	r2, [r3, #0]
  29c8ac:	6863      	ldr	r3, [r4, #4]
  29c8ae:	6033      	str	r3, [r6, #0]
  29c8b0:	68a3      	ldr	r3, [r4, #8]
  29c8b2:	6073      	str	r3, [r6, #4]
  29c8b4:	e7da      	b.n	29c86c <_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf+0xd8>
  29c8b6:	9a01      	ldr	r2, [sp, #4]
  29c8b8:	4643      	mov	r3, r8
  29c8ba:	6013      	str	r3, [r2, #0]
  29c8bc:	6863      	ldr	r3, [r4, #4]
  29c8be:	6033      	str	r3, [r6, #0]
  29c8c0:	68a3      	ldr	r3, [r4, #8]
  29c8c2:	6073      	str	r3, [r6, #4]
  29c8c4:	e7d2      	b.n	29c86c <_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf+0xd8>
