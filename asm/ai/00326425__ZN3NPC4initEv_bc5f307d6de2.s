/* _ZN3NPC4initEv
 * NPC::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55332
 * Address: 0x00326425  Size: 0x14c
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55332
 * Status: analysis listing
 */

00326424 <_ZN3NPC4initEv>:
  326424:	b5f0      	push	{r4, r5, r6, r7, lr}
  326426:	4657      	mov	r7, sl
  326428:	464e      	mov	r6, r9
  32642a:	4645      	mov	r5, r8
  32642c:	b4e0      	push	{r5, r6, r7}
  32642e:	4a48      	ldr	r2, [pc, #288]	(326550 <_ZN3NPC4initEv+0x12c>)
  326430:	1c05      	adds	r5, r0, #0
  326432:	b088      	sub	sp, #32
  326434:	4690      	mov	r8, r2
  326436:	f7e9 ff57 	bl	3102e8 <_ZN9Character4initEv>
  32643a:	6928      	ldr	r0, [r5, #16]
  32643c:	44f8      	add	r8, pc
  32643e:	2800      	cmp	r0, #0
  326440:	d023      	beq.n	32648a <_ZN3NPC4initEv+0x66>
  326442:	2300      	movs	r3, #0
  326444:	ae05      	add	r6, sp, #20
  326446:	6073      	str	r3, [r6, #4]
  326448:	60b3      	str	r3, [r6, #8]
  32644a:	4942      	ldr	r1, [pc, #264]	(326554 <_ZN3NPC4initEv+0x130>)
  32644c:	1c32      	adds	r2, r6, #0
  32644e:	9305      	str	r3, [sp, #20]
  326450:	f0c4 fa9e 	bl	3ea990 <_ZN6glitch5scene10ISceneNode21getSceneNodesFromTypeENS0_17E_SCENE_NODE_TYPEERSt6vectorIPS1_NS_4core10SAllocatorIS4_LNS_6memory13E_MEMORY_HINTE0EEEE>
  326454:	9805      	ldr	r0, [sp, #20]
  326456:	6873      	ldr	r3, [r6, #4]
  326458:	1a1b      	subs	r3, r3, r0
  32645a:	109b      	asrs	r3, r3, #2
  32645c:	2b00      	cmp	r3, #0
  32645e:	d010      	beq.n	326482 <_ZN3NPC4initEv+0x5e>
  326460:	2300      	movs	r3, #0
  326462:	2400      	movs	r4, #0
  326464:	27d4      	movs	r7, #212
  326466:	009b      	lsls	r3, r3, #2
  326468:	5818      	ldr	r0, [r3, r0]
  32646a:	2196      	movs	r1, #150
  32646c:	3401      	adds	r4, #1
  32646e:	6803      	ldr	r3, [r0, #0]
  326470:	59db      	ldr	r3, [r3, r7]
  326472:	4798      	blx	r3
  326474:	6830      	ldr	r0, [r6, #0]
  326476:	6872      	ldr	r2, [r6, #4]
  326478:	1c23      	adds	r3, r4, #0
  32647a:	1a12      	subs	r2, r2, r0
  32647c:	1092      	asrs	r2, r2, #2
  32647e:	42a2      	cmp	r2, r4
  326480:	d8f1      	bhi.n	326466 <_ZN3NPC4initEv+0x42>
  326482:	2800      	cmp	r0, #0
  326484:	d001      	beq.n	32648a <_ZN3NPC4initEv+0x66>
  326486:	f75a ffe5 	bl	281454 <_Z10GlitchFreePv>
  32648a:	4b33      	ldr	r3, [pc, #204]	(326558 <_ZN3NPC4initEv+0x134>)
  32648c:	682a      	ldr	r2, [r5, #0]
  32648e:	1c28      	adds	r0, r5, #0
  326490:	58e9      	ldr	r1, [r5, r3]
  326492:	23f8      	movs	r3, #248
  326494:	58d3      	ldr	r3, [r2, r3]
  326496:	4798      	blx	r3
  326498:	88aa      	ldrh	r2, [r5, #4]
  32649a:	2381      	movs	r3, #129
  32649c:	421a      	tst	r2, r3
  32649e:	d002      	beq.n	3264a6 <_ZN3NPC4initEv+0x82>
  3264a0:	1c28      	adds	r0, r5, #0
  3264a2:	f7ea fd53 	bl	310f4c <_ZN9Character10initPhysicEv>
  3264a6:	692b      	ldr	r3, [r5, #16]
  3264a8:	2b00      	cmp	r3, #0
  3264aa:	d014      	beq.n	3264d6 <_ZN3NPC4initEv+0xb2>
  3264ac:	682b      	ldr	r3, [r5, #0]
  3264ae:	1c28      	adds	r0, r5, #0
  3264b0:	6fdb      	ldr	r3, [r3, #124]
  3264b2:	4798      	blx	r3
  3264b4:	2800      	cmp	r0, #0
  3264b6:	d00e      	beq.n	3264d6 <_ZN3NPC4initEv+0xb2>
  3264b8:	6928      	ldr	r0, [r5, #16]
  3264ba:	f0c3 f8d9 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  3264be:	1c04      	adds	r4, r0, #0
  3264c0:	f75b ffa2 	bl	282408 <_ZN11Application11GetInstanceEv>
  3264c4:	4b25      	ldr	r3, [pc, #148]	(32655c <_ZN3NPC4initEv+0x138>)
  3264c6:	58c3      	ldr	r3, [r0, r3]
  3264c8:	69db      	ldr	r3, [r3, #28]
  3264ca:	685b      	ldr	r3, [r3, #4]
  3264cc:	429c      	cmp	r4, r3
  3264ce:	d002      	beq.n	3264d6 <_ZN3NPC4initEv+0xb2>
  3264d0:	1c28      	adds	r0, r5, #0
  3264d2:	f7ee fea7 	bl	315224 <_ZN9Character15reparentToWorldEv>
  3264d6:	682b      	ldr	r3, [r5, #0]
  3264d8:	2206      	movs	r2, #6
  3264da:	2400      	movs	r4, #0
  3264dc:	4692      	mov	sl, r2
  3264de:	9200      	str	r2, [sp, #0]
  3264e0:	26c4      	movs	r6, #196
  3264e2:	227d      	movs	r2, #125
  3264e4:	4691      	mov	r9, r2
  3264e6:	9201      	str	r2, [sp, #4]
  3264e8:	9402      	str	r4, [sp, #8]
  3264ea:	0076      	lsls	r6, r6, #1
  3264ec:	22fe      	movs	r2, #254
  3264ee:	599f      	ldr	r7, [r3, r6]
  3264f0:	1c28      	adds	r0, r5, #0
  3264f2:	2153      	movs	r1, #83
  3264f4:	0592      	lsls	r2, r2, #22
  3264f6:	2300      	movs	r3, #0
  3264f8:	47b8      	blx	r7
  3264fa:	682b      	ldr	r3, [r5, #0]
  3264fc:	4652      	mov	r2, sl
  3264fe:	9200      	str	r2, [sp, #0]
  326500:	464a      	mov	r2, r9
  326502:	9201      	str	r2, [sp, #4]
  326504:	9402      	str	r4, [sp, #8]
  326506:	22fe      	movs	r2, #254
  326508:	599e      	ldr	r6, [r3, r6]
  32650a:	1c28      	adds	r0, r5, #0
  32650c:	215b      	movs	r1, #91
  32650e:	0592      	lsls	r2, r2, #22
  326510:	2300      	movs	r3, #0
  326512:	47b0      	blx	r6
  326514:	2397      	movs	r3, #151
  326516:	00db      	lsls	r3, r3, #3
  326518:	50ec      	str	r4, [r5, r3]
  32651a:	23ac      	movs	r3, #172
  32651c:	00db      	lsls	r3, r3, #3
  32651e:	50ec      	str	r4, [r5, r3]
  326520:	4b0f      	ldr	r3, [pc, #60]	(326560 <_ZN3NPC4initEv+0x13c>)
  326522:	4642      	mov	r2, r8
  326524:	4e0f      	ldr	r6, [pc, #60]	(326564 <_ZN3NPC4initEv+0x140>)
  326526:	50ec      	str	r4, [r5, r3]
  326528:	4b0f      	ldr	r3, [pc, #60]	(326568 <_ZN3NPC4initEv+0x144>)
  32652a:	51ac      	str	r4, [r5, r6]
  32652c:	2113      	movs	r1, #19
  32652e:	58d3      	ldr	r3, [r2, r3]
  326530:	6818      	ldr	r0, [r3, #0]
  326532:	23f4      	movs	r3, #244
  326534:	009b      	lsls	r3, r3, #2
  326536:	18ea      	adds	r2, r5, r3
  326538:	f04a fa1a 	bl	370970 <_ZN12EventManager6attachEiP14IEventReceiver>
  32653c:	59aa      	ldr	r2, [r5, r6]
  32653e:	4b0b      	ldr	r3, [pc, #44]	(32656c <_ZN3NPC4initEv+0x148>)
  326540:	b008      	add	sp, #32
  326542:	4013      	ands	r3, r2
  326544:	51ab      	str	r3, [r5, r6]
  326546:	bc1c      	pop	{r2, r3, r4}
  326548:	4690      	mov	r8, r2
  32654a:	4699      	mov	r9, r3
  32654c:	46a2      	mov	sl, r4
  32654e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  326550:	0034d748 	.word	0x0034d748
  326554:	73656164 	.word	0x73656164
  326558:	000006b4 	.word	0x000006b4
  32655c:	000179bc 	.word	0x000179bc
  326560:	00000584 	.word	0x00000584
  326564:	000006fc 	.word	0x000006fc
  326568:	00000504 	.word	0x00000504
  32656c:	ffe0ffff 	.word	0xffe0ffff
