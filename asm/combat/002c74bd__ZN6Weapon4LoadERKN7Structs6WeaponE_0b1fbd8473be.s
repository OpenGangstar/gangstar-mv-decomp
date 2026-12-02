/* _ZN6Weapon4LoadERKN7Structs6WeaponE
 * Weapon::Load(Structs::Weapon const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57115
 * Address: 0x002c74bd  Size: 0x234
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57115
 * Status: analysis listing
 */

002c74bc <_ZN6Weapon4LoadERKN7Structs6WeaponE>:
  2c74bc:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c74be:	b083      	sub	sp, #12
  2c74c0:	1c04      	adds	r4, r0, #0
  2c74c2:	6988      	ldr	r0, [r1, #24]
  2c74c4:	1c0d      	adds	r5, r1, #0
  2c74c6:	f7b6 efe4 	blx	27e490 <_stack+0x1fe490>
  2c74ca:	4e85      	ldr	r6, [pc, #532]	(2c76e0 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x224>)
  2c74cc:	4985      	ldr	r1, [pc, #532]	(2c76e4 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x228>)
  2c74ce:	2302      	movs	r3, #2
  2c74d0:	447e      	add	r6, pc
  2c74d2:	1871      	adds	r1, r6, r1
  2c74d4:	2257      	movs	r2, #87
  2c74d6:	3001      	adds	r0, #1
  2c74d8:	f7ba f822 	bl	281520 <_Z11CustomAllocjPKcii>
  2c74dc:	69a9      	ldr	r1, [r5, #24]
  2c74de:	1c06      	adds	r6, r0, #0
  2c74e0:	f7b7 ea8e 	blx	27ea00 <_stack+0x1fea00>
  2c74e4:	1c20      	adds	r0, r4, #0
  2c74e6:	1c29      	adds	r1, r5, #0
  2c74e8:	2200      	movs	r2, #0
  2c74ea:	f7da fced 	bl	2a1ec8 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  2c74ee:	6923      	ldr	r3, [r4, #16]
  2c74f0:	2b00      	cmp	r3, #0
  2c74f2:	d009      	beq.n	2c7508 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x4c>
  2c74f4:	f7ba ff88 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c74f8:	4b7b      	ldr	r3, [pc, #492]	(2c76e8 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x22c>)
  2c74fa:	6921      	ldr	r1, [r4, #16]
  2c74fc:	58c3      	ldr	r3, [r0, r3]
  2c74fe:	69db      	ldr	r3, [r3, #28]
  2c7500:	6858      	ldr	r0, [r3, #4]
  2c7502:	6803      	ldr	r3, [r0, #0]
  2c7504:	6e1b      	ldr	r3, [r3, #96]
  2c7506:	4798      	blx	r3
  2c7508:	f7ba ff7e 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c750c:	4b76      	ldr	r3, [pc, #472]	(2c76e8 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x22c>)
  2c750e:	58c7      	ldr	r7, [r0, r3]
  2c7510:	2380      	movs	r3, #128
  2c7512:	58eb      	ldr	r3, [r5, r3]
  2c7514:	63a3      	str	r3, [r4, #56]
  2c7516:	6cab      	ldr	r3, [r5, #72]
  2c7518:	63e3      	str	r3, [r4, #60]
  2c751a:	6c6a      	ldr	r2, [r5, #68]
  2c751c:	6463      	str	r3, [r4, #68]
  2c751e:	6422      	str	r2, [r4, #64]
  2c7520:	6f6b      	ldr	r3, [r5, #116]
  2c7522:	64a3      	str	r3, [r4, #72]
  2c7524:	6ce8      	ldr	r0, [r5, #76]
  2c7526:	f7b7 ec34 	blx	27ed90 <_stack+0x1fed90>
  2c752a:	4970      	ldr	r1, [pc, #448]	(2c76ec <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x230>)
  2c752c:	f7b7 ee2e 	blx	27f18c <_stack+0x1ff18c>
  2c7530:	21fc      	movs	r1, #252
  2c7532:	0589      	lsls	r1, r1, #22
  2c7534:	f7b7 ee2a 	blx	27f18c <_stack+0x1ff18c>
  2c7538:	f7b7 ecf0 	blx	27ef1c <_stack+0x1fef1c>
  2c753c:	64e0      	str	r0, [r4, #76]
  2c753e:	6f29      	ldr	r1, [r5, #112]
  2c7540:	6521      	str	r1, [r4, #80]
  2c7542:	6d68      	ldr	r0, [r5, #84]
  2c7544:	f7b7 e95a 	blx	27e7fc <_stack+0x1fe7fc>
  2c7548:	6560      	str	r0, [r4, #84]
  2c754a:	6fab      	ldr	r3, [r5, #120]
  2c754c:	65a3      	str	r3, [r4, #88]
  2c754e:	6dab      	ldr	r3, [r5, #88]
  2c7550:	65e3      	str	r3, [r4, #92]
  2c7552:	2368      	movs	r3, #104
  2c7554:	5cea      	ldrb	r2, [r5, r3]
  2c7556:	23a2      	movs	r3, #162
  2c7558:	54e2      	strb	r2, [r4, r3]
  2c755a:	6e2b      	ldr	r3, [r5, #96]
  2c755c:	62e3      	str	r3, [r4, #44]
  2c755e:	6eeb      	ldr	r3, [r5, #108]
  2c7560:	6323      	str	r3, [r4, #48]
  2c7562:	6d2b      	ldr	r3, [r5, #80]
  2c7564:	6363      	str	r3, [r4, #52]
  2c7566:	6deb      	ldr	r3, [r5, #92]
  2c7568:	6723      	str	r3, [r4, #112]
  2c756a:	6feb      	ldr	r3, [r5, #124]
  2c756c:	6763      	str	r3, [r4, #116]
  2c756e:	2369      	movs	r3, #105
  2c7570:	5ceb      	ldrb	r3, [r5, r3]
  2c7572:	2b00      	cmp	r3, #0
  2c7574:	d05a      	beq.n	2c762c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x170>
  2c7576:	6e63      	ldr	r3, [r4, #100]
  2c7578:	2201      	movs	r2, #1
  2c757a:	4313      	orrs	r3, r2
  2c757c:	6663      	str	r3, [r4, #100]
  2c757e:	226b      	movs	r2, #107
  2c7580:	5caa      	ldrb	r2, [r5, r2]
  2c7582:	2a00      	cmp	r2, #0
  2c7584:	d04e      	beq.n	2c7624 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x168>
  2c7586:	2204      	movs	r2, #4
  2c7588:	4313      	orrs	r3, r2
  2c758a:	6663      	str	r3, [r4, #100]
  2c758c:	6c2b      	ldr	r3, [r5, #64]
  2c758e:	6922      	ldr	r2, [r4, #16]
  2c7590:	6623      	str	r3, [r4, #96]
  2c7592:	2a00      	cmp	r2, #0
  2c7594:	d00b      	beq.n	2c75ae <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xf2>
  2c7596:	6ba3      	ldr	r3, [r4, #56]
  2c7598:	2b04      	cmp	r3, #4
  2c759a:	d008      	beq.n	2c75ae <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xf2>
  2c759c:	1c20      	adds	r0, r4, #0
  2c759e:	3090      	adds	r0, #144
  2c75a0:	1c23      	adds	r3, r4, #0
  2c75a2:	9000      	str	r0, [sp, #0]
  2c75a4:	6e69      	ldr	r1, [r5, #100]
  2c75a6:	338c      	adds	r3, #140
  2c75a8:	1c20      	adds	r0, r4, #0
  2c75aa:	f7ff ff39 	bl	2c7420 <_ZN6Weapon15loadWeaponFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE>
  2c75ae:	1c20      	adds	r0, r4, #0
  2c75b0:	f7fd ffe6 	bl	2c5580 <_ZNK6Weapon8isDoubleEv>
  2c75b4:	2800      	cmp	r0, #0
  2c75b6:	d13e      	bne.n	2c7636 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x17a>
  2c75b8:	6920      	ldr	r0, [r4, #16]
  2c75ba:	2800      	cmp	r0, #0
  2c75bc:	d018      	beq.n	2c75f0 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x134>
  2c75be:	f121 ff99 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  2c75c2:	6802      	ldr	r2, [r0, #0]
  2c75c4:	4282      	cmp	r2, r0
  2c75c6:	d013      	beq.n	2c75f0 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x134>
  2c75c8:	1c13      	adds	r3, r2, #0
  2c75ca:	681b      	ldr	r3, [r3, #0]
  2c75cc:	4298      	cmp	r0, r3
  2c75ce:	d1fc      	bne.n	2c75ca <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x10e>
  2c75d0:	6890      	ldr	r0, [r2, #8]
  2c75d2:	6803      	ldr	r3, [r0, #0]
  2c75d4:	6c5b      	ldr	r3, [r3, #68]
  2c75d6:	4798      	blx	r3
  2c75d8:	1e07      	subs	r7, r0, #0
  2c75da:	d009      	beq.n	2c75f0 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x134>
  2c75dc:	683b      	ldr	r3, [r7, #0]
  2c75de:	1c38      	adds	r0, r7, #0
  2c75e0:	2100      	movs	r1, #0
  2c75e2:	6c1b      	ldr	r3, [r3, #64]
  2c75e4:	4798      	blx	r3
  2c75e6:	683b      	ldr	r3, [r7, #0]
  2c75e8:	6979      	ldr	r1, [r7, #20]
  2c75ea:	1c38      	adds	r0, r7, #0
  2c75ec:	68db      	ldr	r3, [r3, #12]
  2c75ee:	4798      	blx	r3
  2c75f0:	2e00      	cmp	r6, #0
  2c75f2:	d002      	beq.n	2c75fa <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x13e>
  2c75f4:	1c30      	adds	r0, r6, #0
  2c75f6:	f7b9 ff0f 	bl	281418 <_ZdaPv>
  2c75fa:	6e68      	ldr	r0, [r5, #100]
  2c75fc:	2800      	cmp	r0, #0
  2c75fe:	d001      	beq.n	2c7604 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x148>
  2c7600:	f7b9 ff0a 	bl	281418 <_ZdaPv>
  2c7604:	69e0      	ldr	r0, [r4, #28]
  2c7606:	2800      	cmp	r0, #0
  2c7608:	d001      	beq.n	2c760e <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x152>
  2c760a:	f7b9 ff05 	bl	281418 <_ZdaPv>
  2c760e:	2300      	movs	r3, #0
  2c7610:	61e3      	str	r3, [r4, #28]
  2c7612:	6ba3      	ldr	r3, [r4, #56]
  2c7614:	2b0b      	cmp	r3, #11
  2c7616:	d056      	beq.n	2c76c6 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x20a>
  2c7618:	2b0c      	cmp	r3, #12
  2c761a:	d05b      	beq.n	2c76d4 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x218>
  2c761c:	2b0d      	cmp	r3, #13
  2c761e:	d04d      	beq.n	2c76bc <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x200>
  2c7620:	b003      	add	sp, #12
  2c7622:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c7624:	2204      	movs	r2, #4
  2c7626:	4393      	bics	r3, r2
  2c7628:	6663      	str	r3, [r4, #100]
  2c762a:	e7af      	b.n	2c758c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xd0>
  2c762c:	6e63      	ldr	r3, [r4, #100]
  2c762e:	2201      	movs	r2, #1
  2c7630:	4393      	bics	r3, r2
  2c7632:	6663      	str	r3, [r4, #100]
  2c7634:	e7a3      	b.n	2c757e <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xc2>
  2c7636:	693f      	ldr	r7, [r7, #16]
  2c7638:	f7be f8f2 	bl	285820 <_ZN13CLightFactory11getInstanceEv>
  2c763c:	1c31      	adds	r1, r6, #0
  2c763e:	1c02      	adds	r2, r0, #0
  2c7640:	1c38      	adds	r0, r7, #0
  2c7642:	f1ae f9bf 	bl	4759c4 <_ZN6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEPKcPNS0_15CColladaFactoryE>
  2c7646:	6922      	ldr	r2, [r4, #16]
  2c7648:	2794      	movs	r7, #148
  2c764a:	51e0      	str	r0, [r4, r7]
  2c764c:	2a00      	cmp	r2, #0
  2c764e:	d002      	beq.n	2c7656 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x19a>
  2c7650:	88a3      	ldrh	r3, [r4, #4]
  2c7652:	0799      	lsls	r1, r3, #30
  2c7654:	d42b      	bmi.n	2c76ae <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x1f2>
  2c7656:	6802      	ldr	r2, [r0, #0]
  2c7658:	23b8      	movs	r3, #184
  2c765a:	2100      	movs	r1, #0
  2c765c:	58d3      	ldr	r3, [r2, r3]
  2c765e:	4798      	blx	r3
  2c7660:	1c20      	adds	r0, r4, #0
  2c7662:	2794      	movs	r7, #148
  2c7664:	309c      	adds	r0, #156
  2c7666:	1c23      	adds	r3, r4, #0
  2c7668:	59e2      	ldr	r2, [r4, r7]
  2c766a:	6e69      	ldr	r1, [r5, #100]
  2c766c:	3398      	adds	r3, #152
  2c766e:	9000      	str	r0, [sp, #0]
  2c7670:	1c20      	adds	r0, r4, #0
  2c7672:	f7ff fed5 	bl	2c7420 <_ZN6Weapon15loadWeaponFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE>
  2c7676:	59e0      	ldr	r0, [r4, r7]
  2c7678:	f121 ff3c 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  2c767c:	6802      	ldr	r2, [r0, #0]
  2c767e:	4282      	cmp	r2, r0
  2c7680:	d09a      	beq.n	2c75b8 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xfc>
  2c7682:	1c13      	adds	r3, r2, #0
  2c7684:	681b      	ldr	r3, [r3, #0]
  2c7686:	4298      	cmp	r0, r3
  2c7688:	d1fc      	bne.n	2c7684 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x1c8>
  2c768a:	6890      	ldr	r0, [r2, #8]
  2c768c:	6803      	ldr	r3, [r0, #0]
  2c768e:	6c5b      	ldr	r3, [r3, #68]
  2c7690:	4798      	blx	r3
  2c7692:	1e07      	subs	r7, r0, #0
  2c7694:	d100      	bne.n	2c7698 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x1dc>
  2c7696:	e78f      	b.n	2c75b8 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xfc>
  2c7698:	683b      	ldr	r3, [r7, #0]
  2c769a:	1c38      	adds	r0, r7, #0
  2c769c:	2100      	movs	r1, #0
  2c769e:	6c1b      	ldr	r3, [r3, #64]
  2c76a0:	4798      	blx	r3
  2c76a2:	683b      	ldr	r3, [r7, #0]
  2c76a4:	6979      	ldr	r1, [r7, #20]
  2c76a6:	1c38      	adds	r0, r7, #0
  2c76a8:	68db      	ldr	r3, [r3, #12]
  2c76aa:	4798      	blx	r3
  2c76ac:	e784      	b.n	2c75b8 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xfc>
  2c76ae:	6813      	ldr	r3, [r2, #0]
  2c76b0:	1c10      	adds	r0, r2, #0
  2c76b2:	2101      	movs	r1, #1
  2c76b4:	6c9b      	ldr	r3, [r3, #72]
  2c76b6:	4798      	blx	r3
  2c76b8:	59e0      	ldr	r0, [r4, r7]
  2c76ba:	e7cc      	b.n	2c7656 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x19a>
  2c76bc:	1c20      	adds	r0, r4, #0
  2c76be:	2100      	movs	r1, #0
  2c76c0:	f7fe f89a 	bl	2c57f8 <_ZN6Weapon13reloadMolotovEP11WeaponInfos>
  2c76c4:	e7ac      	b.n	2c7620 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x164>
  2c76c6:	1c20      	adds	r0, r4, #0
  2c76c8:	2100      	movs	r1, #0
  2c76ca:	f7fe f969 	bl	2c59a0 <_ZN6Weapon12reloadRocketEP11WeaponInfos>
  2c76ce:	6ba3      	ldr	r3, [r4, #56]
  2c76d0:	2b0c      	cmp	r3, #12
  2c76d2:	d1a3      	bne.n	2c761c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x160>
  2c76d4:	1c20      	adds	r0, r4, #0
  2c76d6:	2100      	movs	r1, #0
  2c76d8:	f7fe f8f8 	bl	2c58cc <_ZN6Weapon13reloadGrenadeEP11WeaponInfos>
  2c76dc:	6ba3      	ldr	r3, [r4, #56]
  2c76de:	e79d      	b.n	2c761c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x160>
  2c76e0:	003ac6b4 	.word	0x003ac6b4
  2c76e4:	fff46a70 	.word	0xfff46a70
  2c76e8:	000179bc 	.word	0x000179bc
  2c76ec:	3c8efa35 	.word	0x3c8efa35
