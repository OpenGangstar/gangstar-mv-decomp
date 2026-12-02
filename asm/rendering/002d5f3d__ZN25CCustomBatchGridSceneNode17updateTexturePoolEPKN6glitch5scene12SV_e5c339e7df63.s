/* _ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_
 * CCustomBatchGridSceneNode::updateTexturePool(glitch::scene::SViewFrustum const*, glitch::core::vector3d<float>&, float, float, float, std::vector<CStreamTexture*, GameAllocator<CStreamTexture*> >&, std::vector<CStreamTexture*, GameAllocator<CStreamTexture*> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68894
 * Address: 0x002d5f3d  Size: 0x6b8
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomBatchGridSceneNode
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68894
 * Status: analysis listing
 */

002d5f3c <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_>:
  2d5f3c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d5f3e:	465f      	mov	r7, fp
  2d5f40:	4656      	mov	r6, sl
  2d5f42:	464d      	mov	r5, r9
  2d5f44:	4644      	mov	r4, r8
  2d5f46:	b4f0      	push	{r4, r5, r6, r7}
  2d5f48:	4ce8      	ldr	r4, [pc, #928]	(2d62ec <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x3b0>)
  2d5f4a:	49e9      	ldr	r1, [pc, #932]	(2d62f0 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x3b4>)
  2d5f4c:	1c15      	adds	r5, r2, #0
  2d5f4e:	4ae9      	ldr	r2, [pc, #932]	(2d62f4 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x3b8>)
  2d5f50:	44a5      	add	sp, r4
  2d5f52:	4479      	add	r1, pc
  2d5f54:	446a      	add	r2, sp
  2d5f56:	9105      	str	r1, [sp, #20]
  2d5f58:	9303      	str	r3, [sp, #12]
  2d5f5a:	6811      	ldr	r1, [r2, #0]
  2d5f5c:	1c04      	adds	r4, r0, #0
  2d5f5e:	1c18      	adds	r0, r3, #0
  2d5f60:	f7a9 e83c 	blx	27efdc <_stack+0x1fefdc>
  2d5f64:	23b8      	movs	r3, #184
  2d5f66:	005b      	lsls	r3, r3, #1
  2d5f68:	58e3      	ldr	r3, [r4, r3]
  2d5f6a:	1c06      	adds	r6, r0, #0
  2d5f6c:	469a      	mov	sl, r3
  2d5f6e:	23ae      	movs	r3, #174
  2d5f70:	005b      	lsls	r3, r3, #1
  2d5f72:	58e0      	ldr	r0, [r4, r3]
  2d5f74:	f7a8 ec54 	blx	27e820 <_stack+0x1fe820>
  2d5f78:	23bc      	movs	r3, #188
  2d5f7a:	005b      	lsls	r3, r3, #1
  2d5f7c:	58e7      	ldr	r7, [r4, r3]
  2d5f7e:	23ba      	movs	r3, #186
  2d5f80:	005b      	lsls	r3, r3, #1
  2d5f82:	58e3      	ldr	r3, [r4, r3]
  2d5f84:	4680      	mov	r8, r0
  2d5f86:	9302      	str	r3, [sp, #8]
  2d5f88:	23b0      	movs	r3, #176
  2d5f8a:	005b      	lsls	r3, r3, #1
  2d5f8c:	58e0      	ldr	r0, [r4, r3]
  2d5f8e:	f7a8 ec48 	blx	27e820 <_stack+0x1fe820>
  2d5f92:	23be      	movs	r3, #190
  2d5f94:	005b      	lsls	r3, r3, #1
  2d5f96:	58e3      	ldr	r3, [r4, r3]
  2d5f98:	4683      	mov	fp, r0
  2d5f9a:	1c31      	adds	r1, r6, #0
  2d5f9c:	6828      	ldr	r0, [r5, #0]
  2d5f9e:	4699      	mov	r9, r3
  2d5fa0:	f7a8 ec80 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5fa4:	4651      	mov	r1, sl
  2d5fa6:	f7a8 ec7e 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5faa:	4641      	mov	r1, r8
  2d5fac:	f7a9 e8ee 	blx	27f18c <_stack+0x1ff18c>
  2d5fb0:	1c39      	adds	r1, r7, #0
  2d5fb2:	f7a9 e880 	blx	27f0b4 <_stack+0x1ff0b4>
  2d5fb6:	f7a9 e890 	blx	27f0d8 <_stack+0x1ff0d8>
  2d5fba:	900a      	str	r0, [sp, #40]
  2d5fbc:	6868      	ldr	r0, [r5, #4]
  2d5fbe:	1c31      	adds	r1, r6, #0
  2d5fc0:	f7a8 ec70 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5fc4:	9902      	ldr	r1, [sp, #8]
  2d5fc6:	f7a8 ec6e 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5fca:	4659      	mov	r1, fp
  2d5fcc:	f7a9 e8de 	blx	27f18c <_stack+0x1ff18c>
  2d5fd0:	4649      	mov	r1, r9
  2d5fd2:	f7a9 e870 	blx	27f0b4 <_stack+0x1ff0b4>
  2d5fd6:	f7a9 e880 	blx	27f0d8 <_stack+0x1ff0d8>
  2d5fda:	9009      	str	r0, [sp, #36]
  2d5fdc:	6829      	ldr	r1, [r5, #0]
  2d5fde:	1c30      	adds	r0, r6, #0
  2d5fe0:	f7a8 effc 	blx	27efdc <_stack+0x1fefdc>
  2d5fe4:	4651      	mov	r1, sl
  2d5fe6:	f7a8 ec5e 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5fea:	1c01      	adds	r1, r0, #0
  2d5fec:	4640      	mov	r0, r8
  2d5fee:	f7a9 e8ce 	blx	27f18c <_stack+0x1ff18c>
  2d5ff2:	1c39      	adds	r1, r7, #0
  2d5ff4:	f7a9 e85e 	blx	27f0b4 <_stack+0x1ff0b4>
  2d5ff8:	f7a8 ecf6 	blx	27e9e8 <_stack+0x1fe9e8>
  2d5ffc:	9007      	str	r0, [sp, #28]
  2d5ffe:	6869      	ldr	r1, [r5, #4]
  2d6000:	1c30      	adds	r0, r6, #0
  2d6002:	f7a8 efec 	blx	27efdc <_stack+0x1fefdc>
  2d6006:	9902      	ldr	r1, [sp, #8]
  2d6008:	f7a8 ec4c 	blx	27e8a4 <_stack+0x1fe8a4>
  2d600c:	1c01      	adds	r1, r0, #0
  2d600e:	4658      	mov	r0, fp
  2d6010:	f7a9 e8bc 	blx	27f18c <_stack+0x1ff18c>
  2d6014:	4649      	mov	r1, r9
  2d6016:	f7a9 e84e 	blx	27f0b4 <_stack+0x1ff0b4>
  2d601a:	f7a8 ece6 	blx	27e9e8 <_stack+0x1fe9e8>
  2d601e:	9004      	str	r0, [sp, #16]
  2d6020:	980a      	ldr	r0, [sp, #40]
  2d6022:	f7a8 ecb8 	blx	27e994 <_stack+0x1fe994>
  2d6026:	f7a8 eeb4 	blx	27ed90 <_stack+0x1fed90>
  2d602a:	1c39      	adds	r1, r7, #0
  2d602c:	f7a9 e8ae 	blx	27f18c <_stack+0x1ff18c>
  2d6030:	4641      	mov	r1, r8
  2d6032:	f7a9 e840 	blx	27f0b4 <_stack+0x1ff0b4>
  2d6036:	4651      	mov	r1, sl
  2d6038:	f7a8 efd0 	blx	27efdc <_stack+0x1fefdc>
  2d603c:	4bae      	ldr	r3, [pc, #696]	(2d62f8 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x3bc>)
  2d603e:	446b      	add	r3, sp
  2d6040:	6018      	str	r0, [r3, #0]
  2d6042:	9809      	ldr	r0, [sp, #36]
  2d6044:	f7a8 eca6 	blx	27e994 <_stack+0x1fe994>
  2d6048:	f7a8 eea2 	blx	27ed90 <_stack+0x1fed90>
  2d604c:	4649      	mov	r1, r9
  2d604e:	f7a9 e89e 	blx	27f18c <_stack+0x1ff18c>
  2d6052:	4659      	mov	r1, fp
  2d6054:	f7a9 e82e 	blx	27f0b4 <_stack+0x1ff0b4>
  2d6058:	9902      	ldr	r1, [sp, #8]
  2d605a:	f7a8 efc0 	blx	27efdc <_stack+0x1fefdc>
  2d605e:	9009      	str	r0, [sp, #36]
  2d6060:	9807      	ldr	r0, [sp, #28]
  2d6062:	f7a8 ecc2 	blx	27e9e8 <_stack+0x1fe9e8>
  2d6066:	1c06      	adds	r6, r0, #0
  2d6068:	9804      	ldr	r0, [sp, #16]
  2d606a:	f7a8 ecbe 	blx	27e9e8 <_stack+0x1fe9e8>
  2d606e:	1c39      	adds	r1, r7, #0
  2d6070:	9004      	str	r0, [sp, #16]
  2d6072:	1c30      	adds	r0, r6, #0
  2d6074:	f7a9 e88a 	blx	27f18c <_stack+0x1ff18c>
  2d6078:	4641      	mov	r1, r8
  2d607a:	f7a9 e81c 	blx	27f0b4 <_stack+0x1ff0b4>
  2d607e:	4651      	mov	r1, sl
  2d6080:	f7a8 efac 	blx	27efdc <_stack+0x1fefdc>
  2d6084:	4649      	mov	r1, r9
  2d6086:	1c07      	adds	r7, r0, #0
  2d6088:	9804      	ldr	r0, [sp, #16]
  2d608a:	f7a9 e880 	blx	27f18c <_stack+0x1ff18c>
  2d608e:	4659      	mov	r1, fp
  2d6090:	f7a9 e810 	blx	27f0b4 <_stack+0x1ff0b4>
  2d6094:	9902      	ldr	r1, [sp, #8]
  2d6096:	f7a8 efa2 	blx	27efdc <_stack+0x1fefdc>
  2d609a:	4e97      	ldr	r6, [pc, #604]	(2d62f8 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x3bc>)
  2d609c:	4b97      	ldr	r3, [pc, #604]	(2d62fc <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x3c0>)
  2d609e:	9909      	ldr	r1, [sp, #36]
  2d60a0:	446e      	add	r6, sp
  2d60a2:	60b3      	str	r3, [r6, #8]
  2d60a4:	4b96      	ldr	r3, [pc, #600]	(2d6300 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x3c4>)
  2d60a6:	6071      	str	r1, [r6, #4]
  2d60a8:	6130      	str	r0, [r6, #16]
  2d60aa:	6173      	str	r3, [r6, #20]
  2d60ac:	60f7      	str	r7, [r6, #12]
  2d60ae:	1c33      	adds	r3, r6, #0
  2d60b0:	1c20      	adds	r0, r4, #0
  2d60b2:	1c29      	adds	r1, r5, #0
  2d60b4:	9a03      	ldr	r2, [sp, #12]
  2d60b6:	f7ff fa9d 	bl	2d55f4 <_Z16createCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEEfRKNS2_8aabbox3dIfEE>
  2d60ba:	1c32      	adds	r2, r6, #0
  2d60bc:	1c20      	adds	r0, r4, #0
  2d60be:	1c29      	adds	r1, r5, #0
  2d60c0:	f7fd fca8 	bl	2d3a14 <_Z16removeCollisionsP25CCustomBatchGridSceneNodeRN6glitch4core8vector3dIfEERKNS2_8aabbox3dIfEE>
  2d60c4:	498f      	ldr	r1, [pc, #572]	(2d6304 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x3c8>)
  2d60c6:	22fc      	movs	r2, #252
  2d60c8:	0052      	lsls	r2, r2, #1
  2d60ca:	2600      	movs	r6, #0
  2d60cc:	4469      	add	r1, sp
  2d60ce:	18a0      	adds	r0, r4, r2
  2d60d0:	600e      	str	r6, [r1, #0]
  2d60d2:	604e      	str	r6, [r1, #4]
  2d60d4:	f7fd ffa4 	bl	2d4020 <_ZNSt6vectorIN6glitch4core10position2dIiEESaIS3_EE6resizeEjRKS3_.clone.7>
  2d60d8:	498b      	ldr	r1, [pc, #556]	(2d6308 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x3cc>)
  2d60da:	2381      	movs	r3, #129
  2d60dc:	009b      	lsls	r3, r3, #2
  2d60de:	4469      	add	r1, sp
  2d60e0:	18e0      	adds	r0, r4, r3
  2d60e2:	600e      	str	r6, [r1, #0]
  2d60e4:	604e      	str	r6, [r1, #4]
  2d60e6:	f7fd ff9b 	bl	2d4020 <_ZNSt6vectorIN6glitch4core10position2dIiEESaIS3_EE6resizeEjRKS3_.clone.7>
  2d60ea:	4888      	ldr	r0, [pc, #544]	(2d630c <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x3d0>)
  2d60ec:	9905      	ldr	r1, [sp, #20]
  2d60ee:	9009      	str	r0, [sp, #36]
  2d60f0:	580b      	ldr	r3, [r1, r0]
  2d60f2:	6859      	ldr	r1, [r3, #4]
  2d60f4:	681a      	ldr	r2, [r3, #0]
  2d60f6:	1a88      	subs	r0, r1, r2
  2d60f8:	1080      	asrs	r0, r0, #2
  2d60fa:	2800      	cmp	r0, #0
  2d60fc:	d002      	beq.n	2d6104 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x1c8>
  2d60fe:	4291      	cmp	r1, r2
  2d6100:	d000      	beq.n	2d6104 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x1c8>
  2d6102:	605a      	str	r2, [r3, #4]
  2d6104:	4a82      	ldr	r2, [pc, #520]	(2d6310 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x3d4>)
  2d6106:	23f8      	movs	r3, #248
  2d6108:	005b      	lsls	r3, r3, #1
  2d610a:	1c29      	adds	r1, r5, #0
  2d610c:	4d79      	ldr	r5, [pc, #484]	(2d62f4 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x3b8>)
  2d610e:	50e2      	str	r2, [r4, r3]
  2d6110:	23fa      	movs	r3, #250
  2d6112:	005b      	lsls	r3, r3, #1
  2d6114:	50e2      	str	r2, [r4, r3]
  2d6116:	446d      	add	r5, sp
  2d6118:	9a03      	ldr	r2, [sp, #12]
  2d611a:	682b      	ldr	r3, [r5, #0]
  2d611c:	1c20      	adds	r0, r4, #0
  2d611e:	f7ff fc71 	bl	2d5a04 <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff>
  2d6122:	22fe      	movs	r2, #254
  2d6124:	23fc      	movs	r3, #252
  2d6126:	0052      	lsls	r2, r2, #1
  2d6128:	005b      	lsls	r3, r3, #1
  2d612a:	58a2      	ldr	r2, [r4, r2]
  2d612c:	58e3      	ldr	r3, [r4, r3]
  2d612e:	1ad3      	subs	r3, r2, r3
  2d6130:	10db      	asrs	r3, r3, #3
  2d6132:	2b00      	cmp	r3, #0
  2d6134:	d100      	bne.n	2d6138 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x1fc>
  2d6136:	e12a      	b.n	2d638e <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x452>
  2d6138:	20c7      	movs	r0, #199
  2d613a:	0100      	lsls	r0, r0, #4
  2d613c:	2300      	movs	r3, #0
  2d613e:	4468      	add	r0, sp
  2d6140:	6003      	str	r3, [r0, #0]
  2d6142:	9905      	ldr	r1, [sp, #20]
  2d6144:	4b73      	ldr	r3, [pc, #460]	(2d6314 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x3d8>)
  2d6146:	466d      	mov	r5, sp
  2d6148:	3534      	adds	r5, #52
  2d614a:	58c8      	ldr	r0, [r1, r3]
  2d614c:	21c7      	movs	r1, #199
  2d614e:	0109      	lsls	r1, r1, #4
  2d6150:	4469      	add	r1, sp
  2d6152:	f7fa fef9 	bl	2d0f48 <_ZNSt6vectorIPN6glitch5scene10CBatchMesh8SSegmentE13GameAllocatorIS4_EE6resizeEjRKS4_.clone.13>
  2d6156:	4a70      	ldr	r2, [pc, #448]	(2d6318 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x3dc>)
  2d6158:	2100      	movs	r1, #0
  2d615a:	446a      	add	r2, sp
  2d615c:	9202      	str	r2, [sp, #8]
  2d615e:	1c10      	adds	r0, r2, #0
  2d6160:	2280      	movs	r2, #128
  2d6162:	00d2      	lsls	r2, r2, #3
  2d6164:	f7a8 ebf8 	blx	27e958 <_stack+0x1fe958>
  2d6168:	4b6c      	ldr	r3, [pc, #432]	(2d631c <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x3e0>)
  2d616a:	2280      	movs	r2, #128
  2d616c:	2100      	movs	r1, #0
  2d616e:	446b      	add	r3, sp
  2d6170:	1c18      	adds	r0, r3, #0
  2d6172:	00d2      	lsls	r2, r2, #3
  2d6174:	9304      	str	r3, [sp, #16]
  2d6176:	f7a8 ebf0 	blx	27e958 <_stack+0x1fe958>
  2d617a:	2280      	movs	r2, #128
  2d617c:	00d2      	lsls	r2, r2, #3
  2d617e:	2100      	movs	r1, #0
  2d6180:	1c28      	adds	r0, r5, #0
  2d6182:	9508      	str	r5, [sp, #32]
  2d6184:	f7a8 ebe8 	blx	27e958 <_stack+0x1fe958>
  2d6188:	21cb      	movs	r1, #203
  2d618a:	0109      	lsls	r1, r1, #4
  2d618c:	4469      	add	r1, sp
  2d618e:	6808      	ldr	r0, [r1, #0]
  2d6190:	9902      	ldr	r1, [sp, #8]
  2d6192:	f7f9 f85d 	bl	2cf250 <_Z20buildTextureMatIdMapILj256EEvRSt6vectorIP14CStreamTexture13GameAllocatorIS2_EERAT__S2_>
  2d6196:	23fc      	movs	r3, #252
  2d6198:	005b      	lsls	r3, r3, #1
  2d619a:	58e2      	ldr	r2, [r4, r3]
  2d619c:	23fe      	movs	r3, #254
  2d619e:	005b      	lsls	r3, r3, #1
  2d61a0:	58e3      	ldr	r3, [r4, r3]
  2d61a2:	1a9b      	subs	r3, r3, r2
  2d61a4:	10db      	asrs	r3, r3, #3
  2d61a6:	2b00      	cmp	r3, #0
  2d61a8:	d100      	bne.n	2d61ac <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x270>
  2d61aa:	e214      	b.n	2d65d6 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x69a>
  2d61ac:	25f2      	movs	r5, #242
  2d61ae:	0068      	lsls	r0, r5, #1
  2d61b0:	4680      	mov	r8, r0
  2d61b2:	4d5b      	ldr	r5, [pc, #364]	(2d6320 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x3e4>)
  2d61b4:	485b      	ldr	r0, [pc, #364]	(2d6324 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x3e8>)
  2d61b6:	23ae      	movs	r3, #174
  2d61b8:	005b      	lsls	r3, r3, #1
  2d61ba:	2100      	movs	r1, #0
  2d61bc:	446d      	add	r5, sp
  2d61be:	4468      	add	r0, sp
  2d61c0:	58e7      	ldr	r7, [r4, r3]
  2d61c2:	9103      	str	r1, [sp, #12]
  2d61c4:	950a      	str	r5, [sp, #40]
  2d61c6:	900b      	str	r0, [sp, #44]
  2d61c8:	00c9      	lsls	r1, r1, #3
  2d61ca:	1852      	adds	r2, r2, r1
  2d61cc:	6851      	ldr	r1, [r2, #4]
  2d61ce:	6812      	ldr	r2, [r2, #0]
  2d61d0:	4645      	mov	r5, r8
  2d61d2:	468a      	mov	sl, r1
  2d61d4:	4653      	mov	r3, sl
  2d61d6:	437b      	muls	r3, r7
  2d61d8:	4691      	mov	r9, r2
  2d61da:	444b      	add	r3, r9
  2d61dc:	005a      	lsls	r2, r3, #1
  2d61de:	18d3      	adds	r3, r2, r3
  2d61e0:	5962      	ldr	r2, [r4, r5]
  2d61e2:	009b      	lsls	r3, r3, #2
  2d61e4:	18d2      	adds	r2, r2, r3
  2d61e6:	6813      	ldr	r3, [r2, #0]
  2d61e8:	6852      	ldr	r2, [r2, #4]
  2d61ea:	1ad2      	subs	r2, r2, r3
  2d61ec:	10d2      	asrs	r2, r2, #3
  2d61ee:	2a00      	cmp	r2, #0
  2d61f0:	d043      	beq.n	2d627a <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x33e>
  2d61f2:	494d      	ldr	r1, [pc, #308]	(2d6328 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x3ec>)
  2d61f4:	4e4d      	ldr	r6, [pc, #308]	(2d632c <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x3f0>)
  2d61f6:	20c5      	movs	r0, #197
  2d61f8:	0100      	lsls	r0, r0, #4
  2d61fa:	4468      	add	r0, sp
  2d61fc:	4469      	add	r1, sp
  2d61fe:	2500      	movs	r5, #0
  2d6200:	446e      	add	r6, sp
  2d6202:	4683      	mov	fp, r0
  2d6204:	9107      	str	r1, [sp, #28]
  2d6206:	4647      	mov	r7, r8
  2d6208:	00ea      	lsls	r2, r5, #3
  2d620a:	189b      	adds	r3, r3, r2
  2d620c:	681a      	ldr	r2, [r3, #0]
  2d620e:	685b      	ldr	r3, [r3, #4]
  2d6210:	6032      	str	r2, [r6, #0]
  2d6212:	6073      	str	r3, [r6, #4]
  2d6214:	2b00      	cmp	r3, #0
  2d6216:	d019      	beq.n	2d624c <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x310>
  2d6218:	681a      	ldr	r2, [r3, #0]
  2d621a:	3201      	adds	r2, #1
  2d621c:	601a      	str	r2, [r3, #0]
  2d621e:	6873      	ldr	r3, [r6, #4]
  2d6220:	2b00      	cmp	r3, #0
  2d6222:	d013      	beq.n	2d624c <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x310>
  2d6224:	6833      	ldr	r3, [r6, #0]
  2d6226:	9a02      	ldr	r2, [sp, #8]
  2d6228:	009b      	lsls	r3, r3, #2
  2d622a:	58d0      	ldr	r0, [r2, r3]
  2d622c:	4698      	mov	r8, r3
  2d622e:	4b3c      	ldr	r3, [pc, #240]	(2d6320 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x3e4>)
  2d6230:	446b      	add	r3, sp
  2d6232:	6018      	str	r0, [r3, #0]
  2d6234:	2800      	cmp	r0, #0
  2d6236:	d009      	beq.n	2d624c <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x310>
  2d6238:	f009 fb8a 	bl	2df950 <_ZN14CStreamTexture10isStreamedEv>
  2d623c:	2800      	cmp	r0, #0
  2d623e:	d105      	bne.n	2d624c <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x310>
  2d6240:	9808      	ldr	r0, [sp, #32]
  2d6242:	4641      	mov	r1, r8
  2d6244:	5843      	ldr	r3, [r0, r1]
  2d6246:	2b00      	cmp	r3, #0
  2d6248:	d100      	bne.n	2d624c <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x310>
  2d624a:	e180      	b.n	2d654e <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x612>
  2d624c:	4658      	mov	r0, fp
  2d624e:	f7ad fcb9 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2d6252:	23ae      	movs	r3, #174
  2d6254:	005b      	lsls	r3, r3, #1
  2d6256:	58e1      	ldr	r1, [r4, r3]
  2d6258:	3501      	adds	r5, #1
  2d625a:	4652      	mov	r2, sl
  2d625c:	434a      	muls	r2, r1
  2d625e:	444a      	add	r2, r9
  2d6260:	0053      	lsls	r3, r2, #1
  2d6262:	189a      	adds	r2, r3, r2
  2d6264:	59e3      	ldr	r3, [r4, r7]
  2d6266:	0092      	lsls	r2, r2, #2
  2d6268:	189a      	adds	r2, r3, r2
  2d626a:	6813      	ldr	r3, [r2, #0]
  2d626c:	6852      	ldr	r2, [r2, #4]
  2d626e:	1ad2      	subs	r2, r2, r3
  2d6270:	10d2      	asrs	r2, r2, #3
  2d6272:	4295      	cmp	r5, r2
  2d6274:	d3c8      	bcc.n	2d6208 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x2cc>
  2d6276:	46b8      	mov	r8, r7
  2d6278:	1c0f      	adds	r7, r1, #0
  2d627a:	9d03      	ldr	r5, [sp, #12]
  2d627c:	23fc      	movs	r3, #252
  2d627e:	005b      	lsls	r3, r3, #1
  2d6280:	3501      	adds	r5, #1
  2d6282:	9503      	str	r5, [sp, #12]
  2d6284:	58e2      	ldr	r2, [r4, r3]
  2d6286:	23fe      	movs	r3, #254
  2d6288:	005b      	lsls	r3, r3, #1
  2d628a:	58e3      	ldr	r3, [r4, r3]
  2d628c:	1c29      	adds	r1, r5, #0
  2d628e:	1a9b      	subs	r3, r3, r2
  2d6290:	10db      	asrs	r3, r3, #3
  2d6292:	42ab      	cmp	r3, r5
  2d6294:	d898      	bhi.n	2d61c8 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x28c>
  2d6296:	23b0      	movs	r3, #176
  2d6298:	005b      	lsls	r3, r3, #1
  2d629a:	58e3      	ldr	r3, [r4, r3]
  2d629c:	4824      	ldr	r0, [pc, #144]	(2d6330 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x3f4>)
  2d629e:	9905      	ldr	r1, [sp, #20]
  2d62a0:	9303      	str	r3, [sp, #12]
  2d62a2:	9006      	str	r0, [sp, #24]
  2d62a4:	580b      	ldr	r3, [r1, r0]
  2d62a6:	6859      	ldr	r1, [r3, #4]
  2d62a8:	681a      	ldr	r2, [r3, #0]
  2d62aa:	1a88      	subs	r0, r1, r2
  2d62ac:	10c0      	asrs	r0, r0, #3
  2d62ae:	2800      	cmp	r0, #0
  2d62b0:	d002      	beq.n	2d62b8 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x37c>
  2d62b2:	4291      	cmp	r1, r2
  2d62b4:	d000      	beq.n	2d62b8 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x37c>
  2d62b6:	605a      	str	r2, [r3, #4]
  2d62b8:	9a03      	ldr	r2, [sp, #12]
  2d62ba:	2a00      	cmp	r2, #0
  2d62bc:	d100      	bne.n	2d62c0 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x384>
  2d62be:	e081      	b.n	2d63c4 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x488>
  2d62c0:	25e4      	movs	r5, #228
  2d62c2:	21e2      	movs	r1, #226
  2d62c4:	2300      	movs	r3, #0
  2d62c6:	0068      	lsls	r0, r5, #1
  2d62c8:	004a      	lsls	r2, r1, #1
  2d62ca:	46ba      	mov	sl, r7
  2d62cc:	469b      	mov	fp, r3
  2d62ce:	4699      	mov	r9, r3
  2d62d0:	4680      	mov	r8, r0
  2d62d2:	1c17      	adds	r7, r2, #0
  2d62d4:	4653      	mov	r3, sl
  2d62d6:	2b00      	cmp	r3, #0
  2d62d8:	d100      	bne.n	2d62dc <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x3a0>
  2d62da:	e06c      	b.n	2d63b6 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x47a>
  2d62dc:	4e15      	ldr	r6, [pc, #84]	(2d6334 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x3f8>)
  2d62de:	4643      	mov	r3, r8
  2d62e0:	2500      	movs	r5, #0
  2d62e2:	446e      	add	r6, sp
  2d62e4:	46b0      	mov	r8, r6
  2d62e6:	1c1e      	adds	r6, r3, #0
  2d62e8:	e040      	b.n	2d636c <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x430>
  2d62ea:	46c0      	nop			(mov r8, r8)
  2d62ec:	fffff37c 	.word	0xfffff37c
  2d62f0:	0039dc32 	.word	0x0039dc32
  2d62f4:	00000ca8 	.word	0x00000ca8
  2d62f8:	00000c34 	.word	0x00000c34
  2d62fc:	c97423f0 	.word	0xc97423f0
  2d6300:	497423f0 	.word	0x497423f0
  2d6304:	00000c64 	.word	0x00000c64
  2d6308:	00000c5c 	.word	0x00000c5c
  2d630c:	000034a8 	.word	0x000034a8
  2d6310:	0000ffff 	.word	0x0000ffff
  2d6314:	00001ad4 	.word	0x00001ad4
  2d6318:	00000834 	.word	0x00000834
  2d631c:	00000434 	.word	0x00000434
  2d6320:	00000c6c 	.word	0x00000c6c
  2d6324:	00000c78 	.word	0x00000c78
  2d6328:	00000c7c 	.word	0x00000c7c
  2d632c:	00000c4c 	.word	0x00000c4c
  2d6330:	0000110c 	.word	0x0000110c
  2d6334:	00000c54 	.word	0x00000c54
  2d6338:	2301      	movs	r3, #1
  2d633a:	4093      	lsls	r3, r2
  2d633c:	1c1a      	adds	r2, r3, #0
  2d633e:	680b      	ldr	r3, [r1, #0]
  2d6340:	421a      	tst	r2, r3
  2d6342:	d010      	beq.n	2d6366 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x42a>
  2d6344:	4640      	mov	r0, r8
  2d6346:	4649      	mov	r1, r9
  2d6348:	6005      	str	r5, [r0, #0]
  2d634a:	6041      	str	r1, [r0, #4]
  2d634c:	9a05      	ldr	r2, [sp, #20]
  2d634e:	9806      	ldr	r0, [sp, #24]
  2d6350:	5813      	ldr	r3, [r2, r0]
  2d6352:	6858      	ldr	r0, [r3, #4]
  2d6354:	689a      	ldr	r2, [r3, #8]
  2d6356:	4290      	cmp	r0, r2
  2d6358:	d100      	bne.n	2d635c <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x420>
  2d635a:	e0f2      	b.n	2d6542 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x606>
  2d635c:	6005      	str	r5, [r0, #0]
  2d635e:	6041      	str	r1, [r0, #4]
  2d6360:	685a      	ldr	r2, [r3, #4]
  2d6362:	3208      	adds	r2, #8
  2d6364:	605a      	str	r2, [r3, #4]
  2d6366:	3501      	adds	r5, #1
  2d6368:	4555      	cmp	r5, sl
  2d636a:	d223      	bcs.n	2d63b4 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x478>
  2d636c:	59a2      	ldr	r2, [r4, r6]
  2d636e:	59e0      	ldr	r0, [r4, r7]
  2d6370:	445a      	add	r2, fp
  2d6372:	1952      	adds	r2, r2, r5
  2d6374:	17d3      	asrs	r3, r2, #31
  2d6376:	0edb      	lsrs	r3, r3, #27
  2d6378:	189a      	adds	r2, r3, r2
  2d637a:	1151      	asrs	r1, r2, #5
  2d637c:	0089      	lsls	r1, r1, #2
  2d637e:	1841      	adds	r1, r0, r1
  2d6380:	201f      	movs	r0, #31
  2d6382:	4002      	ands	r2, r0
  2d6384:	1ad2      	subs	r2, r2, r3
  2d6386:	d5d7      	bpl.n	2d6338 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x3fc>
  2d6388:	3220      	adds	r2, #32
  2d638a:	3904      	subs	r1, #4
  2d638c:	e7d4      	b.n	2d6338 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x3fc>
  2d638e:	2282      	movs	r2, #130
  2d6390:	2381      	movs	r3, #129
  2d6392:	0092      	lsls	r2, r2, #2
  2d6394:	009b      	lsls	r3, r3, #2
  2d6396:	58a2      	ldr	r2, [r4, r2]
  2d6398:	58e3      	ldr	r3, [r4, r3]
  2d639a:	1ad3      	subs	r3, r2, r3
  2d639c:	10db      	asrs	r3, r3, #3
  2d639e:	2b00      	cmp	r3, #0
  2d63a0:	d000      	beq.n	2d63a4 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x468>
  2d63a2:	e6c9      	b.n	2d6138 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x1fc>
  2d63a4:	4b8e      	ldr	r3, [pc, #568]	(2d65e0 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x6a4>)
  2d63a6:	449d      	add	sp, r3
  2d63a8:	bc3c      	pop	{r2, r3, r4, r5}
  2d63aa:	4690      	mov	r8, r2
  2d63ac:	4699      	mov	r9, r3
  2d63ae:	46a2      	mov	sl, r4
  2d63b0:	46ab      	mov	fp, r5
  2d63b2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2d63b4:	46b0      	mov	r8, r6
  2d63b6:	9a03      	ldr	r2, [sp, #12]
  2d63b8:	2101      	movs	r1, #1
  2d63ba:	4489      	add	r9, r1
  2d63bc:	44d3      	add	fp, sl
  2d63be:	4591      	cmp	r9, r2
  2d63c0:	d200      	bcs.n	2d63c4 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x488>
  2d63c2:	e787      	b.n	2d62d4 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x398>
  2d63c4:	9b05      	ldr	r3, [sp, #20]
  2d63c6:	9d06      	ldr	r5, [sp, #24]
  2d63c8:	595a      	ldr	r2, [r3, r5]
  2d63ca:	6813      	ldr	r3, [r2, #0]
  2d63cc:	6852      	ldr	r2, [r2, #4]
  2d63ce:	1ad2      	subs	r2, r2, r3
  2d63d0:	10d2      	asrs	r2, r2, #3
  2d63d2:	2a00      	cmp	r2, #0
  2d63d4:	d06a      	beq.n	2d64ac <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x570>
  2d63d6:	20f2      	movs	r0, #242
  2d63d8:	0042      	lsls	r2, r0, #1
  2d63da:	25ae      	movs	r5, #174
  2d63dc:	0068      	lsls	r0, r5, #1
  2d63de:	4690      	mov	r8, r2
  2d63e0:	4d80      	ldr	r5, [pc, #512]	(2d65e4 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x6a8>)
  2d63e2:	4a81      	ldr	r2, [pc, #516]	(2d65e8 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x6ac>)
  2d63e4:	2100      	movs	r1, #0
  2d63e6:	446d      	add	r5, sp
  2d63e8:	446a      	add	r2, sp
  2d63ea:	9107      	str	r1, [sp, #28]
  2d63ec:	4682      	mov	sl, r0
  2d63ee:	920a      	str	r2, [sp, #40]
  2d63f0:	950b      	str	r5, [sp, #44]
  2d63f2:	00c9      	lsls	r1, r1, #3
  2d63f4:	185b      	adds	r3, r3, r1
  2d63f6:	6858      	ldr	r0, [r3, #4]
  2d63f8:	681b      	ldr	r3, [r3, #0]
  2d63fa:	4651      	mov	r1, sl
  2d63fc:	4681      	mov	r9, r0
  2d63fe:	469b      	mov	fp, r3
  2d6400:	5863      	ldr	r3, [r4, r1]
  2d6402:	4645      	mov	r5, r8
  2d6404:	1c1a      	adds	r2, r3, #0
  2d6406:	464b      	mov	r3, r9
  2d6408:	4353      	muls	r3, r2
  2d640a:	445b      	add	r3, fp
  2d640c:	005a      	lsls	r2, r3, #1
  2d640e:	18d3      	adds	r3, r2, r3
  2d6410:	5962      	ldr	r2, [r4, r5]
  2d6412:	009b      	lsls	r3, r3, #2
  2d6414:	18d2      	adds	r2, r2, r3
  2d6416:	6813      	ldr	r3, [r2, #0]
  2d6418:	6852      	ldr	r2, [r2, #4]
  2d641a:	1ad2      	subs	r2, r2, r3
  2d641c:	10d2      	asrs	r2, r2, #3
  2d641e:	2a00      	cmp	r2, #0
  2d6420:	d037      	beq.n	2d6492 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x556>
  2d6422:	4e72      	ldr	r6, [pc, #456]	(2d65ec <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x6b0>)
  2d6424:	20c5      	movs	r0, #197
  2d6426:	0100      	lsls	r0, r0, #4
  2d6428:	4468      	add	r0, sp
  2d642a:	2500      	movs	r5, #0
  2d642c:	446e      	add	r6, sp
  2d642e:	9003      	str	r0, [sp, #12]
  2d6430:	00ea      	lsls	r2, r5, #3
  2d6432:	189b      	adds	r3, r3, r2
  2d6434:	681a      	ldr	r2, [r3, #0]
  2d6436:	685b      	ldr	r3, [r3, #4]
  2d6438:	6032      	str	r2, [r6, #0]
  2d643a:	6073      	str	r3, [r6, #4]
  2d643c:	2b00      	cmp	r3, #0
  2d643e:	d012      	beq.n	2d6466 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x52a>
  2d6440:	681a      	ldr	r2, [r3, #0]
  2d6442:	3201      	adds	r2, #1
  2d6444:	601a      	str	r2, [r3, #0]
  2d6446:	6873      	ldr	r3, [r6, #4]
  2d6448:	2b00      	cmp	r3, #0
  2d644a:	d00c      	beq.n	2d6466 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x52a>
  2d644c:	6837      	ldr	r7, [r6, #0]
  2d644e:	9902      	ldr	r1, [sp, #8]
  2d6450:	4a65      	ldr	r2, [pc, #404]	(2d65e8 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x6ac>)
  2d6452:	00bf      	lsls	r7, r7, #2
  2d6454:	59cb      	ldr	r3, [r1, r7]
  2d6456:	446a      	add	r2, sp
  2d6458:	6013      	str	r3, [r2, #0]
  2d645a:	2b00      	cmp	r3, #0
  2d645c:	d003      	beq.n	2d6466 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x52a>
  2d645e:	9804      	ldr	r0, [sp, #16]
  2d6460:	59c2      	ldr	r2, [r0, r7]
  2d6462:	2a00      	cmp	r2, #0
  2d6464:	d05c      	beq.n	2d6520 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x5e4>
  2d6466:	9803      	ldr	r0, [sp, #12]
  2d6468:	f7ad fbac 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2d646c:	4653      	mov	r3, sl
  2d646e:	58e2      	ldr	r2, [r4, r3]
  2d6470:	4641      	mov	r1, r8
  2d6472:	3501      	adds	r5, #1
  2d6474:	1c10      	adds	r0, r2, #0
  2d6476:	464a      	mov	r2, r9
  2d6478:	4342      	muls	r2, r0
  2d647a:	445a      	add	r2, fp
  2d647c:	0053      	lsls	r3, r2, #1
  2d647e:	189a      	adds	r2, r3, r2
  2d6480:	5863      	ldr	r3, [r4, r1]
  2d6482:	0092      	lsls	r2, r2, #2
  2d6484:	189a      	adds	r2, r3, r2
  2d6486:	6813      	ldr	r3, [r2, #0]
  2d6488:	6852      	ldr	r2, [r2, #4]
  2d648a:	1ad2      	subs	r2, r2, r3
  2d648c:	10d2      	asrs	r2, r2, #3
  2d648e:	4295      	cmp	r5, r2
  2d6490:	d3ce      	bcc.n	2d6430 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x4f4>
  2d6492:	9a07      	ldr	r2, [sp, #28]
  2d6494:	9b05      	ldr	r3, [sp, #20]
  2d6496:	9d06      	ldr	r5, [sp, #24]
  2d6498:	3201      	adds	r2, #1
  2d649a:	9207      	str	r2, [sp, #28]
  2d649c:	1c11      	adds	r1, r2, #0
  2d649e:	595a      	ldr	r2, [r3, r5]
  2d64a0:	6813      	ldr	r3, [r2, #0]
  2d64a2:	6852      	ldr	r2, [r2, #4]
  2d64a4:	1ad2      	subs	r2, r2, r3
  2d64a6:	10d2      	asrs	r2, r2, #3
  2d64a8:	428a      	cmp	r2, r1
  2d64aa:	d8a2      	bhi.n	2d63f2 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x4b6>
  2d64ac:	20cb      	movs	r0, #203
  2d64ae:	0100      	lsls	r0, r0, #4
  2d64b0:	4468      	add	r0, sp
  2d64b2:	6800      	ldr	r0, [r0, #0]
  2d64b4:	6803      	ldr	r3, [r0, #0]
  2d64b6:	6842      	ldr	r2, [r0, #4]
  2d64b8:	1ad2      	subs	r2, r2, r3
  2d64ba:	1092      	asrs	r2, r2, #2
  2d64bc:	2a00      	cmp	r2, #0
  2d64be:	d100      	bne.n	2d64c2 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x586>
  2d64c0:	e770      	b.n	2d63a4 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x468>
  2d64c2:	2500      	movs	r5, #0
  2d64c4:	2400      	movs	r4, #0
  2d64c6:	1c06      	adds	r6, r0, #0
  2d64c8:	9f04      	ldr	r7, [sp, #16]
  2d64ca:	e008      	b.n	2d64de <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x5a2>
  2d64cc:	6833      	ldr	r3, [r6, #0]
  2d64ce:	6872      	ldr	r2, [r6, #4]
  2d64d0:	3401      	adds	r4, #1
  2d64d2:	1c25      	adds	r5, r4, #0
  2d64d4:	1ad2      	subs	r2, r2, r3
  2d64d6:	1092      	asrs	r2, r2, #2
  2d64d8:	42a2      	cmp	r2, r4
  2d64da:	d800      	bhi.n	2d64de <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x5a2>
  2d64dc:	e762      	b.n	2d63a4 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x468>
  2d64de:	00ad      	lsls	r5, r5, #2
  2d64e0:	5958      	ldr	r0, [r3, r5]
  2d64e2:	f009 fa35 	bl	2df950 <_ZN14CStreamTexture10isStreamedEv>
  2d64e6:	2800      	cmp	r0, #0
  2d64e8:	d0f0      	beq.n	2d64cc <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x590>
  2d64ea:	6833      	ldr	r3, [r6, #0]
  2d64ec:	5958      	ldr	r0, [r3, r5]
  2d64ee:	f009 fa57 	bl	2df9a0 <_ZN14CStreamTexture17getPoolMaterialIDEv>
  2d64f2:	0080      	lsls	r0, r0, #2
  2d64f4:	583b      	ldr	r3, [r7, r0]
  2d64f6:	2b00      	cmp	r3, #0
  2d64f8:	d1e8      	bne.n	2d64cc <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x590>
  2d64fa:	6833      	ldr	r3, [r6, #0]
  2d64fc:	5958      	ldr	r0, [r3, r5]
  2d64fe:	f009 fa4f 	bl	2df9a0 <_ZN14CStreamTexture17getPoolMaterialIDEv>
  2d6502:	9908      	ldr	r1, [sp, #32]
  2d6504:	0080      	lsls	r0, r0, #2
  2d6506:	580b      	ldr	r3, [r1, r0]
  2d6508:	2b00      	cmp	r3, #0
  2d650a:	d1df      	bne.n	2d64cc <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x590>
  2d650c:	6833      	ldr	r3, [r6, #0]
  2d650e:	5958      	ldr	r0, [r3, r5]
  2d6510:	f009 fa46 	bl	2df9a0 <_ZN14CStreamTexture17getPoolMaterialIDEv>
  2d6514:	6833      	ldr	r3, [r6, #0]
  2d6516:	2101      	movs	r1, #1
  2d6518:	5958      	ldr	r0, [r3, r5]
  2d651a:	f009 fb95 	bl	2dfc48 <_ZN14CStreamTexture11resetStreamEb>
  2d651e:	e7d5      	b.n	2d64cc <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x590>
  2d6520:	9905      	ldr	r1, [sp, #20]
  2d6522:	9a09      	ldr	r2, [sp, #36]
  2d6524:	5888      	ldr	r0, [r1, r2]
  2d6526:	6841      	ldr	r1, [r0, #4]
  2d6528:	6882      	ldr	r2, [r0, #8]
  2d652a:	4291      	cmp	r1, r2
  2d652c:	d038      	beq.n	2d65a0 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x664>
  2d652e:	600b      	str	r3, [r1, #0]
  2d6530:	6843      	ldr	r3, [r0, #4]
  2d6532:	3304      	adds	r3, #4
  2d6534:	6043      	str	r3, [r0, #4]
  2d6536:	482c      	ldr	r0, [pc, #176]	(2d65e8 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x6ac>)
  2d6538:	9904      	ldr	r1, [sp, #16]
  2d653a:	4468      	add	r0, sp
  2d653c:	6803      	ldr	r3, [r0, #0]
  2d653e:	51cb      	str	r3, [r1, r7]
  2d6540:	e791      	b.n	2d6466 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x52a>
  2d6542:	4641      	mov	r1, r8
  2d6544:	2201      	movs	r2, #1
  2d6546:	2301      	movs	r3, #1
  2d6548:	f7f8 ffec 	bl	2cf524 <_ZNSt6vectorIN6glitch4core10position2dIiEE13GameAllocatorIS3_EE22_M_insert_overflow_auxEPS3_RKS3_RKSt12__false_typejb.clone.12>
  2d654c:	e70b      	b.n	2d6366 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x42a>
  2d654e:	4a28      	ldr	r2, [pc, #160]	(2d65f0 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x6b4>)
  2d6550:	446a      	add	r2, sp
  2d6552:	6812      	ldr	r2, [r2, #0]
  2d6554:	6851      	ldr	r1, [r2, #4]
  2d6556:	6893      	ldr	r3, [r2, #8]
  2d6558:	4299      	cmp	r1, r3
  2d655a:	d031      	beq.n	2d65c0 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x684>
  2d655c:	4a22      	ldr	r2, [pc, #136]	(2d65e8 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x6ac>)
  2d655e:	4824      	ldr	r0, [pc, #144]	(2d65f0 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x6b4>)
  2d6560:	446a      	add	r2, sp
  2d6562:	6813      	ldr	r3, [r2, #0]
  2d6564:	4468      	add	r0, sp
  2d6566:	600b      	str	r3, [r1, #0]
  2d6568:	6800      	ldr	r0, [r0, #0]
  2d656a:	6843      	ldr	r3, [r0, #4]
  2d656c:	3304      	adds	r3, #4
  2d656e:	6043      	str	r3, [r0, #4]
  2d6570:	481d      	ldr	r0, [pc, #116]	(2d65e8 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x6ac>)
  2d6572:	9908      	ldr	r1, [sp, #32]
  2d6574:	4642      	mov	r2, r8
  2d6576:	4468      	add	r0, sp
  2d6578:	6803      	ldr	r3, [r0, #0]
  2d657a:	508b      	str	r3, [r1, r2]
  2d657c:	9905      	ldr	r1, [sp, #20]
  2d657e:	9a09      	ldr	r2, [sp, #36]
  2d6580:	5888      	ldr	r0, [r1, r2]
  2d6582:	6841      	ldr	r1, [r0, #4]
  2d6584:	6882      	ldr	r2, [r0, #8]
  2d6586:	4291      	cmp	r1, r2
  2d6588:	d012      	beq.n	2d65b0 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x674>
  2d658a:	600b      	str	r3, [r1, #0]
  2d658c:	6843      	ldr	r3, [r0, #4]
  2d658e:	3304      	adds	r3, #4
  2d6590:	6043      	str	r3, [r0, #4]
  2d6592:	4815      	ldr	r0, [pc, #84]	(2d65e8 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x6ac>)
  2d6594:	9904      	ldr	r1, [sp, #16]
  2d6596:	4642      	mov	r2, r8
  2d6598:	4468      	add	r0, sp
  2d659a:	6803      	ldr	r3, [r0, #0]
  2d659c:	508b      	str	r3, [r1, r2]
  2d659e:	e655      	b.n	2d624c <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x310>
  2d65a0:	2301      	movs	r3, #1
  2d65a2:	9300      	str	r3, [sp, #0]
  2d65a4:	9301      	str	r3, [sp, #4]
  2d65a6:	9a0a      	ldr	r2, [sp, #40]
  2d65a8:	9b0b      	ldr	r3, [sp, #44]
  2d65aa:	f7fa fc0d 	bl	2d0dc8 <_ZNSt6vectorIP14CStreamTexture13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  2d65ae:	e7c2      	b.n	2d6536 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x5fa>
  2d65b0:	2301      	movs	r3, #1
  2d65b2:	9300      	str	r3, [sp, #0]
  2d65b4:	9301      	str	r3, [sp, #4]
  2d65b6:	9a0a      	ldr	r2, [sp, #40]
  2d65b8:	9b0b      	ldr	r3, [sp, #44]
  2d65ba:	f7fa fc05 	bl	2d0dc8 <_ZNSt6vectorIP14CStreamTexture13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  2d65be:	e7e8      	b.n	2d6592 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x656>
  2d65c0:	4b0b      	ldr	r3, [pc, #44]	(2d65f0 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x6b4>)
  2d65c2:	2201      	movs	r2, #1
  2d65c4:	9200      	str	r2, [sp, #0]
  2d65c6:	9201      	str	r2, [sp, #4]
  2d65c8:	446b      	add	r3, sp
  2d65ca:	6818      	ldr	r0, [r3, #0]
  2d65cc:	9a0a      	ldr	r2, [sp, #40]
  2d65ce:	9b07      	ldr	r3, [sp, #28]
  2d65d0:	f7fa fbfa 	bl	2d0dc8 <_ZNSt6vectorIP14CStreamTexture13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  2d65d4:	e7cc      	b.n	2d6570 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x634>
  2d65d6:	23ae      	movs	r3, #174
  2d65d8:	005b      	lsls	r3, r3, #1
  2d65da:	58e7      	ldr	r7, [r4, r3]
  2d65dc:	e65b      	b.n	2d6296 <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_+0x35a>
  2d65de:	46c0      	nop			(mov r8, r8)
  2d65e0:	00000c84 	.word	0x00000c84
  2d65e4:	00000c74 	.word	0x00000c74
  2d65e8:	00000c6c 	.word	0x00000c6c
  2d65ec:	00000c4c 	.word	0x00000c4c
  2d65f0:	00000cb4 	.word	0x00000cb4
