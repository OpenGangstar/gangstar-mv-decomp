/* _ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEji
 * CCustomBatchGridSceneNode::CCustomBatchGridSceneNode(glitch::core::dimension2d<unsigned int> const&, unsigned int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68382
 * Address: 0x002d4b29  Size: 0x1f8
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomBatchGridSceneNode
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68382
 * Status: analysis listing
 */

002d4b28 <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEji>:
  2d4b28:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d4b2a:	465f      	mov	r7, fp
  2d4b2c:	4656      	mov	r6, sl
  2d4b2e:	464d      	mov	r5, r9
  2d4b30:	4644      	mov	r4, r8
  2d4b32:	b4f0      	push	{r4, r5, r6, r7}
  2d4b34:	1c16      	adds	r6, r2, #0
  2d4b36:	2285      	movs	r2, #133
  2d4b38:	1c0f      	adds	r7, r1, #0
  2d4b3a:	0092      	lsls	r2, r2, #2
  2d4b3c:	2101      	movs	r1, #1
  2d4b3e:	4c71      	ldr	r4, [pc, #452]	(2d4d04 <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEji+0x1dc>)
  2d4b40:	5081      	str	r1, [r0, r2]
  2d4b42:	4a71      	ldr	r2, [pc, #452]	(2d4d08 <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEji+0x1e0>)
  2d4b44:	447c      	add	r4, pc
  2d4b46:	2584      	movs	r5, #132
  2d4b48:	58a2      	ldr	r2, [r4, r2]
  2d4b4a:	00ad      	lsls	r5, r5, #2
  2d4b4c:	4681      	mov	r9, r0
  2d4b4e:	3208      	adds	r2, #8
  2d4b50:	5142      	str	r2, [r0, r5]
  2d4b52:	4a6e      	ldr	r2, [pc, #440]	(2d4d0c <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEji+0x1e4>)
  2d4b54:	b089      	sub	sp, #36
  2d4b56:	58a1      	ldr	r1, [r4, r2]
  2d4b58:	6bca      	ldr	r2, [r1, #60]
  2d4b5a:	6002      	str	r2, [r0, #0]
  2d4b5c:	3a0c      	subs	r2, #12
  2d4b5e:	6812      	ldr	r2, [r2, #0]
  2d4b60:	6c08      	ldr	r0, [r1, #64]
  2d4b62:	3104      	adds	r1, #4
  2d4b64:	4690      	mov	r8, r2
  2d4b66:	464a      	mov	r2, r9
  2d4b68:	4442      	add	r2, r8
  2d4b6a:	6010      	str	r0, [r2, #0]
  2d4b6c:	9300      	str	r3, [sp, #0]
  2d4b6e:	1c3a      	adds	r2, r7, #0
  2d4b70:	1c33      	adds	r3, r6, #0
  2d4b72:	4648      	mov	r0, r9
  2d4b74:	f7fe fb38 	bl	2d31e8 <_ZN6glitch5scene23CBatchGridSceneNodeTmplINS0_15CBatchSceneNodeENS0_10CBatchMeshEEC2ERKNS_4core11dimension2dIjEEji>
  2d4b78:	4b65      	ldr	r3, [pc, #404]	(2d4d10 <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEji+0x1e8>)
  2d4b7a:	4648      	mov	r0, r9
  2d4b7c:	2100      	movs	r1, #0
  2d4b7e:	58e3      	ldr	r3, [r4, r3]
  2d4b80:	1c1a      	adds	r2, r3, #0
  2d4b82:	321c      	adds	r2, #28
  2d4b84:	6002      	str	r2, [r0, #0]
  2d4b86:	4a63      	ldr	r2, [pc, #396]	(2d4d14 <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEji+0x1ec>)
  2d4b88:	333d      	adds	r3, #61
  2d4b8a:	33ff      	adds	r3, #255
  2d4b8c:	58a2      	ldr	r2, [r4, r2]
  2d4b8e:	5143      	str	r3, [r0, r5]
  2d4b90:	23c4      	movs	r3, #196
  2d4b92:	005b      	lsls	r3, r3, #1
  2d4b94:	3208      	adds	r2, #8
  2d4b96:	50c2      	str	r2, [r0, r3]
  2d4b98:	4a5f      	ldr	r2, [pc, #380]	(2d4d18 <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEji+0x1f0>)
  2d4b9a:	23ca      	movs	r3, #202
  2d4b9c:	005b      	lsls	r3, r3, #1
  2d4b9e:	58a2      	ldr	r2, [r4, r2]
  2d4ba0:	3208      	adds	r2, #8
  2d4ba2:	50c2      	str	r2, [r0, r3]
  2d4ba4:	22d0      	movs	r2, #208
  2d4ba6:	2300      	movs	r3, #0
  2d4ba8:	0052      	lsls	r2, r2, #1
  2d4baa:	5083      	str	r3, [r0, r2]
  2d4bac:	22d2      	movs	r2, #210
  2d4bae:	0052      	lsls	r2, r2, #1
  2d4bb0:	5083      	str	r3, [r0, r2]
  2d4bb2:	22d4      	movs	r2, #212
  2d4bb4:	0052      	lsls	r2, r2, #1
  2d4bb6:	5083      	str	r3, [r0, r2]
  2d4bb8:	22d6      	movs	r2, #214
  2d4bba:	0052      	lsls	r2, r2, #1
  2d4bbc:	5083      	str	r3, [r0, r2]
  2d4bbe:	22d8      	movs	r2, #216
  2d4bc0:	0052      	lsls	r2, r2, #1
  2d4bc2:	5083      	str	r3, [r0, r2]
  2d4bc4:	22da      	movs	r2, #218
  2d4bc6:	0052      	lsls	r2, r2, #1
  2d4bc8:	5083      	str	r3, [r0, r2]
  2d4bca:	22dc      	movs	r2, #220
  2d4bcc:	0052      	lsls	r2, r2, #1
  2d4bce:	5081      	str	r1, [r0, r2]
  2d4bd0:	22de      	movs	r2, #222
  2d4bd2:	0052      	lsls	r2, r2, #1
  2d4bd4:	5081      	str	r1, [r0, r2]
  2d4bd6:	22e0      	movs	r2, #224
  2d4bd8:	0052      	lsls	r2, r2, #1
  2d4bda:	5081      	str	r1, [r0, r2]
  2d4bdc:	22e2      	movs	r2, #226
  2d4bde:	0052      	lsls	r2, r2, #1
  2d4be0:	5083      	str	r3, [r0, r2]
  2d4be2:	22e4      	movs	r2, #228
  2d4be4:	0052      	lsls	r2, r2, #1
  2d4be6:	5083      	str	r3, [r0, r2]
  2d4be8:	22e6      	movs	r2, #230
  2d4bea:	0052      	lsls	r2, r2, #1
  2d4bec:	5083      	str	r3, [r0, r2]
  2d4bee:	22e8      	movs	r2, #232
  2d4bf0:	0052      	lsls	r2, r2, #1
  2d4bf2:	5083      	str	r3, [r0, r2]
  2d4bf4:	22ea      	movs	r2, #234
  2d4bf6:	0052      	lsls	r2, r2, #1
  2d4bf8:	5083      	str	r3, [r0, r2]
  2d4bfa:	22ec      	movs	r2, #236
  2d4bfc:	0052      	lsls	r2, r2, #1
  2d4bfe:	5083      	str	r3, [r0, r2]
  2d4c00:	22ee      	movs	r2, #238
  2d4c02:	0052      	lsls	r2, r2, #1
  2d4c04:	5083      	str	r3, [r0, r2]
  2d4c06:	22f0      	movs	r2, #240
  2d4c08:	0052      	lsls	r2, r2, #1
  2d4c0a:	5083      	str	r3, [r0, r2]
  2d4c0c:	22f2      	movs	r2, #242
  2d4c0e:	0052      	lsls	r2, r2, #1
  2d4c10:	5083      	str	r3, [r0, r2]
  2d4c12:	22f4      	movs	r2, #244
  2d4c14:	0052      	lsls	r2, r2, #1
  2d4c16:	5083      	str	r3, [r0, r2]
  2d4c18:	22f6      	movs	r2, #246
  2d4c1a:	4940      	ldr	r1, [pc, #256]	(2d4d1c <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEji+0x1f4>)
  2d4c1c:	0052      	lsls	r2, r2, #1
  2d4c1e:	5083      	str	r3, [r0, r2]
  2d4c20:	22f8      	movs	r2, #248
  2d4c22:	0052      	lsls	r2, r2, #1
  2d4c24:	5081      	str	r1, [r0, r2]
  2d4c26:	22fa      	movs	r2, #250
  2d4c28:	0052      	lsls	r2, r2, #1
  2d4c2a:	5081      	str	r1, [r0, r2]
  2d4c2c:	22fc      	movs	r2, #252
  2d4c2e:	0052      	lsls	r2, r2, #1
  2d4c30:	5083      	str	r3, [r0, r2]
  2d4c32:	22fe      	movs	r2, #254
  2d4c34:	0052      	lsls	r2, r2, #1
  2d4c36:	5083      	str	r3, [r0, r2]
  2d4c38:	2280      	movs	r2, #128
  2d4c3a:	0092      	lsls	r2, r2, #2
  2d4c3c:	5083      	str	r3, [r0, r2]
  2d4c3e:	2281      	movs	r2, #129
  2d4c40:	0092      	lsls	r2, r2, #2
  2d4c42:	5083      	str	r3, [r0, r2]
  2d4c44:	2282      	movs	r2, #130
  2d4c46:	0092      	lsls	r2, r2, #2
  2d4c48:	5083      	str	r3, [r0, r2]
  2d4c4a:	2283      	movs	r2, #131
  2d4c4c:	0092      	lsls	r2, r2, #2
  2d4c4e:	5083      	str	r3, [r0, r2]
  2d4c50:	23b0      	movs	r3, #176
  2d4c52:	005b      	lsls	r3, r3, #1
  2d4c54:	58c3      	ldr	r3, [r0, r3]
  2d4c56:	9303      	str	r3, [sp, #12]
  2d4c58:	23ae      	movs	r3, #174
  2d4c5a:	005b      	lsls	r3, r3, #1
  2d4c5c:	58c3      	ldr	r3, [r0, r3]
  2d4c5e:	9903      	ldr	r1, [sp, #12]
  2d4c60:	4698      	mov	r8, r3
  2d4c62:	2900      	cmp	r1, #0
  2d4c64:	d020      	beq.n	2d4ca8 <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEji+0x180>
  2d4c66:	22ec      	movs	r2, #236
  2d4c68:	0052      	lsls	r2, r2, #1
  2d4c6a:	4692      	mov	sl, r2
  2d4c6c:	2300      	movs	r3, #0
  2d4c6e:	44ca      	add	sl, r9
  2d4c70:	469b      	mov	fp, r3
  2d4c72:	2600      	movs	r6, #0
  2d4c74:	ac05      	add	r4, sp, #20
  2d4c76:	4642      	mov	r2, r8
  2d4c78:	2500      	movs	r5, #0
  2d4c7a:	2a00      	cmp	r2, #0
  2d4c7c:	d00f      	beq.n	2d4c9e <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEji+0x176>
  2d4c7e:	4650      	mov	r0, sl
  2d4c80:	6026      	str	r6, [r4, #0]
  2d4c82:	6066      	str	r6, [r4, #4]
  2d4c84:	60a6      	str	r6, [r4, #8]
  2d4c86:	1c21      	adds	r1, r4, #0
  2d4c88:	f7fb f910 	bl	2cfeac <_ZNSt6vectorIS_IPN6glitch5scene10CBatchMesh8SSegmentE13GameAllocatorIS4_EES5_IS7_EE9push_backERKS7_>
  2d4c8c:	6820      	ldr	r0, [r4, #0]
  2d4c8e:	2800      	cmp	r0, #0
  2d4c90:	d002      	beq.n	2d4c98 <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEji+0x170>
  2d4c92:	2100      	movs	r1, #0
  2d4c94:	f7ac fb90 	bl	2813b8 <_Z10CustomFreePvi>
  2d4c98:	3501      	adds	r5, #1
  2d4c9a:	4545      	cmp	r5, r8
  2d4c9c:	d3ef      	bcc.n	2d4c7e <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEji+0x156>
  2d4c9e:	9903      	ldr	r1, [sp, #12]
  2d4ca0:	2001      	movs	r0, #1
  2d4ca2:	4483      	add	fp, r0
  2d4ca4:	458b      	cmp	fp, r1
  2d4ca6:	d3e6      	bcc.n	2d4c76 <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEji+0x14e>
  2d4ca8:	687a      	ldr	r2, [r7, #4]
  2d4caa:	464d      	mov	r5, r9
  2d4cac:	35c5      	adds	r5, #197
  2d4cae:	35ff      	adds	r5, #255
  2d4cb0:	2a00      	cmp	r2, #0
  2d4cb2:	d00f      	beq.n	2d4cd4 <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEji+0x1ac>
  2d4cb4:	683b      	ldr	r3, [r7, #0]
  2d4cb6:	2600      	movs	r6, #0
  2d4cb8:	2400      	movs	r4, #0
  2d4cba:	2b00      	cmp	r3, #0
  2d4cbc:	d007      	beq.n	2d4cce <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEji+0x1a6>
  2d4cbe:	1c28      	adds	r0, r5, #0
  2d4cc0:	f7ff fdc8 	bl	2d4854 <_ZNSt6vectorIbSaIbEE9push_backEb.clone.4>
  2d4cc4:	683b      	ldr	r3, [r7, #0]
  2d4cc6:	3401      	adds	r4, #1
  2d4cc8:	42a3      	cmp	r3, r4
  2d4cca:	d8f8      	bhi.n	2d4cbe <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEji+0x196>
  2d4ccc:	687a      	ldr	r2, [r7, #4]
  2d4cce:	3601      	adds	r6, #1
  2d4cd0:	42b2      	cmp	r2, r6
  2d4cd2:	d8f1      	bhi.n	2d4cb8 <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEji+0x190>
  2d4cd4:	464a      	mov	r2, r9
  2d4cd6:	23c8      	movs	r3, #200
  2d4cd8:	32a1      	adds	r2, #161
  2d4cda:	4648      	mov	r0, r9
  2d4cdc:	005b      	lsls	r3, r3, #1
  2d4cde:	32ff      	adds	r2, #255
  2d4ce0:	50c2      	str	r2, [r0, r3]
  2d4ce2:	23c6      	movs	r3, #198
  2d4ce4:	005b      	lsls	r3, r3, #1
  2d4ce6:	50c5      	str	r5, [r0, r3]
  2d4ce8:	23ce      	movs	r3, #206
  2d4cea:	005b      	lsls	r3, r3, #1
  2d4cec:	320c      	adds	r2, #12
  2d4cee:	50c2      	str	r2, [r0, r3]
  2d4cf0:	23cc      	movs	r3, #204
  2d4cf2:	005b      	lsls	r3, r3, #1
  2d4cf4:	b009      	add	sp, #36
  2d4cf6:	50c5      	str	r5, [r0, r3]
  2d4cf8:	bc3c      	pop	{r2, r3, r4, r5}
  2d4cfa:	4690      	mov	r8, r2
  2d4cfc:	4699      	mov	r9, r3
  2d4cfe:	46a2      	mov	sl, r4
  2d4d00:	46ab      	mov	fp, r5
  2d4d02:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2d4d04:	0039f040 	.word	0x0039f040
  2d4d08:	00001f2c 	.word	0x00001f2c
  2d4d0c:	00001890 	.word	0x00001890
  2d4d10:	00002c48 	.word	0x00002c48
  2d4d14:	00001e64 	.word	0x00001e64
  2d4d18:	00001228 	.word	0x00001228
  2d4d1c:	0000ffff 	.word	0x0000ffff
