/* _ZN13CLightFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE
 * CLightFactory::createMaterialRenderer(glitch::collada::CColladaDatabase const&, glitch::video::IVideoDriver*, glitch::collada::SEffect*, char const*, char const*, glitch::collada::CRootSceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52443
 * Address: 0x002da525  Size: 0x138
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLightFactory
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52443
 * Status: analysis listing
 */

002da524 <_ZN13CLightFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE>:
  2da524:	b5f0      	push	{r4, r5, r6, r7, lr}
  2da526:	465f      	mov	r7, fp
  2da528:	4656      	mov	r6, sl
  2da52a:	464d      	mov	r5, r9
  2da52c:	4644      	mov	r4, r8
  2da52e:	b4f0      	push	{r4, r5, r6, r7}
  2da530:	4c43      	ldr	r4, [pc, #268]	(2da640 <_ZN13CLightFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x11c>)
  2da532:	1c1f      	adds	r7, r3, #0
  2da534:	4b43      	ldr	r3, [pc, #268]	(2da644 <_ZN13CLightFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x120>)
  2da536:	447c      	add	r4, pc
  2da538:	b08b      	sub	sp, #44
  2da53a:	58e3      	ldr	r3, [r4, r3]
  2da53c:	1c06      	adds	r6, r0, #0
  2da53e:	4688      	mov	r8, r1
  2da540:	785b      	ldrb	r3, [r3, #1]
  2da542:	4692      	mov	sl, r2
  2da544:	9d14      	ldr	r5, [sp, #80]
  2da546:	2b00      	cmp	r3, #0
  2da548:	d12d      	bne.n	2da5a6 <_ZN13CLightFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x82>
  2da54a:	686b      	ldr	r3, [r5, #4]
  2da54c:	469b      	mov	fp, r3
  2da54e:	4b3e      	ldr	r3, [pc, #248]	(2da648 <_ZN13CLightFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x124>)
  2da550:	4658      	mov	r0, fp
  2da552:	191b      	adds	r3, r3, r4
  2da554:	1c19      	adds	r1, r3, #0
  2da556:	4699      	mov	r9, r3
  2da558:	f7a4 ed58 	blx	27f00c <_stack+0x1ff00c>
  2da55c:	2800      	cmp	r0, #0
  2da55e:	d058      	beq.n	2da612 <_ZN13CLightFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0xee>
  2da560:	2301      	movs	r3, #1
  2da562:	9305      	str	r3, [sp, #20]
  2da564:	692b      	ldr	r3, [r5, #16]
  2da566:	469c      	mov	ip, r3
  2da568:	2b00      	cmp	r3, #0
  2da56a:	dd1c      	ble.n	2da5a6 <_ZN13CLightFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x82>
  2da56c:	696b      	ldr	r3, [r5, #20]
  2da56e:	46a3      	mov	fp, r4
  2da570:	2200      	movs	r2, #0
  2da572:	4699      	mov	r9, r3
  2da574:	464c      	mov	r4, r9
  2da576:	2300      	movs	r3, #0
  2da578:	46a9      	mov	r9, r5
  2da57a:	2100      	movs	r1, #0
  2da57c:	4665      	mov	r5, ip
  2da57e:	46b4      	mov	ip, r6
  2da580:	18a0      	adds	r0, r4, r2
  2da582:	6880      	ldr	r0, [r0, #8]
  2da584:	3301      	adds	r3, #1
  2da586:	3218      	adds	r2, #24
  2da588:	3802      	subs	r0, #2
  2da58a:	4246      	negs	r6, r0
  2da58c:	4170      	adcs	r0, r6
  2da58e:	1809      	adds	r1, r1, r0
  2da590:	42ab      	cmp	r3, r5
  2da592:	d1f5      	bne.n	2da580 <_ZN13CLightFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x5c>
  2da594:	3902      	subs	r1, #2
  2da596:	4666      	mov	r6, ip
  2da598:	464d      	mov	r5, r9
  2da59a:	465c      	mov	r4, fp
  2da59c:	2901      	cmp	r1, #1
  2da59e:	d802      	bhi.n	2da5a6 <_ZN13CLightFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x82>
  2da5a0:	9b05      	ldr	r3, [sp, #20]
  2da5a2:	2b00      	cmp	r3, #0
  2da5a4:	d114      	bne.n	2da5d0 <_ZN13CLightFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0xac>
  2da5a6:	9b15      	ldr	r3, [sp, #84]
  2da5a8:	1c30      	adds	r0, r6, #0
  2da5aa:	4641      	mov	r1, r8
  2da5ac:	9301      	str	r3, [sp, #4]
  2da5ae:	9b16      	ldr	r3, [sp, #88]
  2da5b0:	4652      	mov	r2, sl
  2da5b2:	9500      	str	r5, [sp, #0]
  2da5b4:	9302      	str	r3, [sp, #8]
  2da5b6:	9b17      	ldr	r3, [sp, #92]
  2da5b8:	9303      	str	r3, [sp, #12]
  2da5ba:	1c3b      	adds	r3, r7, #0
  2da5bc:	f1ac f8b4 	bl	486728 <_ZN6glitch7collada15CColladaFactory22createMaterialRendererERKNS0_16CColladaDatabaseEPNS_5video12IVideoDriverEPNS0_7SEffectEPKcSB_PNS0_14CRootSceneNodeE>
  2da5c0:	b00b      	add	sp, #44
  2da5c2:	1c30      	adds	r0, r6, #0
  2da5c4:	bc3c      	pop	{r2, r3, r4, r5}
  2da5c6:	4690      	mov	r8, r2
  2da5c8:	4699      	mov	r9, r3
  2da5ca:	46a2      	mov	sl, r4
  2da5cc:	46ab      	mov	fp, r5
  2da5ce:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2da5d0:	4b1e      	ldr	r3, [pc, #120]	(2da64c <_ZN13CLightFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x128>)
  2da5d2:	491f      	ldr	r1, [pc, #124]	(2da650 <_ZN13CLightFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x12c>)
  2da5d4:	ad07      	add	r5, sp, #28
  2da5d6:	58e2      	ldr	r2, [r4, r3]
  2da5d8:	1861      	adds	r1, r4, r1
  2da5da:	1c28      	adds	r0, r5, #0
  2da5dc:	f192 fb96 	bl	46cd0c <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  2da5e0:	ab09      	add	r3, sp, #36
  2da5e2:	4698      	mov	r8, r3
  2da5e4:	4b1b      	ldr	r3, [pc, #108]	(2da654 <_ZN13CLightFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x130>)
  2da5e6:	2200      	movs	r2, #0
  2da5e8:	9200      	str	r2, [sp, #0]
  2da5ea:	18e3      	adds	r3, r4, r3
  2da5ec:	4640      	mov	r0, r8
  2da5ee:	1c29      	adds	r1, r5, #0
  2da5f0:	1c3a      	adds	r2, r7, #0
  2da5f2:	f19a febb 	bl	47536c <_ZNK6glitch7collada16CColladaDatabase15constructEffectEPNS_5video12IVideoDriverEPKcPNS0_14CRootSceneNodeE>
  2da5f6:	9b09      	ldr	r3, [sp, #36]
  2da5f8:	6033      	str	r3, [r6, #0]
  2da5fa:	2b00      	cmp	r3, #0
  2da5fc:	d002      	beq.n	2da604 <_ZN13CLightFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0xe0>
  2da5fe:	681a      	ldr	r2, [r3, #0]
  2da600:	3201      	adds	r2, #1
  2da602:	601a      	str	r2, [r3, #0]
  2da604:	4640      	mov	r0, r8
  2da606:	f7a9 fa5b 	bl	283ac0 <_ZN5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEED1Ev>
  2da60a:	1c28      	adds	r0, r5, #0
  2da60c:	f199 fd4c 	bl	4740a8 <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  2da610:	e7d6      	b.n	2da5c0 <_ZN13CLightFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x9c>
  2da612:	9815      	ldr	r0, [sp, #84]
  2da614:	4649      	mov	r1, r9
  2da616:	f7a4 ecfa 	blx	27f00c <_stack+0x1ff00c>
  2da61a:	2800      	cmp	r0, #0
  2da61c:	d1a0      	bne.n	2da560 <_ZN13CLightFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x3c>
  2da61e:	4b0e      	ldr	r3, [pc, #56]	(2da658 <_ZN13CLightFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x134>)
  2da620:	4658      	mov	r0, fp
  2da622:	191b      	adds	r3, r3, r4
  2da624:	1c19      	adds	r1, r3, #0
  2da626:	4699      	mov	r9, r3
  2da628:	f7a4 ecf0 	blx	27f00c <_stack+0x1ff00c>
  2da62c:	2800      	cmp	r0, #0
  2da62e:	d197      	bne.n	2da560 <_ZN13CLightFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x3c>
  2da630:	9815      	ldr	r0, [sp, #84]
  2da632:	4649      	mov	r1, r9
  2da634:	f7a4 ecea 	blx	27f00c <_stack+0x1ff00c>
  2da638:	1e43      	subs	r3, r0, #1
  2da63a:	4198      	sbcs	r0, r3
  2da63c:	9005      	str	r0, [sp, #20]
  2da63e:	e791      	b.n	2da564 <_ZN13CLightFactory22createMaterialRendererERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_7SEffectEPKcSB_PNS1_14CRootSceneNodeE+0x40>
  2da640:	0039964e 	.word	0x0039964e
  2da644:	00001354 	.word	0x00001354
  2da648:	fff4773c 	.word	0xfff4773c
  2da64c:	00003310 	.word	0x00003310
  2da650:	fff47754 	.word	0xfff47754
  2da654:	fff47770 	.word	0xfff47770
  2da658:	fff47748 	.word	0xfff47748
