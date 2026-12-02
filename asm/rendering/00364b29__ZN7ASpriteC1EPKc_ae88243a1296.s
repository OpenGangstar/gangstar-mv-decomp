/* _ZN7ASpriteC1EPKc
 * ASprite::ASprite(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71924
 * Address: 0x00364b29  Size: 0x2b8
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71924
 * Status: analysis listing
 */

00364b28 <_ZN7ASpriteC1EPKc>:
  364b28:	b5f0      	push	{r4, r5, r6, r7, lr}
  364b2a:	465f      	mov	r7, fp
  364b2c:	4656      	mov	r6, sl
  364b2e:	464d      	mov	r5, r9
  364b30:	4644      	mov	r4, r8
  364b32:	b4f0      	push	{r4, r5, r6, r7}
  364b34:	4fa2      	ldr	r7, [pc, #648]	(364dc0 <_ZN7ASpriteC1EPKc+0x298>)
  364b36:	1c0d      	adds	r5, r1, #0
  364b38:	49a2      	ldr	r1, [pc, #648]	(364dc4 <_ZN7ASpriteC1EPKc+0x29c>)
  364b3a:	447f      	add	r7, pc
  364b3c:	b0df      	sub	sp, #380
  364b3e:	587b      	ldr	r3, [r7, r1]
  364b40:	2400      	movs	r4, #0
  364b42:	2220      	movs	r2, #32
  364b44:	681b      	ldr	r3, [r3, #0]
  364b46:	4689      	mov	r9, r1
  364b48:	499f      	ldr	r1, [pc, #636]	(364dc8 <_ZN7ASpriteC1EPKc+0x2a0>)
  364b4a:	935d      	str	r3, [sp, #372]
  364b4c:	4b9f      	ldr	r3, [pc, #636]	(364dcc <_ZN7ASpriteC1EPKc+0x2a4>)
  364b4e:	5484      	strb	r4, [r0, r2]
  364b50:	2221      	movs	r2, #33
  364b52:	58fb      	ldr	r3, [r7, r3]
  364b54:	1c06      	adds	r6, r0, #0
  364b56:	6044      	str	r4, [r0, #4]
  364b58:	3308      	adds	r3, #8
  364b5a:	6003      	str	r3, [r0, #0]
  364b5c:	2301      	movs	r3, #1
  364b5e:	7203      	strb	r3, [r0, #8]
  364b60:	5483      	strb	r3, [r0, r2]
  364b62:	425b      	negs	r3, r3
  364b64:	60c4      	str	r4, [r0, #12]
  364b66:	6244      	str	r4, [r0, #36]
  364b68:	6284      	str	r4, [r0, #40]
  364b6a:	62c3      	str	r3, [r0, #44]
  364b6c:	6303      	str	r3, [r0, #48]
  364b6e:	1879      	adds	r1, r7, r1
  364b70:	1c28      	adds	r0, r5, #0
  364b72:	f71a ea4c 	blx	27f00c <_stack+0x1ff00c>
  364b76:	2800      	cmp	r0, #0
  364b78:	d014      	beq.n	364ba4 <_ZN7ASpriteC1EPKc+0x7c>
  364b7a:	1b40      	subs	r0, r0, r5
  364b7c:	4682      	mov	sl, r0
  364b7e:	aa09      	add	r2, sp, #36
  364b80:	4690      	mov	r8, r2
  364b82:	1c29      	adds	r1, r5, #0
  364b84:	1c10      	adds	r0, r2, #0
  364b86:	4652      	mov	r2, sl
  364b88:	f719 ec70 	blx	27e46c <_stack+0x1fe46c>
  364b8c:	4643      	mov	r3, r8
  364b8e:	4453      	add	r3, sl
  364b90:	701c      	strb	r4, [r3, #0]
  364b92:	4640      	mov	r0, r8
  364b94:	f719 ec7c 	blx	27e490 <_stack+0x1fe490>
  364b98:	498d      	ldr	r1, [pc, #564]	(364dd0 <_ZN7ASpriteC1EPKc+0x2a8>)
  364b9a:	4440      	add	r0, r8
  364b9c:	220c      	movs	r2, #12
  364b9e:	1879      	adds	r1, r7, r1
  364ba0:	f71a e884 	blx	27ecac <_stack+0x1fecac>
  364ba4:	f71d fc30 	bl	282408 <_ZN11Application11GetInstanceEv>
  364ba8:	498a      	ldr	r1, [pc, #552]	(364dd4 <_ZN7ASpriteC1EPKc+0x2ac>)
  364baa:	1c02      	adds	r2, r0, #0
  364bac:	4680      	mov	r8, r0
  364bae:	468a      	mov	sl, r1
  364bb0:	4452      	add	r2, sl
  364bb2:	6813      	ldr	r3, [r2, #0]
  364bb4:	1c29      	adds	r1, r5, #0
  364bb6:	6b58      	ldr	r0, [r3, #52]
  364bb8:	6803      	ldr	r3, [r0, #0]
  364bba:	68db      	ldr	r3, [r3, #12]
  364bbc:	4798      	blx	r3
  364bbe:	6803      	ldr	r3, [r0, #0]
  364bc0:	1c04      	adds	r4, r0, #0
  364bc2:	6a1b      	ldr	r3, [r3, #32]
  364bc4:	4798      	blx	r3
  364bc6:	2800      	cmp	r0, #0
  364bc8:	d100      	bne.n	364bcc <_ZN7ASpriteC1EPKc+0xa4>
  364bca:	e080      	b.n	364cce <_ZN7ASpriteC1EPKc+0x1a6>
  364bcc:	2c00      	cmp	r4, #0
  364bce:	d06f      	beq.n	364cb0 <_ZN7ASpriteC1EPKc+0x188>
  364bd0:	6823      	ldr	r3, [r4, #0]
  364bd2:	1c20      	adds	r0, r4, #0
  364bd4:	6a1b      	ldr	r3, [r3, #32]
  364bd6:	4798      	blx	r3
  364bd8:	497f      	ldr	r1, [pc, #508]	(364dd8 <_ZN7ASpriteC1EPKc+0x2b0>)
  364bda:	2289      	movs	r2, #137
  364bdc:	0052      	lsls	r2, r2, #1
  364bde:	1879      	adds	r1, r7, r1
  364be0:	2302      	movs	r3, #2
  364be2:	f71c fc9d 	bl	281520 <_Z11CustomAllocjPKcii>
  364be6:	6823      	ldr	r3, [r4, #0]
  364be8:	4682      	mov	sl, r0
  364bea:	1c20      	adds	r0, r4, #0
  364bec:	68da      	ldr	r2, [r3, #12]
  364bee:	6a1b      	ldr	r3, [r3, #32]
  364bf0:	4693      	mov	fp, r2
  364bf2:	4798      	blx	r3
  364bf4:	4651      	mov	r1, sl
  364bf6:	1c02      	adds	r2, r0, #0
  364bf8:	1c20      	adds	r0, r4, #0
  364bfa:	47d8      	blx	fp
  364bfc:	1c20      	adds	r0, r4, #0
  364bfe:	f71d fa75 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  364c02:	1c30      	adds	r0, r6, #0
  364c04:	4651      	mov	r1, sl
  364c06:	f7fe ff27 	bl	363a58 <_ZN7ASprite7_setPtrEPh>
  364c0a:	68f3      	ldr	r3, [r6, #12]
  364c0c:	2b00      	cmp	r3, #0
  364c0e:	d010      	beq.n	364c32 <_ZN7ASpriteC1EPKc+0x10a>
  364c10:	4b70      	ldr	r3, [pc, #448]	(364dd4 <_ZN7ASpriteC1EPKc+0x2ac>)
  364c12:	4641      	mov	r1, r8
  364c14:	58cb      	ldr	r3, [r1, r3]
  364c16:	1c31      	adds	r1, r6, #0
  364c18:	310c      	adds	r1, #12
  364c1a:	691a      	ldr	r2, [r3, #16]
  364c1c:	23e0      	movs	r3, #224
  364c1e:	58d0      	ldr	r0, [r2, r3]
  364c20:	f756 f864 	bl	2bacec <_ZN6glitch5video15CTextureManager13removeTextureERN5boost13intrusive_ptrINS0_8ITextureEEE>
  364c24:	68f0      	ldr	r0, [r6, #12]
  364c26:	2300      	movs	r3, #0
  364c28:	60f3      	str	r3, [r6, #12]
  364c2a:	2800      	cmp	r0, #0
  364c2c:	d001      	beq.n	364c32 <_ZN7ASpriteC1EPKc+0x10a>
  364c2e:	f71d fa5d 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  364c32:	496a      	ldr	r1, [pc, #424]	(364ddc <_ZN7ASpriteC1EPKc+0x2b4>)
  364c34:	1c68      	adds	r0, r5, #1
  364c36:	ac49      	add	r4, sp, #292
  364c38:	1879      	adds	r1, r7, r1
  364c3a:	f71a e820 	blx	27ec7c <_stack+0x1fec7c>
  364c3e:	1c01      	adds	r1, r0, #0
  364c40:	3001      	adds	r0, #1
  364c42:	d406      	bmi.n	364c52 <_ZN7ASpriteC1EPKc+0x12a>
  364c44:	3102      	adds	r1, #2
  364c46:	2300      	movs	r3, #0
  364c48:	5cea      	ldrb	r2, [r5, r3]
  364c4a:	54e2      	strb	r2, [r4, r3]
  364c4c:	3301      	adds	r3, #1
  364c4e:	428b      	cmp	r3, r1
  364c50:	d1fa      	bne.n	364c48 <_ZN7ASpriteC1EPKc+0x120>
  364c52:	1c45      	adds	r5, r0, #1
  364c54:	2362      	movs	r3, #98
  364c56:	5563      	strb	r3, [r4, r5]
  364c58:	1c82      	adds	r2, r0, #2
  364c5a:	236d      	movs	r3, #109
  364c5c:	54a3      	strb	r3, [r4, r2]
  364c5e:	1cc3      	adds	r3, r0, #3
  364c60:	469b      	mov	fp, r3
  364c62:	4659      	mov	r1, fp
  364c64:	2370      	movs	r3, #112
  364c66:	5463      	strb	r3, [r4, r1]
  364c68:	3004      	adds	r0, #4
  364c6a:	2300      	movs	r3, #0
  364c6c:	5423      	strb	r3, [r4, r0]
  364c6e:	4b59      	ldr	r3, [pc, #356]	(364dd4 <_ZN7ASpriteC1EPKc+0x2ac>)
  364c70:	9001      	str	r0, [sp, #4]
  364c72:	4692      	mov	sl, r2
  364c74:	4642      	mov	r2, r8
  364c76:	58d3      	ldr	r3, [r2, r3]
  364c78:	a808      	add	r0, sp, #32
  364c7a:	691a      	ldr	r2, [r3, #16]
  364c7c:	23e0      	movs	r3, #224
  364c7e:	58d1      	ldr	r1, [r2, r3]
  364c80:	2300      	movs	r3, #0
  364c82:	1c22      	adds	r2, r4, #0
  364c84:	f0e3 ffaa 	bl	448bdc <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  364c88:	9b08      	ldr	r3, [sp, #32]
  364c8a:	2b00      	cmp	r3, #0
  364c8c:	d002      	beq.n	364c94 <_ZN7ASpriteC1EPKc+0x16c>
  364c8e:	685a      	ldr	r2, [r3, #4]
  364c90:	3201      	adds	r2, #1
  364c92:	605a      	str	r2, [r3, #4]
  364c94:	68f0      	ldr	r0, [r6, #12]
  364c96:	60f3      	str	r3, [r6, #12]
  364c98:	2800      	cmp	r0, #0
  364c9a:	d001      	beq.n	364ca0 <_ZN7ASpriteC1EPKc+0x178>
  364c9c:	f71d fa26 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  364ca0:	9808      	ldr	r0, [sp, #32]
  364ca2:	2800      	cmp	r0, #0
  364ca4:	d001      	beq.n	364caa <_ZN7ASpriteC1EPKc+0x182>
  364ca6:	f71d fa21 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  364caa:	68f3      	ldr	r3, [r6, #12]
  364cac:	2b00      	cmp	r3, #0
  364cae:	d019      	beq.n	364ce4 <_ZN7ASpriteC1EPKc+0x1bc>
  364cb0:	464a      	mov	r2, r9
  364cb2:	58bb      	ldr	r3, [r7, r2]
  364cb4:	9a5d      	ldr	r2, [sp, #372]
  364cb6:	1c30      	adds	r0, r6, #0
  364cb8:	681b      	ldr	r3, [r3, #0]
  364cba:	429a      	cmp	r2, r3
  364cbc:	d000      	beq.n	364cc0 <_ZN7ASpriteC1EPKc+0x198>
  364cbe:	e07d      	b.n	364dbc <_ZN7ASpriteC1EPKc+0x294>
  364cc0:	b05f      	add	sp, #380
  364cc2:	bc3c      	pop	{r2, r3, r4, r5}
  364cc4:	4690      	mov	r8, r2
  364cc6:	4699      	mov	r9, r3
  364cc8:	46a2      	mov	sl, r4
  364cca:	46ab      	mov	fp, r5
  364ccc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  364cce:	f71d fb9b 	bl	282408 <_ZN11Application11GetInstanceEv>
  364cd2:	4651      	mov	r1, sl
  364cd4:	5843      	ldr	r3, [r0, r1]
  364cd6:	a909      	add	r1, sp, #36
  364cd8:	6b58      	ldr	r0, [r3, #52]
  364cda:	6803      	ldr	r3, [r0, #0]
  364cdc:	68db      	ldr	r3, [r3, #12]
  364cde:	4798      	blx	r3
  364ce0:	1c04      	adds	r4, r0, #0
  364ce2:	e773      	b.n	364bcc <_ZN7ASpriteC1EPKc+0xa4>
  364ce4:	2270      	movs	r2, #112
  364ce6:	5562      	strb	r2, [r4, r5]
  364ce8:	4651      	mov	r1, sl
  364cea:	226e      	movs	r2, #110
  364cec:	5462      	strb	r2, [r4, r1]
  364cee:	2267      	movs	r2, #103
  364cf0:	4659      	mov	r1, fp
  364cf2:	5462      	strb	r2, [r4, r1]
  364cf4:	9a01      	ldr	r2, [sp, #4]
  364cf6:	4669      	mov	r1, sp
  364cf8:	311c      	adds	r1, #28
  364cfa:	54a3      	strb	r3, [r4, r2]
  364cfc:	1c33      	adds	r3, r6, #0
  364cfe:	330c      	adds	r3, #12
  364d00:	9303      	str	r3, [sp, #12]
  364d02:	4b34      	ldr	r3, [pc, #208]	(364dd4 <_ZN7ASpriteC1EPKc+0x2ac>)
  364d04:	9102      	str	r1, [sp, #8]
  364d06:	4642      	mov	r2, r8
  364d08:	58d3      	ldr	r3, [r2, r3]
  364d0a:	9802      	ldr	r0, [sp, #8]
  364d0c:	691a      	ldr	r2, [r3, #16]
  364d0e:	23e0      	movs	r3, #224
  364d10:	58d1      	ldr	r1, [r2, r3]
  364d12:	1c22      	adds	r2, r4, #0
  364d14:	2300      	movs	r3, #0
  364d16:	f0e3 ff61 	bl	448bdc <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  364d1a:	9803      	ldr	r0, [sp, #12]
  364d1c:	9902      	ldr	r1, [sp, #8]
  364d1e:	f7ff f881 	bl	363e24 <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSERKS4_>
  364d22:	9807      	ldr	r0, [sp, #28]
  364d24:	2800      	cmp	r0, #0
  364d26:	d001      	beq.n	364d2c <_ZN7ASpriteC1EPKc+0x204>
  364d28:	f71d f9e0 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  364d2c:	68f3      	ldr	r3, [r6, #12]
  364d2e:	2b00      	cmp	r3, #0
  364d30:	d1be      	bne.n	364cb0 <_ZN7ASpriteC1EPKc+0x188>
  364d32:	2274      	movs	r2, #116
  364d34:	5562      	strb	r2, [r4, r5]
  364d36:	4651      	mov	r1, sl
  364d38:	2267      	movs	r2, #103
  364d3a:	5462      	strb	r2, [r4, r1]
  364d3c:	2261      	movs	r2, #97
  364d3e:	4659      	mov	r1, fp
  364d40:	5462      	strb	r2, [r4, r1]
  364d42:	9a01      	ldr	r2, [sp, #4]
  364d44:	4641      	mov	r1, r8
  364d46:	54a3      	strb	r3, [r4, r2]
  364d48:	466b      	mov	r3, sp
  364d4a:	3318      	adds	r3, #24
  364d4c:	9302      	str	r3, [sp, #8]
  364d4e:	4b21      	ldr	r3, [pc, #132]	(364dd4 <_ZN7ASpriteC1EPKc+0x2ac>)
  364d50:	9802      	ldr	r0, [sp, #8]
  364d52:	58cb      	ldr	r3, [r1, r3]
  364d54:	691a      	ldr	r2, [r3, #16]
  364d56:	23e0      	movs	r3, #224
  364d58:	58d1      	ldr	r1, [r2, r3]
  364d5a:	1c22      	adds	r2, r4, #0
  364d5c:	2300      	movs	r3, #0
  364d5e:	f0e3 ff3d 	bl	448bdc <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  364d62:	9803      	ldr	r0, [sp, #12]
  364d64:	9902      	ldr	r1, [sp, #8]
  364d66:	f7ff f85d 	bl	363e24 <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSERKS4_>
  364d6a:	9806      	ldr	r0, [sp, #24]
  364d6c:	2800      	cmp	r0, #0
  364d6e:	d001      	beq.n	364d74 <_ZN7ASpriteC1EPKc+0x24c>
  364d70:	f71d f9bc 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  364d74:	68f3      	ldr	r3, [r6, #12]
  364d76:	2b00      	cmp	r3, #0
  364d78:	d19a      	bne.n	364cb0 <_ZN7ASpriteC1EPKc+0x188>
  364d7a:	2270      	movs	r2, #112
  364d7c:	5562      	strb	r2, [r4, r5]
  364d7e:	4651      	mov	r1, sl
  364d80:	2273      	movs	r2, #115
  364d82:	5462      	strb	r2, [r4, r1]
  364d84:	2264      	movs	r2, #100
  364d86:	4659      	mov	r1, fp
  364d88:	5462      	strb	r2, [r4, r1]
  364d8a:	9a01      	ldr	r2, [sp, #4]
  364d8c:	4641      	mov	r1, r8
  364d8e:	ad05      	add	r5, sp, #20
  364d90:	54a3      	strb	r3, [r4, r2]
  364d92:	4b10      	ldr	r3, [pc, #64]	(364dd4 <_ZN7ASpriteC1EPKc+0x2ac>)
  364d94:	1c28      	adds	r0, r5, #0
  364d96:	58cb      	ldr	r3, [r1, r3]
  364d98:	691a      	ldr	r2, [r3, #16]
  364d9a:	23e0      	movs	r3, #224
  364d9c:	58d1      	ldr	r1, [r2, r3]
  364d9e:	1c22      	adds	r2, r4, #0
  364da0:	2300      	movs	r3, #0
  364da2:	f0e3 ff1b 	bl	448bdc <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  364da6:	9803      	ldr	r0, [sp, #12]
  364da8:	1c29      	adds	r1, r5, #0
  364daa:	f7ff f83b 	bl	363e24 <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSERKS4_>
  364dae:	9805      	ldr	r0, [sp, #20]
  364db0:	2800      	cmp	r0, #0
  364db2:	d100      	bne.n	364db6 <_ZN7ASpriteC1EPKc+0x28e>
  364db4:	e77c      	b.n	364cb0 <_ZN7ASpriteC1EPKc+0x188>
  364db6:	f71d f999 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  364dba:	e779      	b.n	364cb0 <_ZN7ASpriteC1EPKc+0x188>
  364dbc:	f719 ed48 	blx	27e850 <_stack+0x1fe850>
  364dc0:	0030f04a 	.word	0x0030f04a
  364dc4:	00002ec8 	.word	0x00002ec8
  364dc8:	fff48f10 	.word	0xfff48f10
  364dcc:	00000b08 	.word	0x00000b08
  364dd0:	fff51104 	.word	0xfff51104
  364dd4:	000179bc 	.word	0x000179bc
  364dd8:	fff510c8 	.word	0xfff510c8
  364ddc:	fff5453c 	.word	0xfff5453c
