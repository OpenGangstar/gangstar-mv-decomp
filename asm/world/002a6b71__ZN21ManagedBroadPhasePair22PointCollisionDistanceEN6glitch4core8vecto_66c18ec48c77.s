/* _ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE
 * ManagedBroadPhasePair::PointCollisionDistance(glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61922
 * Address: 0x002a6b71  Size: 0x454
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ManagedBroadPhasePair; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61922
 * Status: analysis listing
 */

002a6b70 <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE>:
  2a6b70:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a6b72:	465f      	mov	r7, fp
  2a6b74:	4656      	mov	r6, sl
  2a6b76:	464d      	mov	r5, r9
  2a6b78:	4644      	mov	r4, r8
  2a6b7a:	b4f0      	push	{r4, r5, r6, r7}
  2a6b7c:	b0b3      	sub	sp, #204
  2a6b7e:	9102      	str	r1, [sp, #8]
  2a6b80:	6805      	ldr	r5, [r0, #0]
  2a6b82:	2390      	movs	r3, #144
  2a6b84:	4eec      	ldr	r6, [pc, #944]	(2a6f38 <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x3c8>)
  2a6b86:	68ea      	ldr	r2, [r5, #12]
  2a6b88:	447e      	add	r6, pc
  2a6b8a:	58d7      	ldr	r7, [r2, r3]
  2a6b8c:	2358      	movs	r3, #88
  2a6b8e:	195b      	adds	r3, r3, r5
  2a6b90:	4698      	mov	r8, r3
  2a6b92:	23b8      	movs	r3, #184
  2a6b94:	58eb      	ldr	r3, [r5, r3]
  2a6b96:	4692      	mov	sl, r2
  2a6b98:	2b03      	cmp	r3, #3
  2a6b9a:	dc00      	bgt.n	2a6b9e <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x2e>
  2a6b9c:	e1d6      	b.n	2a6f4c <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x3dc>
  2a6b9e:	693b      	ldr	r3, [r7, #16]
  2a6ba0:	68fa      	ldr	r2, [r7, #12]
  2a6ba2:	9301      	str	r3, [sp, #4]
  2a6ba4:	4693      	mov	fp, r2
  2a6ba6:	69fa      	ldr	r2, [r7, #28]
  2a6ba8:	1c19      	adds	r1, r3, #0
  2a6baa:	4658      	mov	r0, fp
  2a6bac:	9200      	str	r2, [sp, #0]
  2a6bae:	f7d8 ea16 	blx	27efdc <_stack+0x1fefdc>
  2a6bb2:	9900      	ldr	r1, [sp, #0]
  2a6bb4:	f7d8 ea12 	blx	27efdc <_stack+0x1fefdc>
  2a6bb8:	6a39      	ldr	r1, [r7, #32]
  2a6bba:	f7d8 ea10 	blx	27efdc <_stack+0x1fefdc>
  2a6bbe:	21fa      	movs	r1, #250
  2a6bc0:	0589      	lsls	r1, r1, #22
  2a6bc2:	f7d8 eae4 	blx	27f18c <_stack+0x1ff18c>
  2a6bc6:	1c04      	adds	r4, r0, #0
  2a6bc8:	6da8      	ldr	r0, [r5, #88]
  2a6bca:	49dc      	ldr	r1, [pc, #880]	(2a6f3c <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x3cc>)
  2a6bcc:	f7d8 eade 	blx	27f18c <_stack+0x1ff18c>
  2a6bd0:	9003      	str	r0, [sp, #12]
  2a6bd2:	6de8      	ldr	r0, [r5, #92]
  2a6bd4:	49d9      	ldr	r1, [pc, #868]	(2a6f3c <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x3cc>)
  2a6bd6:	f7d8 eada 	blx	27f18c <_stack+0x1ff18c>
  2a6bda:	1c21      	adds	r1, r4, #0
  2a6bdc:	4681      	mov	r9, r0
  2a6bde:	4658      	mov	r0, fp
  2a6be0:	f7d7 ee60 	blx	27e8a4 <_stack+0x1fe8a4>
  2a6be4:	4642      	mov	r2, r8
  2a6be6:	4683      	mov	fp, r0
  2a6be8:	49d4      	ldr	r1, [pc, #848]	(2a6f3c <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x3cc>)
  2a6bea:	6890      	ldr	r0, [r2, #8]
  2a6bec:	f7d8 eace 	blx	27f18c <_stack+0x1ff18c>
  2a6bf0:	4645      	mov	r5, r8
  2a6bf2:	3508      	adds	r5, #8
  2a6bf4:	900e      	str	r0, [sp, #56]
  2a6bf6:	6868      	ldr	r0, [r5, #4]
  2a6bf8:	49d0      	ldr	r1, [pc, #832]	(2a6f3c <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x3cc>)
  2a6bfa:	f7d8 eac8 	blx	27f18c <_stack+0x1ff18c>
  2a6bfe:	1c21      	adds	r1, r4, #0
  2a6c00:	900d      	str	r0, [sp, #52]
  2a6c02:	9801      	ldr	r0, [sp, #4]
  2a6c04:	f7d7 ee4e 	blx	27e8a4 <_stack+0x1fe8a4>
  2a6c08:	4643      	mov	r3, r8
  2a6c0a:	900c      	str	r0, [sp, #48]
  2a6c0c:	6918      	ldr	r0, [r3, #16]
  2a6c0e:	49cb      	ldr	r1, [pc, #812]	(2a6f3c <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x3cc>)
  2a6c10:	f7d8 eabc 	blx	27f18c <_stack+0x1ff18c>
  2a6c14:	3508      	adds	r5, #8
  2a6c16:	900b      	str	r0, [sp, #44]
  2a6c18:	6868      	ldr	r0, [r5, #4]
  2a6c1a:	49c8      	ldr	r1, [pc, #800]	(2a6f3c <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x3cc>)
  2a6c1c:	f7d8 eab6 	blx	27f18c <_stack+0x1ff18c>
  2a6c20:	1c21      	adds	r1, r4, #0
  2a6c22:	900a      	str	r0, [sp, #40]
  2a6c24:	9800      	ldr	r0, [sp, #0]
  2a6c26:	f7d7 ee3e 	blx	27e8a4 <_stack+0x1fe8a4>
  2a6c2a:	9903      	ldr	r1, [sp, #12]
  2a6c2c:	9009      	str	r0, [sp, #36]
  2a6c2e:	980e      	ldr	r0, [sp, #56]
  2a6c30:	f7d7 ee38 	blx	27e8a4 <_stack+0x1fe8a4>
  2a6c34:	4649      	mov	r1, r9
  2a6c36:	9006      	str	r0, [sp, #24]
  2a6c38:	980d      	ldr	r0, [sp, #52]
  2a6c3a:	f7d7 ee34 	blx	27e8a4 <_stack+0x1fe8a4>
  2a6c3e:	4659      	mov	r1, fp
  2a6c40:	9007      	str	r0, [sp, #28]
  2a6c42:	980c      	ldr	r0, [sp, #48]
  2a6c44:	f7d7 ee2e 	blx	27e8a4 <_stack+0x1fe8a4>
  2a6c48:	9903      	ldr	r1, [sp, #12]
  2a6c4a:	9008      	str	r0, [sp, #32]
  2a6c4c:	980b      	ldr	r0, [sp, #44]
  2a6c4e:	f7d7 ee2a 	blx	27e8a4 <_stack+0x1fe8a4>
  2a6c52:	4649      	mov	r1, r9
  2a6c54:	9001      	str	r0, [sp, #4]
  2a6c56:	980a      	ldr	r0, [sp, #40]
  2a6c58:	f7d7 ee24 	blx	27e8a4 <_stack+0x1fe8a4>
  2a6c5c:	4659      	mov	r1, fp
  2a6c5e:	9004      	str	r0, [sp, #16]
  2a6c60:	9809      	ldr	r0, [sp, #36]
  2a6c62:	f7d7 ee20 	blx	27e8a4 <_stack+0x1fe8a4>
  2a6c66:	4652      	mov	r2, sl
  2a6c68:	9005      	str	r0, [sp, #20]
  2a6c6a:	6850      	ldr	r0, [r2, #4]
  2a6c6c:	49b3      	ldr	r1, [pc, #716]	(2a6f3c <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x3cc>)
  2a6c6e:	f7d8 ea8e 	blx	27f18c <_stack+0x1ff18c>
  2a6c72:	4653      	mov	r3, sl
  2a6c74:	9000      	str	r0, [sp, #0]
  2a6c76:	49b1      	ldr	r1, [pc, #708]	(2a6f3c <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x3cc>)
  2a6c78:	6898      	ldr	r0, [r3, #8]
  2a6c7a:	f7d8 ea88 	blx	27f18c <_stack+0x1ff18c>
  2a6c7e:	4bb0      	ldr	r3, [pc, #704]	(2a6f40 <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x3d0>)
  2a6c80:	4682      	mov	sl, r0
  2a6c82:	58f3      	ldr	r3, [r6, r3]
  2a6c84:	781b      	ldrb	r3, [r3, #0]
  2a6c86:	2b00      	cmp	r3, #0
  2a6c88:	d100      	bne.n	2a6c8c <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x11c>
  2a6c8a:	e0ee      	b.n	2a6e6a <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x2fa>
  2a6c8c:	4bad      	ldr	r3, [pc, #692]	(2a6f44 <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x3d4>)
  2a6c8e:	58f3      	ldr	r3, [r6, r3]
  2a6c90:	681d      	ldr	r5, [r3, #0]
  2a6c92:	2d00      	cmp	r5, #0
  2a6c94:	d002      	beq.n	2a6c9c <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x12c>
  2a6c96:	686b      	ldr	r3, [r5, #4]
  2a6c98:	3301      	adds	r3, #1
  2a6c9a:	606b      	str	r3, [r5, #4]
  2a6c9c:	69bb      	ldr	r3, [r7, #24]
  2a6c9e:	1c5a      	adds	r2, r3, #1
  2a6ca0:	d100      	bne.n	2a6ca4 <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x134>
  2a6ca2:	e18a      	b.n	2a6fba <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x44a>
  2a6ca4:	6f2a      	ldr	r2, [r5, #112]
  2a6ca6:	435a      	muls	r2, r3
  2a6ca8:	68ab      	ldr	r3, [r5, #8]
  2a6caa:	189b      	adds	r3, r3, r2
  2a6cac:	6adb      	ldr	r3, [r3, #44]
  2a6cae:	2b00      	cmp	r3, #0
  2a6cb0:	d100      	bne.n	2a6cb4 <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x144>
  2a6cb2:	e182      	b.n	2a6fba <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x44a>
  2a6cb4:	2200      	movs	r2, #0
  2a6cb6:	5e9b      	ldrsh	r3, [r3, r2]
  2a6cb8:	3b09      	subs	r3, #9
  2a6cba:	425a      	negs	r2, r3
  2a6cbc:	415a      	adcs	r2, r3
  2a6cbe:	920f      	str	r2, [sp, #60]
  2a6cc0:	9803      	ldr	r0, [sp, #12]
  2a6cc2:	9900      	ldr	r1, [sp, #0]
  2a6cc4:	f7d8 e98a 	blx	27efdc <_stack+0x1fefdc>
  2a6cc8:	2100      	movs	r1, #0
  2a6cca:	f7d8 e988 	blx	27efdc <_stack+0x1fefdc>
  2a6cce:	4651      	mov	r1, sl
  2a6cd0:	9003      	str	r0, [sp, #12]
  2a6cd2:	4648      	mov	r0, r9
  2a6cd4:	f7d8 e982 	blx	27efdc <_stack+0x1fefdc>
  2a6cd8:	2100      	movs	r1, #0
  2a6cda:	f7d8 e980 	blx	27efdc <_stack+0x1fefdc>
  2a6cde:	4659      	mov	r1, fp
  2a6ce0:	9010      	str	r0, [sp, #64]
  2a6ce2:	1c20      	adds	r0, r4, #0
  2a6ce4:	f7d8 e97a 	blx	27efdc <_stack+0x1fefdc>
  2a6ce8:	4997      	ldr	r1, [pc, #604]	(2a6f48 <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x3d8>)
  2a6cea:	f7d8 e978 	blx	27efdc <_stack+0x1fefdc>
  2a6cee:	9b10      	ldr	r3, [sp, #64]
  2a6cf0:	9a03      	ldr	r2, [sp, #12]
  2a6cf2:	af2b      	add	r7, sp, #172
  2a6cf4:	9011      	str	r0, [sp, #68]
  2a6cf6:	607b      	str	r3, [r7, #4]
  2a6cf8:	922b      	str	r2, [sp, #172]
  2a6cfa:	9a11      	ldr	r2, [sp, #68]
  2a6cfc:	60ba      	str	r2, [r7, #8]
  2a6cfe:	9900      	ldr	r1, [sp, #0]
  2a6d00:	980e      	ldr	r0, [sp, #56]
  2a6d02:	f7d8 e96c 	blx	27efdc <_stack+0x1fefdc>
  2a6d06:	2100      	movs	r1, #0
  2a6d08:	f7d8 e968 	blx	27efdc <_stack+0x1fefdc>
  2a6d0c:	4651      	mov	r1, sl
  2a6d0e:	4683      	mov	fp, r0
  2a6d10:	980d      	ldr	r0, [sp, #52]
  2a6d12:	f7d8 e964 	blx	27efdc <_stack+0x1fefdc>
  2a6d16:	2100      	movs	r1, #0
  2a6d18:	f7d8 e960 	blx	27efdc <_stack+0x1fefdc>
  2a6d1c:	990c      	ldr	r1, [sp, #48]
  2a6d1e:	4681      	mov	r9, r0
  2a6d20:	1c20      	adds	r0, r4, #0
  2a6d22:	f7d8 e95c 	blx	27efdc <_stack+0x1fefdc>
  2a6d26:	4988      	ldr	r1, [pc, #544]	(2a6f48 <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x3d8>)
  2a6d28:	f7d8 e958 	blx	27efdc <_stack+0x1fefdc>
  2a6d2c:	a928      	add	r1, sp, #160
  2a6d2e:	464a      	mov	r2, r9
  2a6d30:	465b      	mov	r3, fp
  2a6d32:	604a      	str	r2, [r1, #4]
  2a6d34:	6088      	str	r0, [r1, #8]
  2a6d36:	9328      	str	r3, [sp, #160]
  2a6d38:	9b0f      	ldr	r3, [sp, #60]
  2a6d3a:	4680      	mov	r8, r0
  2a6d3c:	2b00      	cmp	r3, #0
  2a6d3e:	d000      	beq.n	2a6d42 <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x1d2>
  2a6d40:	e138      	b.n	2a6fb4 <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x444>
  2a6d42:	20ff      	movs	r0, #255
  2a6d44:	2200      	movs	r2, #0
  2a6d46:	ab31      	add	r3, sp, #196
  2a6d48:	2600      	movs	r6, #0
  2a6d4a:	7018      	strb	r0, [r3, #0]
  2a6d4c:	70de      	strb	r6, [r3, #3]
  2a6d4e:	709a      	strb	r2, [r3, #2]
  2a6d50:	705e      	strb	r6, [r3, #1]
  2a6d52:	1c38      	adds	r0, r7, #0
  2a6d54:	9a31      	ldr	r2, [sp, #196]
  2a6d56:	f7eb fd01 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  2a6d5a:	465a      	mov	r2, fp
  2a6d5c:	464b      	mov	r3, r9
  2a6d5e:	af25      	add	r7, sp, #148
  2a6d60:	9225      	str	r2, [sp, #148]
  2a6d62:	4642      	mov	r2, r8
  2a6d64:	607b      	str	r3, [r7, #4]
  2a6d66:	60ba      	str	r2, [r7, #8]
  2a6d68:	9900      	ldr	r1, [sp, #0]
  2a6d6a:	980b      	ldr	r0, [sp, #44]
  2a6d6c:	f7d8 e936 	blx	27efdc <_stack+0x1fefdc>
  2a6d70:	2100      	movs	r1, #0
  2a6d72:	f7d8 e934 	blx	27efdc <_stack+0x1fefdc>
  2a6d76:	4651      	mov	r1, sl
  2a6d78:	4680      	mov	r8, r0
  2a6d7a:	980a      	ldr	r0, [sp, #40]
  2a6d7c:	f7d8 e92e 	blx	27efdc <_stack+0x1fefdc>
  2a6d80:	2100      	movs	r1, #0
  2a6d82:	f7d8 e92c 	blx	27efdc <_stack+0x1fefdc>
  2a6d86:	9909      	ldr	r1, [sp, #36]
  2a6d88:	4681      	mov	r9, r0
  2a6d8a:	1c20      	adds	r0, r4, #0
  2a6d8c:	f7d8 e926 	blx	27efdc <_stack+0x1fefdc>
  2a6d90:	496d      	ldr	r1, [pc, #436]	(2a6f48 <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x3d8>)
  2a6d92:	f7d8 e924 	blx	27efdc <_stack+0x1fefdc>
  2a6d96:	a922      	add	r1, sp, #136
  2a6d98:	464a      	mov	r2, r9
  2a6d9a:	4643      	mov	r3, r8
  2a6d9c:	604a      	str	r2, [r1, #4]
  2a6d9e:	6088      	str	r0, [r1, #8]
  2a6da0:	9322      	str	r3, [sp, #136]
  2a6da2:	9b0f      	ldr	r3, [sp, #60]
  2a6da4:	4683      	mov	fp, r0
  2a6da6:	2b00      	cmp	r3, #0
  2a6da8:	d100      	bne.n	2a6dac <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x23c>
  2a6daa:	e0e1      	b.n	2a6f70 <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x400>
  2a6dac:	2201      	movs	r2, #1
  2a6dae:	ab30      	add	r3, sp, #192
  2a6db0:	4252      	negs	r2, r2
  2a6db2:	70de      	strb	r6, [r3, #3]
  2a6db4:	709a      	strb	r2, [r3, #2]
  2a6db6:	705e      	strb	r6, [r3, #1]
  2a6db8:	701e      	strb	r6, [r3, #0]
  2a6dba:	1c38      	adds	r0, r7, #0
  2a6dbc:	9a30      	ldr	r2, [sp, #192]
  2a6dbe:	f7eb fccd 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  2a6dc2:	4642      	mov	r2, r8
  2a6dc4:	a81f      	add	r0, sp, #124
  2a6dc6:	464b      	mov	r3, r9
  2a6dc8:	921f      	str	r2, [sp, #124]
  2a6dca:	465a      	mov	r2, fp
  2a6dcc:	6043      	str	r3, [r0, #4]
  2a6dce:	6082      	str	r2, [r0, #8]
  2a6dd0:	9a10      	ldr	r2, [sp, #64]
  2a6dd2:	9b03      	ldr	r3, [sp, #12]
  2a6dd4:	a91c      	add	r1, sp, #112
  2a6dd6:	604a      	str	r2, [r1, #4]
  2a6dd8:	931c      	str	r3, [sp, #112]
  2a6dda:	9b11      	ldr	r3, [sp, #68]
  2a6ddc:	2700      	movs	r7, #0
  2a6dde:	22ff      	movs	r2, #255
  2a6de0:	608b      	str	r3, [r1, #8]
  2a6de2:	ab2f      	add	r3, sp, #188
  2a6de4:	2600      	movs	r6, #0
  2a6de6:	701f      	strb	r7, [r3, #0]
  2a6de8:	70de      	strb	r6, [r3, #3]
  2a6dea:	709a      	strb	r2, [r3, #2]
  2a6dec:	705e      	strb	r6, [r3, #1]
  2a6dee:	9a2f      	ldr	r2, [sp, #188]
  2a6df0:	f7eb fcb4 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  2a6df4:	9a02      	ldr	r2, [sp, #8]
  2a6df6:	2100      	movs	r1, #0
  2a6df8:	af19      	add	r7, sp, #100
  2a6dfa:	6850      	ldr	r0, [r2, #4]
  2a6dfc:	f7d8 e8ee 	blx	27efdc <_stack+0x1fefdc>
  2a6e00:	9b02      	ldr	r3, [sp, #8]
  2a6e02:	4680      	mov	r8, r0
  2a6e04:	4950      	ldr	r1, [pc, #320]	(2a6f48 <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x3d8>)
  2a6e06:	6898      	ldr	r0, [r3, #8]
  2a6e08:	f7d8 e8e8 	blx	27efdc <_stack+0x1fefdc>
  2a6e0c:	9a02      	ldr	r2, [sp, #8]
  2a6e0e:	4681      	mov	r9, r0
  2a6e10:	2100      	movs	r1, #0
  2a6e12:	6810      	ldr	r0, [r2, #0]
  2a6e14:	f7d8 e8e2 	blx	27efdc <_stack+0x1fefdc>
  2a6e18:	464a      	mov	r2, r9
  2a6e1a:	4643      	mov	r3, r8
  2a6e1c:	60ba      	str	r2, [r7, #8]
  2a6e1e:	607b      	str	r3, [r7, #4]
  2a6e20:	9019      	str	r0, [sp, #100]
  2a6e22:	ab16      	add	r3, sp, #88
  2a6e24:	9800      	ldr	r0, [sp, #0]
  2a6e26:	2100      	movs	r1, #0
  2a6e28:	4698      	mov	r8, r3
  2a6e2a:	f7d8 e8d8 	blx	27efdc <_stack+0x1fefdc>
  2a6e2e:	2100      	movs	r1, #0
  2a6e30:	9016      	str	r0, [sp, #88]
  2a6e32:	4650      	mov	r0, sl
  2a6e34:	f7d8 e8d2 	blx	27efdc <_stack+0x1fefdc>
  2a6e38:	4642      	mov	r2, r8
  2a6e3a:	6050      	str	r0, [r2, #4]
  2a6e3c:	4942      	ldr	r1, [pc, #264]	(2a6f48 <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x3d8>)
  2a6e3e:	1c20      	adds	r0, r4, #0
  2a6e40:	f7d8 e8cc 	blx	27efdc <_stack+0x1fefdc>
  2a6e44:	4643      	mov	r3, r8
  2a6e46:	2201      	movs	r2, #1
  2a6e48:	6098      	str	r0, [r3, #8]
  2a6e4a:	4252      	negs	r2, r2
  2a6e4c:	ab2e      	add	r3, sp, #184
  2a6e4e:	701a      	strb	r2, [r3, #0]
  2a6e50:	705e      	strb	r6, [r3, #1]
  2a6e52:	709e      	strb	r6, [r3, #2]
  2a6e54:	70de      	strb	r6, [r3, #3]
  2a6e56:	1c38      	adds	r0, r7, #0
  2a6e58:	4641      	mov	r1, r8
  2a6e5a:	9a2e      	ldr	r2, [sp, #184]
  2a6e5c:	f7eb fc7e 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  2a6e60:	2d00      	cmp	r5, #0
  2a6e62:	d002      	beq.n	2a6e6a <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x2fa>
  2a6e64:	1c28      	adds	r0, r5, #0
  2a6e66:	f7db f941 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2a6e6a:	9a04      	ldr	r2, [sp, #16]
  2a6e6c:	2380      	movs	r3, #128
  2a6e6e:	061b      	lsls	r3, r3, #24
  2a6e70:	18d1      	adds	r1, r2, r3
  2a6e72:	9808      	ldr	r0, [sp, #32]
  2a6e74:	f7d8 e98a 	blx	27f18c <_stack+0x1ff18c>
  2a6e78:	9905      	ldr	r1, [sp, #20]
  2a6e7a:	1c06      	adds	r6, r0, #0
  2a6e7c:	9807      	ldr	r0, [sp, #28]
  2a6e7e:	f7d8 e986 	blx	27f18c <_stack+0x1ff18c>
  2a6e82:	1c01      	adds	r1, r0, #0
  2a6e84:	1c30      	adds	r0, r6, #0
  2a6e86:	f7d8 e8aa 	blx	27efdc <_stack+0x1fefdc>
  2a6e8a:	9a05      	ldr	r2, [sp, #20]
  2a6e8c:	2380      	movs	r3, #128
  2a6e8e:	061b      	lsls	r3, r3, #24
  2a6e90:	18d1      	adds	r1, r2, r3
  2a6e92:	9013      	str	r0, [sp, #76]
  2a6e94:	9806      	ldr	r0, [sp, #24]
  2a6e96:	f7d8 e97a 	blx	27f18c <_stack+0x1ff18c>
  2a6e9a:	9901      	ldr	r1, [sp, #4]
  2a6e9c:	1c06      	adds	r6, r0, #0
  2a6e9e:	9808      	ldr	r0, [sp, #32]
  2a6ea0:	f7d8 e974 	blx	27f18c <_stack+0x1ff18c>
  2a6ea4:	1c01      	adds	r1, r0, #0
  2a6ea6:	1c30      	adds	r0, r6, #0
  2a6ea8:	f7d8 e898 	blx	27efdc <_stack+0x1fefdc>
  2a6eac:	ad13      	add	r5, sp, #76
  2a6eae:	6068      	str	r0, [r5, #4]
  2a6eb0:	9a01      	ldr	r2, [sp, #4]
  2a6eb2:	2380      	movs	r3, #128
  2a6eb4:	061b      	lsls	r3, r3, #24
  2a6eb6:	18d1      	adds	r1, r2, r3
  2a6eb8:	9807      	ldr	r0, [sp, #28]
  2a6eba:	f7d8 e968 	blx	27f18c <_stack+0x1ff18c>
  2a6ebe:	9904      	ldr	r1, [sp, #16]
  2a6ec0:	1c06      	adds	r6, r0, #0
  2a6ec2:	9806      	ldr	r0, [sp, #24]
  2a6ec4:	f7d8 e962 	blx	27f18c <_stack+0x1ff18c>
  2a6ec8:	1c01      	adds	r1, r0, #0
  2a6eca:	1c30      	adds	r0, r6, #0
  2a6ecc:	f7d8 e886 	blx	27efdc <_stack+0x1fefdc>
  2a6ed0:	60a8      	str	r0, [r5, #8]
  2a6ed2:	1c28      	adds	r0, r5, #0
  2a6ed4:	f7e8 ffd0 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2a6ed8:	9a02      	ldr	r2, [sp, #8]
  2a6eda:	6805      	ldr	r5, [r0, #0]
  2a6edc:	6846      	ldr	r6, [r0, #4]
  2a6ede:	6887      	ldr	r7, [r0, #8]
  2a6ee0:	9900      	ldr	r1, [sp, #0]
  2a6ee2:	6810      	ldr	r0, [r2, #0]
  2a6ee4:	f7d7 ecde 	blx	27e8a4 <_stack+0x1fe8a4>
  2a6ee8:	1c01      	adds	r1, r0, #0
  2a6eea:	1c28      	adds	r0, r5, #0
  2a6eec:	f7d8 e94e 	blx	27f18c <_stack+0x1ff18c>
  2a6ef0:	9b02      	ldr	r3, [sp, #8]
  2a6ef2:	4651      	mov	r1, sl
  2a6ef4:	1c05      	adds	r5, r0, #0
  2a6ef6:	6858      	ldr	r0, [r3, #4]
  2a6ef8:	f7d7 ecd4 	blx	27e8a4 <_stack+0x1fe8a4>
  2a6efc:	1c01      	adds	r1, r0, #0
  2a6efe:	1c30      	adds	r0, r6, #0
  2a6f00:	f7d8 e944 	blx	27f18c <_stack+0x1ff18c>
  2a6f04:	1c01      	adds	r1, r0, #0
  2a6f06:	1c28      	adds	r0, r5, #0
  2a6f08:	f7d8 e868 	blx	27efdc <_stack+0x1fefdc>
  2a6f0c:	9a02      	ldr	r2, [sp, #8]
  2a6f0e:	1c05      	adds	r5, r0, #0
  2a6f10:	1c21      	adds	r1, r4, #0
  2a6f12:	6890      	ldr	r0, [r2, #8]
  2a6f14:	f7d7 ecc6 	blx	27e8a4 <_stack+0x1fe8a4>
  2a6f18:	1c01      	adds	r1, r0, #0
  2a6f1a:	1c38      	adds	r0, r7, #0
  2a6f1c:	f7d8 e936 	blx	27f18c <_stack+0x1ff18c>
  2a6f20:	1c01      	adds	r1, r0, #0
  2a6f22:	1c28      	adds	r0, r5, #0
  2a6f24:	f7d8 e85a 	blx	27efdc <_stack+0x1fefdc>
  2a6f28:	b033      	add	sp, #204
  2a6f2a:	bc3c      	pop	{r2, r3, r4, r5}
  2a6f2c:	4690      	mov	r8, r2
  2a6f2e:	4699      	mov	r9, r3
  2a6f30:	46a2      	mov	sl, r4
  2a6f32:	46ab      	mov	fp, r5
  2a6f34:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a6f36:	46c0      	nop			(mov r8, r8)
  2a6f38:	003ccffc 	.word	0x003ccffc
  2a6f3c:	42c80000 	.word	0x42c80000
  2a6f40:	00002038 	.word	0x00002038
  2a6f44:	00000b24 	.word	0x00000b24
  2a6f48:	40400000 	.word	0x40400000
  2a6f4c:	693a      	ldr	r2, [r7, #16]
  2a6f4e:	68fb      	ldr	r3, [r7, #12]
  2a6f50:	9201      	str	r2, [sp, #4]
  2a6f52:	469b      	mov	fp, r3
  2a6f54:	69fb      	ldr	r3, [r7, #28]
  2a6f56:	1c11      	adds	r1, r2, #0
  2a6f58:	4658      	mov	r0, fp
  2a6f5a:	9300      	str	r3, [sp, #0]
  2a6f5c:	f7d8 e83e 	blx	27efdc <_stack+0x1fefdc>
  2a6f60:	9900      	ldr	r1, [sp, #0]
  2a6f62:	f7d8 e83c 	blx	27efdc <_stack+0x1fefdc>
  2a6f66:	4916      	ldr	r1, [pc, #88]	(2a6fc0 <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x450>)
  2a6f68:	f7d8 e8a4 	blx	27f0b4 <_stack+0x1ff0b4>
  2a6f6c:	1c04      	adds	r4, r0, #0
  2a6f6e:	e62b      	b.n	2a6bc8 <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x58>
  2a6f70:	aa0f      	add	r2, sp, #60
  2a6f72:	7812      	ldrb	r2, [r2, #0]
  2a6f74:	ab30      	add	r3, sp, #192
  2a6f76:	1c38      	adds	r0, r7, #0
  2a6f78:	70da      	strb	r2, [r3, #3]
  2a6f7a:	aa0f      	add	r2, sp, #60
  2a6f7c:	7812      	ldrb	r2, [r2, #0]
  2a6f7e:	27ff      	movs	r7, #255
  2a6f80:	709a      	strb	r2, [r3, #2]
  2a6f82:	aa0f      	add	r2, sp, #60
  2a6f84:	7812      	ldrb	r2, [r2, #0]
  2a6f86:	705a      	strb	r2, [r3, #1]
  2a6f88:	2201      	movs	r2, #1
  2a6f8a:	4252      	negs	r2, r2
  2a6f8c:	701a      	strb	r2, [r3, #0]
  2a6f8e:	9a30      	ldr	r2, [sp, #192]
  2a6f90:	f7eb fbe4 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  2a6f94:	4643      	mov	r3, r8
  2a6f96:	a81f      	add	r0, sp, #124
  2a6f98:	464a      	mov	r2, r9
  2a6f9a:	931f      	str	r3, [sp, #124]
  2a6f9c:	465b      	mov	r3, fp
  2a6f9e:	6042      	str	r2, [r0, #4]
  2a6fa0:	6083      	str	r3, [r0, #8]
  2a6fa2:	9b10      	ldr	r3, [sp, #64]
  2a6fa4:	9a03      	ldr	r2, [sp, #12]
  2a6fa6:	a91c      	add	r1, sp, #112
  2a6fa8:	604b      	str	r3, [r1, #4]
  2a6faa:	921c      	str	r2, [sp, #112]
  2a6fac:	9a11      	ldr	r2, [sp, #68]
  2a6fae:	608a      	str	r2, [r1, #8]
  2a6fb0:	2200      	movs	r2, #0
  2a6fb2:	e716      	b.n	2a6de2 <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x272>
  2a6fb4:	2000      	movs	r0, #0
  2a6fb6:	22ff      	movs	r2, #255
  2a6fb8:	e6c5      	b.n	2a6d46 <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x1d6>
  2a6fba:	2300      	movs	r3, #0
  2a6fbc:	930f      	str	r3, [sp, #60]
  2a6fbe:	e67f      	b.n	2a6cc0 <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE+0x150>
  2a6fc0:	40400000 	.word	0x40400000
