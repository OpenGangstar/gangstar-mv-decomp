/* _ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb
 * Lock::Lock(char const*, glitch::scene::ISceneNode*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55693
 * Address: 0x00323325  Size: 0x170
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Lock
 * Source file candidate: Lock.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55693
 * Status: analysis listing
 */

00323324 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb>:
  323324:	b5f0      	push	{r4, r5, r6, r7, lr}
  323326:	2300      	movs	r3, #0
  323328:	b085      	sub	sp, #20
  32332a:	6043      	str	r3, [r0, #4]
  32332c:	60c3      	str	r3, [r0, #12]
  32332e:	1c04      	adds	r4, r0, #0
  323330:	1c0f      	adds	r7, r1, #0
  323332:	f75f f869 	bl	282408 <_ZN11Application11GetInstanceEv>
  323336:	4b51      	ldr	r3, [pc, #324]	(32347c <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x158>)
  323338:	4d51      	ldr	r5, [pc, #324]	(323480 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x15c>)
  32333a:	1c39      	adds	r1, r7, #0
  32333c:	58c6      	ldr	r6, [r0, r3]
  32333e:	4b51      	ldr	r3, [pc, #324]	(323484 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x160>)
  323340:	447d      	add	r5, pc
  323342:	6930      	ldr	r0, [r6, #16]
  323344:	58ea      	ldr	r2, [r5, r3]
  323346:	f152 fb3d 	bl	4759c4 <_ZN6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEPKcPNS0_15CColladaFactoryE>
  32334a:	60a0      	str	r0, [r4, #8]
  32334c:	f0c6 f8d2 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  323350:	6803      	ldr	r3, [r0, #0]
  323352:	6898      	ldr	r0, [r3, #8]
  323354:	6803      	ldr	r3, [r0, #0]
  323356:	6c5b      	ldr	r3, [r3, #68]
  323358:	4798      	blx	r3
  32335a:	6803      	ldr	r3, [r0, #0]
  32335c:	2100      	movs	r1, #0
  32335e:	6c1b      	ldr	r3, [r3, #64]
  323360:	4798      	blx	r3
  323362:	4949      	ldr	r1, [pc, #292]	(323488 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x164>)
  323364:	68a0      	ldr	r0, [r4, #8]
  323366:	1869      	adds	r1, r5, r1
  323368:	f76c fbe6 	bl	28fb38 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc>
  32336c:	6802      	ldr	r2, [r0, #0]
  32336e:	23d4      	movs	r3, #212
  323370:	2102      	movs	r1, #2
  323372:	1c05      	adds	r5, r0, #0
  323374:	58d3      	ldr	r3, [r2, r3]
  323376:	4249      	negs	r1, r1
  323378:	4798      	blx	r3
  32337a:	682a      	ldr	r2, [r5, #0]
  32337c:	23f8      	movs	r3, #248
  32337e:	1c29      	adds	r1, r5, #0
  323380:	58d3      	ldr	r3, [r2, r3]
  323382:	a803      	add	r0, sp, #12
  323384:	4798      	blx	r3
  323386:	9903      	ldr	r1, [sp, #12]
  323388:	ad02      	add	r5, sp, #8
  32338a:	2200      	movs	r2, #0
  32338c:	680b      	ldr	r3, [r1, #0]
  32338e:	1c28      	adds	r0, r5, #0
  323390:	699b      	ldr	r3, [r3, #24]
  323392:	4798      	blx	r3
  323394:	9b02      	ldr	r3, [sp, #8]
  323396:	2200      	movs	r2, #0
  323398:	9300      	str	r3, [sp, #0]
  32339a:	2b00      	cmp	r3, #0
  32339c:	d003      	beq.n	3233a6 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x82>
  32339e:	681a      	ldr	r2, [r3, #0]
  3233a0:	3201      	adds	r2, #1
  3233a2:	601a      	str	r2, [r3, #0]
  3233a4:	9a00      	ldr	r2, [sp, #0]
  3233a6:	68e3      	ldr	r3, [r4, #12]
  3233a8:	4668      	mov	r0, sp
  3233aa:	60e2      	str	r2, [r4, #12]
  3233ac:	9300      	str	r3, [sp, #0]
  3233ae:	f760 fc09 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  3233b2:	1c28      	adds	r0, r5, #0
  3233b4:	f760 fc06 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  3233b8:	9803      	ldr	r0, [sp, #12]
  3233ba:	2800      	cmp	r0, #0
  3233bc:	d001      	beq.n	3233c2 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x9e>
  3233be:	f75e fe95 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  3233c2:	68e0      	ldr	r0, [r4, #12]
  3233c4:	6843      	ldr	r3, [r0, #4]
  3233c6:	9301      	str	r3, [sp, #4]
  3233c8:	2b00      	cmp	r3, #0
  3233ca:	d003      	beq.n	3233d4 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0xb0>
  3233cc:	681a      	ldr	r2, [r3, #0]
  3233ce:	3201      	adds	r2, #1
  3233d0:	601a      	str	r2, [r3, #0]
  3233d2:	68e0      	ldr	r0, [r4, #12]
  3233d4:	f110 f964 	bl	4336a0 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  3233d8:	68e3      	ldr	r3, [r4, #12]
  3233da:	0042      	lsls	r2, r0, #1
  3233dc:	1810      	adds	r0, r2, r0
  3233de:	685b      	ldr	r3, [r3, #4]
  3233e0:	0080      	lsls	r0, r0, #2
  3233e2:	699b      	ldr	r3, [r3, #24]
  3233e4:	1818      	adds	r0, r3, r0
  3233e6:	6882      	ldr	r2, [r0, #8]
  3233e8:	2380      	movs	r3, #128
  3233ea:	061b      	lsls	r3, r3, #24
  3233ec:	6811      	ldr	r1, [r2, #0]
  3233ee:	430b      	orrs	r3, r1
  3233f0:	6013      	str	r3, [r2, #0]
  3233f2:	2900      	cmp	r1, #0
  3233f4:	db02      	blt.n	3233fc <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0xd8>
  3233f6:	2101      	movs	r1, #1
  3233f8:	2330      	movs	r3, #48
  3233fa:	54d1      	strb	r1, [r2, r3]
  3233fc:	9b01      	ldr	r3, [sp, #4]
  3233fe:	4823      	ldr	r0, [pc, #140]	(32348c <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x168>)
  323400:	699b      	ldr	r3, [r3, #24]
  323402:	689a      	ldr	r2, [r3, #8]
  323404:	23f0      	movs	r3, #240
  323406:	051b      	lsls	r3, r3, #20
  323408:	6811      	ldr	r1, [r2, #0]
  32340a:	4008      	ands	r0, r1
  32340c:	4318      	orrs	r0, r3
  32340e:	4019      	ands	r1, r3
  323410:	6010      	str	r0, [r2, #0]
  323412:	4299      	cmp	r1, r3
  323414:	d002      	beq.n	32341c <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0xf8>
  323416:	2101      	movs	r1, #1
  323418:	2330      	movs	r3, #48
  32341a:	54d1      	strb	r1, [r2, r3]
  32341c:	9b01      	ldr	r3, [sp, #4]
  32341e:	22ff      	movs	r2, #255
  323420:	2011      	movs	r0, #17
  323422:	699b      	ldr	r3, [r3, #24]
  323424:	689b      	ldr	r3, [r3, #8]
  323426:	6819      	ldr	r1, [r3, #0]
  323428:	1c0d      	adds	r5, r1, #0
  32342a:	4395      	bics	r5, r2
  32342c:	4328      	orrs	r0, r5
  32342e:	400a      	ands	r2, r1
  323430:	6018      	str	r0, [r3, #0]
  323432:	2a11      	cmp	r2, #17
  323434:	d002      	beq.n	32343c <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x118>
  323436:	2101      	movs	r1, #1
  323438:	2230      	movs	r2, #48
  32343a:	5499      	strb	r1, [r3, r2]
  32343c:	68e0      	ldr	r0, [r4, #12]
  32343e:	f110 f92f 	bl	4336a0 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  323442:	68e3      	ldr	r3, [r4, #12]
  323444:	0042      	lsls	r2, r0, #1
  323446:	1810      	adds	r0, r2, r0
  323448:	685b      	ldr	r3, [r3, #4]
  32344a:	0080      	lsls	r0, r0, #2
  32344c:	4910      	ldr	r1, [pc, #64]	(323490 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x16c>)
  32344e:	699b      	ldr	r3, [r3, #24]
  323450:	1818      	adds	r0, r3, r0
  323452:	6883      	ldr	r3, [r0, #8]
  323454:	685a      	ldr	r2, [r3, #4]
  323456:	4011      	ands	r1, r2
  323458:	6059      	str	r1, [r3, #4]
  32345a:	0211      	lsls	r1, r2, #8
  32345c:	d502      	bpl.n	323464 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x140>
  32345e:	2101      	movs	r1, #1
  323460:	2230      	movs	r2, #48
  323462:	5499      	strb	r1, [r3, r2]
  323464:	6a30      	ldr	r0, [r6, #32]
  323466:	6803      	ldr	r3, [r0, #0]
  323468:	68db      	ldr	r3, [r3, #12]
  32346a:	4798      	blx	r3
  32346c:	6020      	str	r0, [r4, #0]
  32346e:	a801      	add	r0, sp, #4
  323470:	f760 fb26 	bl	283ac0 <_ZN5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEED1Ev>
  323474:	b005      	add	sp, #20
  323476:	1c20      	adds	r0, r4, #0
  323478:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32347a:	46c0      	nop			(mov r8, r8)
  32347c:	000179bc 	.word	0x000179bc
  323480:	00350844 	.word	0x00350844
  323484:	00003310 	.word	0x00003310
  323488:	fff47a0c 	.word	0xfff47a0c
  32348c:	f0ffffff 	.word	0xf0ffffff
  323490:	ff7fffff 	.word	0xff7fffff
