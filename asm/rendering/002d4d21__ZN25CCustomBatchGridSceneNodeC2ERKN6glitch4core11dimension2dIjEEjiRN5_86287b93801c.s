/* _ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE
 * CCustomBatchGridSceneNode::CCustomBatchGridSceneNode(glitch::core::dimension2d<unsigned int> const&, unsigned int, int, boost::intrusive_ptr<glitch::scene::CBatchMesh>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53265
 * Address: 0x002d4d21  Size: 0x198
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomBatchGridSceneNode
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53265
 * Status: analysis listing
 */

002d4d20 <_ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE>:
  2d4d20:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d4d22:	4647      	mov	r7, r8
  2d4d24:	b480      	push	{r7}
  2d4d26:	b086      	sub	sp, #24
  2d4d28:	1c15      	adds	r5, r2, #0
  2d4d2a:	9a0c      	ldr	r2, [sp, #48]
  2d4d2c:	1c0c      	adds	r4, r1, #0
  2d4d2e:	3104      	adds	r1, #4
  2d4d30:	9200      	str	r2, [sp, #0]
  2d4d32:	9a0d      	ldr	r2, [sp, #52]
  2d4d34:	1c07      	adds	r7, r0, #0
  2d4d36:	4e5c      	ldr	r6, [pc, #368]	(2d4ea8 <_ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE+0x188>)
  2d4d38:	9201      	str	r2, [sp, #4]
  2d4d3a:	1c2a      	adds	r2, r5, #0
  2d4d3c:	f7fe fabe 	bl	2d32bc <_ZN6glitch5scene23CBatchGridSceneNodeTmplINS0_15CBatchSceneNodeENS0_10CBatchMeshEEC2ERKNS_4core11dimension2dIjEEjiRN5boost13intrusive_ptrIS3_EE>
  2d4d40:	6823      	ldr	r3, [r4, #0]
  2d4d42:	447e      	add	r6, pc
  2d4d44:	2100      	movs	r1, #0
  2d4d46:	603b      	str	r3, [r7, #0]
  2d4d48:	3b1c      	subs	r3, #28
  2d4d4a:	681b      	ldr	r3, [r3, #0]
  2d4d4c:	6b62      	ldr	r2, [r4, #52]
  2d4d4e:	50fa      	str	r2, [r7, r3]
  2d4d50:	683b      	ldr	r3, [r7, #0]
  2d4d52:	6ba2      	ldr	r2, [r4, #56]
  2d4d54:	3b0c      	subs	r3, #12
  2d4d56:	681b      	ldr	r3, [r3, #0]
  2d4d58:	50fa      	str	r2, [r7, r3]
  2d4d5a:	4a54      	ldr	r2, [pc, #336]	(2d4eac <_ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE+0x18c>)
  2d4d5c:	23c4      	movs	r3, #196
  2d4d5e:	005b      	lsls	r3, r3, #1
  2d4d60:	58b2      	ldr	r2, [r6, r2]
  2d4d62:	3208      	adds	r2, #8
  2d4d64:	50fa      	str	r2, [r7, r3]
  2d4d66:	4a52      	ldr	r2, [pc, #328]	(2d4eb0 <_ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE+0x190>)
  2d4d68:	23ca      	movs	r3, #202
  2d4d6a:	005b      	lsls	r3, r3, #1
  2d4d6c:	58b2      	ldr	r2, [r6, r2]
  2d4d6e:	3208      	adds	r2, #8
  2d4d70:	50fa      	str	r2, [r7, r3]
  2d4d72:	22d0      	movs	r2, #208
  2d4d74:	2300      	movs	r3, #0
  2d4d76:	0052      	lsls	r2, r2, #1
  2d4d78:	50bb      	str	r3, [r7, r2]
  2d4d7a:	22d2      	movs	r2, #210
  2d4d7c:	0052      	lsls	r2, r2, #1
  2d4d7e:	50bb      	str	r3, [r7, r2]
  2d4d80:	22d4      	movs	r2, #212
  2d4d82:	0052      	lsls	r2, r2, #1
  2d4d84:	50bb      	str	r3, [r7, r2]
  2d4d86:	22d6      	movs	r2, #214
  2d4d88:	0052      	lsls	r2, r2, #1
  2d4d8a:	50bb      	str	r3, [r7, r2]
  2d4d8c:	22d8      	movs	r2, #216
  2d4d8e:	0052      	lsls	r2, r2, #1
  2d4d90:	50bb      	str	r3, [r7, r2]
  2d4d92:	22da      	movs	r2, #218
  2d4d94:	0052      	lsls	r2, r2, #1
  2d4d96:	50bb      	str	r3, [r7, r2]
  2d4d98:	22dc      	movs	r2, #220
  2d4d9a:	0052      	lsls	r2, r2, #1
  2d4d9c:	50b9      	str	r1, [r7, r2]
  2d4d9e:	22de      	movs	r2, #222
  2d4da0:	0052      	lsls	r2, r2, #1
  2d4da2:	50b9      	str	r1, [r7, r2]
  2d4da4:	22e0      	movs	r2, #224
  2d4da6:	0052      	lsls	r2, r2, #1
  2d4da8:	50b9      	str	r1, [r7, r2]
  2d4daa:	22e2      	movs	r2, #226
  2d4dac:	0052      	lsls	r2, r2, #1
  2d4dae:	50bb      	str	r3, [r7, r2]
  2d4db0:	22e4      	movs	r2, #228
  2d4db2:	0052      	lsls	r2, r2, #1
  2d4db4:	50bb      	str	r3, [r7, r2]
  2d4db6:	22e6      	movs	r2, #230
  2d4db8:	0052      	lsls	r2, r2, #1
  2d4dba:	50bb      	str	r3, [r7, r2]
  2d4dbc:	22e8      	movs	r2, #232
  2d4dbe:	0052      	lsls	r2, r2, #1
  2d4dc0:	50bb      	str	r3, [r7, r2]
  2d4dc2:	22ea      	movs	r2, #234
  2d4dc4:	0052      	lsls	r2, r2, #1
  2d4dc6:	50bb      	str	r3, [r7, r2]
  2d4dc8:	22ec      	movs	r2, #236
  2d4dca:	0052      	lsls	r2, r2, #1
  2d4dcc:	50bb      	str	r3, [r7, r2]
  2d4dce:	22ee      	movs	r2, #238
  2d4dd0:	0052      	lsls	r2, r2, #1
  2d4dd2:	50bb      	str	r3, [r7, r2]
  2d4dd4:	22f0      	movs	r2, #240
  2d4dd6:	0052      	lsls	r2, r2, #1
  2d4dd8:	50bb      	str	r3, [r7, r2]
  2d4dda:	22f2      	movs	r2, #242
  2d4ddc:	0052      	lsls	r2, r2, #1
  2d4dde:	50bb      	str	r3, [r7, r2]
  2d4de0:	22f4      	movs	r2, #244
  2d4de2:	0052      	lsls	r2, r2, #1
  2d4de4:	50bb      	str	r3, [r7, r2]
  2d4de6:	22f6      	movs	r2, #246
  2d4de8:	4932      	ldr	r1, [pc, #200]	(2d4eb4 <_ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE+0x194>)
  2d4dea:	0052      	lsls	r2, r2, #1
  2d4dec:	50bb      	str	r3, [r7, r2]
  2d4dee:	22f8      	movs	r2, #248
  2d4df0:	0052      	lsls	r2, r2, #1
  2d4df2:	50b9      	str	r1, [r7, r2]
  2d4df4:	22fa      	movs	r2, #250
  2d4df6:	0052      	lsls	r2, r2, #1
  2d4df8:	50b9      	str	r1, [r7, r2]
  2d4dfa:	22fc      	movs	r2, #252
  2d4dfc:	0052      	lsls	r2, r2, #1
  2d4dfe:	50bb      	str	r3, [r7, r2]
  2d4e00:	22fe      	movs	r2, #254
  2d4e02:	0052      	lsls	r2, r2, #1
  2d4e04:	50bb      	str	r3, [r7, r2]
  2d4e06:	2280      	movs	r2, #128
  2d4e08:	0092      	lsls	r2, r2, #2
  2d4e0a:	50bb      	str	r3, [r7, r2]
  2d4e0c:	2281      	movs	r2, #129
  2d4e0e:	0092      	lsls	r2, r2, #2
  2d4e10:	50bb      	str	r3, [r7, r2]
  2d4e12:	2282      	movs	r2, #130
  2d4e14:	0092      	lsls	r2, r2, #2
  2d4e16:	50bb      	str	r3, [r7, r2]
  2d4e18:	21ec      	movs	r1, #236
  2d4e1a:	2283      	movs	r2, #131
  2d4e1c:	0092      	lsls	r2, r2, #2
  2d4e1e:	0049      	lsls	r1, r1, #1
  2d4e20:	50bb      	str	r3, [r7, r2]
  2d4e22:	1878      	adds	r0, r7, r1
  2d4e24:	22ae      	movs	r2, #174
  2d4e26:	21b0      	movs	r1, #176
  2d4e28:	0049      	lsls	r1, r1, #1
  2d4e2a:	0052      	lsls	r2, r2, #1
  2d4e2c:	58ba      	ldr	r2, [r7, r2]
  2d4e2e:	5879      	ldr	r1, [r7, r1]
  2d4e30:	9303      	str	r3, [sp, #12]
  2d4e32:	4351      	muls	r1, r2
  2d4e34:	aa03      	add	r2, sp, #12
  2d4e36:	6053      	str	r3, [r2, #4]
  2d4e38:	6093      	str	r3, [r2, #8]
  2d4e3a:	f7fc f905 	bl	2d1048 <_ZNSt6vectorIS_IPN6glitch5scene10CBatchMesh8SSegmentE13GameAllocatorIS4_EES5_IS7_EE6resizeEjRKS7_>
  2d4e3e:	9803      	ldr	r0, [sp, #12]
  2d4e40:	2800      	cmp	r0, #0
  2d4e42:	d002      	beq.n	2d4e4a <_ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE+0x12a>
  2d4e44:	2100      	movs	r1, #0
  2d4e46:	f7ac fab7 	bl	2813b8 <_Z10CustomFreePvi>
  2d4e4a:	686a      	ldr	r2, [r5, #4]
  2d4e4c:	23e2      	movs	r3, #226
  2d4e4e:	005b      	lsls	r3, r3, #1
  2d4e50:	18fe      	adds	r6, r7, r3
  2d4e52:	2a00      	cmp	r2, #0
  2d4e54:	d011      	beq.n	2d4e7a <_ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE+0x15a>
  2d4e56:	682b      	ldr	r3, [r5, #0]
  2d4e58:	2100      	movs	r1, #0
  2d4e5a:	4688      	mov	r8, r1
  2d4e5c:	2400      	movs	r4, #0
  2d4e5e:	2b00      	cmp	r3, #0
  2d4e60:	d007      	beq.n	2d4e72 <_ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE+0x152>
  2d4e62:	1c30      	adds	r0, r6, #0
  2d4e64:	f7ff fcf6 	bl	2d4854 <_ZNSt6vectorIbSaIbEE9push_backEb.clone.4>
  2d4e68:	682b      	ldr	r3, [r5, #0]
  2d4e6a:	3401      	adds	r4, #1
  2d4e6c:	42a3      	cmp	r3, r4
  2d4e6e:	d8f8      	bhi.n	2d4e62 <_ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE+0x142>
  2d4e70:	686a      	ldr	r2, [r5, #4]
  2d4e72:	2101      	movs	r1, #1
  2d4e74:	4488      	add	r8, r1
  2d4e76:	4542      	cmp	r2, r8
  2d4e78:	d8f0      	bhi.n	2d4e5c <_ZN25CCustomBatchGridSceneNodeC2ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE+0x13c>
  2d4e7a:	21d0      	movs	r1, #208
  2d4e7c:	0049      	lsls	r1, r1, #1
  2d4e7e:	23c8      	movs	r3, #200
  2d4e80:	187a      	adds	r2, r7, r1
  2d4e82:	005b      	lsls	r3, r3, #1
  2d4e84:	50fa      	str	r2, [r7, r3]
  2d4e86:	23c6      	movs	r3, #198
  2d4e88:	005b      	lsls	r3, r3, #1
  2d4e8a:	50fe      	str	r6, [r7, r3]
  2d4e8c:	310c      	adds	r1, #12
  2d4e8e:	23ce      	movs	r3, #206
  2d4e90:	187a      	adds	r2, r7, r1
  2d4e92:	005b      	lsls	r3, r3, #1
  2d4e94:	50fa      	str	r2, [r7, r3]
  2d4e96:	23cc      	movs	r3, #204
  2d4e98:	005b      	lsls	r3, r3, #1
  2d4e9a:	b006      	add	sp, #24
  2d4e9c:	50fe      	str	r6, [r7, r3]
  2d4e9e:	1c38      	adds	r0, r7, #0
  2d4ea0:	bc04      	pop	{r2}
  2d4ea2:	4690      	mov	r8, r2
  2d4ea4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2d4ea6:	46c0      	nop			(mov r8, r8)
  2d4ea8:	0039ee42 	.word	0x0039ee42
  2d4eac:	00001e64 	.word	0x00001e64
  2d4eb0:	00001228 	.word	0x00001228
  2d4eb4:	0000ffff 	.word	0x0000ffff
