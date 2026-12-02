/* _ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti
 * AnimatorTreeNodeBlender<AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet>, AnimatorTreeNodeSet>::AnimatorTreeNodeBlender(glitch::scene::ISceneNode*, SceneAnimationSet*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49563
 * Address: 0x00334051  Size: 0x16c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeBlender
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49563
 * Status: analysis listing
 */

00334050 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti>:
  334050:	b5f0      	push	{r4, r5, r6, r7, lr}
  334052:	4657      	mov	r7, sl
  334054:	4646      	mov	r6, r8
  334056:	b4c0      	push	{r6, r7}
  334058:	4d55      	ldr	r5, [pc, #340]	(3341b0 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x160>)
  33405a:	469a      	mov	sl, r3
  33405c:	4b55      	ldr	r3, [pc, #340]	(3341b4 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x164>)
  33405e:	447d      	add	r5, pc
  334060:	b083      	sub	sp, #12
  334062:	58eb      	ldr	r3, [r5, r3]
  334064:	1c04      	adds	r4, r0, #0
  334066:	1c0f      	adds	r7, r1, #0
  334068:	3308      	adds	r3, #8
  33406a:	6003      	str	r3, [r0, #0]
  33406c:	2301      	movs	r3, #1
  33406e:	4698      	mov	r8, r3
  334070:	44d0      	add	r8, sl
  334072:	4643      	mov	r3, r8
  334074:	3008      	adds	r0, #8
  334076:	1c16      	adds	r6, r2, #0
  334078:	f7ff ff34 	bl	333ee4 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti>
  33407c:	1c20      	adds	r0, r4, #0
  33407e:	1c39      	adds	r1, r7, #0
  334080:	1c32      	adds	r2, r6, #0
  334082:	4643      	mov	r3, r8
  334084:	3020      	adds	r0, #32
  334086:	f7ff fc35 	bl	3338f4 <_ZN19AnimatorTreeNodeSetC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti>
  33408a:	494b      	ldr	r1, [pc, #300]	(3341b8 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x168>)
  33408c:	224e      	movs	r2, #78
  33408e:	2301      	movs	r3, #1
  334090:	1869      	adds	r1, r5, r1
  334092:	2094      	movs	r0, #148
  334094:	f74d fa44 	bl	281520 <_Z11CustomAllocjPKcii>
  334098:	1c05      	adds	r5, r0, #0
  33409a:	f7ff fc89 	bl	3339b0 <_ZN30CustomSceneNodeAnimatorBlenderC1Ev>
  33409e:	68e3      	ldr	r3, [r4, #12]
  3340a0:	2201      	movs	r2, #1
  3340a2:	6065      	str	r5, [r4, #4]
  3340a4:	9301      	str	r3, [sp, #4]
  3340a6:	2324      	movs	r3, #36
  3340a8:	54ea      	strb	r2, [r5, r3]
  3340aa:	9b01      	ldr	r3, [sp, #4]
  3340ac:	681a      	ldr	r2, [r3, #0]
  3340ae:	3a0c      	subs	r2, #12
  3340b0:	6812      	ldr	r2, [r2, #0]
  3340b2:	189b      	adds	r3, r3, r2
  3340b4:	685a      	ldr	r2, [r3, #4]
  3340b6:	3201      	adds	r2, #1
  3340b8:	605a      	str	r2, [r3, #4]
  3340ba:	6ae9      	ldr	r1, [r5, #44]
  3340bc:	6b2b      	ldr	r3, [r5, #48]
  3340be:	4299      	cmp	r1, r3
  3340c0:	d061      	beq.n	334186 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x136>
  3340c2:	9b01      	ldr	r3, [sp, #4]
  3340c4:	600b      	str	r3, [r1, #0]
  3340c6:	6aeb      	ldr	r3, [r5, #44]
  3340c8:	3304      	adds	r3, #4
  3340ca:	62eb      	str	r3, [r5, #44]
  3340cc:	6a63      	ldr	r3, [r4, #36]
  3340ce:	6860      	ldr	r0, [r4, #4]
  3340d0:	2201      	movs	r2, #1
  3340d2:	9301      	str	r3, [sp, #4]
  3340d4:	2324      	movs	r3, #36
  3340d6:	54c2      	strb	r2, [r0, r3]
  3340d8:	9b01      	ldr	r3, [sp, #4]
  3340da:	681a      	ldr	r2, [r3, #0]
  3340dc:	3a0c      	subs	r2, #12
  3340de:	6812      	ldr	r2, [r2, #0]
  3340e0:	189b      	adds	r3, r3, r2
  3340e2:	685a      	ldr	r2, [r3, #4]
  3340e4:	3201      	adds	r2, #1
  3340e6:	605a      	str	r2, [r3, #4]
  3340e8:	6ac1      	ldr	r1, [r0, #44]
  3340ea:	6b03      	ldr	r3, [r0, #48]
  3340ec:	4299      	cmp	r1, r3
  3340ee:	d050      	beq.n	334192 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x142>
  3340f0:	9b01      	ldr	r3, [sp, #4]
  3340f2:	600b      	str	r3, [r1, #0]
  3340f4:	6ac3      	ldr	r3, [r0, #44]
  3340f6:	3304      	adds	r3, #4
  3340f8:	62c3      	str	r3, [r0, #44]
  3340fa:	68e2      	ldr	r2, [r4, #12]
  3340fc:	6860      	ldr	r0, [r4, #4]
  3340fe:	2588      	movs	r5, #136
  334100:	1c13      	adds	r3, r2, #0
  334102:	1e51      	subs	r1, r2, #1
  334104:	418a      	sbcs	r2, r1
  334106:	4252      	negs	r2, r2
  334108:	3370      	adds	r3, #112
  33410a:	4013      	ands	r3, r2
  33410c:	9301      	str	r3, [sp, #4]
  33410e:	2284      	movs	r2, #132
  334110:	5881      	ldr	r1, [r0, r2]
  334112:	5945      	ldr	r5, [r0, r5]
  334114:	42a9      	cmp	r1, r5
  334116:	d041      	beq.n	33419c <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x14c>
  334118:	600b      	str	r3, [r1, #0]
  33411a:	5883      	ldr	r3, [r0, r2]
  33411c:	3304      	adds	r3, #4
  33411e:	5083      	str	r3, [r0, r2]
  334120:	6a62      	ldr	r2, [r4, #36]
  334122:	6860      	ldr	r0, [r4, #4]
  334124:	2588      	movs	r5, #136
  334126:	1c13      	adds	r3, r2, #0
  334128:	1e51      	subs	r1, r2, #1
  33412a:	418a      	sbcs	r2, r1
  33412c:	4252      	negs	r2, r2
  33412e:	3358      	adds	r3, #88
  334130:	4013      	ands	r3, r2
  334132:	9301      	str	r3, [sp, #4]
  334134:	2284      	movs	r2, #132
  334136:	5881      	ldr	r1, [r0, r2]
  334138:	5945      	ldr	r5, [r0, r5]
  33413a:	42a9      	cmp	r1, r5
  33413c:	d033      	beq.n	3341a6 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x156>
  33413e:	600b      	str	r3, [r1, #0]
  334140:	5883      	ldr	r3, [r0, r2]
  334142:	3304      	adds	r3, #4
  334144:	5083      	str	r3, [r0, r2]
  334146:	6865      	ldr	r5, [r4, #4]
  334148:	2388      	movs	r3, #136
  33414a:	4651      	mov	r1, sl
  33414c:	682a      	ldr	r2, [r5, #0]
  33414e:	1c30      	adds	r0, r6, #0
  334150:	58d3      	ldr	r3, [r2, r3]
  334152:	1c2a      	adds	r2, r5, #0
  334154:	4698      	mov	r8, r3
  334156:	f001 fcff 	bl	335b58 <_ZN17SceneAnimationSet17getBlendingBufferEiPN6glitch7collada25CSceneNodeAnimatorBlenderE>
  33415a:	1c01      	adds	r1, r0, #0
  33415c:	1c28      	adds	r0, r5, #0
  33415e:	47c0      	blx	r8
  334160:	6863      	ldr	r3, [r4, #4]
  334162:	1c39      	adds	r1, r7, #0
  334164:	6b5a      	ldr	r2, [r3, #52]
  334166:	23fc      	movs	r3, #252
  334168:	059b      	lsls	r3, r3, #22
  33416a:	6013      	str	r3, [r2, #0]
  33416c:	6862      	ldr	r2, [r4, #4]
  33416e:	6b52      	ldr	r2, [r2, #52]
  334170:	6053      	str	r3, [r2, #4]
  334172:	6860      	ldr	r0, [r4, #4]
  334174:	6803      	ldr	r3, [r0, #0]
  334176:	6a9b      	ldr	r3, [r3, #40]
  334178:	4798      	blx	r3
  33417a:	b003      	add	sp, #12
  33417c:	1c20      	adds	r0, r4, #0
  33417e:	bc0c      	pop	{r2, r3}
  334180:	4690      	mov	r8, r2
  334182:	469a      	mov	sl, r3
  334184:	bdf0      	pop	{r4, r5, r6, r7, pc}
  334186:	1c28      	adds	r0, r5, #0
  334188:	3028      	adds	r0, #40
  33418a:	aa01      	add	r2, sp, #4
  33418c:	f7ff fc68 	bl	333a60 <_ZNSt6vectorIPN6glitch7collada18ISceneNodeAnimatorENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE18_M_insert_overflowEPS3_RKS3_RKSt11__true_typejb.clone.5>
  334190:	e79c      	b.n	3340cc <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x7c>
  334192:	3028      	adds	r0, #40
  334194:	aa01      	add	r2, sp, #4
  334196:	f7ff fc63 	bl	333a60 <_ZNSt6vectorIPN6glitch7collada18ISceneNodeAnimatorENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE18_M_insert_overflowEPS3_RKS3_RKSt11__true_typejb.clone.5>
  33419a:	e7ae      	b.n	3340fa <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0xaa>
  33419c:	3080      	adds	r0, #128
  33419e:	aa01      	add	r2, sp, #4
  3341a0:	f7ff fbda 	bl	333958 <_ZNSt6vectorIP29CustomSceneNodeAnimatorFilter13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  3341a4:	e7bc      	b.n	334120 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0xd0>
  3341a6:	3080      	adds	r0, #128
  3341a8:	aa01      	add	r2, sp, #4
  3341aa:	f7ff fbd5 	bl	333958 <_ZNSt6vectorIP29CustomSceneNodeAnimatorFilter13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  3341ae:	e7ca      	b.n	334146 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0xf6>
  3341b0:	0033fb26 	.word	0x0033fb26
  3341b4:	000033c8 	.word	0x000033c8
  3341b8:	fff4a994 	.word	0xfff4a994
