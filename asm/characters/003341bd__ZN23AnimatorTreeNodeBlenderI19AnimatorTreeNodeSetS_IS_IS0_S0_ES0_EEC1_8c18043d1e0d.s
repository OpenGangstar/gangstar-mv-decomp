/* _ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EEC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti
 * AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeBlender<AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet>, AnimatorTreeNodeSet> >::AnimatorTreeNodeBlender(glitch::scene::ISceneNode*, SceneAnimationSet*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68885
 * Address: 0x003341bd  Size: 0x16c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeBlender
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68885
 * Status: analysis listing
 */

003341bc <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EEC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti>:
  3341bc:	b5f0      	push	{r4, r5, r6, r7, lr}
  3341be:	4657      	mov	r7, sl
  3341c0:	4646      	mov	r6, r8
  3341c2:	b4c0      	push	{r6, r7}
  3341c4:	4d55      	ldr	r5, [pc, #340]	(33431c <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EEC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x160>)
  3341c6:	469a      	mov	sl, r3
  3341c8:	4b55      	ldr	r3, [pc, #340]	(334320 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EEC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x164>)
  3341ca:	447d      	add	r5, pc
  3341cc:	b083      	sub	sp, #12
  3341ce:	58eb      	ldr	r3, [r5, r3]
  3341d0:	1c04      	adds	r4, r0, #0
  3341d2:	1c0f      	adds	r7, r1, #0
  3341d4:	3308      	adds	r3, #8
  3341d6:	6003      	str	r3, [r0, #0]
  3341d8:	2301      	movs	r3, #1
  3341da:	4698      	mov	r8, r3
  3341dc:	44d0      	add	r8, sl
  3341de:	4643      	mov	r3, r8
  3341e0:	3008      	adds	r0, #8
  3341e2:	1c16      	adds	r6, r2, #0
  3341e4:	f7ff fb86 	bl	3338f4 <_ZN19AnimatorTreeNodeSetC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti>
  3341e8:	1c20      	adds	r0, r4, #0
  3341ea:	1c39      	adds	r1, r7, #0
  3341ec:	1c32      	adds	r2, r6, #0
  3341ee:	4643      	mov	r3, r8
  3341f0:	3010      	adds	r0, #16
  3341f2:	f7ff ff2d 	bl	334050 <_ZN23AnimatorTreeNodeBlenderIS_I19AnimatorTreeNodeSetS0_ES0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti>
  3341f6:	494b      	ldr	r1, [pc, #300]	(334324 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EEC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x168>)
  3341f8:	224e      	movs	r2, #78
  3341fa:	2301      	movs	r3, #1
  3341fc:	1869      	adds	r1, r5, r1
  3341fe:	2094      	movs	r0, #148
  334200:	f74d f98e 	bl	281520 <_Z11CustomAllocjPKcii>
  334204:	1c05      	adds	r5, r0, #0
  334206:	f7ff fbd3 	bl	3339b0 <_ZN30CustomSceneNodeAnimatorBlenderC1Ev>
  33420a:	68e3      	ldr	r3, [r4, #12]
  33420c:	2201      	movs	r2, #1
  33420e:	6065      	str	r5, [r4, #4]
  334210:	9301      	str	r3, [sp, #4]
  334212:	2324      	movs	r3, #36
  334214:	54ea      	strb	r2, [r5, r3]
  334216:	9b01      	ldr	r3, [sp, #4]
  334218:	681a      	ldr	r2, [r3, #0]
  33421a:	3a0c      	subs	r2, #12
  33421c:	6812      	ldr	r2, [r2, #0]
  33421e:	189b      	adds	r3, r3, r2
  334220:	685a      	ldr	r2, [r3, #4]
  334222:	3201      	adds	r2, #1
  334224:	605a      	str	r2, [r3, #4]
  334226:	6ae9      	ldr	r1, [r5, #44]
  334228:	6b2b      	ldr	r3, [r5, #48]
  33422a:	4299      	cmp	r1, r3
  33422c:	d061      	beq.n	3342f2 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EEC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x136>
  33422e:	9b01      	ldr	r3, [sp, #4]
  334230:	600b      	str	r3, [r1, #0]
  334232:	6aeb      	ldr	r3, [r5, #44]
  334234:	3304      	adds	r3, #4
  334236:	62eb      	str	r3, [r5, #44]
  334238:	6963      	ldr	r3, [r4, #20]
  33423a:	6860      	ldr	r0, [r4, #4]
  33423c:	2201      	movs	r2, #1
  33423e:	9301      	str	r3, [sp, #4]
  334240:	2324      	movs	r3, #36
  334242:	54c2      	strb	r2, [r0, r3]
  334244:	9b01      	ldr	r3, [sp, #4]
  334246:	681a      	ldr	r2, [r3, #0]
  334248:	3a0c      	subs	r2, #12
  33424a:	6812      	ldr	r2, [r2, #0]
  33424c:	189b      	adds	r3, r3, r2
  33424e:	685a      	ldr	r2, [r3, #4]
  334250:	3201      	adds	r2, #1
  334252:	605a      	str	r2, [r3, #4]
  334254:	6ac1      	ldr	r1, [r0, #44]
  334256:	6b03      	ldr	r3, [r0, #48]
  334258:	4299      	cmp	r1, r3
  33425a:	d050      	beq.n	3342fe <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EEC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x142>
  33425c:	9b01      	ldr	r3, [sp, #4]
  33425e:	600b      	str	r3, [r1, #0]
  334260:	6ac3      	ldr	r3, [r0, #44]
  334262:	3304      	adds	r3, #4
  334264:	62c3      	str	r3, [r0, #44]
  334266:	68e2      	ldr	r2, [r4, #12]
  334268:	6860      	ldr	r0, [r4, #4]
  33426a:	2588      	movs	r5, #136
  33426c:	1c13      	adds	r3, r2, #0
  33426e:	1e51      	subs	r1, r2, #1
  334270:	418a      	sbcs	r2, r1
  334272:	4252      	negs	r2, r2
  334274:	3358      	adds	r3, #88
  334276:	4013      	ands	r3, r2
  334278:	9301      	str	r3, [sp, #4]
  33427a:	2284      	movs	r2, #132
  33427c:	5881      	ldr	r1, [r0, r2]
  33427e:	5945      	ldr	r5, [r0, r5]
  334280:	42a9      	cmp	r1, r5
  334282:	d041      	beq.n	334308 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EEC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x14c>
  334284:	600b      	str	r3, [r1, #0]
  334286:	5883      	ldr	r3, [r0, r2]
  334288:	3304      	adds	r3, #4
  33428a:	5083      	str	r3, [r0, r2]
  33428c:	6962      	ldr	r2, [r4, #20]
  33428e:	6860      	ldr	r0, [r4, #4]
  334290:	2588      	movs	r5, #136
  334292:	1c13      	adds	r3, r2, #0
  334294:	1e51      	subs	r1, r2, #1
  334296:	418a      	sbcs	r2, r1
  334298:	4252      	negs	r2, r2
  33429a:	3370      	adds	r3, #112
  33429c:	4013      	ands	r3, r2
  33429e:	9301      	str	r3, [sp, #4]
  3342a0:	2284      	movs	r2, #132
  3342a2:	5881      	ldr	r1, [r0, r2]
  3342a4:	5945      	ldr	r5, [r0, r5]
  3342a6:	42a9      	cmp	r1, r5
  3342a8:	d033      	beq.n	334312 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EEC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x156>
  3342aa:	600b      	str	r3, [r1, #0]
  3342ac:	5883      	ldr	r3, [r0, r2]
  3342ae:	3304      	adds	r3, #4
  3342b0:	5083      	str	r3, [r0, r2]
  3342b2:	6865      	ldr	r5, [r4, #4]
  3342b4:	2388      	movs	r3, #136
  3342b6:	4651      	mov	r1, sl
  3342b8:	682a      	ldr	r2, [r5, #0]
  3342ba:	1c30      	adds	r0, r6, #0
  3342bc:	58d3      	ldr	r3, [r2, r3]
  3342be:	1c2a      	adds	r2, r5, #0
  3342c0:	4698      	mov	r8, r3
  3342c2:	f001 fc49 	bl	335b58 <_ZN17SceneAnimationSet17getBlendingBufferEiPN6glitch7collada25CSceneNodeAnimatorBlenderE>
  3342c6:	1c01      	adds	r1, r0, #0
  3342c8:	1c28      	adds	r0, r5, #0
  3342ca:	47c0      	blx	r8
  3342cc:	6863      	ldr	r3, [r4, #4]
  3342ce:	1c39      	adds	r1, r7, #0
  3342d0:	6b5a      	ldr	r2, [r3, #52]
  3342d2:	23fc      	movs	r3, #252
  3342d4:	059b      	lsls	r3, r3, #22
  3342d6:	6013      	str	r3, [r2, #0]
  3342d8:	6862      	ldr	r2, [r4, #4]
  3342da:	6b52      	ldr	r2, [r2, #52]
  3342dc:	6053      	str	r3, [r2, #4]
  3342de:	6860      	ldr	r0, [r4, #4]
  3342e0:	6803      	ldr	r3, [r0, #0]
  3342e2:	6a9b      	ldr	r3, [r3, #40]
  3342e4:	4798      	blx	r3
  3342e6:	b003      	add	sp, #12
  3342e8:	1c20      	adds	r0, r4, #0
  3342ea:	bc0c      	pop	{r2, r3}
  3342ec:	4690      	mov	r8, r2
  3342ee:	469a      	mov	sl, r3
  3342f0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3342f2:	1c28      	adds	r0, r5, #0
  3342f4:	3028      	adds	r0, #40
  3342f6:	aa01      	add	r2, sp, #4
  3342f8:	f7ff fbb2 	bl	333a60 <_ZNSt6vectorIPN6glitch7collada18ISceneNodeAnimatorENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE18_M_insert_overflowEPS3_RKS3_RKSt11__true_typejb.clone.5>
  3342fc:	e79c      	b.n	334238 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EEC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x7c>
  3342fe:	3028      	adds	r0, #40
  334300:	aa01      	add	r2, sp, #4
  334302:	f7ff fbad 	bl	333a60 <_ZNSt6vectorIPN6glitch7collada18ISceneNodeAnimatorENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE18_M_insert_overflowEPS3_RKS3_RKSt11__true_typejb.clone.5>
  334306:	e7ae      	b.n	334266 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EEC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0xaa>
  334308:	3080      	adds	r0, #128
  33430a:	aa01      	add	r2, sp, #4
  33430c:	f7ff fb24 	bl	333958 <_ZNSt6vectorIP29CustomSceneNodeAnimatorFilter13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  334310:	e7bc      	b.n	33428c <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EEC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0xd0>
  334312:	3080      	adds	r0, #128
  334314:	aa01      	add	r2, sp, #4
  334316:	f7ff fb1f 	bl	333958 <_ZNSt6vectorIP29CustomSceneNodeAnimatorFilter13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  33431a:	e7ca      	b.n	3342b2 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EEC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0xf6>
  33431c:	0033f9ba 	.word	0x0033f9ba
  334320:	00002f44 	.word	0x00002f44
  334324:	fff4a994 	.word	0xfff4a994
