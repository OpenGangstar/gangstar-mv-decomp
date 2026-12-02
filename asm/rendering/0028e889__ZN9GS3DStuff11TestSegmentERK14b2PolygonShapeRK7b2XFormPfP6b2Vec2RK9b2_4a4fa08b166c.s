/* _ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK7b2XFormPfP6b2Vec2RK9b2Segmentf
 * GS3DStuff::TestSegment(b2PolygonShape const&, b2XForm const&, float*, b2Vec2*, b2Segment const&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67550
 * Address: 0x0028e889  Size: 0x236
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67550
 * Status: analysis listing
 */

0028e888 <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK7b2XFormPfP6b2Vec2RK9b2Segmentf>:
  28e888:	b5f0      	push	{r4, r5, r6, r7, lr}
  28e88a:	465f      	mov	r7, fp
  28e88c:	4656      	mov	r6, sl
  28e88e:	464d      	mov	r5, r9
  28e890:	4644      	mov	r4, r8
  28e892:	b4f0      	push	{r4, r5, r6, r7}
  28e894:	b08d      	sub	sp, #52
  28e896:	9107      	str	r1, [sp, #28]
  28e898:	930a      	str	r3, [sp, #40]
  28e89a:	9009      	str	r0, [sp, #36]
  28e89c:	920b      	str	r2, [sp, #44]
  28e89e:	680a      	ldr	r2, [r1, #0]
  28e8a0:	9c16      	ldr	r4, [sp, #88]
  28e8a2:	1c11      	adds	r1, r2, #0
  28e8a4:	6820      	ldr	r0, [r4, #0]
  28e8a6:	4690      	mov	r8, r2
  28e8a8:	f7ef effc 	blx	27e8a4 <_stack+0x1fe8a4>
  28e8ac:	9b07      	ldr	r3, [sp, #28]
  28e8ae:	1c05      	adds	r5, r0, #0
  28e8b0:	6860      	ldr	r0, [r4, #4]
  28e8b2:	685b      	ldr	r3, [r3, #4]
  28e8b4:	1c19      	adds	r1, r3, #0
  28e8b6:	469a      	mov	sl, r3
  28e8b8:	f7ef eff4 	blx	27e8a4 <_stack+0x1fe8a4>
  28e8bc:	9a07      	ldr	r2, [sp, #28]
  28e8be:	9b07      	ldr	r3, [sp, #28]
  28e8c0:	1c06      	adds	r6, r0, #0
  28e8c2:	6892      	ldr	r2, [r2, #8]
  28e8c4:	68db      	ldr	r3, [r3, #12]
  28e8c6:	1c28      	adds	r0, r5, #0
  28e8c8:	1c11      	adds	r1, r2, #0
  28e8ca:	469b      	mov	fp, r3
  28e8cc:	4691      	mov	r9, r2
  28e8ce:	f7f0 ec5e 	blx	27f18c <_stack+0x1ff18c>
  28e8d2:	4659      	mov	r1, fp
  28e8d4:	1c07      	adds	r7, r0, #0
  28e8d6:	1c30      	adds	r0, r6, #0
  28e8d8:	f7f0 ec58 	blx	27f18c <_stack+0x1ff18c>
  28e8dc:	1c01      	adds	r1, r0, #0
  28e8de:	1c38      	adds	r0, r7, #0
  28e8e0:	f7f0 eb7c 	blx	27efdc <_stack+0x1fefdc>
  28e8e4:	9a07      	ldr	r2, [sp, #28]
  28e8e6:	9003      	str	r0, [sp, #12]
  28e8e8:	1c28      	adds	r0, r5, #0
  28e8ea:	6917      	ldr	r7, [r2, #16]
  28e8ec:	6953      	ldr	r3, [r2, #20]
  28e8ee:	1c39      	adds	r1, r7, #0
  28e8f0:	9301      	str	r3, [sp, #4]
  28e8f2:	f7f0 ec4c 	blx	27f18c <_stack+0x1ff18c>
  28e8f6:	9901      	ldr	r1, [sp, #4]
  28e8f8:	1c05      	adds	r5, r0, #0
  28e8fa:	1c30      	adds	r0, r6, #0
  28e8fc:	f7f0 ec46 	blx	27f18c <_stack+0x1ff18c>
  28e900:	1c01      	adds	r1, r0, #0
  28e902:	1c28      	adds	r0, r5, #0
  28e904:	f7f0 eb6a 	blx	27efdc <_stack+0x1fefdc>
  28e908:	9004      	str	r0, [sp, #16]
  28e90a:	68a0      	ldr	r0, [r4, #8]
  28e90c:	4641      	mov	r1, r8
  28e90e:	f7ef efca 	blx	27e8a4 <_stack+0x1fe8a4>
  28e912:	4651      	mov	r1, sl
  28e914:	1c05      	adds	r5, r0, #0
  28e916:	68e0      	ldr	r0, [r4, #12]
  28e918:	f7ef efc4 	blx	27e8a4 <_stack+0x1fe8a4>
  28e91c:	1c29      	adds	r1, r5, #0
  28e91e:	1c04      	adds	r4, r0, #0
  28e920:	4648      	mov	r0, r9
  28e922:	f7f0 ec34 	blx	27f18c <_stack+0x1ff18c>
  28e926:	1c21      	adds	r1, r4, #0
  28e928:	1c06      	adds	r6, r0, #0
  28e92a:	4658      	mov	r0, fp
  28e92c:	f7f0 ec2e 	blx	27f18c <_stack+0x1ff18c>
  28e930:	1c01      	adds	r1, r0, #0
  28e932:	1c30      	adds	r0, r6, #0
  28e934:	f7f0 eb52 	blx	27efdc <_stack+0x1fefdc>
  28e938:	1c29      	adds	r1, r5, #0
  28e93a:	1c06      	adds	r6, r0, #0
  28e93c:	1c38      	adds	r0, r7, #0
  28e93e:	f7f0 ec26 	blx	27f18c <_stack+0x1ff18c>
  28e942:	1c21      	adds	r1, r4, #0
  28e944:	1c05      	adds	r5, r0, #0
  28e946:	9801      	ldr	r0, [sp, #4]
  28e948:	f7f0 ec20 	blx	27f18c <_stack+0x1ff18c>
  28e94c:	1c01      	adds	r1, r0, #0
  28e94e:	1c28      	adds	r0, r5, #0
  28e950:	f7f0 eb44 	blx	27efdc <_stack+0x1fefdc>
  28e954:	9903      	ldr	r1, [sp, #12]
  28e956:	1c04      	adds	r4, r0, #0
  28e958:	1c30      	adds	r0, r6, #0
  28e95a:	f7ef efa4 	blx	27e8a4 <_stack+0x1fe8a4>
  28e95e:	9005      	str	r0, [sp, #20]
  28e960:	1c20      	adds	r0, r4, #0
  28e962:	9904      	ldr	r1, [sp, #16]
  28e964:	f7ef ef9e 	blx	27e8a4 <_stack+0x1fe8a4>
  28e968:	9a09      	ldr	r2, [sp, #36]
  28e96a:	9006      	str	r0, [sp, #24]
  28e96c:	23b8      	movs	r3, #184
  28e96e:	58d3      	ldr	r3, [r2, r3]
  28e970:	9302      	str	r3, [sp, #8]
  28e972:	2b00      	cmp	r3, #0
  28e974:	dd69      	ble.n	28ea4a <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK7b2XFormPfP6b2Vec2RK9b2Segmentf+0x1c2>
  28e976:	9b17      	ldr	r3, [sp, #92]
  28e978:	9c09      	ldr	r4, [sp, #36]
  28e97a:	2201      	movs	r2, #1
  28e97c:	469b      	mov	fp, r3
  28e97e:	4252      	negs	r2, r2
  28e980:	2300      	movs	r3, #0
  28e982:	3458      	adds	r4, #88
  28e984:	2600      	movs	r6, #0
  28e986:	9208      	str	r2, [sp, #32]
  28e988:	4699      	mov	r9, r3
  28e98a:	e019      	b.n	28e9c0 <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK7b2XFormPfP6b2Vec2RK9b2Segmentf+0x138>
  28e98c:	1c29      	adds	r1, r5, #0
  28e98e:	4648      	mov	r0, r9
  28e990:	f7f0 ebfc 	blx	27f18c <_stack+0x1ff18c>
  28e994:	1c39      	adds	r1, r7, #0
  28e996:	f7ef ef50 	blx	27e838 <_stack+0x1fe838>
  28e99a:	2800      	cmp	r0, #0
  28e99c:	d03b      	beq.n	28ea16 <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK7b2XFormPfP6b2Vec2RK9b2Segmentf+0x18e>
  28e99e:	1c38      	adds	r0, r7, #0
  28e9a0:	1c29      	adds	r1, r5, #0
  28e9a2:	f7f0 eb88 	blx	27f0b4 <_stack+0x1ff0b4>
  28e9a6:	9608      	str	r6, [sp, #32]
  28e9a8:	4681      	mov	r9, r0
  28e9aa:	4658      	mov	r0, fp
  28e9ac:	4649      	mov	r1, r9
  28e9ae:	f7f0 e918 	blx	27ebe0 <_stack+0x1febe0>
  28e9b2:	2800      	cmp	r0, #0
  28e9b4:	d149      	bne.n	28ea4a <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK7b2XFormPfP6b2Vec2RK9b2Segmentf+0x1c2>
  28e9b6:	9a02      	ldr	r2, [sp, #8]
  28e9b8:	3601      	adds	r6, #1
  28e9ba:	3408      	adds	r4, #8
  28e9bc:	4296      	cmp	r6, r2
  28e9be:	da4e      	bge.n	28ea5e <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK7b2XFormPfP6b2Vec2RK9b2Segmentf+0x1d6>
  28e9c0:	6a22      	ldr	r2, [r4, #32]
  28e9c2:	6a63      	ldr	r3, [r4, #36]
  28e9c4:	9903      	ldr	r1, [sp, #12]
  28e9c6:	4690      	mov	r8, r2
  28e9c8:	6820      	ldr	r0, [r4, #0]
  28e9ca:	469a      	mov	sl, r3
  28e9cc:	f7ef ef6a 	blx	27e8a4 <_stack+0x1fe8a4>
  28e9d0:	4641      	mov	r1, r8
  28e9d2:	f7f0 ebdc 	blx	27f18c <_stack+0x1ff18c>
  28e9d6:	9904      	ldr	r1, [sp, #16]
  28e9d8:	1c05      	adds	r5, r0, #0
  28e9da:	6860      	ldr	r0, [r4, #4]
  28e9dc:	f7ef ef62 	blx	27e8a4 <_stack+0x1fe8a4>
  28e9e0:	4651      	mov	r1, sl
  28e9e2:	f7f0 ebd4 	blx	27f18c <_stack+0x1ff18c>
  28e9e6:	1c01      	adds	r1, r0, #0
  28e9e8:	1c28      	adds	r0, r5, #0
  28e9ea:	f7f0 eaf8 	blx	27efdc <_stack+0x1fefdc>
  28e9ee:	4641      	mov	r1, r8
  28e9f0:	1c07      	adds	r7, r0, #0
  28e9f2:	9805      	ldr	r0, [sp, #20]
  28e9f4:	f7f0 ebca 	blx	27f18c <_stack+0x1ff18c>
  28e9f8:	4651      	mov	r1, sl
  28e9fa:	1c05      	adds	r5, r0, #0
  28e9fc:	9806      	ldr	r0, [sp, #24]
  28e9fe:	f7f0 ebc6 	blx	27f18c <_stack+0x1ff18c>
  28ea02:	1c01      	adds	r1, r0, #0
  28ea04:	1c28      	adds	r0, r5, #0
  28ea06:	f7f0 eaea 	blx	27efdc <_stack+0x1fefdc>
  28ea0a:	2100      	movs	r1, #0
  28ea0c:	1c05      	adds	r5, r0, #0
  28ea0e:	f7f0 e8e8 	blx	27ebe0 <_stack+0x1febe0>
  28ea12:	2800      	cmp	r0, #0
  28ea14:	d1ba      	bne.n	28e98c <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK7b2XFormPfP6b2Vec2RK9b2Segmentf+0x104>
  28ea16:	1c28      	adds	r0, r5, #0
  28ea18:	2100      	movs	r1, #0
  28ea1a:	f7ef ef0e 	blx	27e838 <_stack+0x1fe838>
  28ea1e:	2800      	cmp	r0, #0
  28ea20:	d0c3      	beq.n	28e9aa <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK7b2XFormPfP6b2Vec2RK9b2Segmentf+0x122>
  28ea22:	1c29      	adds	r1, r5, #0
  28ea24:	4658      	mov	r0, fp
  28ea26:	f7f0 ebb2 	blx	27f18c <_stack+0x1ff18c>
  28ea2a:	1c39      	adds	r1, r7, #0
  28ea2c:	f7ef ef04 	blx	27e838 <_stack+0x1fe838>
  28ea30:	2800      	cmp	r0, #0
  28ea32:	d0ba      	beq.n	28e9aa <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK7b2XFormPfP6b2Vec2RK9b2Segmentf+0x122>
  28ea34:	1c29      	adds	r1, r5, #0
  28ea36:	1c38      	adds	r0, r7, #0
  28ea38:	f7f0 eb3c 	blx	27f0b4 <_stack+0x1ff0b4>
  28ea3c:	4683      	mov	fp, r0
  28ea3e:	4658      	mov	r0, fp
  28ea40:	4649      	mov	r1, r9
  28ea42:	f7f0 e8ce 	blx	27ebe0 <_stack+0x1febe0>
  28ea46:	2800      	cmp	r0, #0
  28ea48:	d0b5      	beq.n	28e9b6 <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK7b2XFormPfP6b2Vec2RK9b2Segmentf+0x12e>
  28ea4a:	2401      	movs	r4, #1
  28ea4c:	4264      	negs	r4, r4
  28ea4e:	b00d      	add	sp, #52
  28ea50:	1c20      	adds	r0, r4, #0
  28ea52:	bc3c      	pop	{r2, r3, r4, r5}
  28ea54:	4690      	mov	r8, r2
  28ea56:	4699      	mov	r9, r3
  28ea58:	46a2      	mov	sl, r4
  28ea5a:	46ab      	mov	fp, r5
  28ea5c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  28ea5e:	9c08      	ldr	r4, [sp, #32]
  28ea60:	1c63      	adds	r3, r4, #1
  28ea62:	d0f4      	beq.n	28ea4e <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK7b2XFormPfP6b2Vec2RK9b2Segmentf+0x1c6>
  28ea64:	9a0b      	ldr	r2, [sp, #44]
  28ea66:	464b      	mov	r3, r9
  28ea68:	6013      	str	r3, [r2, #0]
  28ea6a:	9a09      	ldr	r2, [sp, #36]
  28ea6c:	1c23      	adds	r3, r4, #0
  28ea6e:	330f      	adds	r3, #15
  28ea70:	00db      	lsls	r3, r3, #3
  28ea72:	589d      	ldr	r5, [r3, r2]
  28ea74:	18d3      	adds	r3, r2, r3
  28ea76:	685e      	ldr	r6, [r3, #4]
  28ea78:	9b07      	ldr	r3, [sp, #28]
  28ea7a:	1c28      	adds	r0, r5, #0
  28ea7c:	6899      	ldr	r1, [r3, #8]
  28ea7e:	f7f0 eb86 	blx	27f18c <_stack+0x1ff18c>
  28ea82:	9a07      	ldr	r2, [sp, #28]
  28ea84:	1c07      	adds	r7, r0, #0
  28ea86:	1c30      	adds	r0, r6, #0
  28ea88:	6911      	ldr	r1, [r2, #16]
  28ea8a:	f7f0 eb80 	blx	27f18c <_stack+0x1ff18c>
  28ea8e:	1c01      	adds	r1, r0, #0
  28ea90:	1c38      	adds	r0, r7, #0
  28ea92:	f7f0 eaa4 	blx	27efdc <_stack+0x1fefdc>
  28ea96:	9b07      	ldr	r3, [sp, #28]
  28ea98:	1c07      	adds	r7, r0, #0
  28ea9a:	1c28      	adds	r0, r5, #0
  28ea9c:	68d9      	ldr	r1, [r3, #12]
  28ea9e:	f7f0 eb76 	blx	27f18c <_stack+0x1ff18c>
  28eaa2:	9a07      	ldr	r2, [sp, #28]
  28eaa4:	1c05      	adds	r5, r0, #0
  28eaa6:	1c30      	adds	r0, r6, #0
  28eaa8:	6951      	ldr	r1, [r2, #20]
  28eaaa:	f7f0 eb70 	blx	27f18c <_stack+0x1ff18c>
  28eaae:	1c01      	adds	r1, r0, #0
  28eab0:	1c28      	adds	r0, r5, #0
  28eab2:	f7f0 ea94 	blx	27efdc <_stack+0x1fefdc>
  28eab6:	9b0a      	ldr	r3, [sp, #40]
  28eab8:	6058      	str	r0, [r3, #4]
  28eaba:	601f      	str	r7, [r3, #0]
  28eabc:	e7c7      	b.n	28ea4e <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK7b2XFormPfP6b2Vec2RK9b2Segmentf+0x1c6>
