/* _ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti
 * AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet>::AnimatorTreeNodeBlender(glitch::scene::ISceneNode*, SceneAnimationSet*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46558
 * Address: 0x00333ee5  Size: 0x16c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeBlender
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46558
 * Status: analysis listing
 */

00333ee4 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti>:
  333ee4:	b5f0      	push	{r4, r5, r6, r7, lr}
  333ee6:	4657      	mov	r7, sl
  333ee8:	4646      	mov	r6, r8
  333eea:	b4c0      	push	{r6, r7}
  333eec:	4d55      	ldr	r5, [pc, #340]	(334044 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x160>)
  333eee:	469a      	mov	sl, r3
  333ef0:	4b55      	ldr	r3, [pc, #340]	(334048 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x164>)
  333ef2:	447d      	add	r5, pc
  333ef4:	b083      	sub	sp, #12
  333ef6:	58eb      	ldr	r3, [r5, r3]
  333ef8:	1c04      	adds	r4, r0, #0
  333efa:	1c0f      	adds	r7, r1, #0
  333efc:	3308      	adds	r3, #8
  333efe:	6003      	str	r3, [r0, #0]
  333f00:	2301      	movs	r3, #1
  333f02:	4698      	mov	r8, r3
  333f04:	44d0      	add	r8, sl
  333f06:	4643      	mov	r3, r8
  333f08:	3008      	adds	r0, #8
  333f0a:	1c16      	adds	r6, r2, #0
  333f0c:	f7ff fcf2 	bl	3338f4 <_ZN19AnimatorTreeNodeSetC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti>
  333f10:	1c20      	adds	r0, r4, #0
  333f12:	1c39      	adds	r1, r7, #0
  333f14:	1c32      	adds	r2, r6, #0
  333f16:	4643      	mov	r3, r8
  333f18:	3010      	adds	r0, #16
  333f1a:	f7ff fceb 	bl	3338f4 <_ZN19AnimatorTreeNodeSetC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti>
  333f1e:	494b      	ldr	r1, [pc, #300]	(33404c <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x168>)
  333f20:	224e      	movs	r2, #78
  333f22:	2301      	movs	r3, #1
  333f24:	1869      	adds	r1, r5, r1
  333f26:	2094      	movs	r0, #148
  333f28:	f74d fafa 	bl	281520 <_Z11CustomAllocjPKcii>
  333f2c:	1c05      	adds	r5, r0, #0
  333f2e:	f7ff fd3f 	bl	3339b0 <_ZN30CustomSceneNodeAnimatorBlenderC1Ev>
  333f32:	68e3      	ldr	r3, [r4, #12]
  333f34:	2201      	movs	r2, #1
  333f36:	6065      	str	r5, [r4, #4]
  333f38:	9301      	str	r3, [sp, #4]
  333f3a:	2324      	movs	r3, #36
  333f3c:	54ea      	strb	r2, [r5, r3]
  333f3e:	9b01      	ldr	r3, [sp, #4]
  333f40:	681a      	ldr	r2, [r3, #0]
  333f42:	3a0c      	subs	r2, #12
  333f44:	6812      	ldr	r2, [r2, #0]
  333f46:	189b      	adds	r3, r3, r2
  333f48:	685a      	ldr	r2, [r3, #4]
  333f4a:	3201      	adds	r2, #1
  333f4c:	605a      	str	r2, [r3, #4]
  333f4e:	6ae9      	ldr	r1, [r5, #44]
  333f50:	6b2b      	ldr	r3, [r5, #48]
  333f52:	4299      	cmp	r1, r3
  333f54:	d061      	beq.n	33401a <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x136>
  333f56:	9b01      	ldr	r3, [sp, #4]
  333f58:	600b      	str	r3, [r1, #0]
  333f5a:	6aeb      	ldr	r3, [r5, #44]
  333f5c:	3304      	adds	r3, #4
  333f5e:	62eb      	str	r3, [r5, #44]
  333f60:	6963      	ldr	r3, [r4, #20]
  333f62:	6860      	ldr	r0, [r4, #4]
  333f64:	2201      	movs	r2, #1
  333f66:	9301      	str	r3, [sp, #4]
  333f68:	2324      	movs	r3, #36
  333f6a:	54c2      	strb	r2, [r0, r3]
  333f6c:	9b01      	ldr	r3, [sp, #4]
  333f6e:	681a      	ldr	r2, [r3, #0]
  333f70:	3a0c      	subs	r2, #12
  333f72:	6812      	ldr	r2, [r2, #0]
  333f74:	189b      	adds	r3, r3, r2
  333f76:	685a      	ldr	r2, [r3, #4]
  333f78:	3201      	adds	r2, #1
  333f7a:	605a      	str	r2, [r3, #4]
  333f7c:	6ac1      	ldr	r1, [r0, #44]
  333f7e:	6b03      	ldr	r3, [r0, #48]
  333f80:	4299      	cmp	r1, r3
  333f82:	d050      	beq.n	334026 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x142>
  333f84:	9b01      	ldr	r3, [sp, #4]
  333f86:	600b      	str	r3, [r1, #0]
  333f88:	6ac3      	ldr	r3, [r0, #44]
  333f8a:	3304      	adds	r3, #4
  333f8c:	62c3      	str	r3, [r0, #44]
  333f8e:	68e2      	ldr	r2, [r4, #12]
  333f90:	6860      	ldr	r0, [r4, #4]
  333f92:	2588      	movs	r5, #136
  333f94:	1c13      	adds	r3, r2, #0
  333f96:	1e51      	subs	r1, r2, #1
  333f98:	418a      	sbcs	r2, r1
  333f9a:	4252      	negs	r2, r2
  333f9c:	3358      	adds	r3, #88
  333f9e:	4013      	ands	r3, r2
  333fa0:	9301      	str	r3, [sp, #4]
  333fa2:	2284      	movs	r2, #132
  333fa4:	5881      	ldr	r1, [r0, r2]
  333fa6:	5945      	ldr	r5, [r0, r5]
  333fa8:	42a9      	cmp	r1, r5
  333faa:	d041      	beq.n	334030 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x14c>
  333fac:	600b      	str	r3, [r1, #0]
  333fae:	5883      	ldr	r3, [r0, r2]
  333fb0:	3304      	adds	r3, #4
  333fb2:	5083      	str	r3, [r0, r2]
  333fb4:	6962      	ldr	r2, [r4, #20]
  333fb6:	6860      	ldr	r0, [r4, #4]
  333fb8:	2588      	movs	r5, #136
  333fba:	1c13      	adds	r3, r2, #0
  333fbc:	1e51      	subs	r1, r2, #1
  333fbe:	418a      	sbcs	r2, r1
  333fc0:	4252      	negs	r2, r2
  333fc2:	3358      	adds	r3, #88
  333fc4:	4013      	ands	r3, r2
  333fc6:	9301      	str	r3, [sp, #4]
  333fc8:	2284      	movs	r2, #132
  333fca:	5881      	ldr	r1, [r0, r2]
  333fcc:	5945      	ldr	r5, [r0, r5]
  333fce:	42a9      	cmp	r1, r5
  333fd0:	d033      	beq.n	33403a <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x156>
  333fd2:	600b      	str	r3, [r1, #0]
  333fd4:	5883      	ldr	r3, [r0, r2]
  333fd6:	3304      	adds	r3, #4
  333fd8:	5083      	str	r3, [r0, r2]
  333fda:	6865      	ldr	r5, [r4, #4]
  333fdc:	2388      	movs	r3, #136
  333fde:	4651      	mov	r1, sl
  333fe0:	682a      	ldr	r2, [r5, #0]
  333fe2:	1c30      	adds	r0, r6, #0
  333fe4:	58d3      	ldr	r3, [r2, r3]
  333fe6:	1c2a      	adds	r2, r5, #0
  333fe8:	4698      	mov	r8, r3
  333fea:	f001 fdb5 	bl	335b58 <_ZN17SceneAnimationSet17getBlendingBufferEiPN6glitch7collada25CSceneNodeAnimatorBlenderE>
  333fee:	1c01      	adds	r1, r0, #0
  333ff0:	1c28      	adds	r0, r5, #0
  333ff2:	47c0      	blx	r8
  333ff4:	6863      	ldr	r3, [r4, #4]
  333ff6:	1c39      	adds	r1, r7, #0
  333ff8:	6b5a      	ldr	r2, [r3, #52]
  333ffa:	23fc      	movs	r3, #252
  333ffc:	059b      	lsls	r3, r3, #22
  333ffe:	6013      	str	r3, [r2, #0]
  334000:	6862      	ldr	r2, [r4, #4]
  334002:	6b52      	ldr	r2, [r2, #52]
  334004:	6053      	str	r3, [r2, #4]
  334006:	6860      	ldr	r0, [r4, #4]
  334008:	6803      	ldr	r3, [r0, #0]
  33400a:	6a9b      	ldr	r3, [r3, #40]
  33400c:	4798      	blx	r3
  33400e:	b003      	add	sp, #12
  334010:	1c20      	adds	r0, r4, #0
  334012:	bc0c      	pop	{r2, r3}
  334014:	4690      	mov	r8, r2
  334016:	469a      	mov	sl, r3
  334018:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33401a:	1c28      	adds	r0, r5, #0
  33401c:	3028      	adds	r0, #40
  33401e:	aa01      	add	r2, sp, #4
  334020:	f7ff fd1e 	bl	333a60 <_ZNSt6vectorIPN6glitch7collada18ISceneNodeAnimatorENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE18_M_insert_overflowEPS3_RKS3_RKSt11__true_typejb.clone.5>
  334024:	e79c      	b.n	333f60 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x7c>
  334026:	3028      	adds	r0, #40
  334028:	aa01      	add	r2, sp, #4
  33402a:	f7ff fd19 	bl	333a60 <_ZNSt6vectorIPN6glitch7collada18ISceneNodeAnimatorENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE18_M_insert_overflowEPS3_RKS3_RKSt11__true_typejb.clone.5>
  33402e:	e7ae      	b.n	333f8e <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0xaa>
  334030:	3080      	adds	r0, #128
  334032:	aa01      	add	r2, sp, #4
  334034:	f7ff fc90 	bl	333958 <_ZNSt6vectorIP29CustomSceneNodeAnimatorFilter13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  334038:	e7bc      	b.n	333fb4 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0xd0>
  33403a:	3080      	adds	r0, #128
  33403c:	aa01      	add	r2, sp, #4
  33403e:	f7ff fc8b 	bl	333958 <_ZNSt6vectorIP29CustomSceneNodeAnimatorFilter13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  334042:	e7ca      	b.n	333fda <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0xf6>
  334044:	0033fc92 	.word	0x0033fc92
  334048:	00001cac 	.word	0x00001cac
  33404c:	fff4a994 	.word	0xfff4a994
