/* _ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb
 * AnimatorTreeSelector::createTrees(glitch::scene::ISceneNode*, SceneAnimationSet*, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63027
 * Address: 0x00334329  Size: 0x518
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeSelector
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63027
 * Status: analysis listing
 */

00334328 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb>:
  334328:	b5f0      	push	{r4, r5, r6, r7, lr}
  33432a:	465f      	mov	r7, fp
  33432c:	4656      	mov	r6, sl
  33432e:	464d      	mov	r5, r9
  334330:	4644      	mov	r4, r8
  334332:	b4f0      	push	{r4, r5, r6, r7}
  334334:	b083      	sub	sp, #12
  334336:	1c1e      	adds	r6, r3, #0
  334338:	ab0c      	add	r3, sp, #48
  33433a:	4dca      	ldr	r5, [pc, #808]	(334664 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x33c>)
  33433c:	781f      	ldrb	r7, [r3, #0]
  33433e:	6843      	ldr	r3, [r0, #4]
  334340:	447d      	add	r5, pc
  334342:	1c04      	adds	r4, r0, #0
  334344:	468a      	mov	sl, r1
  334346:	4690      	mov	r8, r2
  334348:	2b00      	cmp	r3, #0
  33434a:	d01f      	beq.n	33438c <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x64>
  33434c:	2e00      	cmp	r6, #0
  33434e:	d007      	beq.n	334360 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x38>
  334350:	68e3      	ldr	r3, [r4, #12]
  334352:	2b00      	cmp	r3, #0
  334354:	d100      	bne.n	334358 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x30>
  334356:	e0d3      	b.n	334500 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x1d8>
  334358:	6963      	ldr	r3, [r4, #20]
  33435a:	2b00      	cmp	r3, #0
  33435c:	d100      	bne.n	334360 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x38>
  33435e:	e0bf      	b.n	3344e0 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x1b8>
  334360:	2f00      	cmp	r7, #0
  334362:	d00c      	beq.n	33437e <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x56>
  334364:	68a3      	ldr	r3, [r4, #8]
  334366:	2b00      	cmp	r3, #0
  334368:	d100      	bne.n	33436c <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x44>
  33436a:	e0d9      	b.n	334520 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x1f8>
  33436c:	2e00      	cmp	r6, #0
  33436e:	d006      	beq.n	33437e <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x56>
  334370:	6923      	ldr	r3, [r4, #16]
  334372:	2b00      	cmp	r3, #0
  334374:	d100      	bne.n	334378 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x50>
  334376:	e181      	b.n	33467c <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x354>
  334378:	69a3      	ldr	r3, [r4, #24]
  33437a:	2b00      	cmp	r3, #0
  33437c:	d016      	beq.n	3343ac <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x84>
  33437e:	b003      	add	sp, #12
  334380:	bc3c      	pop	{r2, r3, r4, r5}
  334382:	4690      	mov	r8, r2
  334384:	4699      	mov	r9, r3
  334386:	46a2      	mov	sl, r4
  334388:	46ab      	mov	fp, r5
  33438a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33438c:	49b6      	ldr	r1, [pc, #728]	(334668 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x340>)
  33438e:	2251      	movs	r2, #81
  334390:	2301      	movs	r3, #1
  334392:	1869      	adds	r1, r5, r1
  334394:	2008      	movs	r0, #8
  334396:	f74d f8c3 	bl	281520 <_Z11CustomAllocjPKcii>
  33439a:	4651      	mov	r1, sl
  33439c:	4681      	mov	r9, r0
  33439e:	4642      	mov	r2, r8
  3343a0:	2300      	movs	r3, #0
  3343a2:	f7ff faa7 	bl	3338f4 <_ZN19AnimatorTreeNodeSetC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti>
  3343a6:	4649      	mov	r1, r9
  3343a8:	6061      	str	r1, [r4, #4]
  3343aa:	e7cf      	b.n	33434c <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x24>
  3343ac:	49ae      	ldr	r1, [pc, #696]	(334668 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x340>)
  3343ae:	226c      	movs	r2, #108
  3343b0:	2301      	movs	r3, #1
  3343b2:	1869      	adds	r1, r5, r1
  3343b4:	2048      	movs	r0, #72
  3343b6:	f74d f8b3 	bl	281520 <_Z11CustomAllocjPKcii>
  3343ba:	4bac      	ldr	r3, [pc, #688]	(33466c <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x344>)
  3343bc:	1c06      	adds	r6, r0, #0
  3343be:	4642      	mov	r2, r8
  3343c0:	58eb      	ldr	r3, [r5, r3]
  3343c2:	4651      	mov	r1, sl
  3343c4:	3308      	adds	r3, #8
  3343c6:	6003      	str	r3, [r0, #0]
  3343c8:	2301      	movs	r3, #1
  3343ca:	3008      	adds	r0, #8
  3343cc:	f7ff fef6 	bl	3341bc <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EEC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti>
  3343d0:	4ba7      	ldr	r3, [pc, #668]	(334670 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x348>)
  3343d2:	4640      	mov	r0, r8
  3343d4:	58eb      	ldr	r3, [r5, r3]
  3343d6:	3308      	adds	r3, #8
  3343d8:	6433      	str	r3, [r6, #64]
  3343da:	f001 fa21 	bl	335820 <_ZN17SceneAnimationSet31createSceneNodeAnimatorSnapShotEv>
  3343de:	4651      	mov	r1, sl
  3343e0:	6470      	str	r0, [r6, #68]
  3343e2:	f7a8 f8df 	bl	2dc5a4 <_ZN31CustomSceneNodeAnimatorSnapShot17PrepareForCaptureEPN6glitch5scene10ISceneNodeE>
  3343e6:	49a3      	ldr	r1, [pc, #652]	(334674 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x34c>)
  3343e8:	224e      	movs	r2, #78
  3343ea:	2301      	movs	r3, #1
  3343ec:	1869      	adds	r1, r5, r1
  3343ee:	2094      	movs	r0, #148
  3343f0:	f74d f896 	bl	281520 <_Z11CustomAllocjPKcii>
  3343f4:	1c05      	adds	r5, r0, #0
  3343f6:	f7ff fadb 	bl	3339b0 <_ZN30CustomSceneNodeAnimatorBlenderC1Ev>
  3343fa:	68f3      	ldr	r3, [r6, #12]
  3343fc:	6075      	str	r5, [r6, #4]
  3343fe:	2201      	movs	r2, #1
  334400:	9301      	str	r3, [sp, #4]
  334402:	2324      	movs	r3, #36
  334404:	54ea      	strb	r2, [r5, r3]
  334406:	9b01      	ldr	r3, [sp, #4]
  334408:	681a      	ldr	r2, [r3, #0]
  33440a:	3a0c      	subs	r2, #12
  33440c:	6812      	ldr	r2, [r2, #0]
  33440e:	189b      	adds	r3, r3, r2
  334410:	685a      	ldr	r2, [r3, #4]
  334412:	3201      	adds	r2, #1
  334414:	605a      	str	r2, [r3, #4]
  334416:	6ae9      	ldr	r1, [r5, #44]
  334418:	6b2b      	ldr	r3, [r5, #48]
  33441a:	4299      	cmp	r1, r3
  33441c:	d100      	bne.n	334420 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0xf8>
  33441e:	e1eb      	b.n	3347f8 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x4d0>
  334420:	9b01      	ldr	r3, [sp, #4]
  334422:	600b      	str	r3, [r1, #0]
  334424:	6aeb      	ldr	r3, [r5, #44]
  334426:	3304      	adds	r3, #4
  334428:	62eb      	str	r3, [r5, #44]
  33442a:	6c73      	ldr	r3, [r6, #68]
  33442c:	6870      	ldr	r0, [r6, #4]
  33442e:	2201      	movs	r2, #1
  334430:	9301      	str	r3, [sp, #4]
  334432:	2324      	movs	r3, #36
  334434:	54c2      	strb	r2, [r0, r3]
  334436:	9b01      	ldr	r3, [sp, #4]
  334438:	681a      	ldr	r2, [r3, #0]
  33443a:	3a0c      	subs	r2, #12
  33443c:	6812      	ldr	r2, [r2, #0]
  33443e:	189b      	adds	r3, r3, r2
  334440:	685a      	ldr	r2, [r3, #4]
  334442:	3201      	adds	r2, #1
  334444:	605a      	str	r2, [r3, #4]
  334446:	6ac1      	ldr	r1, [r0, #44]
  334448:	6b03      	ldr	r3, [r0, #48]
  33444a:	4299      	cmp	r1, r3
  33444c:	d100      	bne.n	334450 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x128>
  33444e:	e1ce      	b.n	3347ee <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x4c6>
  334450:	9b01      	ldr	r3, [sp, #4]
  334452:	600b      	str	r3, [r1, #0]
  334454:	6ac3      	ldr	r3, [r0, #44]
  334456:	3304      	adds	r3, #4
  334458:	62c3      	str	r3, [r0, #44]
  33445a:	68f2      	ldr	r2, [r6, #12]
  33445c:	6870      	ldr	r0, [r6, #4]
  33445e:	2588      	movs	r5, #136
  334460:	1c13      	adds	r3, r2, #0
  334462:	1e51      	subs	r1, r2, #1
  334464:	418a      	sbcs	r2, r1
  334466:	4252      	negs	r2, r2
  334468:	3370      	adds	r3, #112
  33446a:	4013      	ands	r3, r2
  33446c:	9301      	str	r3, [sp, #4]
  33446e:	2284      	movs	r2, #132
  334470:	5881      	ldr	r1, [r0, r2]
  334472:	5945      	ldr	r5, [r0, r5]
  334474:	42a9      	cmp	r1, r5
  334476:	d100      	bne.n	33447a <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x152>
  334478:	e1b4      	b.n	3347e4 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x4bc>
  33447a:	600b      	str	r3, [r1, #0]
  33447c:	5883      	ldr	r3, [r0, r2]
  33447e:	3304      	adds	r3, #4
  334480:	5083      	str	r3, [r0, r2]
  334482:	6c72      	ldr	r2, [r6, #68]
  334484:	6870      	ldr	r0, [r6, #4]
  334486:	2588      	movs	r5, #136
  334488:	1c13      	adds	r3, r2, #0
  33448a:	1e51      	subs	r1, r2, #1
  33448c:	418a      	sbcs	r2, r1
  33448e:	4252      	negs	r2, r2
  334490:	3358      	adds	r3, #88
  334492:	4013      	ands	r3, r2
  334494:	9301      	str	r3, [sp, #4]
  334496:	2284      	movs	r2, #132
  334498:	5881      	ldr	r1, [r0, r2]
  33449a:	5945      	ldr	r5, [r0, r5]
  33449c:	42a9      	cmp	r1, r5
  33449e:	d100      	bne.n	3344a2 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x17a>
  3344a0:	e19b      	b.n	3347da <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x4b2>
  3344a2:	600b      	str	r3, [r1, #0]
  3344a4:	5883      	ldr	r3, [r0, r2]
  3344a6:	3304      	adds	r3, #4
  3344a8:	5083      	str	r3, [r0, r2]
  3344aa:	6875      	ldr	r5, [r6, #4]
  3344ac:	2388      	movs	r3, #136
  3344ae:	2100      	movs	r1, #0
  3344b0:	682a      	ldr	r2, [r5, #0]
  3344b2:	4640      	mov	r0, r8
  3344b4:	58d7      	ldr	r7, [r2, r3]
  3344b6:	1c2a      	adds	r2, r5, #0
  3344b8:	f001 fb4e 	bl	335b58 <_ZN17SceneAnimationSet17getBlendingBufferEiPN6glitch7collada25CSceneNodeAnimatorBlenderE>
  3344bc:	1c01      	adds	r1, r0, #0
  3344be:	1c28      	adds	r0, r5, #0
  3344c0:	47b8      	blx	r7
  3344c2:	6873      	ldr	r3, [r6, #4]
  3344c4:	4651      	mov	r1, sl
  3344c6:	6b5a      	ldr	r2, [r3, #52]
  3344c8:	23fc      	movs	r3, #252
  3344ca:	059b      	lsls	r3, r3, #22
  3344cc:	6013      	str	r3, [r2, #0]
  3344ce:	6872      	ldr	r2, [r6, #4]
  3344d0:	6b52      	ldr	r2, [r2, #52]
  3344d2:	6053      	str	r3, [r2, #4]
  3344d4:	6870      	ldr	r0, [r6, #4]
  3344d6:	6803      	ldr	r3, [r0, #0]
  3344d8:	6a9b      	ldr	r3, [r3, #40]
  3344da:	4798      	blx	r3
  3344dc:	61a6      	str	r6, [r4, #24]
  3344de:	e74e      	b.n	33437e <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x56>
  3344e0:	4961      	ldr	r1, [pc, #388]	(334668 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x340>)
  3344e2:	225b      	movs	r2, #91
  3344e4:	2301      	movs	r3, #1
  3344e6:	1869      	adds	r1, r5, r1
  3344e8:	2038      	movs	r0, #56
  3344ea:	f74d f819 	bl	281520 <_Z11CustomAllocjPKcii>
  3344ee:	2300      	movs	r3, #0
  3344f0:	4681      	mov	r9, r0
  3344f2:	4651      	mov	r1, sl
  3344f4:	4642      	mov	r2, r8
  3344f6:	f7ff fe61 	bl	3341bc <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS_IS_IS0_S0_ES0_EEC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti>
  3344fa:	464b      	mov	r3, r9
  3344fc:	6163      	str	r3, [r4, #20]
  3344fe:	e72f      	b.n	334360 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x38>
  334500:	4959      	ldr	r1, [pc, #356]	(334668 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x340>)
  334502:	2257      	movs	r2, #87
  334504:	2301      	movs	r3, #1
  334506:	1869      	adds	r1, r5, r1
  334508:	2018      	movs	r0, #24
  33450a:	f74d f809 	bl	281520 <_Z11CustomAllocjPKcii>
  33450e:	4642      	mov	r2, r8
  334510:	4681      	mov	r9, r0
  334512:	4651      	mov	r1, sl
  334514:	2300      	movs	r3, #0
  334516:	f7ff fce5 	bl	333ee4 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti>
  33451a:	464a      	mov	r2, r9
  33451c:	60e2      	str	r2, [r4, #12]
  33451e:	e71b      	b.n	334358 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x30>
  334520:	4951      	ldr	r1, [pc, #324]	(334668 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x340>)
  334522:	2262      	movs	r2, #98
  334524:	2301      	movs	r3, #1
  334526:	1869      	adds	r1, r5, r1
  334528:	2018      	movs	r0, #24
  33452a:	f74c fff9 	bl	281520 <_Z11CustomAllocjPKcii>
  33452e:	4b52      	ldr	r3, [pc, #328]	(334678 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x350>)
  334530:	1c07      	adds	r7, r0, #0
  334532:	4642      	mov	r2, r8
  334534:	58eb      	ldr	r3, [r5, r3]
  334536:	4651      	mov	r1, sl
  334538:	3308      	adds	r3, #8
  33453a:	6003      	str	r3, [r0, #0]
  33453c:	2301      	movs	r3, #1
  33453e:	3008      	adds	r0, #8
  334540:	f7ff f9d8 	bl	3338f4 <_ZN19AnimatorTreeNodeSetC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti>
  334544:	4b4a      	ldr	r3, [pc, #296]	(334670 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x348>)
  334546:	4640      	mov	r0, r8
  334548:	58eb      	ldr	r3, [r5, r3]
  33454a:	3308      	adds	r3, #8
  33454c:	613b      	str	r3, [r7, #16]
  33454e:	f001 f967 	bl	335820 <_ZN17SceneAnimationSet31createSceneNodeAnimatorSnapShotEv>
  334552:	4651      	mov	r1, sl
  334554:	6178      	str	r0, [r7, #20]
  334556:	f7a8 f825 	bl	2dc5a4 <_ZN31CustomSceneNodeAnimatorSnapShot17PrepareForCaptureEPN6glitch5scene10ISceneNodeE>
  33455a:	4946      	ldr	r1, [pc, #280]	(334674 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x34c>)
  33455c:	224e      	movs	r2, #78
  33455e:	2301      	movs	r3, #1
  334560:	1869      	adds	r1, r5, r1
  334562:	2094      	movs	r0, #148
  334564:	f74c ffdc 	bl	281520 <_Z11CustomAllocjPKcii>
  334568:	4681      	mov	r9, r0
  33456a:	f7ff fa21 	bl	3339b0 <_ZN30CustomSceneNodeAnimatorBlenderC1Ev>
  33456e:	68fb      	ldr	r3, [r7, #12]
  334570:	4649      	mov	r1, r9
  334572:	6079      	str	r1, [r7, #4]
  334574:	2201      	movs	r2, #1
  334576:	9301      	str	r3, [sp, #4]
  334578:	2324      	movs	r3, #36
  33457a:	54ca      	strb	r2, [r1, r3]
  33457c:	9b01      	ldr	r3, [sp, #4]
  33457e:	681a      	ldr	r2, [r3, #0]
  334580:	3a0c      	subs	r2, #12
  334582:	6812      	ldr	r2, [r2, #0]
  334584:	189b      	adds	r3, r3, r2
  334586:	685a      	ldr	r2, [r3, #4]
  334588:	3201      	adds	r2, #1
  33458a:	605a      	str	r2, [r3, #4]
  33458c:	464a      	mov	r2, r9
  33458e:	6ac9      	ldr	r1, [r1, #44]
  334590:	6b13      	ldr	r3, [r2, #48]
  334592:	4299      	cmp	r1, r3
  334594:	d100      	bne.n	334598 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x270>
  334596:	e11a      	b.n	3347ce <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x4a6>
  334598:	9b01      	ldr	r3, [sp, #4]
  33459a:	600b      	str	r3, [r1, #0]
  33459c:	6ad3      	ldr	r3, [r2, #44]
  33459e:	3304      	adds	r3, #4
  3345a0:	62d3      	str	r3, [r2, #44]
  3345a2:	697b      	ldr	r3, [r7, #20]
  3345a4:	6878      	ldr	r0, [r7, #4]
  3345a6:	2201      	movs	r2, #1
  3345a8:	9301      	str	r3, [sp, #4]
  3345aa:	2324      	movs	r3, #36
  3345ac:	54c2      	strb	r2, [r0, r3]
  3345ae:	9b01      	ldr	r3, [sp, #4]
  3345b0:	681a      	ldr	r2, [r3, #0]
  3345b2:	3a0c      	subs	r2, #12
  3345b4:	6812      	ldr	r2, [r2, #0]
  3345b6:	189b      	adds	r3, r3, r2
  3345b8:	685a      	ldr	r2, [r3, #4]
  3345ba:	3201      	adds	r2, #1
  3345bc:	605a      	str	r2, [r3, #4]
  3345be:	6ac1      	ldr	r1, [r0, #44]
  3345c0:	6b03      	ldr	r3, [r0, #48]
  3345c2:	4299      	cmp	r1, r3
  3345c4:	d100      	bne.n	3345c8 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x2a0>
  3345c6:	e0fd      	b.n	3347c4 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x49c>
  3345c8:	9b01      	ldr	r3, [sp, #4]
  3345ca:	600b      	str	r3, [r1, #0]
  3345cc:	6ac3      	ldr	r3, [r0, #44]
  3345ce:	3304      	adds	r3, #4
  3345d0:	62c3      	str	r3, [r0, #44]
  3345d2:	68fa      	ldr	r2, [r7, #12]
  3345d4:	6878      	ldr	r0, [r7, #4]
  3345d6:	1c13      	adds	r3, r2, #0
  3345d8:	1e51      	subs	r1, r2, #1
  3345da:	418a      	sbcs	r2, r1
  3345dc:	4252      	negs	r2, r2
  3345de:	3358      	adds	r3, #88
  3345e0:	4013      	ands	r3, r2
  3345e2:	9301      	str	r3, [sp, #4]
  3345e4:	2284      	movs	r2, #132
  3345e6:	5881      	ldr	r1, [r0, r2]
  3345e8:	4689      	mov	r9, r1
  3345ea:	2188      	movs	r1, #136
  3345ec:	5841      	ldr	r1, [r0, r1]
  3345ee:	4589      	cmp	r9, r1
  3345f0:	d100      	bne.n	3345f4 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x2cc>
  3345f2:	e0e1      	b.n	3347b8 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x490>
  3345f4:	4649      	mov	r1, r9
  3345f6:	600b      	str	r3, [r1, #0]
  3345f8:	5883      	ldr	r3, [r0, r2]
  3345fa:	3304      	adds	r3, #4
  3345fc:	5083      	str	r3, [r0, r2]
  3345fe:	697a      	ldr	r2, [r7, #20]
  334600:	6878      	ldr	r0, [r7, #4]
  334602:	1c13      	adds	r3, r2, #0
  334604:	1e51      	subs	r1, r2, #1
  334606:	418a      	sbcs	r2, r1
  334608:	4252      	negs	r2, r2
  33460a:	3358      	adds	r3, #88
  33460c:	4013      	ands	r3, r2
  33460e:	9301      	str	r3, [sp, #4]
  334610:	2284      	movs	r2, #132
  334612:	5881      	ldr	r1, [r0, r2]
  334614:	4689      	mov	r9, r1
  334616:	2188      	movs	r1, #136
  334618:	5841      	ldr	r1, [r0, r1]
  33461a:	4589      	cmp	r9, r1
  33461c:	d100      	bne.n	334620 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x2f8>
  33461e:	e0c5      	b.n	3347ac <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x484>
  334620:	4649      	mov	r1, r9
  334622:	600b      	str	r3, [r1, #0]
  334624:	5883      	ldr	r3, [r0, r2]
  334626:	3304      	adds	r3, #4
  334628:	5083      	str	r3, [r0, r2]
  33462a:	687a      	ldr	r2, [r7, #4]
  33462c:	2388      	movs	r3, #136
  33462e:	2100      	movs	r1, #0
  334630:	4691      	mov	r9, r2
  334632:	6812      	ldr	r2, [r2, #0]
  334634:	4640      	mov	r0, r8
  334636:	58d3      	ldr	r3, [r2, r3]
  334638:	464a      	mov	r2, r9
  33463a:	469b      	mov	fp, r3
  33463c:	f001 fa8c 	bl	335b58 <_ZN17SceneAnimationSet17getBlendingBufferEiPN6glitch7collada25CSceneNodeAnimatorBlenderE>
  334640:	1c01      	adds	r1, r0, #0
  334642:	4648      	mov	r0, r9
  334644:	47d8      	blx	fp
  334646:	687b      	ldr	r3, [r7, #4]
  334648:	4651      	mov	r1, sl
  33464a:	6b5a      	ldr	r2, [r3, #52]
  33464c:	23fc      	movs	r3, #252
  33464e:	059b      	lsls	r3, r3, #22
  334650:	6013      	str	r3, [r2, #0]
  334652:	687a      	ldr	r2, [r7, #4]
  334654:	6b52      	ldr	r2, [r2, #52]
  334656:	6053      	str	r3, [r2, #4]
  334658:	6878      	ldr	r0, [r7, #4]
  33465a:	6803      	ldr	r3, [r0, #0]
  33465c:	6a9b      	ldr	r3, [r3, #40]
  33465e:	4798      	blx	r3
  334660:	60a7      	str	r7, [r4, #8]
  334662:	e683      	b.n	33436c <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x44>
  334664:	0033f844 	.word	0x0033f844
  334668:	fff4a9d8 	.word	0xfff4a9d8
  33466c:	00002b30 	.word	0x00002b30
  334670:	00001ed0 	.word	0x00001ed0
  334674:	fff4a994 	.word	0xfff4a994
  334678:	00001bec 	.word	0x00001bec
  33467c:	496c      	ldr	r1, [pc, #432]	(334830 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x508>)
  33467e:	2268      	movs	r2, #104
  334680:	2301      	movs	r3, #1
  334682:	1869      	adds	r1, r5, r1
  334684:	2028      	movs	r0, #40
  334686:	f74c ff4b 	bl	281520 <_Z11CustomAllocjPKcii>
  33468a:	4b6a      	ldr	r3, [pc, #424]	(334834 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x50c>)
  33468c:	1c06      	adds	r6, r0, #0
  33468e:	4642      	mov	r2, r8
  334690:	58eb      	ldr	r3, [r5, r3]
  334692:	4651      	mov	r1, sl
  334694:	3308      	adds	r3, #8
  334696:	6003      	str	r3, [r0, #0]
  334698:	2301      	movs	r3, #1
  33469a:	3008      	adds	r0, #8
  33469c:	f7ff fc22 	bl	333ee4 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti>
  3346a0:	4b65      	ldr	r3, [pc, #404]	(334838 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x510>)
  3346a2:	4640      	mov	r0, r8
  3346a4:	58eb      	ldr	r3, [r5, r3]
  3346a6:	3308      	adds	r3, #8
  3346a8:	6233      	str	r3, [r6, #32]
  3346aa:	f001 f8b9 	bl	335820 <_ZN17SceneAnimationSet31createSceneNodeAnimatorSnapShotEv>
  3346ae:	4651      	mov	r1, sl
  3346b0:	6270      	str	r0, [r6, #36]
  3346b2:	f7a7 ff77 	bl	2dc5a4 <_ZN31CustomSceneNodeAnimatorSnapShot17PrepareForCaptureEPN6glitch5scene10ISceneNodeE>
  3346b6:	4961      	ldr	r1, [pc, #388]	(33483c <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x514>)
  3346b8:	224e      	movs	r2, #78
  3346ba:	2301      	movs	r3, #1
  3346bc:	1869      	adds	r1, r5, r1
  3346be:	2094      	movs	r0, #148
  3346c0:	f74c ff2e 	bl	281520 <_Z11CustomAllocjPKcii>
  3346c4:	1c07      	adds	r7, r0, #0
  3346c6:	f7ff f973 	bl	3339b0 <_ZN30CustomSceneNodeAnimatorBlenderC1Ev>
  3346ca:	68f3      	ldr	r3, [r6, #12]
  3346cc:	6077      	str	r7, [r6, #4]
  3346ce:	2201      	movs	r2, #1
  3346d0:	9301      	str	r3, [sp, #4]
  3346d2:	2324      	movs	r3, #36
  3346d4:	54fa      	strb	r2, [r7, r3]
  3346d6:	9b01      	ldr	r3, [sp, #4]
  3346d8:	681a      	ldr	r2, [r3, #0]
  3346da:	3a0c      	subs	r2, #12
  3346dc:	6812      	ldr	r2, [r2, #0]
  3346de:	189b      	adds	r3, r3, r2
  3346e0:	685a      	ldr	r2, [r3, #4]
  3346e2:	3201      	adds	r2, #1
  3346e4:	605a      	str	r2, [r3, #4]
  3346e6:	6af9      	ldr	r1, [r7, #44]
  3346e8:	6b3b      	ldr	r3, [r7, #48]
  3346ea:	4299      	cmp	r1, r3
  3346ec:	d100      	bne.n	3346f0 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x3c8>
  3346ee:	e098      	b.n	334822 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x4fa>
  3346f0:	9b01      	ldr	r3, [sp, #4]
  3346f2:	600b      	str	r3, [r1, #0]
  3346f4:	6afb      	ldr	r3, [r7, #44]
  3346f6:	3304      	adds	r3, #4
  3346f8:	62fb      	str	r3, [r7, #44]
  3346fa:	6a73      	ldr	r3, [r6, #36]
  3346fc:	6870      	ldr	r0, [r6, #4]
  3346fe:	2201      	movs	r2, #1
  334700:	9301      	str	r3, [sp, #4]
  334702:	2324      	movs	r3, #36
  334704:	54c2      	strb	r2, [r0, r3]
  334706:	9b01      	ldr	r3, [sp, #4]
  334708:	681a      	ldr	r2, [r3, #0]
  33470a:	3a0c      	subs	r2, #12
  33470c:	6812      	ldr	r2, [r2, #0]
  33470e:	189b      	adds	r3, r3, r2
  334710:	685a      	ldr	r2, [r3, #4]
  334712:	3201      	adds	r2, #1
  334714:	605a      	str	r2, [r3, #4]
  334716:	6ac1      	ldr	r1, [r0, #44]
  334718:	6b03      	ldr	r3, [r0, #48]
  33471a:	4299      	cmp	r1, r3
  33471c:	d07c      	beq.n	334818 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x4f0>
  33471e:	9b01      	ldr	r3, [sp, #4]
  334720:	600b      	str	r3, [r1, #0]
  334722:	6ac3      	ldr	r3, [r0, #44]
  334724:	3304      	adds	r3, #4
  334726:	62c3      	str	r3, [r0, #44]
  334728:	68f2      	ldr	r2, [r6, #12]
  33472a:	6870      	ldr	r0, [r6, #4]
  33472c:	2788      	movs	r7, #136
  33472e:	1c13      	adds	r3, r2, #0
  334730:	1e51      	subs	r1, r2, #1
  334732:	418a      	sbcs	r2, r1
  334734:	4252      	negs	r2, r2
  334736:	3370      	adds	r3, #112
  334738:	4013      	ands	r3, r2
  33473a:	9301      	str	r3, [sp, #4]
  33473c:	2284      	movs	r2, #132
  33473e:	5881      	ldr	r1, [r0, r2]
  334740:	59c7      	ldr	r7, [r0, r7]
  334742:	42b9      	cmp	r1, r7
  334744:	d063      	beq.n	33480e <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x4e6>
  334746:	600b      	str	r3, [r1, #0]
  334748:	5883      	ldr	r3, [r0, r2]
  33474a:	3304      	adds	r3, #4
  33474c:	5083      	str	r3, [r0, r2]
  33474e:	6a72      	ldr	r2, [r6, #36]
  334750:	6870      	ldr	r0, [r6, #4]
  334752:	2788      	movs	r7, #136
  334754:	1c13      	adds	r3, r2, #0
  334756:	1e51      	subs	r1, r2, #1
  334758:	418a      	sbcs	r2, r1
  33475a:	4252      	negs	r2, r2
  33475c:	3358      	adds	r3, #88
  33475e:	4013      	ands	r3, r2
  334760:	9301      	str	r3, [sp, #4]
  334762:	2284      	movs	r2, #132
  334764:	5881      	ldr	r1, [r0, r2]
  334766:	59c7      	ldr	r7, [r0, r7]
  334768:	42b9      	cmp	r1, r7
  33476a:	d04b      	beq.n	334804 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x4dc>
  33476c:	600b      	str	r3, [r1, #0]
  33476e:	5883      	ldr	r3, [r0, r2]
  334770:	3304      	adds	r3, #4
  334772:	5083      	str	r3, [r0, r2]
  334774:	6877      	ldr	r7, [r6, #4]
  334776:	2388      	movs	r3, #136
  334778:	2100      	movs	r1, #0
  33477a:	683a      	ldr	r2, [r7, #0]
  33477c:	4640      	mov	r0, r8
  33477e:	58d3      	ldr	r3, [r2, r3]
  334780:	1c3a      	adds	r2, r7, #0
  334782:	4699      	mov	r9, r3
  334784:	f001 f9e8 	bl	335b58 <_ZN17SceneAnimationSet17getBlendingBufferEiPN6glitch7collada25CSceneNodeAnimatorBlenderE>
  334788:	1c01      	adds	r1, r0, #0
  33478a:	1c38      	adds	r0, r7, #0
  33478c:	47c8      	blx	r9
  33478e:	6873      	ldr	r3, [r6, #4]
  334790:	4651      	mov	r1, sl
  334792:	6b5a      	ldr	r2, [r3, #52]
  334794:	23fc      	movs	r3, #252
  334796:	059b      	lsls	r3, r3, #22
  334798:	6013      	str	r3, [r2, #0]
  33479a:	6872      	ldr	r2, [r6, #4]
  33479c:	6b52      	ldr	r2, [r2, #52]
  33479e:	6053      	str	r3, [r2, #4]
  3347a0:	6870      	ldr	r0, [r6, #4]
  3347a2:	6803      	ldr	r3, [r0, #0]
  3347a4:	6a9b      	ldr	r3, [r3, #40]
  3347a6:	4798      	blx	r3
  3347a8:	6126      	str	r6, [r4, #16]
  3347aa:	e5e5      	b.n	334378 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x50>
  3347ac:	3080      	adds	r0, #128
  3347ae:	4649      	mov	r1, r9
  3347b0:	aa01      	add	r2, sp, #4
  3347b2:	f7ff f8d1 	bl	333958 <_ZNSt6vectorIP29CustomSceneNodeAnimatorFilter13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  3347b6:	e738      	b.n	33462a <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x302>
  3347b8:	3080      	adds	r0, #128
  3347ba:	4649      	mov	r1, r9
  3347bc:	aa01      	add	r2, sp, #4
  3347be:	f7ff f8cb 	bl	333958 <_ZNSt6vectorIP29CustomSceneNodeAnimatorFilter13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  3347c2:	e71c      	b.n	3345fe <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x2d6>
  3347c4:	3028      	adds	r0, #40
  3347c6:	aa01      	add	r2, sp, #4
  3347c8:	f7ff f94a 	bl	333a60 <_ZNSt6vectorIPN6glitch7collada18ISceneNodeAnimatorENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE18_M_insert_overflowEPS3_RKS3_RKSt11__true_typejb.clone.5>
  3347cc:	e701      	b.n	3345d2 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x2aa>
  3347ce:	4648      	mov	r0, r9
  3347d0:	3028      	adds	r0, #40
  3347d2:	aa01      	add	r2, sp, #4
  3347d4:	f7ff f944 	bl	333a60 <_ZNSt6vectorIPN6glitch7collada18ISceneNodeAnimatorENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE18_M_insert_overflowEPS3_RKS3_RKSt11__true_typejb.clone.5>
  3347d8:	e6e3      	b.n	3345a2 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x27a>
  3347da:	3080      	adds	r0, #128
  3347dc:	aa01      	add	r2, sp, #4
  3347de:	f7ff f8bb 	bl	333958 <_ZNSt6vectorIP29CustomSceneNodeAnimatorFilter13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  3347e2:	e662      	b.n	3344aa <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x182>
  3347e4:	3080      	adds	r0, #128
  3347e6:	aa01      	add	r2, sp, #4
  3347e8:	f7ff f8b6 	bl	333958 <_ZNSt6vectorIP29CustomSceneNodeAnimatorFilter13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  3347ec:	e649      	b.n	334482 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x15a>
  3347ee:	3028      	adds	r0, #40
  3347f0:	aa01      	add	r2, sp, #4
  3347f2:	f7ff f935 	bl	333a60 <_ZNSt6vectorIPN6glitch7collada18ISceneNodeAnimatorENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE18_M_insert_overflowEPS3_RKS3_RKSt11__true_typejb.clone.5>
  3347f6:	e630      	b.n	33445a <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x132>
  3347f8:	1c28      	adds	r0, r5, #0
  3347fa:	3028      	adds	r0, #40
  3347fc:	aa01      	add	r2, sp, #4
  3347fe:	f7ff f92f 	bl	333a60 <_ZNSt6vectorIPN6glitch7collada18ISceneNodeAnimatorENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE18_M_insert_overflowEPS3_RKS3_RKSt11__true_typejb.clone.5>
  334802:	e612      	b.n	33442a <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x102>
  334804:	3080      	adds	r0, #128
  334806:	aa01      	add	r2, sp, #4
  334808:	f7ff f8a6 	bl	333958 <_ZNSt6vectorIP29CustomSceneNodeAnimatorFilter13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  33480c:	e7b2      	b.n	334774 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x44c>
  33480e:	3080      	adds	r0, #128
  334810:	aa01      	add	r2, sp, #4
  334812:	f7ff f8a1 	bl	333958 <_ZNSt6vectorIP29CustomSceneNodeAnimatorFilter13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  334816:	e79a      	b.n	33474e <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x426>
  334818:	3028      	adds	r0, #40
  33481a:	aa01      	add	r2, sp, #4
  33481c:	f7ff f920 	bl	333a60 <_ZNSt6vectorIPN6glitch7collada18ISceneNodeAnimatorENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE18_M_insert_overflowEPS3_RKS3_RKSt11__true_typejb.clone.5>
  334820:	e782      	b.n	334728 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x400>
  334822:	1c38      	adds	r0, r7, #0
  334824:	3028      	adds	r0, #40
  334826:	aa01      	add	r2, sp, #4
  334828:	f7ff f91a 	bl	333a60 <_ZNSt6vectorIPN6glitch7collada18ISceneNodeAnimatorENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEE18_M_insert_overflowEPS3_RKS3_RKSt11__true_typejb.clone.5>
  33482c:	e765      	b.n	3346fa <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb+0x3d2>
  33482e:	46c0      	nop			(mov r8, r8)
  334830:	fff4a9d8 	.word	0xfff4a9d8
  334834:	00002f80 	.word	0x00002f80
  334838:	00001ed0 	.word	0x00001ed0
  33483c:	fff4a994 	.word	0xfff4a994
