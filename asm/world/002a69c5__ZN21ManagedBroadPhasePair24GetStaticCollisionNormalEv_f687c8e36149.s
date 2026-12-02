/* _ZN21ManagedBroadPhasePair24GetStaticCollisionNormalEv
 * ManagedBroadPhasePair::GetStaticCollisionNormal()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54103
 * Address: 0x002a69c5  Size: 0x1ac
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ManagedBroadPhasePair; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54103
 * Status: analysis listing
 */

002a69c4 <_ZN21ManagedBroadPhasePair24GetStaticCollisionNormalEv>:
  2a69c4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a69c6:	465f      	mov	r7, fp
  2a69c8:	4656      	mov	r6, sl
  2a69ca:	464d      	mov	r5, r9
  2a69cc:	4644      	mov	r4, r8
  2a69ce:	b4f0      	push	{r4, r5, r6, r7}
  2a69d0:	680c      	ldr	r4, [r1, #0]
  2a69d2:	2390      	movs	r3, #144
  2a69d4:	b08b      	sub	sp, #44
  2a69d6:	68e2      	ldr	r2, [r4, #12]
  2a69d8:	1c26      	adds	r6, r4, #0
  2a69da:	1c05      	adds	r5, r0, #0
  2a69dc:	58d7      	ldr	r7, [r2, r3]
  2a69de:	23b8      	movs	r3, #184
  2a69e0:	58e3      	ldr	r3, [r4, r3]
  2a69e2:	3658      	adds	r6, #88
  2a69e4:	2b03      	cmp	r3, #3
  2a69e6:	dc00      	bgt.n	2a69ea <_ZN21ManagedBroadPhasePair24GetStaticCollisionNormalEv+0x26>
  2a69e8:	e0ab      	b.n	2a6b42 <_ZN21ManagedBroadPhasePair24GetStaticCollisionNormalEv+0x17e>
  2a69ea:	68fb      	ldr	r3, [r7, #12]
  2a69ec:	4698      	mov	r8, r3
  2a69ee:	693b      	ldr	r3, [r7, #16]
  2a69f0:	4640      	mov	r0, r8
  2a69f2:	469a      	mov	sl, r3
  2a69f4:	69fb      	ldr	r3, [r7, #28]
  2a69f6:	4651      	mov	r1, sl
  2a69f8:	4699      	mov	r9, r3
  2a69fa:	f7d8 eaf0 	blx	27efdc <_stack+0x1fefdc>
  2a69fe:	4649      	mov	r1, r9
  2a6a00:	f7d8 eaec 	blx	27efdc <_stack+0x1fefdc>
  2a6a04:	6a39      	ldr	r1, [r7, #32]
  2a6a06:	f7d8 eaea 	blx	27efdc <_stack+0x1fefdc>
  2a6a0a:	21fa      	movs	r1, #250
  2a6a0c:	0589      	lsls	r1, r1, #22
  2a6a0e:	f7d8 ebbe 	blx	27f18c <_stack+0x1ff18c>
  2a6a12:	1c07      	adds	r7, r0, #0
  2a6a14:	6da0      	ldr	r0, [r4, #88]
  2a6a16:	4954      	ldr	r1, [pc, #336]	(2a6b68 <_ZN21ManagedBroadPhasePair24GetStaticCollisionNormalEv+0x1a4>)
  2a6a18:	f7d8 ebb8 	blx	27f18c <_stack+0x1ff18c>
  2a6a1c:	4952      	ldr	r1, [pc, #328]	(2a6b68 <_ZN21ManagedBroadPhasePair24GetStaticCollisionNormalEv+0x1a4>)
  2a6a1e:	4683      	mov	fp, r0
  2a6a20:	6de0      	ldr	r0, [r4, #92]
  2a6a22:	f7d8 ebb4 	blx	27f18c <_stack+0x1ff18c>
  2a6a26:	1c39      	adds	r1, r7, #0
  2a6a28:	1c04      	adds	r4, r0, #0
  2a6a2a:	4640      	mov	r0, r8
  2a6a2c:	f7d7 ef3a 	blx	27e8a4 <_stack+0x1fe8a4>
  2a6a30:	2308      	movs	r3, #8
  2a6a32:	9000      	str	r0, [sp, #0]
  2a6a34:	68b0      	ldr	r0, [r6, #8]
  2a6a36:	199b      	adds	r3, r3, r6
  2a6a38:	494b      	ldr	r1, [pc, #300]	(2a6b68 <_ZN21ManagedBroadPhasePair24GetStaticCollisionNormalEv+0x1a4>)
  2a6a3a:	4698      	mov	r8, r3
  2a6a3c:	f7d8 eba6 	blx	27f18c <_stack+0x1ff18c>
  2a6a40:	4643      	mov	r3, r8
  2a6a42:	9001      	str	r0, [sp, #4]
  2a6a44:	6858      	ldr	r0, [r3, #4]
  2a6a46:	4948      	ldr	r1, [pc, #288]	(2a6b68 <_ZN21ManagedBroadPhasePair24GetStaticCollisionNormalEv+0x1a4>)
  2a6a48:	f7d8 eba0 	blx	27f18c <_stack+0x1ff18c>
  2a6a4c:	1c39      	adds	r1, r7, #0
  2a6a4e:	9002      	str	r0, [sp, #8]
  2a6a50:	4650      	mov	r0, sl
  2a6a52:	f7d7 ef28 	blx	27e8a4 <_stack+0x1fe8a4>
  2a6a56:	2310      	movs	r3, #16
  2a6a58:	9003      	str	r0, [sp, #12]
  2a6a5a:	6930      	ldr	r0, [r6, #16]
  2a6a5c:	199b      	adds	r3, r3, r6
  2a6a5e:	4942      	ldr	r1, [pc, #264]	(2a6b68 <_ZN21ManagedBroadPhasePair24GetStaticCollisionNormalEv+0x1a4>)
  2a6a60:	4698      	mov	r8, r3
  2a6a62:	f7d8 eb94 	blx	27f18c <_stack+0x1ff18c>
  2a6a66:	4643      	mov	r3, r8
  2a6a68:	9004      	str	r0, [sp, #16]
  2a6a6a:	6858      	ldr	r0, [r3, #4]
  2a6a6c:	493e      	ldr	r1, [pc, #248]	(2a6b68 <_ZN21ManagedBroadPhasePair24GetStaticCollisionNormalEv+0x1a4>)
  2a6a6e:	f7d8 eb8e 	blx	27f18c <_stack+0x1ff18c>
  2a6a72:	1c39      	adds	r1, r7, #0
  2a6a74:	9005      	str	r0, [sp, #20]
  2a6a76:	4648      	mov	r0, r9
  2a6a78:	f7d7 ef14 	blx	27e8a4 <_stack+0x1fe8a4>
  2a6a7c:	4659      	mov	r1, fp
  2a6a7e:	1c06      	adds	r6, r0, #0
  2a6a80:	9801      	ldr	r0, [sp, #4]
  2a6a82:	f7d7 ef10 	blx	27e8a4 <_stack+0x1fe8a4>
  2a6a86:	1c21      	adds	r1, r4, #0
  2a6a88:	4681      	mov	r9, r0
  2a6a8a:	9802      	ldr	r0, [sp, #8]
  2a6a8c:	f7d7 ef0a 	blx	27e8a4 <_stack+0x1fe8a4>
  2a6a90:	9900      	ldr	r1, [sp, #0]
  2a6a92:	4682      	mov	sl, r0
  2a6a94:	9803      	ldr	r0, [sp, #12]
  2a6a96:	f7d7 ef06 	blx	27e8a4 <_stack+0x1fe8a4>
  2a6a9a:	4659      	mov	r1, fp
  2a6a9c:	1c07      	adds	r7, r0, #0
  2a6a9e:	9804      	ldr	r0, [sp, #16]
  2a6aa0:	f7d7 ef00 	blx	27e8a4 <_stack+0x1fe8a4>
  2a6aa4:	1c21      	adds	r1, r4, #0
  2a6aa6:	4680      	mov	r8, r0
  2a6aa8:	9805      	ldr	r0, [sp, #20]
  2a6aaa:	f7d7 eefc 	blx	27e8a4 <_stack+0x1fe8a4>
  2a6aae:	9900      	ldr	r1, [sp, #0]
  2a6ab0:	4683      	mov	fp, r0
  2a6ab2:	1c30      	adds	r0, r6, #0
  2a6ab4:	f7d7 eef6 	blx	27e8a4 <_stack+0x1fe8a4>
  2a6ab8:	2380      	movs	r3, #128
  2a6aba:	061b      	lsls	r3, r3, #24
  2a6abc:	1c19      	adds	r1, r3, #0
  2a6abe:	1c06      	adds	r6, r0, #0
  2a6ac0:	4459      	add	r1, fp
  2a6ac2:	1c38      	adds	r0, r7, #0
  2a6ac4:	f7d8 eb62 	blx	27f18c <_stack+0x1ff18c>
  2a6ac8:	1c31      	adds	r1, r6, #0
  2a6aca:	9000      	str	r0, [sp, #0]
  2a6acc:	4650      	mov	r0, sl
  2a6ace:	f7d8 eb5e 	blx	27f18c <_stack+0x1ff18c>
  2a6ad2:	1c01      	adds	r1, r0, #0
  2a6ad4:	9800      	ldr	r0, [sp, #0]
  2a6ad6:	f7d8 ea82 	blx	27efdc <_stack+0x1fefdc>
  2a6ada:	2380      	movs	r3, #128
  2a6adc:	061b      	lsls	r3, r3, #24
  2a6ade:	18f1      	adds	r1, r6, r3
  2a6ae0:	9007      	str	r0, [sp, #28]
  2a6ae2:	4648      	mov	r0, r9
  2a6ae4:	f7d8 eb52 	blx	27f18c <_stack+0x1ff18c>
  2a6ae8:	4641      	mov	r1, r8
  2a6aea:	1c06      	adds	r6, r0, #0
  2a6aec:	1c38      	adds	r0, r7, #0
  2a6aee:	f7d8 eb4e 	blx	27f18c <_stack+0x1ff18c>
  2a6af2:	1c01      	adds	r1, r0, #0
  2a6af4:	1c30      	adds	r0, r6, #0
  2a6af6:	f7d8 ea72 	blx	27efdc <_stack+0x1fefdc>
  2a6afa:	2380      	movs	r3, #128
  2a6afc:	061b      	lsls	r3, r3, #24
  2a6afe:	1c19      	adds	r1, r3, #0
  2a6b00:	ac07      	add	r4, sp, #28
  2a6b02:	4441      	add	r1, r8
  2a6b04:	6060      	str	r0, [r4, #4]
  2a6b06:	4650      	mov	r0, sl
  2a6b08:	f7d8 eb40 	blx	27f18c <_stack+0x1ff18c>
  2a6b0c:	4659      	mov	r1, fp
  2a6b0e:	1c06      	adds	r6, r0, #0
  2a6b10:	4648      	mov	r0, r9
  2a6b12:	f7d8 eb3c 	blx	27f18c <_stack+0x1ff18c>
  2a6b16:	1c01      	adds	r1, r0, #0
  2a6b18:	1c30      	adds	r0, r6, #0
  2a6b1a:	f7d8 ea60 	blx	27efdc <_stack+0x1fefdc>
  2a6b1e:	60a0      	str	r0, [r4, #8]
  2a6b20:	1c20      	adds	r0, r4, #0
  2a6b22:	f7e9 f9a9 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2a6b26:	6803      	ldr	r3, [r0, #0]
  2a6b28:	b00b      	add	sp, #44
  2a6b2a:	602b      	str	r3, [r5, #0]
  2a6b2c:	6843      	ldr	r3, [r0, #4]
  2a6b2e:	606b      	str	r3, [r5, #4]
  2a6b30:	6883      	ldr	r3, [r0, #8]
  2a6b32:	1c28      	adds	r0, r5, #0
  2a6b34:	60ab      	str	r3, [r5, #8]
  2a6b36:	bc3c      	pop	{r2, r3, r4, r5}
  2a6b38:	4690      	mov	r8, r2
  2a6b3a:	4699      	mov	r9, r3
  2a6b3c:	46a2      	mov	sl, r4
  2a6b3e:	46ab      	mov	fp, r5
  2a6b40:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a6b42:	68fb      	ldr	r3, [r7, #12]
  2a6b44:	4698      	mov	r8, r3
  2a6b46:	693b      	ldr	r3, [r7, #16]
  2a6b48:	69ff      	ldr	r7, [r7, #28]
  2a6b4a:	4640      	mov	r0, r8
  2a6b4c:	1c19      	adds	r1, r3, #0
  2a6b4e:	469a      	mov	sl, r3
  2a6b50:	f7d8 ea44 	blx	27efdc <_stack+0x1fefdc>
  2a6b54:	1c39      	adds	r1, r7, #0
  2a6b56:	f7d8 ea42 	blx	27efdc <_stack+0x1fefdc>
  2a6b5a:	4904      	ldr	r1, [pc, #16]	(2a6b6c <_ZN21ManagedBroadPhasePair24GetStaticCollisionNormalEv+0x1a8>)
  2a6b5c:	f7d8 eaaa 	blx	27f0b4 <_stack+0x1ff0b4>
  2a6b60:	46b9      	mov	r9, r7
  2a6b62:	1c07      	adds	r7, r0, #0
  2a6b64:	e756      	b.n	2a6a14 <_ZN21ManagedBroadPhasePair24GetStaticCollisionNormalEv+0x50>
  2a6b66:	46c0      	nop			(mov r8, r8)
  2a6b68:	42c80000 	.word	0x42c80000
  2a6b6c:	40400000 	.word	0x40400000
