/* _ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE
 * PhysicAttributes::GetNextRandomPos(int, int, glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57825
 * Address: 0x002b0ab1  Size: 0x752
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57825
 * Status: analysis listing
 */

002b0ab0 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE>:
  2b0ab0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b0ab2:	465f      	mov	r7, fp
  2b0ab4:	4656      	mov	r6, sl
  2b0ab6:	464d      	mov	r5, r9
  2b0ab8:	4644      	mov	r4, r8
  2b0aba:	b4f0      	push	{r4, r5, r6, r7}
  2b0abc:	4cc6      	ldr	r4, [pc, #792]	(2b0dd8 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x328>)
  2b0abe:	b09d      	sub	sp, #116
  2b0ac0:	9008      	str	r0, [sp, #32]
  2b0ac2:	46a1      	mov	r9, r4
  2b0ac4:	910d      	str	r1, [sp, #52]
  2b0ac6:	9307      	str	r3, [sp, #28]
  2b0ac8:	24d0      	movs	r4, #208
  2b0aca:	4362      	muls	r2, r4
  2b0acc:	6b0c      	ldr	r4, [r1, #48]
  2b0ace:	4dc3      	ldr	r5, [pc, #780]	(2b0ddc <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x32c>)
  2b0ad0:	44f9      	add	r9, pc
  2b0ad2:	18a4      	adds	r4, r4, r2
  2b0ad4:	8867      	ldrh	r7, [r4, #2]
  2b0ad6:	46aa      	mov	sl, r5
  2b0ad8:	4557      	cmp	r7, sl
  2b0ada:	d100      	bne.n	2b0ade <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x2e>
  2b0adc:	e378      	b.n	2b11d0 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x720>
  2b0ade:	2652      	movs	r6, #82
  2b0ae0:	5ba1      	ldrh	r1, [r4, r6]
  2b0ae2:	2054      	movs	r0, #84
  2b0ae4:	2350      	movs	r3, #80
  2b0ae6:	5a22      	ldrh	r2, [r4, r0]
  2b0ae8:	9109      	str	r1, [sp, #36]
  2b0aea:	5ae5      	ldrh	r5, [r4, r3]
  2b0aec:	4bbc      	ldr	r3, [pc, #752]	(2b0de0 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x330>)
  2b0aee:	4680      	mov	r8, r0
  2b0af0:	429d      	cmp	r5, r3
  2b0af2:	d100      	bne.n	2b0af6 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x46>
  2b0af4:	e1df      	b.n	2b0eb6 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x406>
  2b0af6:	9809      	ldr	r0, [sp, #36]
  2b0af8:	2103      	movs	r1, #3
  2b0afa:	0097      	lsls	r7, r2, #2
  2b0afc:	f7cd ee7e 	blx	27e7fc <_stack+0x1fe7fc>
  2b0b00:	4bb8      	ldr	r3, [pc, #736]	(2b0de4 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x334>)
  2b0b02:	4649      	mov	r1, r9
  2b0b04:	00ad      	lsls	r5, r5, #2
  2b0b06:	930b      	str	r3, [sp, #44]
  2b0b08:	58cb      	ldr	r3, [r1, r3]
  2b0b0a:	0040      	lsls	r0, r0, #1
  2b0b0c:	681a      	ldr	r2, [r3, #0]
  2b0b0e:	59d2      	ldr	r2, [r2, r7]
  2b0b10:	58aa      	ldr	r2, [r5, r2]
  2b0b12:	5a11      	ldrh	r1, [r2, r0]
  2b0b14:	4ab4      	ldr	r2, [pc, #720]	(2b0de8 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x338>)
  2b0b16:	400a      	ands	r2, r1
  2b0b18:	0051      	lsls	r1, r2, #1
  2b0b1a:	188a      	adds	r2, r1, r2
  2b0b1c:	53a2      	strh	r2, [r4, r6]
  2b0b1e:	681b      	ldr	r3, [r3, #0]
  2b0b20:	4642      	mov	r2, r8
  2b0b22:	4eb2      	ldr	r6, [pc, #712]	(2b0dec <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x33c>)
  2b0b24:	59db      	ldr	r3, [r3, r7]
  2b0b26:	58eb      	ldr	r3, [r5, r3]
  2b0b28:	5a1b      	ldrh	r3, [r3, r0]
  2b0b2a:	0b5b      	lsrs	r3, r3, #13
  2b0b2c:	52a3      	strh	r3, [r4, r2]
  2b0b2e:	9d07      	ldr	r5, [sp, #28]
  2b0b30:	4baf      	ldr	r3, [pc, #700]	(2b0df0 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x340>)
  2b0b32:	960c      	str	r6, [sp, #48]
  2b0b34:	00ad      	lsls	r5, r5, #2
  2b0b36:	9306      	str	r3, [sp, #24]
  2b0b38:	9504      	str	r5, [sp, #16]
  2b0b3a:	f7ce eb46 	blx	27f1c8 <_stack+0x1ff1c8>
  2b0b3e:	2103      	movs	r1, #3
  2b0b40:	f7ce e8f6 	blx	27ed30 <_stack+0x1fed30>
  2b0b44:	9105      	str	r1, [sp, #20]
  2b0b46:	990b      	ldr	r1, [sp, #44]
  2b0b48:	4648      	mov	r0, r9
  2b0b4a:	9a06      	ldr	r2, [sp, #24]
  2b0b4c:	5843      	ldr	r3, [r0, r1]
  2b0b4e:	9d0c      	ldr	r5, [sp, #48]
  2b0b50:	2601      	movs	r6, #1
  2b0b52:	681b      	ldr	r3, [r3, #0]
  2b0b54:	4276      	negs	r6, r6
  2b0b56:	9606      	str	r6, [sp, #24]
  2b0b58:	469b      	mov	fp, r3
  2b0b5a:	5883      	ldr	r3, [r0, r2]
  2b0b5c:	465e      	mov	r6, fp
  2b0b5e:	46cb      	mov	fp, r9
  2b0b60:	681f      	ldr	r7, [r3, #0]
  2b0b62:	9b04      	ldr	r3, [sp, #16]
  2b0b64:	18ff      	adds	r7, r7, r3
  2b0b66:	5943      	ldr	r3, [r0, r5]
  2b0b68:	9d05      	ldr	r5, [sp, #20]
  2b0b6a:	2000      	movs	r0, #0
  2b0b6c:	681b      	ldr	r3, [r3, #0]
  2b0b6e:	9004      	str	r0, [sp, #16]
  2b0b70:	930a      	str	r3, [sp, #40]
  2b0b72:	00ab      	lsls	r3, r5, #2
  2b0b74:	469a      	mov	sl, r3
  2b0b76:	2d02      	cmp	r5, #2
  2b0b78:	dd08      	ble.n	2b0b8c <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0xdc>
  2b0b7a:	9905      	ldr	r1, [sp, #20]
  2b0b7c:	2900      	cmp	r1, #0
  2b0b7e:	d100      	bne.n	2b0b82 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0xd2>
  2b0b80:	e140      	b.n	2b0e04 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x354>
  2b0b82:	2200      	movs	r2, #0
  2b0b84:	2301      	movs	r3, #1
  2b0b86:	4692      	mov	sl, r2
  2b0b88:	2500      	movs	r5, #0
  2b0b8a:	9304      	str	r3, [sp, #16]
  2b0b8c:	2054      	movs	r0, #84
  2b0b8e:	5a23      	ldrh	r3, [r4, r0]
  2b0b90:	2152      	movs	r1, #82
  2b0b92:	5a60      	ldrh	r0, [r4, r1]
  2b0b94:	009b      	lsls	r3, r3, #2
  2b0b96:	2103      	movs	r1, #3
  2b0b98:	4698      	mov	r8, r3
  2b0b9a:	f7ce ea62 	blx	27f060 <_stack+0x1ff060>
  2b0b9e:	4642      	mov	r2, r8
  2b0ba0:	58b3      	ldr	r3, [r6, r2]
  2b0ba2:	0400      	lsls	r0, r0, #16
  2b0ba4:	0c00      	lsrs	r0, r0, #16
  2b0ba6:	4681      	mov	r9, r0
  2b0ba8:	4650      	mov	r0, sl
  2b0baa:	581b      	ldr	r3, [r3, r0]
  2b0bac:	4649      	mov	r1, r9
  2b0bae:	004a      	lsls	r2, r1, #1
  2b0bb0:	5ad2      	ldrh	r2, [r2, r3]
  2b0bb2:	4b8d      	ldr	r3, [pc, #564]	(2b0de8 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x338>)
  2b0bb4:	4889      	ldr	r0, [pc, #548]	(2b0ddc <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x32c>)
  2b0bb6:	4013      	ands	r3, r2
  2b0bb8:	0059      	lsls	r1, r3, #1
  2b0bba:	18c9      	adds	r1, r1, r3
  2b0bbc:	468a      	mov	sl, r1
  2b0bbe:	1c6b      	adds	r3, r5, #1
  2b0bc0:	4582      	cmp	sl, r0
  2b0bc2:	d100      	bne.n	2b0bc6 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x116>
  2b0bc4:	e100      	b.n	2b0dc8 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x318>
  2b0bc6:	683b      	ldr	r3, [r7, #0]
  2b0bc8:	0b52      	lsrs	r2, r2, #13
  2b0bca:	0092      	lsls	r2, r2, #2
  2b0bcc:	58d0      	ldr	r0, [r2, r3]
  2b0bce:	4989      	ldr	r1, [pc, #548]	(2b0df4 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x344>)
  2b0bd0:	f7cd ecd6 	blx	27e580 <_stack+0x1fe580>
  2b0bd4:	1c6b      	adds	r3, r5, #1
  2b0bd6:	2800      	cmp	r0, #0
  2b0bd8:	d000      	beq.n	2b0bdc <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x12c>
  2b0bda:	e0f5      	b.n	2b0dc8 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x318>
  2b0bdc:	9909      	ldr	r1, [sp, #36]
  2b0bde:	458a      	cmp	sl, r1
  2b0be0:	d100      	bne.n	2b0be4 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x134>
  2b0be2:	e0f0      	b.n	2b0dc6 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x316>
  2b0be4:	9a07      	ldr	r2, [sp, #28]
  2b0be6:	2a01      	cmp	r2, #1
  2b0be8:	d000      	beq.n	2b0bec <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x13c>
  2b0bea:	e306      	b.n	2b11fa <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x74a>
  2b0bec:	980a      	ldr	r0, [sp, #40]
  2b0bee:	4641      	mov	r1, r8
  2b0bf0:	5842      	ldr	r2, [r0, r1]
  2b0bf2:	4648      	mov	r0, r9
  2b0bf4:	5c11      	ldrb	r1, [r2, r0]
  2b0bf6:	2203      	movs	r2, #3
  2b0bf8:	1c08      	adds	r0, r1, #0
  2b0bfa:	4010      	ands	r0, r2
  2b0bfc:	4283      	cmp	r3, r0
  2b0bfe:	d100      	bne.n	2b0c02 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x152>
  2b0c00:	e0e2      	b.n	2b0dc8 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x318>
  2b0c02:	1089      	asrs	r1, r1, #2
  2b0c04:	4011      	ands	r1, r2
  2b0c06:	428b      	cmp	r3, r1
  2b0c08:	d100      	bne.n	2b0c0c <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x15c>
  2b0c0a:	e0dd      	b.n	2b0dc8 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x318>
  2b0c0c:	46d9      	mov	r9, fp
  2b0c0e:	425a      	negs	r2, r3
  2b0c10:	4153      	adcs	r3, r2
  2b0c12:	46b3      	mov	fp, r6
  2b0c14:	9506      	str	r5, [sp, #24]
  2b0c16:	2500      	movs	r5, #0
  2b0c18:	2b00      	cmp	r3, #0
  2b0c1a:	d100      	bne.n	2b0c1e <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x16e>
  2b0c1c:	9d06      	ldr	r5, [sp, #24]
  2b0c1e:	9a07      	ldr	r2, [sp, #28]
  2b0c20:	2a01      	cmp	r2, #1
  2b0c22:	d100      	bne.n	2b0c26 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x176>
  2b0c24:	e25c      	b.n	2b10e0 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x630>
  2b0c26:	042d      	lsls	r5, r5, #16
  2b0c28:	2350      	movs	r3, #80
  2b0c2a:	0c2d      	lsrs	r5, r5, #16
  2b0c2c:	52e5      	strh	r5, [r4, r3]
  2b0c2e:	2354      	movs	r3, #84
  2b0c30:	5ae7      	ldrh	r7, [r4, r3]
  2b0c32:	2103      	movs	r1, #3
  2b0c34:	00bb      	lsls	r3, r7, #2
  2b0c36:	9305      	str	r3, [sp, #20]
  2b0c38:	2352      	movs	r3, #82
  2b0c3a:	5ae6      	ldrh	r6, [r4, r3]
  2b0c3c:	1c30      	adds	r0, r6, #0
  2b0c3e:	f7ce ea10 	blx	27f060 <_stack+0x1ff060>
  2b0c42:	0400      	lsls	r0, r0, #16
  2b0c44:	0c00      	lsrs	r0, r0, #16
  2b0c46:	9007      	str	r0, [sp, #28]
  2b0c48:	4b6b      	ldr	r3, [pc, #428]	(2b0df8 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x348>)
  2b0c4a:	4648      	mov	r0, r9
  2b0c4c:	00b9      	lsls	r1, r7, #2
  2b0c4e:	58c3      	ldr	r3, [r0, r3]
  2b0c50:	4688      	mov	r8, r1
  2b0c52:	681b      	ldr	r3, [r3, #0]
  2b0c54:	429f      	cmp	r7, r3
  2b0c56:	d100      	bne.n	2b0c5a <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x1aa>
  2b0c58:	e216      	b.n	2b1088 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x5d8>
  2b0c5a:	4a68      	ldr	r2, [pc, #416]	(2b0dfc <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x34c>)
  2b0c5c:	4648      	mov	r0, r9
  2b0c5e:	4641      	mov	r1, r8
  2b0c60:	5883      	ldr	r3, [r0, r2]
  2b0c62:	9204      	str	r2, [sp, #16]
  2b0c64:	4a66      	ldr	r2, [pc, #408]	(2b0e00 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x350>)
  2b0c66:	681b      	ldr	r3, [r3, #0]
  2b0c68:	4693      	mov	fp, r2
  2b0c6a:	585b      	ldr	r3, [r3, r1]
  2b0c6c:	4458      	add	r0, fp
  2b0c6e:	2103      	movs	r1, #3
  2b0c70:	4698      	mov	r8, r3
  2b0c72:	6803      	ldr	r3, [r0, #0]
  2b0c74:	1c68      	adds	r0, r5, #1
  2b0c76:	19ad      	adds	r5, r5, r6
  2b0c78:	681b      	ldr	r3, [r3, #0]
  2b0c7a:	006d      	lsls	r5, r5, #1
  2b0c7c:	469a      	mov	sl, r3
  2b0c7e:	f7ce e858 	blx	27ed30 <_stack+0x1fed30>
  2b0c82:	1989      	adds	r1, r1, r6
  2b0c84:	4642      	mov	r2, r8
  2b0c86:	0049      	lsls	r1, r1, #1
  2b0c88:	5a8b      	ldrh	r3, [r1, r2]
  2b0c8a:	005f      	lsls	r7, r3, #1
  2b0c8c:	18ff      	adds	r7, r7, r3
  2b0c8e:	5aab      	ldrh	r3, [r5, r2]
  2b0c90:	007f      	lsls	r7, r7, #1
  2b0c92:	4457      	add	r7, sl
  2b0c94:	005d      	lsls	r5, r3, #1
  2b0c96:	18ed      	adds	r5, r5, r3
  2b0c98:	006d      	lsls	r5, r5, #1
  2b0c9a:	4455      	add	r5, sl
  2b0c9c:	2600      	movs	r6, #0
  2b0c9e:	5fab      	ldrsh	r3, [r5, r6]
  2b0ca0:	2100      	movs	r1, #0
  2b0ca2:	5e78      	ldrsh	r0, [r7, r1]
  2b0ca4:	009b      	lsls	r3, r3, #2
  2b0ca6:	0080      	lsls	r0, r0, #2
  2b0ca8:	4698      	mov	r8, r3
  2b0caa:	f7ce e872 	blx	27ed90 <_stack+0x1fed90>
  2b0cae:	1c06      	adds	r6, r0, #0
  2b0cb0:	4640      	mov	r0, r8
  2b0cb2:	f7ce e86e 	blx	27ed90 <_stack+0x1fed90>
  2b0cb6:	1c01      	adds	r1, r0, #0
  2b0cb8:	1c30      	adds	r0, r6, #0
  2b0cba:	f7cd edf4 	blx	27e8a4 <_stack+0x1fe8a4>
  2b0cbe:	9006      	str	r0, [sp, #24]
  2b0cc0:	2202      	movs	r2, #2
  2b0cc2:	5eab      	ldrsh	r3, [r5, r2]
  2b0cc4:	009b      	lsls	r3, r3, #2
  2b0cc6:	469a      	mov	sl, r3
  2b0cc8:	2302      	movs	r3, #2
  2b0cca:	5ef8      	ldrsh	r0, [r7, r3]
  2b0ccc:	0080      	lsls	r0, r0, #2
  2b0cce:	f7ce e860 	blx	27ed90 <_stack+0x1fed90>
  2b0cd2:	1c06      	adds	r6, r0, #0
  2b0cd4:	4650      	mov	r0, sl
  2b0cd6:	f7ce e85c 	blx	27ed90 <_stack+0x1fed90>
  2b0cda:	1c01      	adds	r1, r0, #0
  2b0cdc:	1c30      	adds	r0, r6, #0
  2b0cde:	f7cd ede2 	blx	27e8a4 <_stack+0x1fe8a4>
  2b0ce2:	9009      	str	r0, [sp, #36]
  2b0ce4:	88ae      	ldrh	r6, [r5, #4]
  2b0ce6:	2504      	movs	r5, #4
  2b0ce8:	5f78      	ldrsh	r0, [r7, r5]
  2b0cea:	f7ce e852 	blx	27ed90 <_stack+0x1fed90>
  2b0cee:	0436      	lsls	r6, r6, #16
  2b0cf0:	1c05      	adds	r5, r0, #0
  2b0cf2:	1430      	asrs	r0, r6, #16
  2b0cf4:	f7ce e84c 	blx	27ed90 <_stack+0x1fed90>
  2b0cf8:	1c01      	adds	r1, r0, #0
  2b0cfa:	1c28      	adds	r0, r5, #0
  2b0cfc:	f7cd edd2 	blx	27e8a4 <_stack+0x1fe8a4>
  2b0d00:	990c      	ldr	r1, [sp, #48]
  2b0d02:	900b      	str	r0, [sp, #44]
  2b0d04:	4648      	mov	r0, r9
  2b0d06:	5843      	ldr	r3, [r0, r1]
  2b0d08:	9a05      	ldr	r2, [sp, #20]
  2b0d0a:	9807      	ldr	r0, [sp, #28]
  2b0d0c:	681b      	ldr	r3, [r3, #0]
  2b0d0e:	589b      	ldr	r3, [r3, r2]
  2b0d10:	5c1d      	ldrb	r5, [r3, r0]
  2b0d12:	09ad      	lsrs	r5, r5, #6
  2b0d14:	2d00      	cmp	r5, #0
  2b0d16:	d100      	bne.n	2b0d1a <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x26a>
  2b0d18:	e0c6      	b.n	2b0ea8 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x3f8>
  2b0d1a:	2356      	movs	r3, #86
  2b0d1c:	5ae0      	ldrh	r0, [r4, r3]
  2b0d1e:	4285      	cmp	r5, r0
  2b0d20:	da00      	bge.n	2b0d24 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x274>
  2b0d22:	e09d      	b.n	2b0e60 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x3b0>
  2b0d24:	f7ce e834 	blx	27ed90 <_stack+0x1fed90>
  2b0d28:	1c01      	adds	r1, r0, #0
  2b0d2a:	f7ce e958 	blx	27efdc <_stack+0x1fefdc>
  2b0d2e:	21fe      	movs	r1, #254
  2b0d30:	0589      	lsls	r1, r1, #22
  2b0d32:	f7cd edb8 	blx	27e8a4 <_stack+0x1fe8a4>
  2b0d36:	1c04      	adds	r4, r0, #0
  2b0d38:	1c28      	adds	r0, r5, #0
  2b0d3a:	f7ce e82a 	blx	27ed90 <_stack+0x1fed90>
  2b0d3e:	1c01      	adds	r1, r0, #0
  2b0d40:	f7ce e94c 	blx	27efdc <_stack+0x1fefdc>
  2b0d44:	1c01      	adds	r1, r0, #0
  2b0d46:	20fe      	movs	r0, #254
  2b0d48:	0580      	lsls	r0, r0, #22
  2b0d4a:	f7ce e9b4 	blx	27f0b4 <_stack+0x1ff0b4>
  2b0d4e:	1c05      	adds	r5, r0, #0
  2b0d50:	4640      	mov	r0, r8
  2b0d52:	f7ce e81e 	blx	27ed90 <_stack+0x1fed90>
  2b0d56:	9906      	ldr	r1, [sp, #24]
  2b0d58:	1c07      	adds	r7, r0, #0
  2b0d5a:	1c20      	adds	r0, r4, #0
  2b0d5c:	f7ce ea16 	blx	27f18c <_stack+0x1ff18c>
  2b0d60:	1c29      	adds	r1, r5, #0
  2b0d62:	f7ce ea14 	blx	27f18c <_stack+0x1ff18c>
  2b0d66:	1c01      	adds	r1, r0, #0
  2b0d68:	1c38      	adds	r0, r7, #0
  2b0d6a:	f7ce e938 	blx	27efdc <_stack+0x1fefdc>
  2b0d6e:	9908      	ldr	r1, [sp, #32]
  2b0d70:	6008      	str	r0, [r1, #0]
  2b0d72:	4650      	mov	r0, sl
  2b0d74:	f7ce e80c 	blx	27ed90 <_stack+0x1fed90>
  2b0d78:	9909      	ldr	r1, [sp, #36]
  2b0d7a:	1c07      	adds	r7, r0, #0
  2b0d7c:	1c20      	adds	r0, r4, #0
  2b0d7e:	f7ce ea06 	blx	27f18c <_stack+0x1ff18c>
  2b0d82:	1c29      	adds	r1, r5, #0
  2b0d84:	f7ce ea02 	blx	27f18c <_stack+0x1ff18c>
  2b0d88:	1c01      	adds	r1, r0, #0
  2b0d8a:	1c38      	adds	r0, r7, #0
  2b0d8c:	f7ce e926 	blx	27efdc <_stack+0x1fefdc>
  2b0d90:	9a08      	ldr	r2, [sp, #32]
  2b0d92:	6050      	str	r0, [r2, #4]
  2b0d94:	1430      	asrs	r0, r6, #16
  2b0d96:	f7cd effc 	blx	27ed90 <_stack+0x1fed90>
  2b0d9a:	990b      	ldr	r1, [sp, #44]
  2b0d9c:	1c06      	adds	r6, r0, #0
  2b0d9e:	1c20      	adds	r0, r4, #0
  2b0da0:	f7ce e9f4 	blx	27f18c <_stack+0x1ff18c>
  2b0da4:	1c29      	adds	r1, r5, #0
  2b0da6:	f7ce e9f2 	blx	27f18c <_stack+0x1ff18c>
  2b0daa:	1c01      	adds	r1, r0, #0
  2b0dac:	1c30      	adds	r0, r6, #0
  2b0dae:	f7ce e916 	blx	27efdc <_stack+0x1fefdc>
  2b0db2:	9b08      	ldr	r3, [sp, #32]
  2b0db4:	6098      	str	r0, [r3, #8]
  2b0db6:	9808      	ldr	r0, [sp, #32]
  2b0db8:	b01d      	add	sp, #116
  2b0dba:	bc3c      	pop	{r2, r3, r4, r5}
  2b0dbc:	4690      	mov	r8, r2
  2b0dbe:	4699      	mov	r9, r3
  2b0dc0:	46a2      	mov	sl, r4
  2b0dc2:	46ab      	mov	fp, r5
  2b0dc4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b0dc6:	9506      	str	r5, [sp, #24]
  2b0dc8:	9904      	ldr	r1, [sp, #16]
  2b0dca:	2900      	cmp	r1, #0
  2b0dcc:	d002      	beq.n	2b0dd4 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x324>
  2b0dce:	9a05      	ldr	r2, [sp, #20]
  2b0dd0:	429a      	cmp	r2, r3
  2b0dd2:	d017      	beq.n	2b0e04 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x354>
  2b0dd4:	1c1d      	adds	r5, r3, #0
  2b0dd6:	e6cc      	b.n	2b0b72 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0xc2>
  2b0dd8:	003c30b4 	.word	0x003c30b4
  2b0ddc:	00005ffd 	.word	0x00005ffd
  2b0de0:	0000ffff 	.word	0x0000ffff
  2b0de4:	00003640 	.word	0x00003640
  2b0de8:	00001fff 	.word	0x00001fff
  2b0dec:	00001f88 	.word	0x00001f88
  2b0df0:	00001e34 	.word	0x00001e34
  2b0df4:	4479c000 	.word	0x4479c000
  2b0df8:	00000f24 	.word	0x00000f24
  2b0dfc:	000024c4 	.word	0x000024c4
  2b0e00:	0000250c 	.word	0x0000250c
  2b0e04:	46d9      	mov	r9, fp
  2b0e06:	46b3      	mov	fp, r6
  2b0e08:	9b06      	ldr	r3, [sp, #24]
  2b0e0a:	3301      	adds	r3, #1
  2b0e0c:	425a      	negs	r2, r3
  2b0e0e:	4153      	adcs	r3, r2
  2b0e10:	2b00      	cmp	r3, #0
  2b0e12:	d100      	bne.n	2b0e16 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x366>
  2b0e14:	e702      	b.n	2b0c1c <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x16c>
  2b0e16:	9d07      	ldr	r5, [sp, #28]
  2b0e18:	2d01      	cmp	r5, #1
  2b0e1a:	d100      	bne.n	2b0e1e <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x36e>
  2b0e1c:	e6fb      	b.n	2b0c16 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x166>
  2b0e1e:	4be0      	ldr	r3, [pc, #896]	(2b11a0 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x6f0>)
  2b0e20:	4648      	mov	r0, r9
  2b0e22:	466f      	mov	r7, sp
  2b0e24:	58c6      	ldr	r6, [r0, r3]
  2b0e26:	ad18      	add	r5, sp, #96
  2b0e28:	2300      	movs	r3, #0
  2b0e2a:	376e      	adds	r7, #110
  2b0e2c:	8831      	ldrh	r1, [r6, #0]
  2b0e2e:	1c3a      	adds	r2, r7, #0
  2b0e30:	9300      	str	r3, [sp, #0]
  2b0e32:	9301      	str	r3, [sp, #4]
  2b0e34:	1c28      	adds	r0, r5, #0
  2b0e36:	9b26      	ldr	r3, [sp, #152]
  2b0e38:	f7fe fd04 	bl	2af844 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff>
  2b0e3c:	6832      	ldr	r2, [r6, #0]
  2b0e3e:	2354      	movs	r3, #84
  2b0e40:	52e2      	strh	r2, [r4, r3]
  2b0e42:	883a      	ldrh	r2, [r7, #0]
  2b0e44:	2352      	movs	r3, #82
  2b0e46:	52e2      	strh	r2, [r4, r3]
  2b0e48:	2301      	movs	r3, #1
  2b0e4a:	425b      	negs	r3, r3
  2b0e4c:	2250      	movs	r2, #80
  2b0e4e:	52a3      	strh	r3, [r4, r2]
  2b0e50:	9908      	ldr	r1, [sp, #32]
  2b0e52:	9b18      	ldr	r3, [sp, #96]
  2b0e54:	600b      	str	r3, [r1, #0]
  2b0e56:	686b      	ldr	r3, [r5, #4]
  2b0e58:	604b      	str	r3, [r1, #4]
  2b0e5a:	68ab      	ldr	r3, [r5, #8]
  2b0e5c:	608b      	str	r3, [r1, #8]
  2b0e5e:	e7aa      	b.n	2b0db6 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x306>
  2b0e60:	52e5      	strh	r5, [r4, r3]
  2b0e62:	2254      	movs	r2, #84
  2b0e64:	5aa1      	ldrh	r1, [r4, r2]
  2b0e66:	2350      	movs	r3, #80
  2b0e68:	2252      	movs	r2, #82
  2b0e6a:	5ae3      	ldrh	r3, [r4, r3]
  2b0e6c:	9e04      	ldr	r6, [sp, #16]
  2b0e6e:	5aa2      	ldrh	r2, [r4, r2]
  2b0e70:	464c      	mov	r4, r9
  2b0e72:	0089      	lsls	r1, r1, #2
  2b0e74:	189a      	adds	r2, r3, r2
  2b0e76:	59a3      	ldr	r3, [r4, r6]
  2b0e78:	0052      	lsls	r2, r2, #1
  2b0e7a:	1c28      	adds	r0, r5, #0
  2b0e7c:	681b      	ldr	r3, [r3, #0]
  2b0e7e:	58cb      	ldr	r3, [r1, r3]
  2b0e80:	4649      	mov	r1, r9
  2b0e82:	4459      	add	r1, fp
  2b0e84:	5ad3      	ldrh	r3, [r2, r3]
  2b0e86:	680a      	ldr	r2, [r1, #0]
  2b0e88:	0059      	lsls	r1, r3, #1
  2b0e8a:	6812      	ldr	r2, [r2, #0]
  2b0e8c:	18cb      	adds	r3, r1, r3
  2b0e8e:	005b      	lsls	r3, r3, #1
  2b0e90:	18d3      	adds	r3, r2, r3
  2b0e92:	2400      	movs	r4, #0
  2b0e94:	5f1a      	ldrsh	r2, [r3, r4]
  2b0e96:	0092      	lsls	r2, r2, #2
  2b0e98:	4690      	mov	r8, r2
  2b0e9a:	2602      	movs	r6, #2
  2b0e9c:	5f9a      	ldrsh	r2, [r3, r6]
  2b0e9e:	889e      	ldrh	r6, [r3, #4]
  2b0ea0:	0092      	lsls	r2, r2, #2
  2b0ea2:	4692      	mov	sl, r2
  2b0ea4:	0436      	lsls	r6, r6, #16
  2b0ea6:	e73d      	b.n	2b0d24 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x274>
  2b0ea8:	2356      	movs	r3, #86
  2b0eaa:	5ae0      	ldrh	r0, [r4, r3]
  2b0eac:	2501      	movs	r5, #1
  2b0eae:	4285      	cmp	r5, r0
  2b0eb0:	db00      	blt.n	2b0eb4 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x404>
  2b0eb2:	e737      	b.n	2b0d24 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x274>
  2b0eb4:	e7d4      	b.n	2b0e60 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x3b0>
  2b0eb6:	4bbb      	ldr	r3, [pc, #748]	(2b11a4 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x6f4>)
  2b0eb8:	464e      	mov	r6, r9
  2b0eba:	8822      	ldrh	r2, [r4, #0]
  2b0ebc:	930b      	str	r3, [sp, #44]
  2b0ebe:	58f3      	ldr	r3, [r6, r3]
  2b0ec0:	1c38      	adds	r0, r7, #0
  2b0ec2:	2103      	movs	r1, #3
  2b0ec4:	0095      	lsls	r5, r2, #2
  2b0ec6:	681e      	ldr	r6, [r3, #0]
  2b0ec8:	9211      	str	r2, [sp, #68]
  2b0eca:	f7ce e8ca 	blx	27f060 <_stack+0x1ff060>
  2b0ece:	49b6      	ldr	r1, [pc, #728]	(2b11a8 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x6f8>)
  2b0ed0:	464a      	mov	r2, r9
  2b0ed2:	0400      	lsls	r0, r0, #16
  2b0ed4:	5853      	ldr	r3, [r2, r1]
  2b0ed6:	0c00      	lsrs	r0, r0, #16
  2b0ed8:	9013      	str	r0, [sp, #76]
  2b0eda:	0040      	lsls	r0, r0, #1
  2b0edc:	9005      	str	r0, [sp, #20]
  2b0ede:	9807      	ldr	r0, [sp, #28]
  2b0ee0:	9106      	str	r1, [sp, #24]
  2b0ee2:	681b      	ldr	r3, [r3, #0]
  2b0ee4:	49b1      	ldr	r1, [pc, #708]	(2b11ac <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x6fc>)
  2b0ee6:	0080      	lsls	r0, r0, #2
  2b0ee8:	9004      	str	r0, [sp, #16]
  2b0eea:	18c0      	adds	r0, r0, r3
  2b0eec:	5853      	ldr	r3, [r2, r1]
  2b0eee:	4680      	mov	r8, r0
  2b0ef0:	48af      	ldr	r0, [pc, #700]	(2b11b0 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x700>)
  2b0ef2:	681b      	ldr	r3, [r3, #0]
  2b0ef4:	910c      	str	r1, [sp, #48]
  2b0ef6:	46a2      	mov	sl, r4
  2b0ef8:	195b      	adds	r3, r3, r5
  2b0efa:	9317      	str	r3, [sp, #92]
  2b0efc:	4bad      	ldr	r3, [pc, #692]	(2b11b4 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x704>)
  2b0efe:	4644      	mov	r4, r8
  2b0f00:	46b8      	mov	r8, r7
  2b0f02:	58d3      	ldr	r3, [r2, r3]
  2b0f04:	681b      	ldr	r3, [r3, #0]
  2b0f06:	9312      	str	r3, [sp, #72]
  2b0f08:	4bab      	ldr	r3, [pc, #684]	(2b11b8 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x708>)
  2b0f0a:	58d3      	ldr	r3, [r2, r3]
  2b0f0c:	007a      	lsls	r2, r7, #1
  2b0f0e:	1c17      	adds	r7, r2, #0
  2b0f10:	681b      	ldr	r3, [r3, #0]
  2b0f12:	195b      	adds	r3, r3, r5
  2b0f14:	9316      	str	r3, [sp, #88]
  2b0f16:	2300      	movs	r3, #0
  2b0f18:	5975      	ldr	r5, [r6, r5]
  2b0f1a:	2601      	movs	r6, #1
  2b0f1c:	9314      	str	r3, [sp, #80]
  2b0f1e:	9015      	str	r0, [sp, #84]
  2b0f20:	682b      	ldr	r3, [r5, #0]
  2b0f22:	9805      	ldr	r0, [sp, #20]
  2b0f24:	1e71      	subs	r1, r6, #1
  2b0f26:	468b      	mov	fp, r1
  2b0f28:	5a1a      	ldrh	r2, [r3, r0]
  2b0f2a:	4ba4      	ldr	r3, [pc, #656]	(2b11bc <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x70c>)
  2b0f2c:	4013      	ands	r3, r2
  2b0f2e:	0059      	lsls	r1, r3, #1
  2b0f30:	18cb      	adds	r3, r1, r3
  2b0f32:	49a3      	ldr	r1, [pc, #652]	(2b11c0 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x710>)
  2b0f34:	428b      	cmp	r3, r1
  2b0f36:	d100      	bne.n	2b0f3a <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x48a>
  2b0f38:	e093      	b.n	2b1062 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x5b2>
  2b0f3a:	6823      	ldr	r3, [r4, #0]
  2b0f3c:	0b52      	lsrs	r2, r2, #13
  2b0f3e:	0092      	lsls	r2, r2, #2
  2b0f40:	58d0      	ldr	r0, [r2, r3]
  2b0f42:	49a0      	ldr	r1, [pc, #640]	(2b11c4 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x714>)
  2b0f44:	f7cd eb1c 	blx	27e580 <_stack+0x1fe580>
  2b0f48:	2800      	cmp	r0, #0
  2b0f4a:	d000      	beq.n	2b0f4e <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x49e>
  2b0f4c:	e089      	b.n	2b1062 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x5b2>
  2b0f4e:	9a07      	ldr	r2, [sp, #28]
  2b0f50:	2a01      	cmp	r2, #1
  2b0f52:	d100      	bne.n	2b0f56 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x4a6>
  2b0f54:	e114      	b.n	2b1180 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x6d0>
  2b0f56:	9a16      	ldr	r2, [sp, #88]
  2b0f58:	9812      	ldr	r0, [sp, #72]
  2b0f5a:	2103      	movs	r1, #3
  2b0f5c:	6812      	ldr	r2, [r2, #0]
  2b0f5e:	9203      	str	r2, [sp, #12]
  2b0f60:	5bd3      	ldrh	r3, [r2, r7]
  2b0f62:	005a      	lsls	r2, r3, #1
  2b0f64:	18d3      	adds	r3, r2, r3
  2b0f66:	005b      	lsls	r3, r3, #1
  2b0f68:	18c3      	adds	r3, r0, r3
  2b0f6a:	1c30      	adds	r0, r6, #0
  2b0f6c:	930e      	str	r3, [sp, #56]
  2b0f6e:	f7cd eee0 	blx	27ed30 <_stack+0x1fed30>
  2b0f72:	9803      	ldr	r0, [sp, #12]
  2b0f74:	4642      	mov	r2, r8
  2b0f76:	188b      	adds	r3, r1, r2
  2b0f78:	005b      	lsls	r3, r3, #1
  2b0f7a:	5a1b      	ldrh	r3, [r3, r0]
  2b0f7c:	9912      	ldr	r1, [sp, #72]
  2b0f7e:	005a      	lsls	r2, r3, #1
  2b0f80:	18d3      	adds	r3, r2, r3
  2b0f82:	005b      	lsls	r3, r3, #1
  2b0f84:	9a0e      	ldr	r2, [sp, #56]
  2b0f86:	18cb      	adds	r3, r1, r3
  2b0f88:	930a      	str	r3, [sp, #40]
  2b0f8a:	2300      	movs	r3, #0
  2b0f8c:	5ed0      	ldrsh	r0, [r2, r3]
  2b0f8e:	0080      	lsls	r0, r0, #2
  2b0f90:	f7cd eefe 	blx	27ed90 <_stack+0x1fed90>
  2b0f94:	990a      	ldr	r1, [sp, #40]
  2b0f96:	900f      	str	r0, [sp, #60]
  2b0f98:	2200      	movs	r2, #0
  2b0f9a:	5e88      	ldrsh	r0, [r1, r2]
  2b0f9c:	0080      	lsls	r0, r0, #2
  2b0f9e:	f7cd eef8 	blx	27ed90 <_stack+0x1fed90>
  2b0fa2:	1c01      	adds	r1, r0, #0
  2b0fa4:	980f      	ldr	r0, [sp, #60]
  2b0fa6:	f7ce e81a 	blx	27efdc <_stack+0x1fefdc>
  2b0faa:	21fc      	movs	r1, #252
  2b0fac:	0589      	lsls	r1, r1, #22
  2b0fae:	f7ce e8ee 	blx	27f18c <_stack+0x1ff18c>
  2b0fb2:	9b26      	ldr	r3, [sp, #152]
  2b0fb4:	6819      	ldr	r1, [r3, #0]
  2b0fb6:	f7cd ec76 	blx	27e8a4 <_stack+0x1fe8a4>
  2b0fba:	990e      	ldr	r1, [sp, #56]
  2b0fbc:	900f      	str	r0, [sp, #60]
  2b0fbe:	2202      	movs	r2, #2
  2b0fc0:	5e88      	ldrsh	r0, [r1, r2]
  2b0fc2:	0080      	lsls	r0, r0, #2
  2b0fc4:	f7cd eee4 	blx	27ed90 <_stack+0x1fed90>
  2b0fc8:	9b0a      	ldr	r3, [sp, #40]
  2b0fca:	9010      	str	r0, [sp, #64]
  2b0fcc:	2102      	movs	r1, #2
  2b0fce:	5e58      	ldrsh	r0, [r3, r1]
  2b0fd0:	0080      	lsls	r0, r0, #2
  2b0fd2:	f7cd eede 	blx	27ed90 <_stack+0x1fed90>
  2b0fd6:	1c01      	adds	r1, r0, #0
  2b0fd8:	9810      	ldr	r0, [sp, #64]
  2b0fda:	f7ce e800 	blx	27efdc <_stack+0x1fefdc>
  2b0fde:	21fc      	movs	r1, #252
  2b0fe0:	0589      	lsls	r1, r1, #22
  2b0fe2:	f7ce e8d4 	blx	27f18c <_stack+0x1ff18c>
  2b0fe6:	9a26      	ldr	r2, [sp, #152]
  2b0fe8:	6851      	ldr	r1, [r2, #4]
  2b0fea:	f7cd ec5c 	blx	27e8a4 <_stack+0x1fe8a4>
  2b0fee:	9b0e      	ldr	r3, [sp, #56]
  2b0ff0:	9010      	str	r0, [sp, #64]
  2b0ff2:	2104      	movs	r1, #4
  2b0ff4:	5e58      	ldrsh	r0, [r3, r1]
  2b0ff6:	f7cd eecc 	blx	27ed90 <_stack+0x1fed90>
  2b0ffa:	900e      	str	r0, [sp, #56]
  2b0ffc:	9a0a      	ldr	r2, [sp, #40]
  2b0ffe:	2304      	movs	r3, #4
  2b1000:	5ed0      	ldrsh	r0, [r2, r3]
  2b1002:	f7cd eec6 	blx	27ed90 <_stack+0x1fed90>
  2b1006:	1c01      	adds	r1, r0, #0
  2b1008:	980e      	ldr	r0, [sp, #56]
  2b100a:	f7cd efe8 	blx	27efdc <_stack+0x1fefdc>
  2b100e:	21fc      	movs	r1, #252
  2b1010:	0589      	lsls	r1, r1, #22
  2b1012:	f7ce e8bc 	blx	27f18c <_stack+0x1ff18c>
  2b1016:	9a26      	ldr	r2, [sp, #152]
  2b1018:	6891      	ldr	r1, [r2, #8]
  2b101a:	f7cd ec44 	blx	27e8a4 <_stack+0x1fe8a4>
  2b101e:	900a      	str	r0, [sp, #40]
  2b1020:	980f      	ldr	r0, [sp, #60]
  2b1022:	1c01      	adds	r1, r0, #0
  2b1024:	f7ce e8b2 	blx	27f18c <_stack+0x1ff18c>
  2b1028:	900e      	str	r0, [sp, #56]
  2b102a:	9810      	ldr	r0, [sp, #64]
  2b102c:	1c01      	adds	r1, r0, #0
  2b102e:	f7ce e8ae 	blx	27f18c <_stack+0x1ff18c>
  2b1032:	1c01      	adds	r1, r0, #0
  2b1034:	980e      	ldr	r0, [sp, #56]
  2b1036:	f7cd efd2 	blx	27efdc <_stack+0x1fefdc>
  2b103a:	900e      	str	r0, [sp, #56]
  2b103c:	980a      	ldr	r0, [sp, #40]
  2b103e:	1c01      	adds	r1, r0, #0
  2b1040:	f7ce e8a4 	blx	27f18c <_stack+0x1ff18c>
  2b1044:	1c01      	adds	r1, r0, #0
  2b1046:	980e      	ldr	r0, [sp, #56]
  2b1048:	f7cd efc8 	blx	27efdc <_stack+0x1fefdc>
  2b104c:	900a      	str	r0, [sp, #40]
  2b104e:	990a      	ldr	r1, [sp, #40]
  2b1050:	9815      	ldr	r0, [sp, #84]
  2b1052:	f7cd ebf2 	blx	27e838 <_stack+0x1fe838>
  2b1056:	2800      	cmp	r0, #0
  2b1058:	d003      	beq.n	2b1062 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x5b2>
  2b105a:	980a      	ldr	r0, [sp, #40]
  2b105c:	465b      	mov	r3, fp
  2b105e:	9314      	str	r3, [sp, #80]
  2b1060:	9015      	str	r0, [sp, #84]
  2b1062:	3601      	adds	r6, #1
  2b1064:	3504      	adds	r5, #4
  2b1066:	3702      	adds	r7, #2
  2b1068:	2e04      	cmp	r6, #4
  2b106a:	d000      	beq.n	2b106e <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x5be>
  2b106c:	e758      	b.n	2b0f20 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x470>
  2b106e:	a914      	add	r1, sp, #80
  2b1070:	8809      	ldrh	r1, [r1, #0]
  2b1072:	4654      	mov	r4, sl
  2b1074:	2350      	movs	r3, #80
  2b1076:	52e1      	strh	r1, [r4, r3]
  2b1078:	4647      	mov	r7, r8
  2b107a:	2352      	movs	r3, #82
  2b107c:	52e7      	strh	r7, [r4, r3]
  2b107e:	aa11      	add	r2, sp, #68
  2b1080:	8812      	ldrh	r2, [r2, #0]
  2b1082:	2354      	movs	r3, #84
  2b1084:	52e2      	strh	r2, [r4, r3]
  2b1086:	e558      	b.n	2b0b3a <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x8a>
  2b1088:	4b4f      	ldr	r3, [pc, #316]	(2b11c8 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x718>)
  2b108a:	990b      	ldr	r1, [sp, #44]
  2b108c:	58c2      	ldr	r2, [r0, r3]
  2b108e:	5843      	ldr	r3, [r0, r1]
  2b1090:	9805      	ldr	r0, [sp, #20]
  2b1092:	00a9      	lsls	r1, r5, #2
  2b1094:	681b      	ldr	r3, [r3, #0]
  2b1096:	6812      	ldr	r2, [r2, #0]
  2b1098:	581b      	ldr	r3, [r3, r0]
  2b109a:	9807      	ldr	r0, [sp, #28]
  2b109c:	58cb      	ldr	r3, [r1, r3]
  2b109e:	0041      	lsls	r1, r0, #1
  2b10a0:	5acb      	ldrh	r3, [r1, r3]
  2b10a2:	0b5b      	lsrs	r3, r3, #13
  2b10a4:	429a      	cmp	r2, r3
  2b10a6:	d000      	beq.n	2b10aa <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x5fa>
  2b10a8:	e5d7      	b.n	2b0c5a <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x1aa>
  2b10aa:	990d      	ldr	r1, [sp, #52]
  2b10ac:	6b8b      	ldr	r3, [r1, #56]
  2b10ae:	2b00      	cmp	r3, #0
  2b10b0:	dd00      	ble.n	2b10b4 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x604>
  2b10b2:	e5d2      	b.n	2b0c5a <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x1aa>
  2b10b4:	2201      	movs	r2, #1
  2b10b6:	2358      	movs	r3, #88
  2b10b8:	54e2      	strb	r2, [r4, r3]
  2b10ba:	4b44      	ldr	r3, [pc, #272]	(2b11cc <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x71c>)
  2b10bc:	2252      	movs	r2, #82
  2b10be:	638b      	str	r3, [r1, #56]
  2b10c0:	2354      	movs	r3, #84
  2b10c2:	5aa6      	ldrh	r6, [r4, r2]
  2b10c4:	5ae3      	ldrh	r3, [r4, r3]
  2b10c6:	2250      	movs	r2, #80
  2b10c8:	1c30      	adds	r0, r6, #0
  2b10ca:	009b      	lsls	r3, r3, #2
  2b10cc:	2103      	movs	r1, #3
  2b10ce:	5aa5      	ldrh	r5, [r4, r2]
  2b10d0:	4698      	mov	r8, r3
  2b10d2:	9305      	str	r3, [sp, #20]
  2b10d4:	f7cd efc4 	blx	27f060 <_stack+0x1ff060>
  2b10d8:	0400      	lsls	r0, r0, #16
  2b10da:	0c00      	lsrs	r0, r0, #16
  2b10dc:	9007      	str	r0, [sp, #28]
  2b10de:	e5bc      	b.n	2b0c5a <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x1aa>
  2b10e0:	2354      	movs	r3, #84
  2b10e2:	5ae6      	ldrh	r6, [r4, r3]
  2b10e4:	2052      	movs	r0, #82
  2b10e6:	4680      	mov	r8, r0
  2b10e8:	9606      	str	r6, [sp, #24]
  2b10ea:	5a21      	ldrh	r1, [r4, r0]
  2b10ec:	469a      	mov	sl, r3
  2b10ee:	00b7      	lsls	r7, r6, #2
  2b10f0:	9104      	str	r1, [sp, #16]
  2b10f2:	1c08      	adds	r0, r1, #0
  2b10f4:	2103      	movs	r1, #3
  2b10f6:	f7cd efb4 	blx	27f060 <_stack+0x1ff060>
  2b10fa:	9e0a      	ldr	r6, [sp, #40]
  2b10fc:	0403      	lsls	r3, r0, #16
  2b10fe:	0c1b      	lsrs	r3, r3, #16
  2b1100:	59f1      	ldr	r1, [r6, r7]
  2b1102:	1c6a      	adds	r2, r5, #1
  2b1104:	5cc9      	ldrb	r1, [r1, r3]
  2b1106:	0689      	lsls	r1, r1, #26
  2b1108:	0f89      	lsrs	r1, r1, #30
  2b110a:	428a      	cmp	r2, r1
  2b110c:	d000      	beq.n	2b1110 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x660>
  2b110e:	e58a      	b.n	2b0c26 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x176>
  2b1110:	4658      	mov	r0, fp
  2b1112:	0059      	lsls	r1, r3, #1
  2b1114:	59c3      	ldr	r3, [r0, r7]
  2b1116:	00aa      	lsls	r2, r5, #2
  2b1118:	4645      	mov	r5, r8
  2b111a:	589b      	ldr	r3, [r3, r2]
  2b111c:	4648      	mov	r0, r9
  2b111e:	5a5e      	ldrh	r6, [r3, r1]
  2b1120:	4b26      	ldr	r3, [pc, #152]	(2b11bc <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x70c>)
  2b1122:	401e      	ands	r6, r3
  2b1124:	469b      	mov	fp, r3
  2b1126:	0073      	lsls	r3, r6, #1
  2b1128:	199e      	adds	r6, r3, r6
  2b112a:	5366      	strh	r6, [r4, r5]
  2b112c:	9b0b      	ldr	r3, [sp, #44]
  2b112e:	58c5      	ldr	r5, [r0, r3]
  2b1130:	4650      	mov	r0, sl
  2b1132:	682b      	ldr	r3, [r5, #0]
  2b1134:	59db      	ldr	r3, [r3, r7]
  2b1136:	589b      	ldr	r3, [r3, r2]
  2b1138:	5a5f      	ldrh	r7, [r3, r1]
  2b113a:	2103      	movs	r1, #3
  2b113c:	0b7f      	lsrs	r7, r7, #13
  2b113e:	5227      	strh	r7, [r4, r0]
  2b1140:	00ba      	lsls	r2, r7, #2
  2b1142:	1c30      	adds	r0, r6, #0
  2b1144:	9205      	str	r2, [sp, #20]
  2b1146:	f7cd ef8c 	blx	27f060 <_stack+0x1ff060>
  2b114a:	682b      	ldr	r3, [r5, #0]
  2b114c:	0400      	lsls	r0, r0, #16
  2b114e:	9d05      	ldr	r5, [sp, #20]
  2b1150:	0c00      	lsrs	r0, r0, #16
  2b1152:	9007      	str	r0, [sp, #28]
  2b1154:	595b      	ldr	r3, [r3, r5]
  2b1156:	0040      	lsls	r0, r0, #1
  2b1158:	4680      	mov	r8, r0
  2b115a:	46dc      	mov	ip, fp
  2b115c:	2000      	movs	r0, #0
  2b115e:	681a      	ldr	r2, [r3, #0]
  2b1160:	4645      	mov	r5, r8
  2b1162:	5b51      	ldrh	r1, [r2, r5]
  2b1164:	4662      	mov	r2, ip
  2b1166:	400a      	ands	r2, r1
  2b1168:	0055      	lsls	r5, r2, #1
  2b116a:	18aa      	adds	r2, r5, r2
  2b116c:	9d04      	ldr	r5, [sp, #16]
  2b116e:	42aa      	cmp	r2, r5
  2b1170:	d036      	beq.n	2b11e0 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x730>
  2b1172:	3001      	adds	r0, #1
  2b1174:	3304      	adds	r3, #4
  2b1176:	2803      	cmp	r0, #3
  2b1178:	d1f1      	bne.n	2b115e <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x6ae>
  2b117a:	2350      	movs	r3, #80
  2b117c:	5ae5      	ldrh	r5, [r4, r3]
  2b117e:	e563      	b.n	2b0c48 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x198>
  2b1180:	9817      	ldr	r0, [sp, #92]
  2b1182:	9913      	ldr	r1, [sp, #76]
  2b1184:	6803      	ldr	r3, [r0, #0]
  2b1186:	5c5a      	ldrb	r2, [r3, r1]
  2b1188:	2303      	movs	r3, #3
  2b118a:	1c11      	adds	r1, r2, #0
  2b118c:	4019      	ands	r1, r3
  2b118e:	42b1      	cmp	r1, r6
  2b1190:	d100      	bne.n	2b1194 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x6e4>
  2b1192:	e766      	b.n	2b1062 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x5b2>
  2b1194:	1092      	asrs	r2, r2, #2
  2b1196:	401a      	ands	r2, r3
  2b1198:	42b2      	cmp	r2, r6
  2b119a:	d000      	beq.n	2b119e <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x6ee>
  2b119c:	e6db      	b.n	2b0f56 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x4a6>
  2b119e:	e760      	b.n	2b1062 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x5b2>
  2b11a0:	00001b2c 	.word	0x00001b2c
  2b11a4:	00003640 	.word	0x00003640
  2b11a8:	00001e34 	.word	0x00001e34
  2b11ac:	00001f88 	.word	0x00001f88
  2b11b0:	4b18967f 	.word	0x4b18967f
  2b11b4:	0000250c 	.word	0x0000250c
  2b11b8:	000024c4 	.word	0x000024c4
  2b11bc:	00001fff 	.word	0x00001fff
  2b11c0:	00005ffd 	.word	0x00005ffd
  2b11c4:	4479c000 	.word	0x4479c000
  2b11c8:	00001b10 	.word	0x00001b10
  2b11cc:	00001388 	.word	0x00001388
  2b11d0:	9e26      	ldr	r6, [sp, #152]
  2b11d2:	6833      	ldr	r3, [r6, #0]
  2b11d4:	6003      	str	r3, [r0, #0]
  2b11d6:	6873      	ldr	r3, [r6, #4]
  2b11d8:	6043      	str	r3, [r0, #4]
  2b11da:	68b3      	ldr	r3, [r6, #8]
  2b11dc:	6083      	str	r3, [r0, #8]
  2b11de:	e5ea      	b.n	2b0db6 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x306>
  2b11e0:	9a06      	ldr	r2, [sp, #24]
  2b11e2:	0b49      	lsrs	r1, r1, #13
  2b11e4:	428a      	cmp	r2, r1
  2b11e6:	d1c4      	bne.n	2b1172 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x6c2>
  2b11e8:	3001      	adds	r0, #1
  2b11ea:	2103      	movs	r1, #3
  2b11ec:	f7cd eda0 	blx	27ed30 <_stack+0x1fed30>
  2b11f0:	040d      	lsls	r5, r1, #16
  2b11f2:	0c2d      	lsrs	r5, r5, #16
  2b11f4:	2350      	movs	r3, #80
  2b11f6:	52e5      	strh	r5, [r4, r3]
  2b11f8:	e526      	b.n	2b0c48 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x198>
  2b11fa:	46d9      	mov	r9, fp
  2b11fc:	9506      	str	r5, [sp, #24]
  2b11fe:	46b3      	mov	fp, r6
  2b1200:	e602      	b.n	2b0e08 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE+0x358>
