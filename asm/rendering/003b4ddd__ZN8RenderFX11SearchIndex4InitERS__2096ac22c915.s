/* _ZN8RenderFX11SearchIndex4InitERS_
 * RenderFX::SearchIndex::Init(RenderFX&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58113
 * Address: 0x003b4ddd  Size: 0x1d8
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58113
 * Status: analysis listing
 */

003b4ddc <_ZN8RenderFX11SearchIndex4InitERS_>:
  3b4ddc:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b4dde:	465f      	mov	r7, fp
  3b4de0:	4656      	mov	r6, sl
  3b4de2:	464d      	mov	r5, r9
  3b4de4:	4644      	mov	r4, r8
  3b4de6:	b4f0      	push	{r4, r5, r6, r7}
  3b4de8:	4a70      	ldr	r2, [pc, #448]	(3b4fac <_ZN8RenderFX11SearchIndex4InitERS_+0x1d0>)
  3b4dea:	4b71      	ldr	r3, [pc, #452]	(3b4fb0 <_ZN8RenderFX11SearchIndex4InitERS_+0x1d4>)
  3b4dec:	b0eb      	sub	sp, #428
  3b4dee:	447a      	add	r2, pc
  3b4df0:	9305      	str	r3, [sp, #20]
  3b4df2:	58d3      	ldr	r3, [r2, r3]
  3b4df4:	1c0c      	adds	r4, r1, #0
  3b4df6:	9204      	str	r2, [sp, #16]
  3b4df8:	681b      	ldr	r3, [r3, #0]
  3b4dfa:	9003      	str	r0, [sp, #12]
  3b4dfc:	9369      	str	r3, [sp, #420]
  3b4dfe:	f7fd fc23 	bl	3b2648 <_ZN8RenderFX11SearchIndex5ClearEv>
  3b4e02:	6c21      	ldr	r1, [r4, #64]
  3b4e04:	1c20      	adds	r0, r4, #0
  3b4e06:	2200      	movs	r2, #0
  3b4e08:	2304      	movs	r3, #4
  3b4e0a:	f7fc fb43 	bl	3b1494 <_ZN8RenderFX14FindCharactersEPN7gameswf9characterEPKci>
  3b4e0e:	6841      	ldr	r1, [r0, #4]
  3b4e10:	4683      	mov	fp, r0
  3b4e12:	2900      	cmp	r1, #0
  3b4e14:	dc00      	bgt.n	3b4e18 <_ZN8RenderFX11SearchIndex4InitERS_+0x3c>
  3b4e16:	e09e      	b.n	3b4f56 <_ZN8RenderFX11SearchIndex4InitERS_+0x17a>
  3b4e18:	2000      	movs	r0, #0
  3b4e1a:	466b      	mov	r3, sp
  3b4e1c:	9001      	str	r0, [sp, #4]
  3b4e1e:	2244      	movs	r2, #68
  3b4e20:	331c      	adds	r3, #28
  3b4e22:	202e      	movs	r0, #46
  3b4e24:	4691      	mov	r9, r2
  3b4e26:	2700      	movs	r7, #0
  3b4e28:	9302      	str	r3, [sp, #8]
  3b4e2a:	4682      	mov	sl, r0
  3b4e2c:	465a      	mov	r2, fp
  3b4e2e:	9801      	ldr	r0, [sp, #4]
  3b4e30:	6813      	ldr	r3, [r2, #0]
  3b4e32:	0082      	lsls	r2, r0, #2
  3b4e34:	58d4      	ldr	r4, [r2, r3]
  3b4e36:	464a      	mov	r2, r9
  3b4e38:	56a3      	ldrsb	r3, [r4, r2]
  3b4e3a:	1e5a      	subs	r2, r3, #1
  3b4e3c:	3301      	adds	r3, #1
  3b4e3e:	d100      	bne.n	3b4e42 <_ZN8RenderFX11SearchIndex4InitERS_+0x66>
  3b4e40:	e099      	b.n	3b4f76 <_ZN8RenderFX11SearchIndex4InitERS_+0x19a>
  3b4e42:	2a00      	cmp	r2, #0
  3b4e44:	dc00      	bgt.n	3b4e48 <_ZN8RenderFX11SearchIndex4InitERS_+0x6c>
  3b4e46:	e080      	b.n	3b4f4a <_ZN8RenderFX11SearchIndex4InitERS_+0x16e>
  3b4e48:	1c25      	adds	r5, r4, #0
  3b4e4a:	3544      	adds	r5, #68
  3b4e4c:	9803      	ldr	r0, [sp, #12]
  3b4e4e:	1c29      	adds	r1, r5, #0
  3b4e50:	9727      	str	r7, [sp, #156]
  3b4e52:	f7fb ffd7 	bl	3b0e04 <_ZNK7gameswf4hashINS_9tu_stringEPNS_5arrayIN8RenderFX11SearchIndex5EntryEEENS_19string_hash_functorIS1_EEE10find_indexERKS1_>
  3b4e56:	2800      	cmp	r0, #0
  3b4e58:	da00      	bge.n	3b4e5c <_ZN8RenderFX11SearchIndex4InitERS_+0x80>
  3b4e5a:	e096      	b.n	3b4f8a <_ZN8RenderFX11SearchIndex4InitERS_+0x1ae>
  3b4e5c:	9903      	ldr	r1, [sp, #12]
  3b4e5e:	0140      	lsls	r0, r0, #5
  3b4e60:	680b      	ldr	r3, [r1, #0]
  3b4e62:	1818      	adds	r0, r3, r0
  3b4e64:	6a43      	ldr	r3, [r0, #36]
  3b4e66:	9327      	str	r3, [sp, #156]
  3b4e68:	ab28      	add	r3, sp, #160
  3b4e6a:	2282      	movs	r2, #130
  3b4e6c:	1c18      	adds	r0, r3, #0
  3b4e6e:	2100      	movs	r1, #0
  3b4e70:	0052      	lsls	r2, r2, #1
  3b4e72:	4698      	mov	r8, r3
  3b4e74:	f6c9 ed70 	blx	27e958 <_stack+0x1fe958>
  3b4e78:	9428      	str	r4, [sp, #160]
  3b4e7a:	4648      	mov	r0, r9
  3b4e7c:	5c23      	ldrb	r3, [r4, r0]
  3b4e7e:	1c22      	adds	r2, r4, #0
  3b4e80:	2500      	movs	r5, #0
  3b4e82:	0619      	lsls	r1, r3, #24
  3b4e84:	3245      	adds	r2, #69
  3b4e86:	2bff      	cmp	r3, #255
  3b4e88:	d01b      	beq.n	3b4ec2 <_ZN8RenderFX11SearchIndex4InitERS_+0xe6>
  3b4e8a:	2300      	movs	r3, #0
  3b4e8c:	56d3      	ldrsb	r3, [r2, r3]
  3b4e8e:	2b00      	cmp	r3, #0
  3b4e90:	d008      	beq.n	3b4ea4 <_ZN8RenderFX11SearchIndex4InitERS_+0xc8>
  3b4e92:	1c23      	adds	r3, r4, #0
  3b4e94:	1609      	asrs	r1, r1, #24
  3b4e96:	3345      	adds	r3, #69
  3b4e98:	3101      	adds	r1, #1
  3b4e9a:	d06a      	beq.n	3b4f72 <_ZN8RenderFX11SearchIndex4InitERS_+0x196>
  3b4e9c:	9902      	ldr	r1, [sp, #8]
  3b4e9e:	00aa      	lsls	r2, r5, #2
  3b4ea0:	3501      	adds	r5, #1
  3b4ea2:	5053      	str	r3, [r2, r1]
  3b4ea4:	6c23      	ldr	r3, [r4, #64]
  3b4ea6:	2b00      	cmp	r3, #0
  3b4ea8:	d017      	beq.n	3b4eda <_ZN8RenderFX11SearchIndex4InitERS_+0xfe>
  3b4eaa:	6be0      	ldr	r0, [r4, #60]
  3b4eac:	7902      	ldrb	r2, [r0, #4]
  3b4eae:	2a00      	cmp	r2, #0
  3b4eb0:	d009      	beq.n	3b4ec6 <_ZN8RenderFX11SearchIndex4InitERS_+0xea>
  3b4eb2:	1c1c      	adds	r4, r3, #0
  3b4eb4:	4648      	mov	r0, r9
  3b4eb6:	5c23      	ldrb	r3, [r4, r0]
  3b4eb8:	1c22      	adds	r2, r4, #0
  3b4eba:	3245      	adds	r2, #69
  3b4ebc:	0619      	lsls	r1, r3, #24
  3b4ebe:	2bff      	cmp	r3, #255
  3b4ec0:	d1e3      	bne.n	3b4e8a <_ZN8RenderFX11SearchIndex4InitERS_+0xae>
  3b4ec2:	6d22      	ldr	r2, [r4, #80]
  3b4ec4:	e7e1      	b.n	3b4e8a <_ZN8RenderFX11SearchIndex4InitERS_+0xae>
  3b4ec6:	6803      	ldr	r3, [r0, #0]
  3b4ec8:	3b01      	subs	r3, #1
  3b4eca:	6003      	str	r3, [r0, #0]
  3b4ecc:	2b00      	cmp	r3, #0
  3b4ece:	d102      	bne.n	3b4ed6 <_ZN8RenderFX11SearchIndex4InitERS_+0xfa>
  3b4ed0:	2100      	movs	r1, #0
  3b4ed2:	f7c2 fcc7 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b4ed6:	63e7      	str	r7, [r4, #60]
  3b4ed8:	6427      	str	r7, [r4, #64]
  3b4eda:	4642      	mov	r2, r8
  3b4edc:	7117      	strb	r7, [r2, #4]
  3b4ede:	2d00      	cmp	r5, #0
  3b4ee0:	d020      	beq.n	3b4f24 <_ZN8RenderFX11SearchIndex4InitERS_+0x148>
  3b4ee2:	9802      	ldr	r0, [sp, #8]
  3b4ee4:	3d01      	subs	r5, #1
  3b4ee6:	ae29      	add	r6, sp, #164
  3b4ee8:	1c33      	adds	r3, r6, #0
  3b4eea:	00ac      	lsls	r4, r5, #2
  3b4eec:	1904      	adds	r4, r0, r4
  3b4eee:	1c2e      	adds	r6, r5, #0
  3b4ef0:	4645      	mov	r5, r8
  3b4ef2:	4698      	mov	r8, r3
  3b4ef4:	6821      	ldr	r1, [r4, #0]
  3b4ef6:	4640      	mov	r0, r8
  3b4ef8:	f6ca e94e 	blx	27f198 <_stack+0x1ff198>
  3b4efc:	3c04      	subs	r4, #4
  3b4efe:	2e00      	cmp	r6, #0
  3b4f00:	d00f      	beq.n	3b4f22 <_ZN8RenderFX11SearchIndex4InitERS_+0x146>
  3b4f02:	4640      	mov	r0, r8
  3b4f04:	f6c9 eac4 	blx	27e490 <_stack+0x1fe490>
  3b4f08:	1828      	adds	r0, r5, r0
  3b4f0a:	1d03      	adds	r3, r0, #4
  3b4f0c:	4651      	mov	r1, sl
  3b4f0e:	7101      	strb	r1, [r0, #4]
  3b4f10:	3e01      	subs	r6, #1
  3b4f12:	6821      	ldr	r1, [r4, #0]
  3b4f14:	705f      	strb	r7, [r3, #1]
  3b4f16:	4640      	mov	r0, r8
  3b4f18:	f6ca e93e 	blx	27f198 <_stack+0x1ff198>
  3b4f1c:	3c04      	subs	r4, #4
  3b4f1e:	2e00      	cmp	r6, #0
  3b4f20:	d1ef      	bne.n	3b4f02 <_ZN8RenderFX11SearchIndex4InitERS_+0x126>
  3b4f22:	46a8      	mov	r8, r5
  3b4f24:	9c27      	ldr	r4, [sp, #156]
  3b4f26:	6863      	ldr	r3, [r4, #4]
  3b4f28:	68a2      	ldr	r2, [r4, #8]
  3b4f2a:	1c5d      	adds	r5, r3, #1
  3b4f2c:	4295      	cmp	r5, r2
  3b4f2e:	dc25      	bgt.n	3b4f7c <_ZN8RenderFX11SearchIndex4InitERS_+0x1a0>
  3b4f30:	6822      	ldr	r2, [r4, #0]
  3b4f32:	0199      	lsls	r1, r3, #6
  3b4f34:	18cb      	adds	r3, r1, r3
  3b4f36:	009b      	lsls	r3, r3, #2
  3b4f38:	18d0      	adds	r0, r2, r3
  3b4f3a:	2282      	movs	r2, #130
  3b4f3c:	4641      	mov	r1, r8
  3b4f3e:	0052      	lsls	r2, r2, #1
  3b4f40:	f6c9 eeb4 	blx	27ecac <_stack+0x1fecac>
  3b4f44:	6065      	str	r5, [r4, #4]
  3b4f46:	465b      	mov	r3, fp
  3b4f48:	6859      	ldr	r1, [r3, #4]
  3b4f4a:	9801      	ldr	r0, [sp, #4]
  3b4f4c:	3001      	adds	r0, #1
  3b4f4e:	9001      	str	r0, [sp, #4]
  3b4f50:	4288      	cmp	r0, r1
  3b4f52:	da00      	bge.n	3b4f56 <_ZN8RenderFX11SearchIndex4InitERS_+0x17a>
  3b4f54:	e76a      	b.n	3b4e2c <_ZN8RenderFX11SearchIndex4InitERS_+0x50>
  3b4f56:	9a05      	ldr	r2, [sp, #20]
  3b4f58:	9904      	ldr	r1, [sp, #16]
  3b4f5a:	588b      	ldr	r3, [r1, r2]
  3b4f5c:	9a69      	ldr	r2, [sp, #420]
  3b4f5e:	681b      	ldr	r3, [r3, #0]
  3b4f60:	429a      	cmp	r2, r3
  3b4f62:	d121      	bne.n	3b4fa8 <_ZN8RenderFX11SearchIndex4InitERS_+0x1cc>
  3b4f64:	b06b      	add	sp, #428
  3b4f66:	bc3c      	pop	{r2, r3, r4, r5}
  3b4f68:	4690      	mov	r8, r2
  3b4f6a:	4699      	mov	r9, r3
  3b4f6c:	46a2      	mov	sl, r4
  3b4f6e:	46ab      	mov	fp, r5
  3b4f70:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b4f72:	6d23      	ldr	r3, [r4, #80]
  3b4f74:	e792      	b.n	3b4e9c <_ZN8RenderFX11SearchIndex4InitERS_+0xc0>
  3b4f76:	6ca2      	ldr	r2, [r4, #72]
  3b4f78:	3a01      	subs	r2, #1
  3b4f7a:	e762      	b.n	3b4e42 <_ZN8RenderFX11SearchIndex4InitERS_+0x66>
  3b4f7c:	1069      	asrs	r1, r5, #1
  3b4f7e:	1949      	adds	r1, r1, r5
  3b4f80:	1c20      	adds	r0, r4, #0
  3b4f82:	f7fb fef3 	bl	3b0d6c <_ZN7gameswf5arrayIN8RenderFX11SearchIndex5EntryEE7reserveEi>
  3b4f86:	6863      	ldr	r3, [r4, #4]
  3b4f88:	e7d2      	b.n	3b4f30 <_ZN8RenderFX11SearchIndex4InitERS_+0x154>
  3b4f8a:	2100      	movs	r1, #0
  3b4f8c:	2010      	movs	r0, #16
  3b4f8e:	f7c2 fc9f 	bl	3778d0 <_ZnwjN3swf7MemHintE>
  3b4f92:	6007      	str	r7, [r0, #0]
  3b4f94:	6047      	str	r7, [r0, #4]
  3b4f96:	6087      	str	r7, [r0, #8]
  3b4f98:	7307      	strb	r7, [r0, #12]
  3b4f9a:	1c29      	adds	r1, r5, #0
  3b4f9c:	9027      	str	r0, [sp, #156]
  3b4f9e:	aa27      	add	r2, sp, #156
  3b4fa0:	9803      	ldr	r0, [sp, #12]
  3b4fa2:	f7fd fd3d 	bl	3b2a20 <_ZN7gameswf4hashINS_9tu_stringEPNS_5arrayIN8RenderFX11SearchIndex5EntryEEENS_19string_hash_functorIS1_EEE3addERKS1_RKS7_>
  3b4fa6:	e75f      	b.n	3b4e68 <_ZN8RenderFX11SearchIndex4InitERS_+0x8c>
  3b4fa8:	f6c9 ec52 	blx	27e850 <_stack+0x1fe850>
  3b4fac:	002bed96 	.word	0x002bed96
  3b4fb0:	00002ec8 	.word	0x00002ec8
