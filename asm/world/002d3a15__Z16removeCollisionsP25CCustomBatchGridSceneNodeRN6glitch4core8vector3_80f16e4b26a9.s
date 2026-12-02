/* _Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE
 * removeCollisions(CCustomBatchGridSceneNode*, glitch::core::vector3d<float>&, glitch::core::aabbox3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59290
 * Address: 0x002d3a15  Size: 0x1f4
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:removeCollisions; source-marker subsystem differs:rendering
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59290
 * Status: analysis listing
 */

002d3a14 <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE>:
  2d3a14:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d3a16:	465f      	mov	r7, fp
  2d3a18:	4656      	mov	r6, sl
  2d3a1a:	464d      	mov	r5, r9
  2d3a1c:	4644      	mov	r4, r8
  2d3a1e:	b4f0      	push	{r4, r5, r6, r7}
  2d3a20:	4974      	ldr	r1, [pc, #464]	(2d3bf4 <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE+0x1e0>)
  2d3a22:	1c14      	adds	r4, r2, #0
  2d3a24:	4a74      	ldr	r2, [pc, #464]	(2d3bf8 <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE+0x1e4>)
  2d3a26:	b091      	sub	sp, #68
  2d3a28:	4479      	add	r1, pc
  2d3a2a:	9006      	str	r0, [sp, #24]
  2d3a2c:	5888      	ldr	r0, [r1, r2]
  2d3a2e:	9100      	str	r1, [sp, #0]
  2d3a30:	920a      	str	r2, [sp, #40]
  2d3a32:	f23d f8b3 	bl	510b9c <_ZN3glf5Mutex4LockEv>
  2d3a36:	6823      	ldr	r3, [r4, #0]
  2d3a38:	930d      	str	r3, [sp, #52]
  2d3a3a:	6860      	ldr	r0, [r4, #4]
  2d3a3c:	9008      	str	r0, [sp, #32]
  2d3a3e:	68a1      	ldr	r1, [r4, #8]
  2d3a40:	486e      	ldr	r0, [pc, #440]	(2d3bfc <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE+0x1e8>)
  2d3a42:	910c      	str	r1, [sp, #48]
  2d3a44:	68e2      	ldr	r2, [r4, #12]
  2d3a46:	9900      	ldr	r1, [sp, #0]
  2d3a48:	9205      	str	r2, [sp, #20]
  2d3a4a:	6923      	ldr	r3, [r4, #16]
  2d3a4c:	9307      	str	r3, [sp, #28]
  2d3a4e:	580b      	ldr	r3, [r1, r0]
  2d3a50:	6964      	ldr	r4, [r4, #20]
  2d3a52:	9002      	str	r0, [sp, #8]
  2d3a54:	6819      	ldr	r1, [r3, #0]
  2d3a56:	6898      	ldr	r0, [r3, #8]
  2d3a58:	9409      	str	r4, [sp, #36]
  2d3a5a:	691c      	ldr	r4, [r3, #16]
  2d3a5c:	1a41      	subs	r1, r0, r1
  2d3a5e:	6958      	ldr	r0, [r3, #20]
  2d3a60:	68da      	ldr	r2, [r3, #12]
  2d3a62:	69db      	ldr	r3, [r3, #28]
  2d3a64:	1a20      	subs	r0, r4, r0
  2d3a66:	1080      	asrs	r0, r0, #2
  2d3a68:	3b04      	subs	r3, #4
  2d3a6a:	1089      	asrs	r1, r1, #2
  2d3a6c:	1809      	adds	r1, r1, r0
  2d3a6e:	1a9a      	subs	r2, r3, r2
  2d3a70:	9800      	ldr	r0, [sp, #0]
  2d3a72:	4b63      	ldr	r3, [pc, #396]	(2d3c00 <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE+0x1ec>)
  2d3a74:	00d2      	lsls	r2, r2, #3
  2d3a76:	188a      	adds	r2, r1, r2
  2d3a78:	58c3      	ldr	r3, [r0, r3]
  2d3a7a:	9201      	str	r2, [sp, #4]
  2d3a7c:	2200      	movs	r2, #0
  2d3a7e:	4691      	mov	r9, r2
  2d3a80:	4a60      	ldr	r2, [pc, #384]	(2d3c04 <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE+0x1f0>)
  2d3a82:	2196      	movs	r1, #150
  2d3a84:	9304      	str	r3, [sp, #16]
  2d3a86:	0049      	lsls	r1, r1, #1
  2d3a88:	2300      	movs	r3, #0
  2d3a8a:	2090      	movs	r0, #144
  2d3a8c:	9103      	str	r1, [sp, #12]
  2d3a8e:	920b      	str	r2, [sp, #44]
  2d3a90:	469b      	mov	fp, r3
  2d3a92:	4680      	mov	r8, r0
  2d3a94:	9804      	ldr	r0, [sp, #16]
  2d3a96:	9901      	ldr	r1, [sp, #4]
  2d3a98:	6803      	ldr	r3, [r0, #0]
  2d3a9a:	428b      	cmp	r3, r1
  2d3a9c:	d900      	bls.n	2d3aa0 <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE+0x8c>
  2d3a9e:	1c0b      	adds	r3, r1, #0
  2d3aa0:	454b      	cmp	r3, r9
  2d3aa2:	d80b      	bhi.n	2d3abc <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE+0xa8>
  2d3aa4:	9a00      	ldr	r2, [sp, #0]
  2d3aa6:	9b0a      	ldr	r3, [sp, #40]
  2d3aa8:	58d0      	ldr	r0, [r2, r3]
  2d3aaa:	f23d f869 	bl	510b80 <_ZN3glf5Mutex6UnlockEv>
  2d3aae:	b011      	add	sp, #68
  2d3ab0:	bc3c      	pop	{r2, r3, r4, r5}
  2d3ab2:	4690      	mov	r8, r2
  2d3ab4:	4699      	mov	r9, r3
  2d3ab6:	46a2      	mov	sl, r4
  2d3ab8:	46ab      	mov	fp, r5
  2d3aba:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2d3abc:	9900      	ldr	r1, [sp, #0]
  2d3abe:	9a02      	ldr	r2, [sp, #8]
  2d3ac0:	588b      	ldr	r3, [r1, r2]
  2d3ac2:	6899      	ldr	r1, [r3, #8]
  2d3ac4:	681a      	ldr	r2, [r3, #0]
  2d3ac6:	3904      	subs	r1, #4
  2d3ac8:	6816      	ldr	r6, [r2, #0]
  2d3aca:	428a      	cmp	r2, r1
  2d3acc:	d07a      	beq.n	2d3bc4 <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE+0x1b0>
  2d3ace:	3204      	adds	r2, #4
  2d3ad0:	601a      	str	r2, [r3, #0]
  2d3ad2:	9a06      	ldr	r2, [sp, #24]
  2d3ad4:	9b03      	ldr	r3, [sp, #12]
  2d3ad6:	58d4      	ldr	r4, [r2, r3]
  2d3ad8:	00f3      	lsls	r3, r6, #3
  2d3ada:	6962      	ldr	r2, [r4, #20]
  2d3adc:	6a21      	ldr	r1, [r4, #32]
  2d3ade:	18d3      	adds	r3, r2, r3
  2d3ae0:	681a      	ldr	r2, [r3, #0]
  2d3ae2:	685b      	ldr	r3, [r3, #4]
  2d3ae4:	0090      	lsls	r0, r2, #2
  2d3ae6:	1882      	adds	r2, r0, r2
  2d3ae8:	0092      	lsls	r2, r2, #2
  2d3aea:	188a      	adds	r2, r1, r2
  2d3aec:	8992      	ldrh	r2, [r2, #12]
  2d3aee:	9805      	ldr	r0, [sp, #20]
  2d3af0:	18d3      	adds	r3, r2, r3
  2d3af2:	6f22      	ldr	r2, [r4, #112]
  2d3af4:	4353      	muls	r3, r2
  2d3af6:	68a2      	ldr	r2, [r4, #8]
  2d3af8:	18d3      	adds	r3, r2, r3
  2d3afa:	68dd      	ldr	r5, [r3, #12]
  2d3afc:	6829      	ldr	r1, [r5, #0]
  2d3afe:	f7aa ef3e 	blx	27e97c <_stack+0x1fe97c>
  2d3b02:	2800      	cmp	r0, #0
  2d3b04:	d01d      	beq.n	2d3b42 <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE+0x12e>
  2d3b06:	9807      	ldr	r0, [sp, #28]
  2d3b08:	6869      	ldr	r1, [r5, #4]
  2d3b0a:	f7aa ef38 	blx	27e97c <_stack+0x1fe97c>
  2d3b0e:	2800      	cmp	r0, #0
  2d3b10:	d017      	beq.n	2d3b42 <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE+0x12e>
  2d3b12:	9809      	ldr	r0, [sp, #36]
  2d3b14:	68a9      	ldr	r1, [r5, #8]
  2d3b16:	f7aa ef32 	blx	27e97c <_stack+0x1fe97c>
  2d3b1a:	2800      	cmp	r0, #0
  2d3b1c:	d011      	beq.n	2d3b42 <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE+0x12e>
  2d3b1e:	980d      	ldr	r0, [sp, #52]
  2d3b20:	68e9      	ldr	r1, [r5, #12]
  2d3b22:	f7ab e954 	blx	27edcc <_stack+0x1fedcc>
  2d3b26:	2800      	cmp	r0, #0
  2d3b28:	d00b      	beq.n	2d3b42 <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE+0x12e>
  2d3b2a:	9808      	ldr	r0, [sp, #32]
  2d3b2c:	6929      	ldr	r1, [r5, #16]
  2d3b2e:	f7ab e94e 	blx	27edcc <_stack+0x1fedcc>
  2d3b32:	2800      	cmp	r0, #0
  2d3b34:	d005      	beq.n	2d3b42 <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE+0x12e>
  2d3b36:	980c      	ldr	r0, [sp, #48]
  2d3b38:	6969      	ldr	r1, [r5, #20]
  2d3b3a:	f7ab e948 	blx	27edcc <_stack+0x1fedcc>
  2d3b3e:	2800      	cmp	r0, #0
  2d3b40:	d13d      	bne.n	2d3bbe <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE+0x1aa>
  2d3b42:	6f23      	ldr	r3, [r4, #112]
  2d3b44:	435e      	muls	r6, r3
  2d3b46:	68a3      	ldr	r3, [r4, #8]
  2d3b48:	199e      	adds	r6, r3, r6
  2d3b4a:	6af7      	ldr	r7, [r6, #44]
  2d3b4c:	2f00      	cmp	r7, #0
  2d3b4e:	d036      	beq.n	2d3bbe <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE+0x1aa>
  2d3b50:	687a      	ldr	r2, [r7, #4]
  2d3b52:	2a00      	cmp	r2, #0
  2d3b54:	d033      	beq.n	2d3bbe <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE+0x1aa>
  2d3b56:	6813      	ldr	r3, [r2, #0]
  2d3b58:	6852      	ldr	r2, [r2, #4]
  2d3b5a:	1ad2      	subs	r2, r2, r3
  2d3b5c:	1092      	asrs	r2, r2, #2
  2d3b5e:	2a00      	cmp	r2, #0
  2d3b60:	d02d      	beq.n	2d3bbe <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE+0x1aa>
  2d3b62:	9800      	ldr	r0, [sp, #0]
  2d3b64:	990b      	ldr	r1, [sp, #44]
  2d3b66:	2500      	movs	r5, #0
  2d3b68:	5842      	ldr	r2, [r0, r1]
  2d3b6a:	6812      	ldr	r2, [r2, #0]
  2d3b6c:	4692      	mov	sl, r2
  2d3b6e:	2200      	movs	r2, #0
  2d3b70:	0092      	lsls	r2, r2, #2
  2d3b72:	58d6      	ldr	r6, [r2, r3]
  2d3b74:	4642      	mov	r2, r8
  2d3b76:	58b4      	ldr	r4, [r6, r2]
  2d3b78:	2c00      	cmp	r4, #0
  2d3b7a:	d005      	beq.n	2d3b88 <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE+0x174>
  2d3b7c:	1c20      	adds	r0, r4, #0
  2d3b7e:	f7ba fe09 	bl	28e794 <_ZN13Box2DUserInfoD1Ev>
  2d3b82:	1c20      	adds	r0, r4, #0
  2d3b84:	f7bb fd18 	bl	28f5b8 <_ZN13Box2DUserInfo4FreeEPv>
  2d3b88:	4643      	mov	r3, r8
  2d3b8a:	4658      	mov	r0, fp
  2d3b8c:	50f0      	str	r0, [r6, r3]
  2d3b8e:	1c31      	adds	r1, r6, #0
  2d3b90:	4650      	mov	r0, sl
  2d3b92:	f298 ffe5 	bl	56cb60 <_ZN7b2World11DestroyBodyEP6b2Body>
  2d3b96:	6878      	ldr	r0, [r7, #4]
  2d3b98:	3501      	adds	r5, #1
  2d3b9a:	1c2a      	adds	r2, r5, #0
  2d3b9c:	6803      	ldr	r3, [r0, #0]
  2d3b9e:	6841      	ldr	r1, [r0, #4]
  2d3ba0:	1ac9      	subs	r1, r1, r3
  2d3ba2:	1089      	asrs	r1, r1, #2
  2d3ba4:	42a9      	cmp	r1, r5
  2d3ba6:	d8e3      	bhi.n	2d3b70 <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE+0x15c>
  2d3ba8:	2100      	movs	r1, #0
  2d3baa:	910f      	str	r1, [sp, #60]
  2d3bac:	6841      	ldr	r1, [r0, #4]
  2d3bae:	6803      	ldr	r3, [r0, #0]
  2d3bb0:	1aca      	subs	r2, r1, r3
  2d3bb2:	1092      	asrs	r2, r2, #2
  2d3bb4:	2a00      	cmp	r2, #0
  2d3bb6:	d018      	beq.n	2d3bea <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE+0x1d6>
  2d3bb8:	4299      	cmp	r1, r3
  2d3bba:	d000      	beq.n	2d3bbe <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE+0x1aa>
  2d3bbc:	6043      	str	r3, [r0, #4]
  2d3bbe:	2201      	movs	r2, #1
  2d3bc0:	4491      	add	r9, r2
  2d3bc2:	e767      	b.n	2d3a94 <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE+0x80>
  2d3bc4:	6858      	ldr	r0, [r3, #4]
  2d3bc6:	2800      	cmp	r0, #0
  2d3bc8:	d002      	beq.n	2d3bd0 <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE+0x1bc>
  2d3bca:	2180      	movs	r1, #128
  2d3bcc:	f2d2 fbba 	bl	5a6344 <_ZNSt12__node_alloc13_M_deallocateEPvj>
  2d3bd0:	9902      	ldr	r1, [sp, #8]
  2d3bd2:	9800      	ldr	r0, [sp, #0]
  2d3bd4:	5843      	ldr	r3, [r0, r1]
  2d3bd6:	68da      	ldr	r2, [r3, #12]
  2d3bd8:	1d11      	adds	r1, r2, #4
  2d3bda:	60d9      	str	r1, [r3, #12]
  2d3bdc:	6852      	ldr	r2, [r2, #4]
  2d3bde:	1c11      	adds	r1, r2, #0
  2d3be0:	3180      	adds	r1, #128
  2d3be2:	605a      	str	r2, [r3, #4]
  2d3be4:	6099      	str	r1, [r3, #8]
  2d3be6:	601a      	str	r2, [r3, #0]
  2d3be8:	e773      	b.n	2d3ad2 <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE+0xbe>
  2d3bea:	2200      	movs	r2, #0
  2d3bec:	ab0f      	add	r3, sp, #60
  2d3bee:	f7fd f8d3 	bl	2d0d98 <_ZNSt6vectorIP6b2Body13GameAllocatorIS1_EE14_M_fill_insertEPS1_jRKS1_>
  2d3bf2:	e7e4      	b.n	2d3bbe <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE+0x1aa>
  2d3bf4:	003a015c 	.word	0x003a015c
  2d3bf8:	00000eb0 	.word	0x00000eb0
  2d3bfc:	00000750 	.word	0x00000750
  2d3c00:	0000366c 	.word	0x0000366c
  2d3c04:	000012ac 	.word	0x000012ac
