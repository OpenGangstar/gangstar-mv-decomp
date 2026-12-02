/* _ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2
 * CollisionHelpers::intersect(CollisionHelpers::Segment2D const&, CollisionHelpers::Segment2D const&, float&, float&, b2Vec2&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64749
 * Address: 0x0029c91d  Size: 0x2c0
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionHelpers
 * Source file candidate: CollisionHelpers.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64749
 * Status: analysis listing
 */

0029c91c <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2>:
  29c91c:	b5f0      	push	{r4, r5, r6, r7, lr}
  29c91e:	465f      	mov	r7, fp
  29c920:	4656      	mov	r6, sl
  29c922:	464d      	mov	r5, r9
  29c924:	4644      	mov	r4, r8
  29c926:	b4f0      	push	{r4, r5, r6, r7}
  29c928:	b08d      	sub	sp, #52
  29c92a:	920a      	str	r2, [sp, #40]
  29c92c:	930b      	str	r3, [sp, #44]
  29c92e:	6842      	ldr	r2, [r0, #4]
  29c930:	68c6      	ldr	r6, [r0, #12]
  29c932:	4680      	mov	r8, r0
  29c934:	468a      	mov	sl, r1
  29c936:	1c30      	adds	r0, r6, #0
  29c938:	1c11      	adds	r1, r2, #0
  29c93a:	4691      	mov	r9, r2
  29c93c:	f7e2 e950 	blx	27ebe0 <_stack+0x1febe0>
  29c940:	9603      	str	r6, [sp, #12]
  29c942:	2800      	cmp	r0, #0
  29c944:	d101      	bne.n	29c94a <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x2e>
  29c946:	464a      	mov	r2, r9
  29c948:	9203      	str	r2, [sp, #12]
  29c94a:	4643      	mov	r3, r8
  29c94c:	691d      	ldr	r5, [r3, #16]
  29c94e:	689a      	ldr	r2, [r3, #8]
  29c950:	1c28      	adds	r0, r5, #0
  29c952:	1c11      	adds	r1, r2, #0
  29c954:	9201      	str	r2, [sp, #4]
  29c956:	f7e2 e944 	blx	27ebe0 <_stack+0x1febe0>
  29c95a:	9507      	str	r5, [sp, #28]
  29c95c:	2800      	cmp	r0, #0
  29c95e:	d101      	bne.n	29c964 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x48>
  29c960:	9b01      	ldr	r3, [sp, #4]
  29c962:	9307      	str	r3, [sp, #28]
  29c964:	1c30      	adds	r0, r6, #0
  29c966:	4649      	mov	r1, r9
  29c968:	f7e1 ef66 	blx	27e838 <_stack+0x1fe838>
  29c96c:	9604      	str	r6, [sp, #16]
  29c96e:	2800      	cmp	r0, #0
  29c970:	d101      	bne.n	29c976 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x5a>
  29c972:	464b      	mov	r3, r9
  29c974:	9304      	str	r3, [sp, #16]
  29c976:	1c28      	adds	r0, r5, #0
  29c978:	9901      	ldr	r1, [sp, #4]
  29c97a:	f7e1 ef5e 	blx	27e838 <_stack+0x1fe838>
  29c97e:	9508      	str	r5, [sp, #32]
  29c980:	2800      	cmp	r0, #0
  29c982:	d101      	bne.n	29c988 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x6c>
  29c984:	9a01      	ldr	r2, [sp, #4]
  29c986:	9208      	str	r2, [sp, #32]
  29c988:	4653      	mov	r3, sl
  29c98a:	685a      	ldr	r2, [r3, #4]
  29c98c:	68dc      	ldr	r4, [r3, #12]
  29c98e:	1c11      	adds	r1, r2, #0
  29c990:	1c20      	adds	r0, r4, #0
  29c992:	4693      	mov	fp, r2
  29c994:	f7e2 e924 	blx	27ebe0 <_stack+0x1febe0>
  29c998:	9405      	str	r4, [sp, #20]
  29c99a:	2800      	cmp	r0, #0
  29c99c:	d101      	bne.n	29c9a2 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x86>
  29c99e:	465a      	mov	r2, fp
  29c9a0:	9205      	str	r2, [sp, #20]
  29c9a2:	4653      	mov	r3, sl
  29c9a4:	689a      	ldr	r2, [r3, #8]
  29c9a6:	691f      	ldr	r7, [r3, #16]
  29c9a8:	1c11      	adds	r1, r2, #0
  29c9aa:	1c38      	adds	r0, r7, #0
  29c9ac:	4692      	mov	sl, r2
  29c9ae:	f7e2 e918 	blx	27ebe0 <_stack+0x1febe0>
  29c9b2:	9709      	str	r7, [sp, #36]
  29c9b4:	2800      	cmp	r0, #0
  29c9b6:	d101      	bne.n	29c9bc <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0xa0>
  29c9b8:	4652      	mov	r2, sl
  29c9ba:	9209      	str	r2, [sp, #36]
  29c9bc:	1c20      	adds	r0, r4, #0
  29c9be:	4659      	mov	r1, fp
  29c9c0:	f7e1 ef3a 	blx	27e838 <_stack+0x1fe838>
  29c9c4:	9402      	str	r4, [sp, #8]
  29c9c6:	2800      	cmp	r0, #0
  29c9c8:	d101      	bne.n	29c9ce <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0xb2>
  29c9ca:	465a      	mov	r2, fp
  29c9cc:	9202      	str	r2, [sp, #8]
  29c9ce:	1c38      	adds	r0, r7, #0
  29c9d0:	4651      	mov	r1, sl
  29c9d2:	f7e1 ef32 	blx	27e838 <_stack+0x1fe838>
  29c9d6:	9706      	str	r7, [sp, #24]
  29c9d8:	2800      	cmp	r0, #0
  29c9da:	d101      	bne.n	29c9e0 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0xc4>
  29c9dc:	4652      	mov	r2, sl
  29c9de:	9206      	str	r2, [sp, #24]
  29c9e0:	9803      	ldr	r0, [sp, #12]
  29c9e2:	9902      	ldr	r1, [sp, #8]
  29c9e4:	f7e1 ef28 	blx	27e838 <_stack+0x1fe838>
  29c9e8:	2800      	cmp	r0, #0
  29c9ea:	d000      	beq.n	29c9ee <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0xd2>
  29c9ec:	e0ec      	b.n	29cbc8 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x2ac>
  29c9ee:	9804      	ldr	r0, [sp, #16]
  29c9f0:	9905      	ldr	r1, [sp, #20]
  29c9f2:	f7e2 e8f6 	blx	27ebe0 <_stack+0x1febe0>
  29c9f6:	2800      	cmp	r0, #0
  29c9f8:	d000      	beq.n	29c9fc <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0xe0>
  29c9fa:	e0e5      	b.n	29cbc8 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x2ac>
  29c9fc:	9807      	ldr	r0, [sp, #28]
  29c9fe:	9906      	ldr	r1, [sp, #24]
  29ca00:	f7e1 ef1a 	blx	27e838 <_stack+0x1fe838>
  29ca04:	2800      	cmp	r0, #0
  29ca06:	d000      	beq.n	29ca0a <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0xee>
  29ca08:	e0de      	b.n	29cbc8 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x2ac>
  29ca0a:	9808      	ldr	r0, [sp, #32]
  29ca0c:	9909      	ldr	r1, [sp, #36]
  29ca0e:	f7e2 e8e8 	blx	27ebe0 <_stack+0x1febe0>
  29ca12:	2800      	cmp	r0, #0
  29ca14:	d000      	beq.n	29ca18 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0xfc>
  29ca16:	e0d7      	b.n	29cbc8 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x2ac>
  29ca18:	1c30      	adds	r0, r6, #0
  29ca1a:	4649      	mov	r1, r9
  29ca1c:	f7e1 ef42 	blx	27e8a4 <_stack+0x1fe8a4>
  29ca20:	9901      	ldr	r1, [sp, #4]
  29ca22:	9002      	str	r0, [sp, #8]
  29ca24:	1c28      	adds	r0, r5, #0
  29ca26:	f7e1 ef3e 	blx	27e8a4 <_stack+0x1fe8a4>
  29ca2a:	4659      	mov	r1, fp
  29ca2c:	9003      	str	r0, [sp, #12]
  29ca2e:	1c20      	adds	r0, r4, #0
  29ca30:	f7e1 ef38 	blx	27e8a4 <_stack+0x1fe8a4>
  29ca34:	4651      	mov	r1, sl
  29ca36:	1c06      	adds	r6, r0, #0
  29ca38:	1c38      	adds	r0, r7, #0
  29ca3a:	f7e1 ef34 	blx	27e8a4 <_stack+0x1fe8a4>
  29ca3e:	1c31      	adds	r1, r6, #0
  29ca40:	1c05      	adds	r5, r0, #0
  29ca42:	9803      	ldr	r0, [sp, #12]
  29ca44:	f7e2 eba2 	blx	27f18c <_stack+0x1ff18c>
  29ca48:	1c29      	adds	r1, r5, #0
  29ca4a:	1c04      	adds	r4, r0, #0
  29ca4c:	9802      	ldr	r0, [sp, #8]
  29ca4e:	f7e2 eb9e 	blx	27f18c <_stack+0x1ff18c>
  29ca52:	1c01      	adds	r1, r0, #0
  29ca54:	1c20      	adds	r0, r4, #0
  29ca56:	f7e1 ef26 	blx	27e8a4 <_stack+0x1fe8a4>
  29ca5a:	1c04      	adds	r4, r0, #0
  29ca5c:	485e      	ldr	r0, [pc, #376]	(29cbd8 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x2bc>)
  29ca5e:	21f2      	movs	r1, #242
  29ca60:	0589      	lsls	r1, r1, #22
  29ca62:	4020      	ands	r0, r4
  29ca64:	f7e2 e8bc 	blx	27ebe0 <_stack+0x1febe0>
  29ca68:	2800      	cmp	r0, #0
  29ca6a:	d000      	beq.n	29ca6e <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x152>
  29ca6c:	e0ac      	b.n	29cbc8 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x2ac>
  29ca6e:	4648      	mov	r0, r9
  29ca70:	4659      	mov	r1, fp
  29ca72:	f7e1 ef18 	blx	27e8a4 <_stack+0x1fe8a4>
  29ca76:	4651      	mov	r1, sl
  29ca78:	4681      	mov	r9, r0
  29ca7a:	9801      	ldr	r0, [sp, #4]
  29ca7c:	f7e1 ef12 	blx	27e8a4 <_stack+0x1fe8a4>
  29ca80:	4649      	mov	r1, r9
  29ca82:	1c07      	adds	r7, r0, #0
  29ca84:	1c28      	adds	r0, r5, #0
  29ca86:	f7e2 eb82 	blx	27f18c <_stack+0x1ff18c>
  29ca8a:	1c39      	adds	r1, r7, #0
  29ca8c:	1c05      	adds	r5, r0, #0
  29ca8e:	1c30      	adds	r0, r6, #0
  29ca90:	f7e2 eb7c 	blx	27f18c <_stack+0x1ff18c>
  29ca94:	1c01      	adds	r1, r0, #0
  29ca96:	1c28      	adds	r0, r5, #0
  29ca98:	f7e1 ef04 	blx	27e8a4 <_stack+0x1fe8a4>
  29ca9c:	4649      	mov	r1, r9
  29ca9e:	1c05      	adds	r5, r0, #0
  29caa0:	9803      	ldr	r0, [sp, #12]
  29caa2:	f7e2 eb74 	blx	27f18c <_stack+0x1ff18c>
  29caa6:	1c39      	adds	r1, r7, #0
  29caa8:	1c06      	adds	r6, r0, #0
  29caaa:	9802      	ldr	r0, [sp, #8]
  29caac:	f7e2 eb6e 	blx	27f18c <_stack+0x1ff18c>
  29cab0:	1c01      	adds	r1, r0, #0
  29cab2:	1c30      	adds	r0, r6, #0
  29cab4:	f7e1 eef6 	blx	27e8a4 <_stack+0x1fe8a4>
  29cab8:	2100      	movs	r1, #0
  29caba:	1c06      	adds	r6, r0, #0
  29cabc:	1c20      	adds	r0, r4, #0
  29cabe:	f7e1 eebc 	blx	27e838 <_stack+0x1fe838>
  29cac2:	2800      	cmp	r0, #0
  29cac4:	d168      	bne.n	29cb98 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x27c>
  29cac6:	1c28      	adds	r0, r5, #0
  29cac8:	2100      	movs	r1, #0
  29caca:	f7e1 eeb6 	blx	27e838 <_stack+0x1fe838>
  29cace:	2800      	cmp	r0, #0
  29cad0:	d17a      	bne.n	29cbc8 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x2ac>
  29cad2:	1c28      	adds	r0, r5, #0
  29cad4:	1c21      	adds	r1, r4, #0
  29cad6:	f7e2 e884 	blx	27ebe0 <_stack+0x1febe0>
  29cada:	2800      	cmp	r0, #0
  29cadc:	d174      	bne.n	29cbc8 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x2ac>
  29cade:	1c30      	adds	r0, r6, #0
  29cae0:	2100      	movs	r1, #0
  29cae2:	f7e1 eeaa 	blx	27e838 <_stack+0x1fe838>
  29cae6:	2800      	cmp	r0, #0
  29cae8:	d16e      	bne.n	29cbc8 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x2ac>
  29caea:	1c30      	adds	r0, r6, #0
  29caec:	1c21      	adds	r1, r4, #0
  29caee:	f7e2 e878 	blx	27ebe0 <_stack+0x1febe0>
  29caf2:	2800      	cmp	r0, #0
  29caf4:	d168      	bne.n	29cbc8 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x2ac>
  29caf6:	20fe      	movs	r0, #254
  29caf8:	1c21      	adds	r1, r4, #0
  29cafa:	0580      	lsls	r0, r0, #22
  29cafc:	f7e2 eada 	blx	27f0b4 <_stack+0x1ff0b4>
  29cb00:	1c04      	adds	r4, r0, #0
  29cb02:	1c21      	adds	r1, r4, #0
  29cb04:	1c28      	adds	r0, r5, #0
  29cb06:	f7e2 eb42 	blx	27f18c <_stack+0x1ff18c>
  29cb0a:	9b0a      	ldr	r3, [sp, #40]
  29cb0c:	1c21      	adds	r1, r4, #0
  29cb0e:	6018      	str	r0, [r3, #0]
  29cb10:	1c30      	adds	r0, r6, #0
  29cb12:	f7e2 eb3c 	blx	27f18c <_stack+0x1ff18c>
  29cb16:	9a0b      	ldr	r2, [sp, #44]
  29cb18:	6010      	str	r0, [r2, #0]
  29cb1a:	9b0a      	ldr	r3, [sp, #40]
  29cb1c:	9902      	ldr	r1, [sp, #8]
  29cb1e:	681c      	ldr	r4, [r3, #0]
  29cb20:	1c20      	adds	r0, r4, #0
  29cb22:	f7e2 eb34 	blx	27f18c <_stack+0x1ff18c>
  29cb26:	9903      	ldr	r1, [sp, #12]
  29cb28:	1c05      	adds	r5, r0, #0
  29cb2a:	1c20      	adds	r0, r4, #0
  29cb2c:	f7e2 eb2e 	blx	27f18c <_stack+0x1ff18c>
  29cb30:	4642      	mov	r2, r8
  29cb32:	6851      	ldr	r1, [r2, #4]
  29cb34:	1c04      	adds	r4, r0, #0
  29cb36:	1c28      	adds	r0, r5, #0
  29cb38:	f7e2 ea50 	blx	27efdc <_stack+0x1fefdc>
  29cb3c:	4643      	mov	r3, r8
  29cb3e:	6899      	ldr	r1, [r3, #8]
  29cb40:	1c05      	adds	r5, r0, #0
  29cb42:	1c20      	adds	r0, r4, #0
  29cb44:	f7e2 ea4a 	blx	27efdc <_stack+0x1fefdc>
  29cb48:	9a16      	ldr	r2, [sp, #88]
  29cb4a:	2100      	movs	r1, #0
  29cb4c:	6050      	str	r0, [r2, #4]
  29cb4e:	6015      	str	r5, [r2, #0]
  29cb50:	9b0a      	ldr	r3, [sp, #40]
  29cb52:	681c      	ldr	r4, [r3, #0]
  29cb54:	1c20      	adds	r0, r4, #0
  29cb56:	f7e2 e844 	blx	27ebe0 <_stack+0x1febe0>
  29cb5a:	2800      	cmp	r0, #0
  29cb5c:	d134      	bne.n	29cbc8 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x2ac>
  29cb5e:	21fe      	movs	r1, #254
  29cb60:	1c20      	adds	r0, r4, #0
  29cb62:	0589      	lsls	r1, r1, #22
  29cb64:	f7e1 ee68 	blx	27e838 <_stack+0x1fe838>
  29cb68:	2800      	cmp	r0, #0
  29cb6a:	d12d      	bne.n	29cbc8 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x2ac>
  29cb6c:	9a0b      	ldr	r2, [sp, #44]
  29cb6e:	2100      	movs	r1, #0
  29cb70:	6814      	ldr	r4, [r2, #0]
  29cb72:	1c20      	adds	r0, r4, #0
  29cb74:	f7e2 e834 	blx	27ebe0 <_stack+0x1febe0>
  29cb78:	2800      	cmp	r0, #0
  29cb7a:	d125      	bne.n	29cbc8 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x2ac>
  29cb7c:	21fe      	movs	r1, #254
  29cb7e:	1c20      	adds	r0, r4, #0
  29cb80:	0589      	lsls	r1, r1, #22
  29cb82:	2500      	movs	r5, #0
  29cb84:	f7e1 ee58 	blx	27e838 <_stack+0x1fe838>
  29cb88:	2800      	cmp	r0, #0
  29cb8a:	d000      	beq.n	29cb8e <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x272>
  29cb8c:	2501      	movs	r5, #1
  29cb8e:	2001      	movs	r0, #1
  29cb90:	4045      	eors	r5, r0
  29cb92:	0628      	lsls	r0, r5, #24
  29cb94:	0e00      	lsrs	r0, r0, #24
  29cb96:	e018      	b.n	29cbca <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x2ae>
  29cb98:	1c28      	adds	r0, r5, #0
  29cb9a:	2100      	movs	r1, #0
  29cb9c:	f7e2 e820 	blx	27ebe0 <_stack+0x1febe0>
  29cba0:	2800      	cmp	r0, #0
  29cba2:	d111      	bne.n	29cbc8 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x2ac>
  29cba4:	1c28      	adds	r0, r5, #0
  29cba6:	1c21      	adds	r1, r4, #0
  29cba8:	f7e1 ee46 	blx	27e838 <_stack+0x1fe838>
  29cbac:	2800      	cmp	r0, #0
  29cbae:	d10b      	bne.n	29cbc8 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x2ac>
  29cbb0:	1c30      	adds	r0, r6, #0
  29cbb2:	2100      	movs	r1, #0
  29cbb4:	f7e2 e814 	blx	27ebe0 <_stack+0x1febe0>
  29cbb8:	2800      	cmp	r0, #0
  29cbba:	d105      	bne.n	29cbc8 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x2ac>
  29cbbc:	1c30      	adds	r0, r6, #0
  29cbbe:	1c21      	adds	r1, r4, #0
  29cbc0:	f7e1 ee3a 	blx	27e838 <_stack+0x1fe838>
  29cbc4:	2800      	cmp	r0, #0
  29cbc6:	d096      	beq.n	29caf6 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x1da>
  29cbc8:	2000      	movs	r0, #0
  29cbca:	b00d      	add	sp, #52
  29cbcc:	bc3c      	pop	{r2, r3, r4, r5}
  29cbce:	4690      	mov	r8, r2
  29cbd0:	4699      	mov	r9, r3
  29cbd2:	46a2      	mov	sl, r4
  29cbd4:	46ab      	mov	fp, r5
  29cbd6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29cbd8:	7fffffff 	.word	0x7fffffff
