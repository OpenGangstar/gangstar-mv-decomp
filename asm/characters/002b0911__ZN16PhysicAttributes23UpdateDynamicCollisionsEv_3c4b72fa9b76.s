/* _ZN16PhysicAttributes23UpdateDynamicCollisionsEv
 * PhysicAttributes::UpdateDynamicCollisions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48822
 * Address: 0x002b0911  Size: 0x1a0
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48822
 * Status: analysis listing
 */

002b0910 <_ZN16PhysicAttributes23UpdateDynamicCollisionsEv>:
  2b0910:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b0912:	465f      	mov	r7, fp
  2b0914:	4656      	mov	r6, sl
  2b0916:	464d      	mov	r5, r9
  2b0918:	4644      	mov	r4, r8
  2b091a:	b4f0      	push	{r4, r5, r6, r7}
  2b091c:	495e      	ldr	r1, [pc, #376]	(2b0a98 <_ZN16PhysicAttributes23UpdateDynamicCollisionsEv+0x188>)
  2b091e:	6a42      	ldr	r2, [r0, #36]
  2b0920:	6a03      	ldr	r3, [r0, #32]
  2b0922:	468a      	mov	sl, r1
  2b0924:	44fa      	add	sl, pc
  2b0926:	1ad1      	subs	r1, r2, r3
  2b0928:	1089      	asrs	r1, r1, #2
  2b092a:	b083      	sub	sp, #12
  2b092c:	1c06      	adds	r6, r0, #0
  2b092e:	2900      	cmp	r1, #0
  2b0930:	d025      	beq.n	2b097e <_ZN16PhysicAttributes23UpdateDynamicCollisionsEv+0x6e>
  2b0932:	4a5a      	ldr	r2, [pc, #360]	(2b0a9c <_ZN16PhysicAttributes23UpdateDynamicCollisionsEv+0x18c>)
  2b0934:	2400      	movs	r4, #0
  2b0936:	2090      	movs	r0, #144
  2b0938:	2100      	movs	r1, #0
  2b093a:	4691      	mov	r9, r2
  2b093c:	4680      	mov	r8, r0
  2b093e:	46a3      	mov	fp, r4
  2b0940:	1c25      	adds	r5, r4, #0
  2b0942:	0089      	lsls	r1, r1, #2
  2b0944:	58cf      	ldr	r7, [r1, r3]
  2b0946:	4641      	mov	r1, r8
  2b0948:	587c      	ldr	r4, [r7, r1]
  2b094a:	2c00      	cmp	r4, #0
  2b094c:	d008      	beq.n	2b0960 <_ZN16PhysicAttributes23UpdateDynamicCollisionsEv+0x50>
  2b094e:	1c20      	adds	r0, r4, #0
  2b0950:	f7dd ff20 	bl	28e794 <_ZN13Box2DUserInfoD1Ev>
  2b0954:	1c20      	adds	r0, r4, #0
  2b0956:	f7de fe2f 	bl	28f5b8 <_ZN13Box2DUserInfo4FreeEPv>
  2b095a:	465b      	mov	r3, fp
  2b095c:	4642      	mov	r2, r8
  2b095e:	50bb      	str	r3, [r7, r2]
  2b0960:	4650      	mov	r0, sl
  2b0962:	4448      	add	r0, r9
  2b0964:	6803      	ldr	r3, [r0, #0]
  2b0966:	1c39      	adds	r1, r7, #0
  2b0968:	3501      	adds	r5, #1
  2b096a:	6818      	ldr	r0, [r3, #0]
  2b096c:	f2bc f8f8 	bl	56cb60 <_ZN7b2World11DestroyBodyEP6b2Body>
  2b0970:	6a72      	ldr	r2, [r6, #36]
  2b0972:	6a33      	ldr	r3, [r6, #32]
  2b0974:	1c29      	adds	r1, r5, #0
  2b0976:	1ad0      	subs	r0, r2, r3
  2b0978:	1080      	asrs	r0, r0, #2
  2b097a:	4285      	cmp	r5, r0
  2b097c:	d3e1      	bcc.n	2b0942 <_ZN16PhysicAttributes23UpdateDynamicCollisionsEv+0x32>
  2b097e:	429a      	cmp	r2, r3
  2b0980:	d000      	beq.n	2b0984 <_ZN16PhysicAttributes23UpdateDynamicCollisionsEv+0x74>
  2b0982:	6273      	str	r3, [r6, #36]
  2b0984:	4a46      	ldr	r2, [pc, #280]	(2b0aa0 <_ZN16PhysicAttributes23UpdateDynamicCollisionsEv+0x190>)
  2b0986:	6b31      	ldr	r1, [r6, #48]
  2b0988:	4653      	mov	r3, sl
  2b098a:	589c      	ldr	r4, [r3, r2]
  2b098c:	4688      	mov	r8, r1
  2b098e:	8809      	ldrh	r1, [r1, #0]
  2b0990:	6823      	ldr	r3, [r4, #0]
  2b0992:	9201      	str	r2, [sp, #4]
  2b0994:	4640      	mov	r0, r8
  2b0996:	8842      	ldrh	r2, [r0, #2]
  2b0998:	0089      	lsls	r1, r1, #2
  2b099a:	58cb      	ldr	r3, [r1, r3]
  2b099c:	0052      	lsls	r2, r2, #1
  2b099e:	1c30      	adds	r0, r6, #0
  2b09a0:	5ad1      	ldrh	r1, [r2, r3]
  2b09a2:	f7ff fe89 	bl	2b06b8 <_ZN16PhysicAttributes25AddDynamicCollisionShapesEt>
  2b09a6:	4642      	mov	r2, r8
  2b09a8:	8811      	ldrh	r1, [r2, #0]
  2b09aa:	6823      	ldr	r3, [r4, #0]
  2b09ac:	8852      	ldrh	r2, [r2, #2]
  2b09ae:	0089      	lsls	r1, r1, #2
  2b09b0:	58cb      	ldr	r3, [r1, r3]
  2b09b2:	3201      	adds	r2, #1
  2b09b4:	0052      	lsls	r2, r2, #1
  2b09b6:	5ad1      	ldrh	r1, [r2, r3]
  2b09b8:	1c30      	adds	r0, r6, #0
  2b09ba:	f7ff fe7d 	bl	2b06b8 <_ZN16PhysicAttributes25AddDynamicCollisionShapesEt>
  2b09be:	4643      	mov	r3, r8
  2b09c0:	8819      	ldrh	r1, [r3, #0]
  2b09c2:	4640      	mov	r0, r8
  2b09c4:	6823      	ldr	r3, [r4, #0]
  2b09c6:	8842      	ldrh	r2, [r0, #2]
  2b09c8:	0089      	lsls	r1, r1, #2
  2b09ca:	58cb      	ldr	r3, [r1, r3]
  2b09cc:	3202      	adds	r2, #2
  2b09ce:	0052      	lsls	r2, r2, #1
  2b09d0:	5ad1      	ldrh	r1, [r2, r3]
  2b09d2:	1c30      	adds	r0, r6, #0
  2b09d4:	f7ff fe70 	bl	2b06b8 <_ZN16PhysicAttributes25AddDynamicCollisionShapesEt>
  2b09d8:	4b32      	ldr	r3, [pc, #200]	(2b0aa4 <_ZN16PhysicAttributes23UpdateDynamicCollisionsEv+0x194>)
  2b09da:	4651      	mov	r1, sl
  2b09dc:	2400      	movs	r4, #0
  2b09de:	58cd      	ldr	r5, [r1, r3]
  2b09e0:	4647      	mov	r7, r8
  2b09e2:	46b3      	mov	fp, r6
  2b09e4:	46d1      	mov	r9, sl
  2b09e6:	883b      	ldrh	r3, [r7, #0]
  2b09e8:	887e      	ldrh	r6, [r7, #2]
  2b09ea:	2103      	movs	r1, #3
  2b09ec:	009b      	lsls	r3, r3, #2
  2b09ee:	4698      	mov	r8, r3
  2b09f0:	682b      	ldr	r3, [r5, #0]
  2b09f2:	4642      	mov	r2, r8
  2b09f4:	1c30      	adds	r0, r6, #0
  2b09f6:	589b      	ldr	r3, [r3, r2]
  2b09f8:	469a      	mov	sl, r3
  2b09fa:	f7ce eb32 	blx	27f060 <_stack+0x1ff060>
  2b09fe:	4651      	mov	r1, sl
  2b0a00:	590b      	ldr	r3, [r1, r4]
  2b0a02:	0400      	lsls	r0, r0, #16
  2b0a04:	0bc0      	lsrs	r0, r0, #15
  2b0a06:	5ac0      	ldrh	r0, [r0, r3]
  2b0a08:	4b27      	ldr	r3, [pc, #156]	(2b0aa8 <_ZN16PhysicAttributes23UpdateDynamicCollisionsEv+0x198>)
  2b0a0a:	4003      	ands	r3, r0
  2b0a0c:	005a      	lsls	r2, r3, #1
  2b0a0e:	18d2      	adds	r2, r2, r3
  2b0a10:	4b26      	ldr	r3, [pc, #152]	(2b0aac <_ZN16PhysicAttributes23UpdateDynamicCollisionsEv+0x19c>)
  2b0a12:	429a      	cmp	r2, r3
  2b0a14:	d030      	beq.n	2b0a78 <_ZN16PhysicAttributes23UpdateDynamicCollisionsEv+0x168>
  2b0a16:	9b01      	ldr	r3, [sp, #4]
  2b0a18:	4649      	mov	r1, r9
  2b0a1a:	0b40      	lsrs	r0, r0, #13
  2b0a1c:	58c9      	ldr	r1, [r1, r3]
  2b0a1e:	4684      	mov	ip, r0
  2b0a20:	0052      	lsls	r2, r2, #1
  2b0a22:	680b      	ldr	r3, [r1, #0]
  2b0a24:	4661      	mov	r1, ip
  2b0a26:	0089      	lsls	r1, r1, #2
  2b0a28:	1c18      	adds	r0, r3, #0
  2b0a2a:	4440      	add	r0, r8
  2b0a2c:	6800      	ldr	r0, [r0, #0]
  2b0a2e:	469a      	mov	sl, r3
  2b0a30:	0073      	lsls	r3, r6, #1
  2b0a32:	4680      	mov	r8, r0
  2b0a34:	5a1b      	ldrh	r3, [r3, r0]
  2b0a36:	1c70      	adds	r0, r6, #1
  2b0a38:	3602      	adds	r6, #2
  2b0a3a:	0040      	lsls	r0, r0, #1
  2b0a3c:	0076      	lsls	r6, r6, #1
  2b0a3e:	4446      	add	r6, r8
  2b0a40:	4440      	add	r0, r8
  2b0a42:	4690      	mov	r8, r2
  2b0a44:	1c0a      	adds	r2, r1, #0
  2b0a46:	4452      	add	r2, sl
  2b0a48:	6812      	ldr	r2, [r2, #0]
  2b0a4a:	2100      	movs	r1, #0
  2b0a4c:	46b4      	mov	ip, r6
  2b0a4e:	4442      	add	r2, r8
  2b0a50:	1c1e      	adds	r6, r3, #0
  2b0a52:	46a0      	mov	r8, r4
  2b0a54:	1c0b      	adds	r3, r1, #0
  2b0a56:	1c04      	adds	r4, r0, #0
  2b0a58:	8811      	ldrh	r1, [r2, #0]
  2b0a5a:	42b1      	cmp	r1, r6
  2b0a5c:	d007      	beq.n	2b0a6e <_ZN16PhysicAttributes23UpdateDynamicCollisionsEv+0x15e>
  2b0a5e:	8820      	ldrh	r0, [r4, #0]
  2b0a60:	4288      	cmp	r0, r1
  2b0a62:	d004      	beq.n	2b0a6e <_ZN16PhysicAttributes23UpdateDynamicCollisionsEv+0x15e>
  2b0a64:	4660      	mov	r0, ip
  2b0a66:	8800      	ldrh	r0, [r0, #0]
  2b0a68:	4682      	mov	sl, r0
  2b0a6a:	458a      	cmp	sl, r1
  2b0a6c:	d10e      	bne.n	2b0a8c <_ZN16PhysicAttributes23UpdateDynamicCollisionsEv+0x17c>
  2b0a6e:	3301      	adds	r3, #1
  2b0a70:	3202      	adds	r2, #2
  2b0a72:	2b03      	cmp	r3, #3
  2b0a74:	d1f0      	bne.n	2b0a58 <_ZN16PhysicAttributes23UpdateDynamicCollisionsEv+0x148>
  2b0a76:	4644      	mov	r4, r8
  2b0a78:	3404      	adds	r4, #4
  2b0a7a:	2c0c      	cmp	r4, #12
  2b0a7c:	d1b3      	bne.n	2b09e6 <_ZN16PhysicAttributes23UpdateDynamicCollisionsEv+0xd6>
  2b0a7e:	b003      	add	sp, #12
  2b0a80:	bc3c      	pop	{r2, r3, r4, r5}
  2b0a82:	4690      	mov	r8, r2
  2b0a84:	4699      	mov	r9, r3
  2b0a86:	46a2      	mov	sl, r4
  2b0a88:	46ab      	mov	fp, r5
  2b0a8a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b0a8c:	4658      	mov	r0, fp
  2b0a8e:	4644      	mov	r4, r8
  2b0a90:	f7ff fe12 	bl	2b06b8 <_ZN16PhysicAttributes25AddDynamicCollisionShapesEt>
  2b0a94:	e7f0      	b.n	2b0a78 <_ZN16PhysicAttributes23UpdateDynamicCollisionsEv+0x168>
  2b0a96:	46c0      	nop			(mov r8, r8)
  2b0a98:	003c3260 	.word	0x003c3260
  2b0a9c:	000012ac 	.word	0x000012ac
  2b0aa0:	000024c4 	.word	0x000024c4
  2b0aa4:	00003640 	.word	0x00003640
  2b0aa8:	00001fff 	.word	0x00001fff
  2b0aac:	00005ffd 	.word	0x00005ffd
