/* _ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE
 * CCustomBatchGridSceneNode::CCustomBatchGridSceneNode(glitch::core::dimension2d<unsigned int> const&, unsigned int, int, boost::intrusive_ptr<glitch::scene::CBatchMesh>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68924
 * Address: 0x002d4eb9  Size: 0x1c4
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomBatchGridSceneNode
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68924
 * Status: analysis listing
 */

002d4eb8 <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE>:
  2d4eb8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d4eba:	4647      	mov	r7, r8
  2d4ebc:	b480      	push	{r7}
  2d4ebe:	4694      	mov	ip, r2
  2d4ec0:	2285      	movs	r2, #133
  2d4ec2:	1c0d      	adds	r5, r1, #0
  2d4ec4:	0092      	lsls	r2, r2, #2
  2d4ec6:	2101      	movs	r1, #1
  2d4ec8:	4c65      	ldr	r4, [pc, #404]	(2d5060 <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE+0x1a8>)
  2d4eca:	5081      	str	r1, [r0, r2]
  2d4ecc:	4a65      	ldr	r2, [pc, #404]	(2d5064 <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE+0x1ac>)
  2d4ece:	447c      	add	r4, pc
  2d4ed0:	2684      	movs	r6, #132
  2d4ed2:	58a2      	ldr	r2, [r4, r2]
  2d4ed4:	00b6      	lsls	r6, r6, #2
  2d4ed6:	1c07      	adds	r7, r0, #0
  2d4ed8:	3208      	adds	r2, #8
  2d4eda:	5182      	str	r2, [r0, r6]
  2d4edc:	4a62      	ldr	r2, [pc, #392]	(2d5068 <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE+0x1b0>)
  2d4ede:	b086      	sub	sp, #24
  2d4ee0:	58a1      	ldr	r1, [r4, r2]
  2d4ee2:	6bca      	ldr	r2, [r1, #60]
  2d4ee4:	6002      	str	r2, [r0, #0]
  2d4ee6:	3a0c      	subs	r2, #12
  2d4ee8:	6812      	ldr	r2, [r2, #0]
  2d4eea:	6c08      	ldr	r0, [r1, #64]
  2d4eec:	3104      	adds	r1, #4
  2d4eee:	50b8      	str	r0, [r7, r2]
  2d4ef0:	9300      	str	r3, [sp, #0]
  2d4ef2:	9b0c      	ldr	r3, [sp, #48]
  2d4ef4:	1c2a      	adds	r2, r5, #0
  2d4ef6:	1c38      	adds	r0, r7, #0
  2d4ef8:	9301      	str	r3, [sp, #4]
  2d4efa:	4663      	mov	r3, ip
  2d4efc:	f7fe f9de 	bl	2d32bc <_ZN6glitch5scene23CBatchGridSceneNodeTmplINS0_15CBatchSceneNodeENS0_10CBatchMeshEEC2ERKNS_4core11dimension2dIjEEjiRN5boost13intrusive_ptrIS3_EE>
  2d4f00:	4b5a      	ldr	r3, [pc, #360]	(2d506c <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE+0x1b4>)
  2d4f02:	2100      	movs	r1, #0
  2d4f04:	58e3      	ldr	r3, [r4, r3]
  2d4f06:	1c1a      	adds	r2, r3, #0
  2d4f08:	321c      	adds	r2, #28
  2d4f0a:	603a      	str	r2, [r7, #0]
  2d4f0c:	4a58      	ldr	r2, [pc, #352]	(2d5070 <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE+0x1b8>)
  2d4f0e:	333d      	adds	r3, #61
  2d4f10:	33ff      	adds	r3, #255
  2d4f12:	58a2      	ldr	r2, [r4, r2]
  2d4f14:	51bb      	str	r3, [r7, r6]
  2d4f16:	23c4      	movs	r3, #196
  2d4f18:	005b      	lsls	r3, r3, #1
  2d4f1a:	3208      	adds	r2, #8
  2d4f1c:	50fa      	str	r2, [r7, r3]
  2d4f1e:	4a55      	ldr	r2, [pc, #340]	(2d5074 <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE+0x1bc>)
  2d4f20:	23ca      	movs	r3, #202
  2d4f22:	005b      	lsls	r3, r3, #1
  2d4f24:	58a2      	ldr	r2, [r4, r2]
  2d4f26:	3208      	adds	r2, #8
  2d4f28:	50fa      	str	r2, [r7, r3]
  2d4f2a:	22d0      	movs	r2, #208
  2d4f2c:	2300      	movs	r3, #0
  2d4f2e:	0052      	lsls	r2, r2, #1
  2d4f30:	50bb      	str	r3, [r7, r2]
  2d4f32:	22d2      	movs	r2, #210
  2d4f34:	0052      	lsls	r2, r2, #1
  2d4f36:	50bb      	str	r3, [r7, r2]
  2d4f38:	22d4      	movs	r2, #212
  2d4f3a:	0052      	lsls	r2, r2, #1
  2d4f3c:	50bb      	str	r3, [r7, r2]
  2d4f3e:	22d6      	movs	r2, #214
  2d4f40:	0052      	lsls	r2, r2, #1
  2d4f42:	50bb      	str	r3, [r7, r2]
  2d4f44:	22d8      	movs	r2, #216
  2d4f46:	0052      	lsls	r2, r2, #1
  2d4f48:	50bb      	str	r3, [r7, r2]
  2d4f4a:	22da      	movs	r2, #218
  2d4f4c:	0052      	lsls	r2, r2, #1
  2d4f4e:	50bb      	str	r3, [r7, r2]
  2d4f50:	22dc      	movs	r2, #220
  2d4f52:	0052      	lsls	r2, r2, #1
  2d4f54:	50b9      	str	r1, [r7, r2]
  2d4f56:	22de      	movs	r2, #222
  2d4f58:	0052      	lsls	r2, r2, #1
  2d4f5a:	50b9      	str	r1, [r7, r2]
  2d4f5c:	22e0      	movs	r2, #224
  2d4f5e:	0052      	lsls	r2, r2, #1
  2d4f60:	50b9      	str	r1, [r7, r2]
  2d4f62:	22e2      	movs	r2, #226
  2d4f64:	0052      	lsls	r2, r2, #1
  2d4f66:	50bb      	str	r3, [r7, r2]
  2d4f68:	22e4      	movs	r2, #228
  2d4f6a:	0052      	lsls	r2, r2, #1
  2d4f6c:	50bb      	str	r3, [r7, r2]
  2d4f6e:	22e6      	movs	r2, #230
  2d4f70:	0052      	lsls	r2, r2, #1
  2d4f72:	50bb      	str	r3, [r7, r2]
  2d4f74:	22e8      	movs	r2, #232
  2d4f76:	0052      	lsls	r2, r2, #1
  2d4f78:	50bb      	str	r3, [r7, r2]
  2d4f7a:	22ea      	movs	r2, #234
  2d4f7c:	0052      	lsls	r2, r2, #1
  2d4f7e:	50bb      	str	r3, [r7, r2]
  2d4f80:	22ec      	movs	r2, #236
  2d4f82:	0052      	lsls	r2, r2, #1
  2d4f84:	50bb      	str	r3, [r7, r2]
  2d4f86:	22ee      	movs	r2, #238
  2d4f88:	0052      	lsls	r2, r2, #1
  2d4f8a:	50bb      	str	r3, [r7, r2]
  2d4f8c:	22f0      	movs	r2, #240
  2d4f8e:	0052      	lsls	r2, r2, #1
  2d4f90:	50bb      	str	r3, [r7, r2]
  2d4f92:	22f2      	movs	r2, #242
  2d4f94:	0052      	lsls	r2, r2, #1
  2d4f96:	50bb      	str	r3, [r7, r2]
  2d4f98:	22f4      	movs	r2, #244
  2d4f9a:	0052      	lsls	r2, r2, #1
  2d4f9c:	50bb      	str	r3, [r7, r2]
  2d4f9e:	22f6      	movs	r2, #246
  2d4fa0:	4935      	ldr	r1, [pc, #212]	(2d5078 <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE+0x1c0>)
  2d4fa2:	0052      	lsls	r2, r2, #1
  2d4fa4:	50bb      	str	r3, [r7, r2]
  2d4fa6:	22f8      	movs	r2, #248
  2d4fa8:	0052      	lsls	r2, r2, #1
  2d4faa:	50b9      	str	r1, [r7, r2]
  2d4fac:	22fa      	movs	r2, #250
  2d4fae:	0052      	lsls	r2, r2, #1
  2d4fb0:	50b9      	str	r1, [r7, r2]
  2d4fb2:	22fc      	movs	r2, #252
  2d4fb4:	0052      	lsls	r2, r2, #1
  2d4fb6:	50bb      	str	r3, [r7, r2]
  2d4fb8:	22fe      	movs	r2, #254
  2d4fba:	0052      	lsls	r2, r2, #1
  2d4fbc:	50bb      	str	r3, [r7, r2]
  2d4fbe:	2280      	movs	r2, #128
  2d4fc0:	0092      	lsls	r2, r2, #2
  2d4fc2:	50bb      	str	r3, [r7, r2]
  2d4fc4:	2281      	movs	r2, #129
  2d4fc6:	0092      	lsls	r2, r2, #2
  2d4fc8:	50bb      	str	r3, [r7, r2]
  2d4fca:	2282      	movs	r2, #130
  2d4fcc:	0092      	lsls	r2, r2, #2
  2d4fce:	50bb      	str	r3, [r7, r2]
  2d4fd0:	21ec      	movs	r1, #236
  2d4fd2:	2283      	movs	r2, #131
  2d4fd4:	0092      	lsls	r2, r2, #2
  2d4fd6:	0049      	lsls	r1, r1, #1
  2d4fd8:	50bb      	str	r3, [r7, r2]
  2d4fda:	1878      	adds	r0, r7, r1
  2d4fdc:	22ae      	movs	r2, #174
  2d4fde:	21b0      	movs	r1, #176
  2d4fe0:	0049      	lsls	r1, r1, #1
  2d4fe2:	0052      	lsls	r2, r2, #1
  2d4fe4:	58ba      	ldr	r2, [r7, r2]
  2d4fe6:	5879      	ldr	r1, [r7, r1]
  2d4fe8:	9303      	str	r3, [sp, #12]
  2d4fea:	4351      	muls	r1, r2
  2d4fec:	aa03      	add	r2, sp, #12
  2d4fee:	6053      	str	r3, [r2, #4]
  2d4ff0:	6093      	str	r3, [r2, #8]
  2d4ff2:	f7fc f829 	bl	2d1048 <_ZNSt6vectorIS_IPN6glitch5scene10CBatchMesh8SSegmentE13GameAllocatorIS4_EES5_IS7_EE6resizeEjRKS7_>
  2d4ff6:	9803      	ldr	r0, [sp, #12]
  2d4ff8:	2800      	cmp	r0, #0
  2d4ffa:	d002      	beq.n	2d5002 <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE+0x14a>
  2d4ffc:	2100      	movs	r1, #0
  2d4ffe:	f7ac f9db 	bl	2813b8 <_Z10CustomFreePvi>
  2d5002:	686a      	ldr	r2, [r5, #4]
  2d5004:	23e2      	movs	r3, #226
  2d5006:	005b      	lsls	r3, r3, #1
  2d5008:	18fe      	adds	r6, r7, r3
  2d500a:	2a00      	cmp	r2, #0
  2d500c:	d011      	beq.n	2d5032 <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE+0x17a>
  2d500e:	682b      	ldr	r3, [r5, #0]
  2d5010:	2100      	movs	r1, #0
  2d5012:	4688      	mov	r8, r1
  2d5014:	2400      	movs	r4, #0
  2d5016:	2b00      	cmp	r3, #0
  2d5018:	d007      	beq.n	2d502a <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE+0x172>
  2d501a:	1c30      	adds	r0, r6, #0
  2d501c:	f7ff fc1a 	bl	2d4854 <_ZNSt6vectorIbSaIbEE9push_backEb.clone.4>
  2d5020:	682b      	ldr	r3, [r5, #0]
  2d5022:	3401      	adds	r4, #1
  2d5024:	42a3      	cmp	r3, r4
  2d5026:	d8f8      	bhi.n	2d501a <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE+0x162>
  2d5028:	686a      	ldr	r2, [r5, #4]
  2d502a:	2101      	movs	r1, #1
  2d502c:	4488      	add	r8, r1
  2d502e:	4542      	cmp	r2, r8
  2d5030:	d8f0      	bhi.n	2d5014 <_ZN25CCustomBatchGridSceneNodeC1ERKN6glitch4core11dimension2dIjEEjiRN5boost13intrusive_ptrINS0_5scene10CBatchMeshEEE+0x15c>
  2d5032:	21d0      	movs	r1, #208
  2d5034:	0049      	lsls	r1, r1, #1
  2d5036:	23c8      	movs	r3, #200
  2d5038:	187a      	adds	r2, r7, r1
  2d503a:	005b      	lsls	r3, r3, #1
  2d503c:	50fa      	str	r2, [r7, r3]
  2d503e:	23c6      	movs	r3, #198
  2d5040:	005b      	lsls	r3, r3, #1
  2d5042:	50fe      	str	r6, [r7, r3]
  2d5044:	310c      	adds	r1, #12
  2d5046:	23ce      	movs	r3, #206
  2d5048:	187a      	adds	r2, r7, r1
  2d504a:	005b      	lsls	r3, r3, #1
  2d504c:	50fa      	str	r2, [r7, r3]
  2d504e:	23cc      	movs	r3, #204
  2d5050:	005b      	lsls	r3, r3, #1
  2d5052:	b006      	add	sp, #24
  2d5054:	50fe      	str	r6, [r7, r3]
  2d5056:	1c38      	adds	r0, r7, #0
  2d5058:	bc04      	pop	{r2}
  2d505a:	4690      	mov	r8, r2
  2d505c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2d505e:	46c0      	nop			(mov r8, r8)
  2d5060:	0039ecb6 	.word	0x0039ecb6
  2d5064:	00001f2c 	.word	0x00001f2c
  2d5068:	00001890 	.word	0x00001890
  2d506c:	00002c48 	.word	0x00002c48
  2d5070:	00001e64 	.word	0x00001e64
  2d5074:	00001228 	.word	0x00001228
  2d5078:	0000ffff 	.word	0x0000ffff
