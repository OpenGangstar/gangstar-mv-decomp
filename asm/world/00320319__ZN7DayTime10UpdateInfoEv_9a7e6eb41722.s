/* _ZN7DayTime10UpdateInfoEv
 * DayTime::UpdateInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55398
 * Address: 0x00320319  Size: 0x91c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55398
 * Status: analysis listing
 */

00320318 <_ZN7DayTime10UpdateInfoEv>:
  320318:	b5f0      	push	{r4, r5, r6, r7, lr}
  32031a:	465f      	mov	r7, fp
  32031c:	4656      	mov	r6, sl
  32031e:	464d      	mov	r5, r9
  320320:	4644      	mov	r4, r8
  320322:	b4f0      	push	{r4, r5, r6, r7}
  320324:	b0b9      	sub	sp, #228
  320326:	1c05      	adds	r5, r0, #0
  320328:	f762 f878 	bl	28241c <_Z14GetVideoDriverv>
  32032c:	4b3b      	ldr	r3, [pc, #236]	(32041c <_ZN7DayTime10UpdateInfoEv+0x104>)
  32032e:	4a3a      	ldr	r2, [pc, #232]	(320418 <_ZN7DayTime10UpdateInfoEv+0x100>)
  320330:	1c07      	adds	r7, r0, #0
  320332:	68a8      	ldr	r0, [r5, #8]
  320334:	68e9      	ldr	r1, [r5, #12]
  320336:	f75e e966 	blx	27e604 <_stack+0x1fe604>
  32033a:	4c39      	ldr	r4, [pc, #228]	(320420 <_ZN7DayTime10UpdateInfoEv+0x108>)
  32033c:	4939      	ldr	r1, [pc, #228]	(320424 <_ZN7DayTime10UpdateInfoEv+0x10c>)
  32033e:	4e3a      	ldr	r6, [pc, #232]	(320428 <_ZN7DayTime10UpdateInfoEv+0x110>)
  320340:	447c      	add	r4, pc
  320342:	9307      	str	r3, [sp, #28]
  320344:	9206      	str	r2, [sp, #24]
  320346:	5863      	ldr	r3, [r4, r1]
  320348:	59a2      	ldr	r2, [r4, r6]
  32034a:	6868      	ldr	r0, [r5, #4]
  32034c:	681b      	ldr	r3, [r3, #0]
  32034e:	6812      	ldr	r2, [r2, #0]
  320350:	4682      	mov	sl, r0
  320352:	9807      	ldr	r0, [sp, #28]
  320354:	4694      	mov	ip, r2
  320356:	17da      	asrs	r2, r3, #31
  320358:	4282      	cmp	r2, r0
  32035a:	dc3b      	bgt.n	3203d4 <_ZN7DayTime10UpdateInfoEv+0xbc>
  32035c:	4282      	cmp	r2, r0
  32035e:	d100      	bne.n	320362 <_ZN7DayTime10UpdateInfoEv+0x4a>
  320360:	e35c      	b.n	320a1c <_ZN7DayTime10UpdateInfoEv+0x704>
  320362:	9807      	ldr	r0, [sp, #28]
  320364:	4463      	add	r3, ip
  320366:	17da      	asrs	r2, r3, #31
  320368:	4282      	cmp	r2, r0
  32036a:	dd30      	ble.n	3203ce <_ZN7DayTime10UpdateInfoEv+0xb6>
  32036c:	2300      	movs	r3, #0
  32036e:	606b      	str	r3, [r5, #4]
  320370:	5863      	ldr	r3, [r4, r1]
  320372:	681b      	ldr	r3, [r3, #0]
  320374:	1c18      	adds	r0, r3, #0
  320376:	17d9      	asrs	r1, r3, #31
  320378:	9a06      	ldr	r2, [sp, #24]
  32037a:	9b07      	ldr	r3, [sp, #28]
  32037c:	1a12      	subs	r2, r2, r0
  32037e:	418b      	sbcs	r3, r1
  320380:	1c19      	adds	r1, r3, #0
  320382:	1c10      	adds	r0, r2, #0
  320384:	f75e ee36 	blx	27eff4 <_stack+0x1feff4>
  320388:	59a3      	ldr	r3, [r4, r6]
  32038a:	4680      	mov	r8, r0
  32038c:	6818      	ldr	r0, [r3, #0]
  32038e:	f75e ed00 	blx	27ed90 <_stack+0x1fed90>
  320392:	1c01      	adds	r1, r0, #0
  320394:	4640      	mov	r0, r8
  320396:	f75e ee8e 	blx	27f0b4 <_stack+0x1ff0b4>
  32039a:	21fe      	movs	r1, #254
  32039c:	0589      	lsls	r1, r1, #22
  32039e:	1c06      	adds	r6, r0, #0
  3203a0:	f75e ea4a 	blx	27e838 <_stack+0x1fe838>
  3203a4:	2800      	cmp	r0, #0
  3203a6:	d100      	bne.n	3203aa <_ZN7DayTime10UpdateInfoEv+0x92>
  3203a8:	e2e2      	b.n	320970 <_ZN7DayTime10UpdateInfoEv+0x658>
  3203aa:	23fe      	movs	r3, #254
  3203ac:	059b      	lsls	r3, r3, #22
  3203ae:	4698      	mov	r8, r3
  3203b0:	21fc      	movs	r1, #252
  3203b2:	0589      	lsls	r1, r1, #22
  3203b4:	4640      	mov	r0, r8
  3203b6:	f75e ea76 	blx	27e8a4 <_stack+0x1fe8a4>
  3203ba:	2370      	movs	r3, #112
  3203bc:	1c01      	adds	r1, r0, #0
  3203be:	2098      	movs	r0, #152
  3203c0:	1940      	adds	r0, r0, r5
  3203c2:	195b      	adds	r3, r3, r5
  3203c4:	4683      	mov	fp, r0
  3203c6:	ae24      	add	r6, sp, #144
  3203c8:	4699      	mov	r9, r3
  3203ca:	1c08      	adds	r0, r1, #0
  3203cc:	e2e1      	b.n	320992 <_ZN7DayTime10UpdateInfoEv+0x67a>
  3203ce:	4282      	cmp	r2, r0
  3203d0:	d100      	bne.n	3203d4 <_ZN7DayTime10UpdateInfoEv+0xbc>
  3203d2:	e332      	b.n	320a3a <_ZN7DayTime10UpdateInfoEv+0x722>
  3203d4:	4b15      	ldr	r3, [pc, #84]	(32042c <_ZN7DayTime10UpdateInfoEv+0x114>)
  3203d6:	9807      	ldr	r0, [sp, #28]
  3203d8:	58e3      	ldr	r3, [r4, r3]
  3203da:	681a      	ldr	r2, [r3, #0]
  3203dc:	4b14      	ldr	r3, [pc, #80]	(320430 <_ZN7DayTime10UpdateInfoEv+0x118>)
  3203de:	58e3      	ldr	r3, [r4, r3]
  3203e0:	6819      	ldr	r1, [r3, #0]
  3203e2:	17d3      	asrs	r3, r2, #31
  3203e4:	4283      	cmp	r3, r0
  3203e6:	dc28      	bgt.n	32043a <_ZN7DayTime10UpdateInfoEv+0x122>
  3203e8:	4283      	cmp	r3, r0
  3203ea:	d100      	bne.n	3203ee <_ZN7DayTime10UpdateInfoEv+0xd6>
  3203ec:	e333      	b.n	320a56 <_ZN7DayTime10UpdateInfoEv+0x73e>
  3203ee:	188a      	adds	r2, r1, r2
  3203f0:	9907      	ldr	r1, [sp, #28]
  3203f2:	17d3      	asrs	r3, r2, #31
  3203f4:	428b      	cmp	r3, r1
  3203f6:	dd1d      	ble.n	320434 <_ZN7DayTime10UpdateInfoEv+0x11c>
  3203f8:	2301      	movs	r3, #1
  3203fa:	ae24      	add	r6, sp, #144
  3203fc:	1c29      	adds	r1, r5, #0
  3203fe:	606b      	str	r3, [r5, #4]
  320400:	3198      	adds	r1, #152
  320402:	1c30      	adds	r0, r6, #0
  320404:	2228      	movs	r2, #40
  320406:	f75e ec52 	blx	27ecac <_stack+0x1fecac>
  32040a:	20fe      	movs	r0, #254
  32040c:	0580      	lsls	r0, r0, #22
  32040e:	4680      	mov	r8, r0
  320410:	e02a      	b.n	320468 <_ZN7DayTime10UpdateInfoEv+0x150>
  320412:	46c0      	nop			(mov r8, r8)
  320414:	46c0      	nop			(mov r8, r8)
  320416:	46c0      	nop			(mov r8, r8)
  320418:	05265c00 	.word	0x05265c00
  32041c:	00000000 	.word	0x00000000
  320420:	00353844 	.word	0x00353844
  320424:	00000804 	.word	0x00000804
  320428:	00002880 	.word	0x00002880
  32042c:	000012f0 	.word	0x000012f0
  320430:	00002268 	.word	0x00002268
  320434:	428b      	cmp	r3, r1
  320436:	d100      	bne.n	32043a <_ZN7DayTime10UpdateInfoEv+0x122>
  320438:	e395      	b.n	320b66 <_ZN7DayTime10UpdateInfoEv+0x84e>
  32043a:	49eb      	ldr	r1, [pc, #940]	(3207e8 <_ZN7DayTime10UpdateInfoEv+0x4d0>)
  32043c:	4eeb      	ldr	r6, [pc, #940]	(3207ec <_ZN7DayTime10UpdateInfoEv+0x4d4>)
  32043e:	9807      	ldr	r0, [sp, #28]
  320440:	5863      	ldr	r3, [r4, r1]
  320442:	681a      	ldr	r2, [r3, #0]
  320444:	59a3      	ldr	r3, [r4, r6]
  320446:	681b      	ldr	r3, [r3, #0]
  320448:	469c      	mov	ip, r3
  32044a:	17d3      	asrs	r3, r2, #31
  32044c:	4283      	cmp	r3, r0
  32044e:	dc00      	bgt.n	320452 <_ZN7DayTime10UpdateInfoEv+0x13a>
  320450:	e2a8      	b.n	3209a4 <_ZN7DayTime10UpdateInfoEv+0x68c>
  320452:	2303      	movs	r3, #3
  320454:	ae24      	add	r6, sp, #144
  320456:	1c29      	adds	r1, r5, #0
  320458:	606b      	str	r3, [r5, #4]
  32045a:	31e8      	adds	r1, #232
  32045c:	1c30      	adds	r0, r6, #0
  32045e:	2228      	movs	r2, #40
  320460:	f75e ec24 	blx	27ecac <_stack+0x1fecac>
  320464:	2000      	movs	r0, #0
  320466:	4680      	mov	r8, r0
  320468:	4be1      	ldr	r3, [pc, #900]	(3207f0 <_ZN7DayTime10UpdateInfoEv+0x4d8>)
  32046a:	58e3      	ldr	r3, [r4, r3]
  32046c:	781b      	ldrb	r3, [r3, #0]
  32046e:	2b00      	cmp	r3, #0
  320470:	d001      	beq.n	320476 <_ZN7DayTime10UpdateInfoEv+0x15e>
  320472:	2000      	movs	r0, #0
  320474:	4680      	mov	r8, r0
  320476:	4bdf      	ldr	r3, [pc, #892]	(3207f4 <_ZN7DayTime10UpdateInfoEv+0x4dc>)
  320478:	4641      	mov	r1, r8
  32047a:	58e3      	ldr	r3, [r4, r3]
  32047c:	6818      	ldr	r0, [r3, #0]
  32047e:	f795 f99f 	bl	2b57c0 <_ZN11CHudManager11retroEffectEf>
  320482:	1c28      	adds	r0, r5, #0
  320484:	f7ff fc34 	bl	31fcf0 <_ZN7DayTime17UpdateNeonObjectsEv>
  320488:	686b      	ldr	r3, [r5, #4]
  32048a:	4651      	mov	r1, sl
  32048c:	1a5b      	subs	r3, r3, r1
  32048e:	1e5a      	subs	r2, r3, #1
  320490:	4193      	sbcs	r3, r2
  320492:	776b      	strb	r3, [r5, #29]
  320494:	2b00      	cmp	r3, #0
  320496:	d000      	beq.n	32049a <_ZN7DayTime10UpdateInfoEv+0x182>
  320498:	e2d4      	b.n	320a44 <_ZN7DayTime10UpdateInfoEv+0x72c>
  32049a:	f76e fb21 	bl	28eae0 <_ZN9GS3DStuff9getSkyBoxEv>
  32049e:	6869      	ldr	r1, [r5, #4]
  3204a0:	9009      	str	r0, [sp, #36]
  3204a2:	3903      	subs	r1, #3
  3204a4:	424b      	negs	r3, r1
  3204a6:	4159      	adcs	r1, r3
  3204a8:	f7bf f94c 	bl	2df744 <_ZN21CustomSkyBoxSceneNode13setNightStateEb>
  3204ac:	4bd2      	ldr	r3, [pc, #840]	(3207f8 <_ZN7DayTime10UpdateInfoEv+0x4e0>)
  3204ae:	58e3      	ldr	r3, [r4, r3]
  3204b0:	68d8      	ldr	r0, [r3, #12]
  3204b2:	f75e ec6e 	blx	27ed90 <_stack+0x1fed90>
  3204b6:	4682      	mov	sl, r0
  3204b8:	f7b6 fb92 	bl	2d6be0 <_Z17GetLowResFarPlanev>
  3204bc:	4653      	mov	r3, sl
  3204be:	aa35      	add	r2, sp, #212
  3204c0:	4651      	mov	r1, sl
  3204c2:	4691      	mov	r9, r2
  3204c4:	9335      	str	r3, [sp, #212]
  3204c6:	4680      	mov	r8, r0
  3204c8:	f75e e9ec 	blx	27e8a4 <_stack+0x1fe8a4>
  3204cc:	49cb      	ldr	r1, [pc, #812]	(3207fc <_ZN7DayTime10UpdateInfoEv+0x4e4>)
  3204ce:	f75e ee5e 	blx	27f18c <_stack+0x1ff18c>
  3204d2:	1c01      	adds	r1, r0, #0
  3204d4:	4640      	mov	r0, r8
  3204d6:	f75e ed82 	blx	27efdc <_stack+0x1fefdc>
  3204da:	4649      	mov	r1, r9
  3204dc:	6048      	str	r0, [r1, #4]
  3204de:	22e4      	movs	r2, #228
  3204e0:	23fa      	movs	r3, #250
  3204e2:	5af9      	ldrh	r1, [r7, r3]
  3204e4:	4690      	mov	r8, r2
  3204e6:	58b8      	ldr	r0, [r7, r2]
  3204e8:	469a      	mov	sl, r3
  3204ea:	2200      	movs	r2, #0
  3204ec:	ab2a      	add	r3, sp, #168
  3204ee:	f10f fba7 	bl	42fc40 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  3204f2:	4641      	mov	r1, r8
  3204f4:	4652      	mov	r2, sl
  3204f6:	5878      	ldr	r0, [r7, r1]
  3204f8:	5ab9      	ldrh	r1, [r7, r2]
  3204fa:	464b      	mov	r3, r9
  3204fc:	2200      	movs	r2, #0
  3204fe:	3102      	adds	r1, #2
  320500:	0409      	lsls	r1, r1, #16
  320502:	0c09      	lsrs	r1, r1, #16
  320504:	f10f fc78 	bl	42fdf8 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterINS_4core8vector2dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  320508:	f761 ff7e 	bl	282408 <_ZN11Application11GetInstanceEv>
  32050c:	4bbc      	ldr	r3, [pc, #752]	(320800 <_ZN7DayTime10UpdateInfoEv+0x4e8>)
  32050e:	58c3      	ldr	r3, [r0, r3]
  320510:	69db      	ldr	r3, [r3, #28]
  320512:	469b      	mov	fp, r3
  320514:	4bbb      	ldr	r3, [pc, #748]	(320804 <_ZN7DayTime10UpdateInfoEv+0x4ec>)
  320516:	930a      	str	r3, [sp, #40]
  320518:	58e3      	ldr	r3, [r4, r3]
  32051a:	781b      	ldrb	r3, [r3, #0]
  32051c:	2b00      	cmp	r3, #0
  32051e:	d100      	bne.n	320522 <_ZN7DayTime10UpdateInfoEv+0x20a>
  320520:	e1cf      	b.n	3208c2 <_ZN7DayTime10UpdateInfoEv+0x5aa>
  320522:	4bb9      	ldr	r3, [pc, #740]	(320808 <_ZN7DayTime10UpdateInfoEv+0x4f0>)
  320524:	58e3      	ldr	r3, [r4, r3]
  320526:	781b      	ldrb	r3, [r3, #0]
  320528:	2b00      	cmp	r3, #0
  32052a:	d000      	beq.n	32052e <_ZN7DayTime10UpdateInfoEv+0x216>
  32052c:	e1c9      	b.n	3208c2 <_ZN7DayTime10UpdateInfoEv+0x5aa>
  32052e:	4fb7      	ldr	r7, [pc, #732]	(32080c <_ZN7DayTime10UpdateInfoEv+0x4f4>)
  320530:	59e3      	ldr	r3, [r4, r7]
  320532:	46b9      	mov	r9, r7
  320534:	6818      	ldr	r0, [r3, #0]
  320536:	2800      	cmp	r0, #0
  320538:	d100      	bne.n	32053c <_ZN7DayTime10UpdateInfoEv+0x224>
  32053a:	e1c2      	b.n	3208c2 <_ZN7DayTime10UpdateInfoEv+0x5aa>
  32053c:	f0c8 ffda 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  320540:	6803      	ldr	r3, [r0, #0]
  320542:	689b      	ldr	r3, [r3, #8]
  320544:	4698      	mov	r8, r3
  320546:	681b      	ldr	r3, [r3, #0]
  320548:	4640      	mov	r0, r8
  32054a:	6c5b      	ldr	r3, [r3, #68]
  32054c:	4798      	blx	r3
  32054e:	4bb0      	ldr	r3, [pc, #704]	(320810 <_ZN7DayTime10UpdateInfoEv+0x4f8>)
  320550:	4641      	mov	r1, r8
  320552:	1c07      	adds	r7, r0, #0
  320554:	58e3      	ldr	r3, [r4, r3]
  320556:	6808      	ldr	r0, [r1, #0]
  320558:	469a      	mov	sl, r3
  32055a:	686b      	ldr	r3, [r5, #4]
  32055c:	005a      	lsls	r2, r3, #1
  32055e:	18d3      	adds	r3, r2, r3
  320560:	009b      	lsls	r3, r3, #2
  320562:	4652      	mov	r2, sl
  320564:	5899      	ldr	r1, [r3, r2]
  320566:	6b43      	ldr	r3, [r0, #52]
  320568:	4640      	mov	r0, r8
  32056a:	4798      	blx	r3
  32056c:	683b      	ldr	r3, [r7, #0]
  32056e:	1c38      	adds	r0, r7, #0
  320570:	6adb      	ldr	r3, [r3, #44]
  320572:	4798      	blx	r3
  320574:	900c      	str	r0, [sp, #48]
  320576:	683b      	ldr	r3, [r7, #0]
  320578:	1c38      	adds	r0, r7, #0
  32057a:	6b5b      	ldr	r3, [r3, #52]
  32057c:	4798      	blx	r3
  32057e:	686b      	ldr	r3, [r5, #4]
  320580:	9008      	str	r0, [sp, #32]
  320582:	2b03      	cmp	r3, #3
  320584:	d100      	bne.n	320588 <_ZN7DayTime10UpdateInfoEv+0x270>
  320586:	e2fb      	b.n	320b80 <_ZN7DayTime10UpdateInfoEv+0x868>
  320588:	005a      	lsls	r2, r3, #1
  32058a:	18d3      	adds	r3, r2, r3
  32058c:	009b      	lsls	r3, r3, #2
  32058e:	449a      	add	sl, r3
  320590:	4650      	mov	r0, sl
  320592:	6843      	ldr	r3, [r0, #4]
  320594:	681b      	ldr	r3, [r3, #0]
  320596:	1c18      	adds	r0, r3, #0
  320598:	17d9      	asrs	r1, r3, #31
  32059a:	9a06      	ldr	r2, [sp, #24]
  32059c:	9b07      	ldr	r3, [sp, #28]
  32059e:	1a12      	subs	r2, r2, r0
  3205a0:	418b      	sbcs	r3, r1
  3205a2:	1c19      	adds	r1, r3, #0
  3205a4:	1c10      	adds	r0, r2, #0
  3205a6:	f75e ed26 	blx	27eff4 <_stack+0x1feff4>
  3205aa:	9006      	str	r0, [sp, #24]
  3205ac:	4650      	mov	r0, sl
  3205ae:	6883      	ldr	r3, [r0, #8]
  3205b0:	6818      	ldr	r0, [r3, #0]
  3205b2:	f75e ebee 	blx	27ed90 <_stack+0x1fed90>
  3205b6:	1c01      	adds	r1, r0, #0
  3205b8:	9806      	ldr	r0, [sp, #24]
  3205ba:	f75e ed7c 	blx	27f0b4 <_stack+0x1ff0b4>
  3205be:	4682      	mov	sl, r0
  3205c0:	9808      	ldr	r0, [sp, #32]
  3205c2:	f75e ebe6 	blx	27ed90 <_stack+0x1fed90>
  3205c6:	4651      	mov	r1, sl
  3205c8:	f75e ede0 	blx	27f18c <_stack+0x1ff18c>
  3205cc:	f75e e9e2 	blx	27e994 <_stack+0x1fe994>
  3205d0:	683b      	ldr	r3, [r7, #0]
  3205d2:	4682      	mov	sl, r0
  3205d4:	2100      	movs	r1, #0
  3205d6:	1c38      	adds	r0, r7, #0
  3205d8:	6c9b      	ldr	r3, [r3, #72]
  3205da:	4798      	blx	r3
  3205dc:	9a0c      	ldr	r2, [sp, #48]
  3205de:	683b      	ldr	r3, [r7, #0]
  3205e0:	1c38      	adds	r0, r7, #0
  3205e2:	1c11      	adds	r1, r2, #0
  3205e4:	4451      	add	r1, sl
  3205e6:	68db      	ldr	r3, [r3, #12]
  3205e8:	4647      	mov	r7, r8
  3205ea:	4798      	blx	r3
  3205ec:	683b      	ldr	r3, [r7, #0]
  3205ee:	6d1f      	ldr	r7, [r3, #80]
  3205f0:	f182 fcf0 	bl	4a2fd4 <_ZN6glitch2os5Timer7getTimeEv>
  3205f4:	1c01      	adds	r1, r0, #0
  3205f6:	4640      	mov	r0, r8
  3205f8:	47b8      	blx	r7
  3205fa:	4b86      	ldr	r3, [pc, #536]	(320814 <_ZN7DayTime10UpdateInfoEv+0x4fc>)
  3205fc:	4648      	mov	r0, r9
  3205fe:	5827      	ldr	r7, [r4, r0]
  320600:	58e3      	ldr	r3, [r4, r3]
  320602:	4985      	ldr	r1, [pc, #532]	(320818 <_ZN7DayTime10UpdateInfoEv+0x500>)
  320604:	6838      	ldr	r0, [r7, #0]
  320606:	681b      	ldr	r3, [r3, #0]
  320608:	1861      	adds	r1, r4, r1
  32060a:	930d      	str	r3, [sp, #52]
  32060c:	f0ca f872 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  320610:	2388      	movs	r3, #136
  320612:	005b      	lsls	r3, r3, #1
  320614:	58eb      	ldr	r3, [r5, r3]
  320616:	900f      	str	r0, [sp, #60]
  320618:	930c      	str	r3, [sp, #48]
  32061a:	2b00      	cmp	r3, #0
  32061c:	d100      	bne.n	320620 <_ZN7DayTime10UpdateInfoEv+0x308>
  32061e:	e2e2      	b.n	320be6 <_ZN7DayTime10UpdateInfoEv+0x8ce>
  320620:	686b      	ldr	r3, [r5, #4]
  320622:	2b03      	cmp	r3, #3
  320624:	d100      	bne.n	320628 <_ZN7DayTime10UpdateInfoEv+0x310>
  320626:	e2a8      	b.n	320b7a <_ZN7DayTime10UpdateInfoEv+0x862>
  320628:	497c      	ldr	r1, [pc, #496]	(32081c <_ZN7DayTime10UpdateInfoEv+0x504>)
  32062a:	1861      	adds	r1, r4, r1
  32062c:	464a      	mov	r2, r9
  32062e:	58a7      	ldr	r7, [r4, r2]
  320630:	6838      	ldr	r0, [r7, #0]
  320632:	f0ca f85f 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  320636:	4681      	mov	r9, r0
  320638:	2800      	cmp	r0, #0
  32063a:	d100      	bne.n	32063e <_ZN7DayTime10UpdateInfoEv+0x326>
  32063c:	e2cc      	b.n	320bd8 <_ZN7DayTime10UpdateInfoEv+0x8c0>
  32063e:	9f0c      	ldr	r7, [sp, #48]
  320640:	2398      	movs	r3, #152
  320642:	005b      	lsls	r3, r3, #1
  320644:	58fb      	ldr	r3, [r7, r3]
  320646:	469a      	mov	sl, r3
  320648:	2b00      	cmp	r3, #0
  32064a:	d003      	beq.n	320654 <_ZN7DayTime10UpdateInfoEv+0x33c>
  32064c:	681b      	ldr	r3, [r3, #0]
  32064e:	4650      	mov	r0, sl
  320650:	3301      	adds	r3, #1
  320652:	6003      	str	r3, [r0, #0]
  320654:	2398      	movs	r3, #152
  320656:	005b      	lsls	r3, r3, #1
  320658:	4649      	mov	r1, r9
  32065a:	58cb      	ldr	r3, [r1, r3]
  32065c:	4698      	mov	r8, r3
  32065e:	2b00      	cmp	r3, #0
  320660:	d003      	beq.n	32066a <_ZN7DayTime10UpdateInfoEv+0x352>
  320662:	681b      	ldr	r3, [r3, #0]
  320664:	4642      	mov	r2, r8
  320666:	3301      	adds	r3, #1
  320668:	6013      	str	r3, [r2, #0]
  32066a:	9f0d      	ldr	r7, [sp, #52]
  32066c:	2398      	movs	r3, #152
  32066e:	005b      	lsls	r3, r3, #1
  320670:	58fb      	ldr	r3, [r7, r3]
  320672:	9305      	str	r3, [sp, #20]
  320674:	2b00      	cmp	r3, #0
  320676:	d003      	beq.n	320680 <_ZN7DayTime10UpdateInfoEv+0x368>
  320678:	681b      	ldr	r3, [r3, #0]
  32067a:	9805      	ldr	r0, [sp, #20]
  32067c:	3301      	adds	r3, #1
  32067e:	6003      	str	r3, [r0, #0]
  320680:	4649      	mov	r1, r9
  320682:	680b      	ldr	r3, [r1, #0]
  320684:	4648      	mov	r0, r9
  320686:	6b9b      	ldr	r3, [r3, #56]
  320688:	4798      	blx	r3
  32068a:	2314      	movs	r3, #20
  32068c:	469c      	mov	ip, r3
  32068e:	466a      	mov	r2, sp
  320690:	32b8      	adds	r2, #184
  320692:	44d4      	add	ip, sl
  320694:	9206      	str	r2, [sp, #24]
  320696:	4667      	mov	r7, ip
  320698:	cf0b      	ldmia	r7!, {r0, r1, r3}
  32069a:	c20b      	stmia	r2!, {r0, r1, r3}
  32069c:	683b      	ldr	r3, [r7, #0]
  32069e:	4647      	mov	r7, r8
  3206a0:	6013      	str	r3, [r2, #0]
  3206a2:	697b      	ldr	r3, [r7, #20]
  3206a4:	6a3a      	ldr	r2, [r7, #32]
  3206a6:	69f9      	ldr	r1, [r7, #28]
  3206a8:	69b8      	ldr	r0, [r7, #24]
  3206aa:	9308      	str	r3, [sp, #32]
  3206ac:	2344      	movs	r3, #68
  3206ae:	5ceb      	ldrb	r3, [r5, r3]
  3206b0:	2b00      	cmp	r3, #0
  3206b2:	d100      	bne.n	3206b6 <_ZN7DayTime10UpdateInfoEv+0x39e>
  3206b4:	e1d4      	b.n	320a60 <_ZN7DayTime10UpdateInfoEv+0x748>
  3206b6:	1c28      	adds	r0, r5, #0
  3206b8:	1c29      	adds	r1, r5, #0
  3206ba:	3058      	adds	r0, #88
  3206bc:	3148      	adds	r1, #72
  3206be:	2210      	movs	r2, #16
  3206c0:	f75e eaf4 	blx	27ecac <_stack+0x1fecac>
  3206c4:	6daf      	ldr	r7, [r5, #88]
  3206c6:	9708      	str	r7, [sp, #32]
  3206c8:	2368      	movs	r3, #104
  3206ca:	5ceb      	ldrb	r3, [r5, r3]
  3206cc:	2b00      	cmp	r3, #0
  3206ce:	d00f      	beq.n	3206f0 <_ZN7DayTime10UpdateInfoEv+0x3d8>
  3206d0:	9808      	ldr	r0, [sp, #32]
  3206d2:	1c01      	adds	r1, r0, #0
  3206d4:	f75e ec82 	blx	27efdc <_stack+0x1fefdc>
  3206d8:	6de9      	ldr	r1, [r5, #92]
  3206da:	9008      	str	r0, [sp, #32]
  3206dc:	65a8      	str	r0, [r5, #88]
  3206de:	1c08      	adds	r0, r1, #0
  3206e0:	f75e ec7c 	blx	27efdc <_stack+0x1fefdc>
  3206e4:	6e29      	ldr	r1, [r5, #96]
  3206e6:	65e8      	str	r0, [r5, #92]
  3206e8:	1c08      	adds	r0, r1, #0
  3206ea:	f75e ec78 	blx	27efdc <_stack+0x1fefdc>
  3206ee:	6628      	str	r0, [r5, #96]
  3206f0:	2369      	movs	r3, #105
  3206f2:	5ceb      	ldrb	r3, [r5, r3]
  3206f4:	2b00      	cmp	r3, #0
  3206f6:	d000      	beq.n	3206fa <_ZN7DayTime10UpdateInfoEv+0x3e2>
  3206f8:	e1e7      	b.n	320aca <_ZN7DayTime10UpdateInfoEv+0x7b2>
  3206fa:	6e2f      	ldr	r7, [r5, #96]
  3206fc:	6de8      	ldr	r0, [r5, #92]
  3206fe:	970e      	str	r7, [sp, #56]
  320700:	9011      	str	r0, [sp, #68]
  320702:	4f47      	ldr	r7, [pc, #284]	(320820 <_ZN7DayTime10UpdateInfoEv+0x508>)
  320704:	4b47      	ldr	r3, [pc, #284]	(320824 <_ZN7DayTime10UpdateInfoEv+0x50c>)
  320706:	59e2      	ldr	r2, [r4, r7]
  320708:	58e3      	ldr	r3, [r4, r3]
  32070a:	9710      	str	r7, [sp, #64]
  32070c:	6810      	ldr	r0, [r2, #0]
  32070e:	6819      	ldr	r1, [r3, #0]
  320710:	f75e ed3c 	blx	27f18c <_stack+0x1ff18c>
  320714:	6e6b      	ldr	r3, [r5, #100]
  320716:	1c07      	adds	r7, r0, #0
  320718:	9805      	ldr	r0, [sp, #20]
  32071a:	6203      	str	r3, [r0, #32]
  32071c:	990e      	ldr	r1, [sp, #56]
  32071e:	1c38      	adds	r0, r7, #0
  320720:	f75e ed34 	blx	27f18c <_stack+0x1ff18c>
  320724:	9905      	ldr	r1, [sp, #20]
  320726:	61c8      	str	r0, [r1, #28]
  320728:	9811      	ldr	r0, [sp, #68]
  32072a:	1c39      	adds	r1, r7, #0
  32072c:	f75e ed2e 	blx	27f18c <_stack+0x1ff18c>
  320730:	9a05      	ldr	r2, [sp, #20]
  320732:	6190      	str	r0, [r2, #24]
  320734:	9908      	ldr	r1, [sp, #32]
  320736:	1c38      	adds	r0, r7, #0
  320738:	f75e ed28 	blx	27f18c <_stack+0x1ff18c>
  32073c:	9b05      	ldr	r3, [sp, #20]
  32073e:	2202      	movs	r2, #2
  320740:	6158      	str	r0, [r3, #20]
  320742:	9f05      	ldr	r7, [sp, #20]
  320744:	2358      	movs	r3, #88
  320746:	4648      	mov	r0, r9
  320748:	52fa      	strh	r2, [r7, r3]
  32074a:	f0c8 ff91 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  32074e:	1c01      	adds	r1, r0, #0
  320750:	4668      	mov	r0, sp
  320752:	30c8      	adds	r0, #200
  320754:	af13      	add	r7, sp, #76
  320756:	900b      	str	r0, [sp, #44]
  320758:	f0c8 ff22 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  32075c:	980b      	ldr	r0, [sp, #44]
  32075e:	f76f fb8b 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  320762:	2100      	movs	r1, #0
  320764:	2240      	movs	r2, #64
  320766:	1c38      	adds	r0, r7, #0
  320768:	f75e e8f6 	blx	27e958 <_stack+0x1fe958>
  32076c:	2100      	movs	r1, #0
  32076e:	2240      	movs	r2, #64
  320770:	1c38      	adds	r0, r7, #0
  320772:	f75e e8f2 	blx	27e958 <_stack+0x1fe958>
  320776:	2200      	movs	r2, #0
  320778:	2340      	movs	r3, #64
  32077a:	54fa      	strb	r2, [r7, r3]
  32077c:	9b32      	ldr	r3, [sp, #200]
  32077e:	9a0b      	ldr	r2, [sp, #44]
  320780:	980d      	ldr	r0, [sp, #52]
  320782:	623b      	str	r3, [r7, #32]
  320784:	6853      	ldr	r3, [r2, #4]
  320786:	21fe      	movs	r1, #254
  320788:	0589      	lsls	r1, r1, #22
  32078a:	627b      	str	r3, [r7, #36]
  32078c:	6893      	ldr	r3, [r2, #8]
  32078e:	9113      	str	r1, [sp, #76]
  320790:	6179      	str	r1, [r7, #20]
  320792:	63f9      	str	r1, [r7, #60]
  320794:	62bb      	str	r3, [r7, #40]
  320796:	6803      	ldr	r3, [r0, #0]
  320798:	1c39      	adds	r1, r7, #0
  32079a:	6bdb      	ldr	r3, [r3, #60]
  32079c:	4798      	blx	r3
  32079e:	2330      	movs	r3, #48
  3207a0:	5ceb      	ldrb	r3, [r5, r3]
  3207a2:	2b00      	cmp	r3, #0
  3207a4:	d100      	bne.n	3207a8 <_ZN7DayTime10UpdateInfoEv+0x490>
  3207a6:	e165      	b.n	320a74 <_ZN7DayTime10UpdateInfoEv+0x75c>
  3207a8:	6c29      	ldr	r1, [r5, #64]
  3207aa:	6bea      	ldr	r2, [r5, #60]
  3207ac:	6bab      	ldr	r3, [r5, #56]
  3207ae:	6b6f      	ldr	r7, [r5, #52]
  3207b0:	910e      	str	r1, [sp, #56]
  3207b2:	920d      	str	r2, [sp, #52]
  3207b4:	930b      	str	r3, [sp, #44]
  3207b6:	9708      	str	r7, [sp, #32]
  3207b8:	9810      	ldr	r0, [sp, #64]
  3207ba:	4b1b      	ldr	r3, [pc, #108]	(320828 <_ZN7DayTime10UpdateInfoEv+0x510>)
  3207bc:	5822      	ldr	r2, [r4, r0]
  3207be:	58e3      	ldr	r3, [r4, r3]
  3207c0:	6810      	ldr	r0, [r2, #0]
  3207c2:	6819      	ldr	r1, [r3, #0]
  3207c4:	f75e ece2 	blx	27f18c <_stack+0x1ff18c>
  3207c8:	9a0e      	ldr	r2, [sp, #56]
  3207ca:	9905      	ldr	r1, [sp, #20]
  3207cc:	1c07      	adds	r7, r0, #0
  3207ce:	610a      	str	r2, [r1, #16]
  3207d0:	990d      	ldr	r1, [sp, #52]
  3207d2:	f75e ecdc 	blx	27f18c <_stack+0x1ff18c>
  3207d6:	9b05      	ldr	r3, [sp, #20]
  3207d8:	60d8      	str	r0, [r3, #12]
  3207da:	990b      	ldr	r1, [sp, #44]
  3207dc:	1c38      	adds	r0, r7, #0
  3207de:	f75e ecd6 	blx	27f18c <_stack+0x1ff18c>
  3207e2:	9905      	ldr	r1, [sp, #20]
  3207e4:	e022      	b.n	32082c <_ZN7DayTime10UpdateInfoEv+0x514>
  3207e6:	46c0      	nop			(mov r8, r8)
  3207e8:	00002284 	.word	0x00002284
  3207ec:	00000ba4 	.word	0x00000ba4
  3207f0:	00001c44 	.word	0x00001c44
  3207f4:	000034a4 	.word	0x000034a4
  3207f8:	00001354 	.word	0x00001354
  3207fc:	3f2aaaab 	.word	0x3f2aaaab
  320800:	000179bc 	.word	0x000179bc
  320804:	00000b2c 	.word	0x00000b2c
  320808:	00001e2c 	.word	0x00001e2c
  32080c:	00000bfc 	.word	0x00000bfc
  320810:	000033cc 	.word	0x000033cc
  320814:	0000068c 	.word	0x0000068c
  320818:	fff49c90 	.word	0xfff49c90
  32081c:	fff49cbc 	.word	0xfff49cbc
  320820:	00001618 	.word	0x00001618
  320824:	000029e0 	.word	0x000029e0
  320828:	000008cc 	.word	0x000008cc
  32082c:	6088      	str	r0, [r1, #8]
  32082e:	9808      	ldr	r0, [sp, #32]
  320830:	1c39      	adds	r1, r7, #0
  320832:	f75e ecac 	blx	27f18c <_stack+0x1ff18c>
  320836:	9a05      	ldr	r2, [sp, #20]
  320838:	2100      	movs	r1, #0
  32083a:	6050      	str	r0, [r2, #4]
  32083c:	9f0c      	ldr	r7, [sp, #48]
  32083e:	683b      	ldr	r3, [r7, #0]
  320840:	1c38      	adds	r0, r7, #0
  320842:	6c9b      	ldr	r3, [r3, #72]
  320844:	4798      	blx	r3
  320846:	980f      	ldr	r0, [sp, #60]
  320848:	2100      	movs	r1, #0
  32084a:	6803      	ldr	r3, [r0, #0]
  32084c:	6c9b      	ldr	r3, [r3, #72]
  32084e:	4798      	blx	r3
  320850:	4649      	mov	r1, r9
  320852:	680b      	ldr	r3, [r1, #0]
  320854:	4648      	mov	r0, r9
  320856:	2100      	movs	r1, #0
  320858:	6c9b      	ldr	r3, [r3, #72]
  32085a:	4798      	blx	r3
  32085c:	9a05      	ldr	r2, [sp, #20]
  32085e:	6813      	ldr	r3, [r2, #0]
  320860:	3b01      	subs	r3, #1
  320862:	6013      	str	r3, [r2, #0]
  320864:	2b00      	cmp	r3, #0
  320866:	d10a      	bne.n	32087e <_ZN7DayTime10UpdateInfoEv+0x566>
  320868:	2354      	movs	r3, #84
  32086a:	5cd3      	ldrb	r3, [r2, r3]
  32086c:	2b00      	cmp	r3, #0
  32086e:	d100      	bne.n	320872 <_ZN7DayTime10UpdateInfoEv+0x55a>
  320870:	e171      	b.n	320b56 <_ZN7DayTime10UpdateInfoEv+0x83e>
  320872:	9f05      	ldr	r7, [sp, #20]
  320874:	2300      	movs	r3, #0
  320876:	653b      	str	r3, [r7, #80]
  320878:	9805      	ldr	r0, [sp, #20]
  32087a:	f760 fdd3 	bl	281424 <_ZdlPv>
  32087e:	4640      	mov	r0, r8
  320880:	6803      	ldr	r3, [r0, #0]
  320882:	3b01      	subs	r3, #1
  320884:	6003      	str	r3, [r0, #0]
  320886:	2b00      	cmp	r3, #0
  320888:	d10a      	bne.n	3208a0 <_ZN7DayTime10UpdateInfoEv+0x588>
  32088a:	2354      	movs	r3, #84
  32088c:	5cc3      	ldrb	r3, [r0, r3]
  32088e:	2b00      	cmp	r3, #0
  320890:	d100      	bne.n	320894 <_ZN7DayTime10UpdateInfoEv+0x57c>
  320892:	e159      	b.n	320b48 <_ZN7DayTime10UpdateInfoEv+0x830>
  320894:	2300      	movs	r3, #0
  320896:	4641      	mov	r1, r8
  320898:	650b      	str	r3, [r1, #80]
  32089a:	4640      	mov	r0, r8
  32089c:	f760 fdc2 	bl	281424 <_ZdlPv>
  3208a0:	4652      	mov	r2, sl
  3208a2:	6813      	ldr	r3, [r2, #0]
  3208a4:	3b01      	subs	r3, #1
  3208a6:	6013      	str	r3, [r2, #0]
  3208a8:	2b00      	cmp	r3, #0
  3208aa:	d10a      	bne.n	3208c2 <_ZN7DayTime10UpdateInfoEv+0x5aa>
  3208ac:	2354      	movs	r3, #84
  3208ae:	5cd3      	ldrb	r3, [r2, r3]
  3208b0:	2b00      	cmp	r3, #0
  3208b2:	d100      	bne.n	3208b6 <_ZN7DayTime10UpdateInfoEv+0x59e>
  3208b4:	e141      	b.n	320b3a <_ZN7DayTime10UpdateInfoEv+0x822>
  3208b6:	2300      	movs	r3, #0
  3208b8:	4657      	mov	r7, sl
  3208ba:	653b      	str	r3, [r7, #80]
  3208bc:	4650      	mov	r0, sl
  3208be:	f760 fdb1 	bl	281424 <_ZdlPv>
  3208c2:	4bcf      	ldr	r3, [pc, #828]	(320c00 <_ZN7DayTime10UpdateInfoEv+0x8e8>)
  3208c4:	48cf      	ldr	r0, [pc, #828]	(320c04 <_ZN7DayTime10UpdateInfoEv+0x8ec>)
  3208c6:	58e7      	ldr	r7, [r4, r3]
  3208c8:	2398      	movs	r3, #152
  3208ca:	005b      	lsls	r3, r3, #1
  3208cc:	683a      	ldr	r2, [r7, #0]
  3208ce:	4680      	mov	r8, r0
  3208d0:	58d1      	ldr	r1, [r2, r3]
  3208d2:	4bcd      	ldr	r3, [pc, #820]	(320c08 <_ZN7DayTime10UpdateInfoEv+0x8f0>)
  3208d4:	58e3      	ldr	r3, [r4, r3]
  3208d6:	681a      	ldr	r2, [r3, #0]
  3208d8:	5823      	ldr	r3, [r4, r0]
  3208da:	4658      	mov	r0, fp
  3208dc:	681b      	ldr	r3, [r3, #0]
  3208de:	f7ff fbd7 	bl	320090 <_Z15UpdateSkyEntityPN6glitch5scene13CSceneManagerEP11MyBillboardPNS0_10ISceneNodeEPNS0_19CBillboardSceneNodeE>
  3208e2:	683a      	ldr	r2, [r7, #0]
  3208e4:	2396      	movs	r3, #150
  3208e6:	005b      	lsls	r3, r3, #1
  3208e8:	58d1      	ldr	r1, [r2, r3]
  3208ea:	4bc8      	ldr	r3, [pc, #800]	(320c0c <_ZN7DayTime10UpdateInfoEv+0x8f4>)
  3208ec:	4658      	mov	r0, fp
  3208ee:	58e3      	ldr	r3, [r4, r3]
  3208f0:	681a      	ldr	r2, [r3, #0]
  3208f2:	4bc7      	ldr	r3, [pc, #796]	(320c10 <_ZN7DayTime10UpdateInfoEv+0x8f8>)
  3208f4:	58e7      	ldr	r7, [r4, r3]
  3208f6:	683b      	ldr	r3, [r7, #0]
  3208f8:	f7ff fbca 	bl	320090 <_Z15UpdateSkyEntityPN6glitch5scene13CSceneManagerEP11MyBillboardPNS0_10ISceneNodeEPNS0_19CBillboardSceneNodeE>
  3208fc:	683b      	ldr	r3, [r7, #0]
  3208fe:	2b00      	cmp	r3, #0
  320900:	d004      	beq.n	32090c <_ZN7DayTime10UpdateInfoEv+0x5f4>
  320902:	1d18      	adds	r0, r3, #4
  320904:	685b      	ldr	r3, [r3, #4]
  320906:	2100      	movs	r1, #0
  320908:	6c9b      	ldr	r3, [r3, #72]
  32090a:	4798      	blx	r3
  32090c:	4641      	mov	r1, r8
  32090e:	5863      	ldr	r3, [r4, r1]
  320910:	681b      	ldr	r3, [r3, #0]
  320912:	2b00      	cmp	r3, #0
  320914:	d004      	beq.n	320920 <_ZN7DayTime10UpdateInfoEv+0x608>
  320916:	1d18      	adds	r0, r3, #4
  320918:	685b      	ldr	r3, [r3, #4]
  32091a:	2100      	movs	r1, #0
  32091c:	6c9b      	ldr	r3, [r3, #72]
  32091e:	4798      	blx	r3
  320920:	9a0a      	ldr	r2, [sp, #40]
  320922:	58a3      	ldr	r3, [r4, r2]
  320924:	781b      	ldrb	r3, [r3, #0]
  320926:	2b00      	cmp	r3, #0
  320928:	d01b      	beq.n	320962 <_ZN7DayTime10UpdateInfoEv+0x64a>
  32092a:	9b09      	ldr	r3, [sp, #36]
  32092c:	2b00      	cmp	r3, #0
  32092e:	d018      	beq.n	320962 <_ZN7DayTime10UpdateInfoEv+0x64a>
  320930:	68f3      	ldr	r3, [r6, #12]
  320932:	9809      	ldr	r0, [sp, #36]
  320934:	9924      	ldr	r1, [sp, #144]
  320936:	9300      	str	r3, [sp, #0]
  320938:	6933      	ldr	r3, [r6, #16]
  32093a:	9301      	str	r3, [sp, #4]
  32093c:	68b3      	ldr	r3, [r6, #8]
  32093e:	6872      	ldr	r2, [r6, #4]
  320940:	f7bd fcc8 	bl	2de2d4 <_ZN21CustomSkyBoxSceneNode11setSkyColorEN6glitch5video6SColorES2_S2_S2_S2_>
  320944:	686b      	ldr	r3, [r5, #4]
  320946:	2b03      	cmp	r3, #3
  320948:	d000      	beq.n	32094c <_ZN7DayTime10UpdateInfoEv+0x634>
  32094a:	e07f      	b.n	320a4c <_ZN7DayTime10UpdateInfoEv+0x734>
  32094c:	2301      	movs	r3, #1
  32094e:	aa37      	add	r2, sp, #220
  320950:	425b      	negs	r3, r3
  320952:	7013      	strb	r3, [r2, #0]
  320954:	7053      	strb	r3, [r2, #1]
  320956:	7093      	strb	r3, [r2, #2]
  320958:	70d3      	strb	r3, [r2, #3]
  32095a:	9809      	ldr	r0, [sp, #36]
  32095c:	9937      	ldr	r1, [sp, #220]
  32095e:	f7bd ffc7 	bl	2de8f0 <_ZN21CustomSkyBoxSceneNode12setCityColorEN6glitch5video6SColorE>
  320962:	b039      	add	sp, #228
  320964:	bc3c      	pop	{r2, r3, r4, r5}
  320966:	4690      	mov	r8, r2
  320968:	4699      	mov	r9, r3
  32096a:	46a2      	mov	sl, r4
  32096c:	46ab      	mov	fp, r5
  32096e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  320970:	1c30      	adds	r0, r6, #0
  320972:	2100      	movs	r1, #0
  320974:	f75e e934 	blx	27ebe0 <_stack+0x1febe0>
  320978:	2800      	cmp	r0, #0
  32097a:	d054      	beq.n	320a26 <_ZN7DayTime10UpdateInfoEv+0x70e>
  32097c:	2000      	movs	r0, #0
  32097e:	4680      	mov	r8, r0
  320980:	21e8      	movs	r1, #232
  320982:	2270      	movs	r2, #112
  320984:	1949      	adds	r1, r1, r5
  320986:	1952      	adds	r2, r2, r5
  320988:	4689      	mov	r9, r1
  32098a:	ae24      	add	r6, sp, #144
  32098c:	4693      	mov	fp, r2
  32098e:	4640      	mov	r0, r8
  320990:	4641      	mov	r1, r8
  320992:	f75e eb24 	blx	27efdc <_stack+0x1fefdc>
  320996:	4649      	mov	r1, r9
  320998:	1c03      	adds	r3, r0, #0
  32099a:	465a      	mov	r2, fp
  32099c:	1c30      	adds	r0, r6, #0
  32099e:	f7fd fcdf 	bl	31e360 <_Z9lerpColorRN7DayTime9SkyColorsERKS0_S3_f>
  3209a2:	e561      	b.n	320468 <_ZN7DayTime10UpdateInfoEv+0x150>
  3209a4:	4283      	cmp	r3, r0
  3209a6:	d100      	bne.n	3209aa <_ZN7DayTime10UpdateInfoEv+0x692>
  3209a8:	e0c2      	b.n	320b30 <_ZN7DayTime10UpdateInfoEv+0x818>
  3209aa:	9807      	ldr	r0, [sp, #28]
  3209ac:	4462      	add	r2, ip
  3209ae:	17d3      	asrs	r3, r2, #31
  3209b0:	4283      	cmp	r3, r0
  3209b2:	dc06      	bgt.n	3209c2 <_ZN7DayTime10UpdateInfoEv+0x6aa>
  3209b4:	4283      	cmp	r3, r0
  3209b6:	d000      	beq.n	3209ba <_ZN7DayTime10UpdateInfoEv+0x6a2>
  3209b8:	e54b      	b.n	320452 <_ZN7DayTime10UpdateInfoEv+0x13a>
  3209ba:	9b06      	ldr	r3, [sp, #24]
  3209bc:	429a      	cmp	r2, r3
  3209be:	d800      	bhi.n	3209c2 <_ZN7DayTime10UpdateInfoEv+0x6aa>
  3209c0:	e547      	b.n	320452 <_ZN7DayTime10UpdateInfoEv+0x13a>
  3209c2:	2302      	movs	r3, #2
  3209c4:	606b      	str	r3, [r5, #4]
  3209c6:	5863      	ldr	r3, [r4, r1]
  3209c8:	6819      	ldr	r1, [r3, #0]
  3209ca:	1c0a      	adds	r2, r1, #0
  3209cc:	17cb      	asrs	r3, r1, #31
  3209ce:	9806      	ldr	r0, [sp, #24]
  3209d0:	9907      	ldr	r1, [sp, #28]
  3209d2:	1a80      	subs	r0, r0, r2
  3209d4:	4199      	sbcs	r1, r3
  3209d6:	f75e eb0e 	blx	27eff4 <_stack+0x1feff4>
  3209da:	59a3      	ldr	r3, [r4, r6]
  3209dc:	4680      	mov	r8, r0
  3209de:	6818      	ldr	r0, [r3, #0]
  3209e0:	f75e e9d6 	blx	27ed90 <_stack+0x1fed90>
  3209e4:	1c01      	adds	r1, r0, #0
  3209e6:	4640      	mov	r0, r8
  3209e8:	f75e eb64 	blx	27f0b4 <_stack+0x1ff0b4>
  3209ec:	21fe      	movs	r1, #254
  3209ee:	0589      	lsls	r1, r1, #22
  3209f0:	1c06      	adds	r6, r0, #0
  3209f2:	f75d ef22 	blx	27e838 <_stack+0x1fe838>
  3209f6:	2800      	cmp	r0, #0
  3209f8:	d07c      	beq.n	320af4 <_ZN7DayTime10UpdateInfoEv+0x7dc>
  3209fa:	20fe      	movs	r0, #254
  3209fc:	2100      	movs	r1, #0
  3209fe:	0580      	lsls	r0, r0, #22
  320a00:	4688      	mov	r8, r1
  320a02:	21fc      	movs	r1, #252
  320a04:	0589      	lsls	r1, r1, #22
  320a06:	f75d ef4e 	blx	27e8a4 <_stack+0x1fe8a4>
  320a0a:	22c0      	movs	r2, #192
  320a0c:	23e8      	movs	r3, #232
  320a0e:	1952      	adds	r2, r2, r5
  320a10:	195b      	adds	r3, r3, r5
  320a12:	1c01      	adds	r1, r0, #0
  320a14:	ae24      	add	r6, sp, #144
  320a16:	4691      	mov	r9, r2
  320a18:	469b      	mov	fp, r3
  320a1a:	e7ba      	b.n	320992 <_ZN7DayTime10UpdateInfoEv+0x67a>
  320a1c:	9a06      	ldr	r2, [sp, #24]
  320a1e:	4293      	cmp	r3, r2
  320a20:	d900      	bls.n	320a24 <_ZN7DayTime10UpdateInfoEv+0x70c>
  320a22:	e4d7      	b.n	3203d4 <_ZN7DayTime10UpdateInfoEv+0xbc>
  320a24:	e49d      	b.n	320362 <_ZN7DayTime10UpdateInfoEv+0x4a>
  320a26:	21fc      	movs	r1, #252
  320a28:	1c30      	adds	r0, r6, #0
  320a2a:	0589      	lsls	r1, r1, #22
  320a2c:	f75e e8d8 	blx	27ebe0 <_stack+0x1febe0>
  320a30:	46b0      	mov	r8, r6
  320a32:	2800      	cmp	r0, #0
  320a34:	d1a4      	bne.n	320980 <_ZN7DayTime10UpdateInfoEv+0x668>
  320a36:	46b0      	mov	r8, r6
  320a38:	e4ba      	b.n	3203b0 <_ZN7DayTime10UpdateInfoEv+0x98>
  320a3a:	9a06      	ldr	r2, [sp, #24]
  320a3c:	4293      	cmp	r3, r2
  320a3e:	d800      	bhi.n	320a42 <_ZN7DayTime10UpdateInfoEv+0x72a>
  320a40:	e4c8      	b.n	3203d4 <_ZN7DayTime10UpdateInfoEv+0xbc>
  320a42:	e493      	b.n	32036c <_ZN7DayTime10UpdateInfoEv+0x54>
  320a44:	1c28      	adds	r0, r5, #0
  320a46:	f7ff f943 	bl	31fcd0 <_ZN7DayTime11stateChangeEv>
  320a4a:	e526      	b.n	32049a <_ZN7DayTime10UpdateInfoEv+0x182>
  320a4c:	9809      	ldr	r0, [sp, #36]
  320a4e:	6971      	ldr	r1, [r6, #20]
  320a50:	f7bd ff4e 	bl	2de8f0 <_ZN21CustomSkyBoxSceneNode12setCityColorEN6glitch5video6SColorE>
  320a54:	e785      	b.n	320962 <_ZN7DayTime10UpdateInfoEv+0x64a>
  320a56:	9b06      	ldr	r3, [sp, #24]
  320a58:	429a      	cmp	r2, r3
  320a5a:	d800      	bhi.n	320a5e <_ZN7DayTime10UpdateInfoEv+0x746>
  320a5c:	e4c7      	b.n	3203ee <_ZN7DayTime10UpdateInfoEv+0xd6>
  320a5e:	e4ec      	b.n	32043a <_ZN7DayTime10UpdateInfoEv+0x122>
  320a60:	9b08      	ldr	r3, [sp, #32]
  320a62:	656a      	str	r2, [r5, #84]
  320a64:	6529      	str	r1, [r5, #80]
  320a66:	64e8      	str	r0, [r5, #76]
  320a68:	64ab      	str	r3, [r5, #72]
  320a6a:	666a      	str	r2, [r5, #100]
  320a6c:	6629      	str	r1, [r5, #96]
  320a6e:	65e8      	str	r0, [r5, #92]
  320a70:	65ab      	str	r3, [r5, #88]
  320a72:	e629      	b.n	3206c8 <_ZN7DayTime10UpdateInfoEv+0x3b0>
  320a74:	238a      	movs	r3, #138
  320a76:	005b      	lsls	r3, r3, #1
  320a78:	58e8      	ldr	r0, [r5, r3]
  320a7a:	23fe      	movs	r3, #254
  320a7c:	059b      	lsls	r3, r3, #22
  320a7e:	2800      	cmp	r0, #0
  320a80:	dd09      	ble.n	320a96 <_ZN7DayTime10UpdateInfoEv+0x77e>
  320a82:	f75e e986 	blx	27ed90 <_stack+0x1fed90>
  320a86:	4963      	ldr	r1, [pc, #396]	(320c14 <_ZN7DayTime10UpdateInfoEv+0x8fc>)
  320a88:	f75e eb14 	blx	27f0b4 <_stack+0x1ff0b4>
  320a8c:	21fe      	movs	r1, #254
  320a8e:	0589      	lsls	r1, r1, #22
  320a90:	f75e eaa4 	blx	27efdc <_stack+0x1fefdc>
  320a94:	1c03      	adds	r3, r0, #0
  320a96:	208c      	movs	r0, #140
  320a98:	0040      	lsls	r0, r0, #1
  320a9a:	1829      	adds	r1, r5, r0
  320a9c:	9806      	ldr	r0, [sp, #24]
  320a9e:	1c02      	adds	r2, r0, #0
  320aa0:	f7fd fbb6 	bl	31e210 <_Z9lerpColorRN6glitch5video7SColorfERKS1_S4_f>
  320aa4:	9a06      	ldr	r2, [sp, #24]
  320aa6:	2134      	movs	r1, #52
  320aa8:	1949      	adds	r1, r1, r5
  320aaa:	ca89      	ldmia	r2!, {r0, r3, r7}
  320aac:	c189      	stmia	r1!, {r0, r3, r7}
  320aae:	6812      	ldr	r2, [r2, #0]
  320ab0:	600a      	str	r2, [r1, #0]
  320ab2:	9906      	ldr	r1, [sp, #24]
  320ab4:	9a06      	ldr	r2, [sp, #24]
  320ab6:	9b06      	ldr	r3, [sp, #24]
  320ab8:	68c9      	ldr	r1, [r1, #12]
  320aba:	6892      	ldr	r2, [r2, #8]
  320abc:	685b      	ldr	r3, [r3, #4]
  320abe:	9f2e      	ldr	r7, [sp, #184]
  320ac0:	910e      	str	r1, [sp, #56]
  320ac2:	920d      	str	r2, [sp, #52]
  320ac4:	930b      	str	r3, [sp, #44]
  320ac6:	9708      	str	r7, [sp, #32]
  320ac8:	e676      	b.n	3207b8 <_ZN7DayTime10UpdateInfoEv+0x4a0>
  320aca:	9808      	ldr	r0, [sp, #32]
  320acc:	992e      	ldr	r1, [sp, #184]
  320ace:	f75d eeea 	blx	27e8a4 <_stack+0x1fe8a4>
  320ad2:	9a06      	ldr	r2, [sp, #24]
  320ad4:	9008      	str	r0, [sp, #32]
  320ad6:	65a8      	str	r0, [r5, #88]
  320ad8:	6851      	ldr	r1, [r2, #4]
  320ada:	6de8      	ldr	r0, [r5, #92]
  320adc:	f75d eee2 	blx	27e8a4 <_stack+0x1fe8a4>
  320ae0:	9b06      	ldr	r3, [sp, #24]
  320ae2:	9011      	str	r0, [sp, #68]
  320ae4:	65e8      	str	r0, [r5, #92]
  320ae6:	6899      	ldr	r1, [r3, #8]
  320ae8:	6e28      	ldr	r0, [r5, #96]
  320aea:	f75d eedc 	blx	27e8a4 <_stack+0x1fe8a4>
  320aee:	900e      	str	r0, [sp, #56]
  320af0:	6628      	str	r0, [r5, #96]
  320af2:	e606      	b.n	320702 <_ZN7DayTime10UpdateInfoEv+0x3ea>
  320af4:	1c30      	adds	r0, r6, #0
  320af6:	2100      	movs	r1, #0
  320af8:	f75e e872 	blx	27ebe0 <_stack+0x1febe0>
  320afc:	2800      	cmp	r0, #0
  320afe:	d137      	bne.n	320b70 <_ZN7DayTime10UpdateInfoEv+0x858>
  320b00:	20fe      	movs	r0, #254
  320b02:	1c31      	adds	r1, r6, #0
  320b04:	0580      	lsls	r0, r0, #22
  320b06:	f75d eece 	blx	27e8a4 <_stack+0x1fe8a4>
  320b0a:	21fc      	movs	r1, #252
  320b0c:	0589      	lsls	r1, r1, #22
  320b0e:	4680      	mov	r8, r0
  320b10:	1c30      	adds	r0, r6, #0
  320b12:	f75e e866 	blx	27ebe0 <_stack+0x1febe0>
  320b16:	1c31      	adds	r1, r6, #0
  320b18:	2800      	cmp	r0, #0
  320b1a:	d100      	bne.n	320b1e <_ZN7DayTime10UpdateInfoEv+0x806>
  320b1c:	e088      	b.n	320c30 <_ZN7DayTime10UpdateInfoEv+0x918>
  320b1e:	2398      	movs	r3, #152
  320b20:	20c0      	movs	r0, #192
  320b22:	1940      	adds	r0, r0, r5
  320b24:	195b      	adds	r3, r3, r5
  320b26:	4683      	mov	fp, r0
  320b28:	ae24      	add	r6, sp, #144
  320b2a:	4699      	mov	r9, r3
  320b2c:	1c08      	adds	r0, r1, #0
  320b2e:	e730      	b.n	320992 <_ZN7DayTime10UpdateInfoEv+0x67a>
  320b30:	9b06      	ldr	r3, [sp, #24]
  320b32:	429a      	cmp	r2, r3
  320b34:	d800      	bhi.n	320b38 <_ZN7DayTime10UpdateInfoEv+0x820>
  320b36:	e738      	b.n	3209aa <_ZN7DayTime10UpdateInfoEv+0x692>
  320b38:	e48b      	b.n	320452 <_ZN7DayTime10UpdateInfoEv+0x13a>
  320b3a:	4b37      	ldr	r3, [pc, #220]	(320c18 <_ZN7DayTime10UpdateInfoEv+0x900>)
  320b3c:	6d12      	ldr	r2, [r2, #80]
  320b3e:	58e3      	ldr	r3, [r4, r3]
  320b40:	6819      	ldr	r1, [r3, #0]
  320b42:	6011      	str	r1, [r2, #0]
  320b44:	601a      	str	r2, [r3, #0]
  320b46:	e6b6      	b.n	3208b6 <_ZN7DayTime10UpdateInfoEv+0x59e>
  320b48:	4b33      	ldr	r3, [pc, #204]	(320c18 <_ZN7DayTime10UpdateInfoEv+0x900>)
  320b4a:	6d02      	ldr	r2, [r0, #80]
  320b4c:	58e3      	ldr	r3, [r4, r3]
  320b4e:	6819      	ldr	r1, [r3, #0]
  320b50:	6011      	str	r1, [r2, #0]
  320b52:	601a      	str	r2, [r3, #0]
  320b54:	e69e      	b.n	320894 <_ZN7DayTime10UpdateInfoEv+0x57c>
  320b56:	9b05      	ldr	r3, [sp, #20]
  320b58:	6d1a      	ldr	r2, [r3, #80]
  320b5a:	4b2f      	ldr	r3, [pc, #188]	(320c18 <_ZN7DayTime10UpdateInfoEv+0x900>)
  320b5c:	58e3      	ldr	r3, [r4, r3]
  320b5e:	6819      	ldr	r1, [r3, #0]
  320b60:	6011      	str	r1, [r2, #0]
  320b62:	601a      	str	r2, [r3, #0]
  320b64:	e685      	b.n	320872 <_ZN7DayTime10UpdateInfoEv+0x55a>
  320b66:	9b06      	ldr	r3, [sp, #24]
  320b68:	429a      	cmp	r2, r3
  320b6a:	d800      	bhi.n	320b6e <_ZN7DayTime10UpdateInfoEv+0x856>
  320b6c:	e465      	b.n	32043a <_ZN7DayTime10UpdateInfoEv+0x122>
  320b6e:	e443      	b.n	3203f8 <_ZN7DayTime10UpdateInfoEv+0xe0>
  320b70:	22fe      	movs	r2, #254
  320b72:	0592      	lsls	r2, r2, #22
  320b74:	2100      	movs	r1, #0
  320b76:	4690      	mov	r8, r2
  320b78:	e7d1      	b.n	320b1e <_ZN7DayTime10UpdateInfoEv+0x806>
  320b7a:	4928      	ldr	r1, [pc, #160]	(320c1c <_ZN7DayTime10UpdateInfoEv+0x904>)
  320b7c:	1861      	adds	r1, r4, r1
  320b7e:	e555      	b.n	32062c <_ZN7DayTime10UpdateInfoEv+0x314>
  320b80:	4b27      	ldr	r3, [pc, #156]	(320c20 <_ZN7DayTime10UpdateInfoEv+0x908>)
  320b82:	9907      	ldr	r1, [sp, #28]
  320b84:	58e3      	ldr	r3, [r4, r3]
  320b86:	681b      	ldr	r3, [r3, #0]
  320b88:	9302      	str	r3, [sp, #8]
  320b8a:	17db      	asrs	r3, r3, #31
  320b8c:	9303      	str	r3, [sp, #12]
  320b8e:	428b      	cmp	r3, r1
  320b90:	dc19      	bgt.n	320bc6 <_ZN7DayTime10UpdateInfoEv+0x8ae>
  320b92:	428b      	cmp	r3, r1
  320b94:	d013      	beq.n	320bbe <_ZN7DayTime10UpdateInfoEv+0x8a6>
  320b96:	9806      	ldr	r0, [sp, #24]
  320b98:	9907      	ldr	r1, [sp, #28]
  320b9a:	9a02      	ldr	r2, [sp, #8]
  320b9c:	9b03      	ldr	r3, [sp, #12]
  320b9e:	1a80      	subs	r0, r0, r2
  320ba0:	4199      	sbcs	r1, r3
  320ba2:	f75e ea28 	blx	27eff4 <_stack+0x1feff4>
  320ba6:	4b1f      	ldr	r3, [pc, #124]	(320c24 <_ZN7DayTime10UpdateInfoEv+0x90c>)
  320ba8:	4682      	mov	sl, r0
  320baa:	58e3      	ldr	r3, [r4, r3]
  320bac:	6818      	ldr	r0, [r3, #0]
  320bae:	f75e e8f0 	blx	27ed90 <_stack+0x1fed90>
  320bb2:	1c01      	adds	r1, r0, #0
  320bb4:	4650      	mov	r0, sl
  320bb6:	f75e ea7e 	blx	27f0b4 <_stack+0x1ff0b4>
  320bba:	4682      	mov	sl, r0
  320bbc:	e500      	b.n	3205c0 <_ZN7DayTime10UpdateInfoEv+0x2a8>
  320bbe:	9a02      	ldr	r2, [sp, #8]
  320bc0:	9b06      	ldr	r3, [sp, #24]
  320bc2:	429a      	cmp	r2, r3
  320bc4:	d9e7      	bls.n	320b96 <_ZN7DayTime10UpdateInfoEv+0x87e>
  320bc6:	9a06      	ldr	r2, [sp, #24]
  320bc8:	9b07      	ldr	r3, [sp, #28]
  320bca:	490c      	ldr	r1, [pc, #48]	(320bfc <_ZN7DayTime10UpdateInfoEv+0x8e4>)
  320bcc:	480a      	ldr	r0, [pc, #40]	(320bf8 <_ZN7DayTime10UpdateInfoEv+0x8e0>)
  320bce:	1880      	adds	r0, r0, r2
  320bd0:	4159      	adcs	r1, r3
  320bd2:	9006      	str	r0, [sp, #24]
  320bd4:	9107      	str	r1, [sp, #28]
  320bd6:	e7e0      	b.n	320b9a <_ZN7DayTime10UpdateInfoEv+0x882>
  320bd8:	4913      	ldr	r1, [pc, #76]	(320c28 <_ZN7DayTime10UpdateInfoEv+0x910>)
  320bda:	6838      	ldr	r0, [r7, #0]
  320bdc:	1861      	adds	r1, r4, r1
  320bde:	f0c9 fd89 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  320be2:	4681      	mov	r9, r0
  320be4:	e52b      	b.n	32063e <_ZN7DayTime10UpdateInfoEv+0x326>
  320be6:	4b11      	ldr	r3, [pc, #68]	(320c2c <_ZN7DayTime10UpdateInfoEv+0x914>)
  320be8:	6838      	ldr	r0, [r7, #0]
  320bea:	58e3      	ldr	r3, [r4, r3]
  320bec:	6819      	ldr	r1, [r3, #0]
  320bee:	f0c9 fd81 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  320bf2:	900c      	str	r0, [sp, #48]
  320bf4:	e514      	b.n	320620 <_ZN7DayTime10UpdateInfoEv+0x308>
  320bf6:	46c0      	nop			(mov r8, r8)
  320bf8:	05265c00 	.word	0x05265c00
  320bfc:	00000000 	.word	0x00000000
  320c00:	000004d4 	.word	0x000004d4
  320c04:	00000f58 	.word	0x00000f58
  320c08:	00000f4c 	.word	0x00000f4c
  320c0c:	00000be8 	.word	0x00000be8
  320c10:	000020f4 	.word	0x000020f4
  320c14:	c47a0000 	.word	0xc47a0000
  320c18:	00002c10 	.word	0x00002c10
  320c1c:	fff49cac 	.word	0xfff49cac
  320c20:	0000360c 	.word	0x0000360c
  320c24:	00001e14 	.word	0x00001e14
  320c28:	fff49cbc 	.word	0xfff49cbc
  320c2c:	00001d50 	.word	0x00001d50
  320c30:	1c30      	adds	r0, r6, #0
  320c32:	e6e6      	b.n	320a02 <_ZN7DayTime10UpdateInfoEv+0x6ea>
