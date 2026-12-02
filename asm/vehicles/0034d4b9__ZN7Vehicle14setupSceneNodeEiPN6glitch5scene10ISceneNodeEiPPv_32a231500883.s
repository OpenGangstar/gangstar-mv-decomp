/* _ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv
 * Vehicle::setupSceneNode(int, glitch::scene::ISceneNode*, int, void**)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51970
 * Address: 0x0034d4b9  Size: 0x29c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51970
 * Status: analysis listing
 */

0034d4b8 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>:
  34d4b8:	b5f0      	push	{r4, r5, r6, r7, lr}
  34d4ba:	465f      	mov	r7, fp
  34d4bc:	4656      	mov	r6, sl
  34d4be:	464d      	mov	r5, r9
  34d4c0:	4644      	mov	r4, r8
  34d4c2:	b4f0      	push	{r4, r5, r6, r7}
  34d4c4:	b085      	sub	sp, #20
  34d4c6:	9c0e      	ldr	r4, [sp, #56]
  34d4c8:	1c15      	adds	r5, r2, #0
  34d4ca:	4682      	mov	sl, r0
  34d4cc:	9400      	str	r4, [sp, #0]
  34d4ce:	f752 f92d 	bl	29f72c <_ZN11LevelObject14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>
  34d4d2:	9003      	str	r0, [sp, #12]
  34d4d4:	f734 ff98 	bl	282408 <_ZN11Application11GetInstanceEv>
  34d4d8:	23b2      	movs	r3, #178
  34d4da:	005b      	lsls	r3, r3, #1
  34d4dc:	58eb      	ldr	r3, [r5, r3]
  34d4de:	4651      	mov	r1, sl
  34d4e0:	4f8d      	ldr	r7, [pc, #564]	(34d718 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x260>)
  34d4e2:	689b      	ldr	r3, [r3, #8]
  34d4e4:	447f      	add	r7, pc
  34d4e6:	6023      	str	r3, [r4, #0]
  34d4e8:	23a5      	movs	r3, #165
  34d4ea:	009b      	lsls	r3, r3, #2
  34d4ec:	58c8      	ldr	r0, [r1, r3]
  34d4ee:	4b8b      	ldr	r3, [pc, #556]	(34d71c <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x264>)
  34d4f0:	58fb      	ldr	r3, [r7, r3]
  34d4f2:	1c19      	adds	r1, r3, #0
  34d4f4:	4699      	mov	r9, r3
  34d4f6:	f126 fe93 	bl	474220 <_ZN6glitch7collada16CColladaDatabase17constructAnimatorEPKcPNS0_15CColladaFactoryE>
  34d4fa:	6803      	ldr	r3, [r0, #0]
  34d4fc:	1c06      	adds	r6, r0, #0
  34d4fe:	6c5b      	ldr	r3, [r3, #68]
  34d500:	4798      	blx	r3
  34d502:	6803      	ldr	r3, [r0, #0]
  34d504:	2100      	movs	r1, #0
  34d506:	6c1b      	ldr	r3, [r3, #64]
  34d508:	4798      	blx	r3
  34d50a:	6833      	ldr	r3, [r6, #0]
  34d50c:	1c30      	adds	r0, r6, #0
  34d50e:	6c5b      	ldr	r3, [r3, #68]
  34d510:	4798      	blx	r3
  34d512:	6803      	ldr	r3, [r0, #0]
  34d514:	4680      	mov	r8, r0
  34d516:	1c30      	adds	r0, r6, #0
  34d518:	68db      	ldr	r3, [r3, #12]
  34d51a:	469b      	mov	fp, r3
  34d51c:	6833      	ldr	r3, [r6, #0]
  34d51e:	6c5b      	ldr	r3, [r3, #68]
  34d520:	4798      	blx	r3
  34d522:	6941      	ldr	r1, [r0, #20]
  34d524:	4640      	mov	r0, r8
  34d526:	47d8      	blx	fp
  34d528:	682b      	ldr	r3, [r5, #0]
  34d52a:	1c31      	adds	r1, r6, #0
  34d52c:	1c28      	adds	r0, r5, #0
  34d52e:	6edb      	ldr	r3, [r3, #108]
  34d530:	4798      	blx	r3
  34d532:	6066      	str	r6, [r4, #4]
  34d534:	6833      	ldr	r3, [r6, #0]
  34d536:	3b0c      	subs	r3, #12
  34d538:	6818      	ldr	r0, [r3, #0]
  34d53a:	1830      	adds	r0, r6, r0
  34d53c:	f734 fdd6 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  34d540:	23a6      	movs	r3, #166
  34d542:	4652      	mov	r2, sl
  34d544:	009b      	lsls	r3, r3, #2
  34d546:	58d0      	ldr	r0, [r2, r3]
  34d548:	4649      	mov	r1, r9
  34d54a:	f126 fe69 	bl	474220 <_ZN6glitch7collada16CColladaDatabase17constructAnimatorEPKcPNS0_15CColladaFactoryE>
  34d54e:	6803      	ldr	r3, [r0, #0]
  34d550:	1c06      	adds	r6, r0, #0
  34d552:	6c5b      	ldr	r3, [r3, #68]
  34d554:	4798      	blx	r3
  34d556:	6803      	ldr	r3, [r0, #0]
  34d558:	2100      	movs	r1, #0
  34d55a:	6c1b      	ldr	r3, [r3, #64]
  34d55c:	4798      	blx	r3
  34d55e:	6833      	ldr	r3, [r6, #0]
  34d560:	1c30      	adds	r0, r6, #0
  34d562:	6c5b      	ldr	r3, [r3, #68]
  34d564:	4798      	blx	r3
  34d566:	6803      	ldr	r3, [r0, #0]
  34d568:	4680      	mov	r8, r0
  34d56a:	1c30      	adds	r0, r6, #0
  34d56c:	68db      	ldr	r3, [r3, #12]
  34d56e:	4699      	mov	r9, r3
  34d570:	6833      	ldr	r3, [r6, #0]
  34d572:	6c5b      	ldr	r3, [r3, #68]
  34d574:	4798      	blx	r3
  34d576:	6941      	ldr	r1, [r0, #20]
  34d578:	4640      	mov	r0, r8
  34d57a:	47c8      	blx	r9
  34d57c:	682b      	ldr	r3, [r5, #0]
  34d57e:	1c31      	adds	r1, r6, #0
  34d580:	1c28      	adds	r0, r5, #0
  34d582:	6edb      	ldr	r3, [r3, #108]
  34d584:	4798      	blx	r3
  34d586:	60a6      	str	r6, [r4, #8]
  34d588:	6833      	ldr	r3, [r6, #0]
  34d58a:	3b0c      	subs	r3, #12
  34d58c:	6818      	ldr	r0, [r3, #0]
  34d58e:	1830      	adds	r0, r6, r0
  34d590:	f734 fdac 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  34d594:	4962      	ldr	r1, [pc, #392]	(34d720 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x268>)
  34d596:	1c28      	adds	r0, r5, #0
  34d598:	1879      	adds	r1, r7, r1
  34d59a:	f09d f8ab 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34d59e:	4961      	ldr	r1, [pc, #388]	(34d724 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x26c>)
  34d5a0:	60e0      	str	r0, [r4, #12]
  34d5a2:	1c28      	adds	r0, r5, #0
  34d5a4:	1879      	adds	r1, r7, r1
  34d5a6:	f09d f8a5 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34d5aa:	495f      	ldr	r1, [pc, #380]	(34d728 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x270>)
  34d5ac:	6120      	str	r0, [r4, #16]
  34d5ae:	1c28      	adds	r0, r5, #0
  34d5b0:	1879      	adds	r1, r7, r1
  34d5b2:	f09d f89f 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34d5b6:	495d      	ldr	r1, [pc, #372]	(34d72c <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x274>)
  34d5b8:	6160      	str	r0, [r4, #20]
  34d5ba:	1c28      	adds	r0, r5, #0
  34d5bc:	1879      	adds	r1, r7, r1
  34d5be:	f09d f899 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34d5c2:	495b      	ldr	r1, [pc, #364]	(34d730 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x278>)
  34d5c4:	61a0      	str	r0, [r4, #24]
  34d5c6:	1c28      	adds	r0, r5, #0
  34d5c8:	1879      	adds	r1, r7, r1
  34d5ca:	f09d f893 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34d5ce:	4959      	ldr	r1, [pc, #356]	(34d734 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x27c>)
  34d5d0:	6260      	str	r0, [r4, #36]
  34d5d2:	1c28      	adds	r0, r5, #0
  34d5d4:	1879      	adds	r1, r7, r1
  34d5d6:	f09d f88d 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34d5da:	239d      	movs	r3, #157
  34d5dc:	1c06      	adds	r6, r0, #0
  34d5de:	009b      	lsls	r3, r3, #2
  34d5e0:	4650      	mov	r0, sl
  34d5e2:	50c6      	str	r6, [r0, r3]
  34d5e4:	2e00      	cmp	r6, #0
  34d5e6:	d00b      	beq.n	34d600 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x148>
  34d5e8:	23f4      	movs	r3, #244
  34d5ea:	58f3      	ldr	r3, [r6, r3]
  34d5ec:	2101      	movs	r1, #1
  34d5ee:	1f18      	subs	r0, r3, #4
  34d5f0:	1e5a      	subs	r2, r3, #1
  34d5f2:	4193      	sbcs	r3, r2
  34d5f4:	425b      	negs	r3, r3
  34d5f6:	4018      	ands	r0, r3
  34d5f8:	6802      	ldr	r2, [r0, #0]
  34d5fa:	23d4      	movs	r3, #212
  34d5fc:	58d3      	ldr	r3, [r2, r3]
  34d5fe:	4798      	blx	r3
  34d600:	494d      	ldr	r1, [pc, #308]	(34d738 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x280>)
  34d602:	62a6      	str	r6, [r4, #40]
  34d604:	1c28      	adds	r0, r5, #0
  34d606:	1879      	adds	r1, r7, r1
  34d608:	f09d f874 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34d60c:	6320      	str	r0, [r4, #48]
  34d60e:	2800      	cmp	r0, #0
  34d610:	d015      	beq.n	34d63e <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x186>
  34d612:	f766 f989 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  34d616:	4b49      	ldr	r3, [pc, #292]	(34d73c <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x284>)
  34d618:	4949      	ldr	r1, [pc, #292]	(34d740 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x288>)
  34d61a:	58fb      	ldr	r3, [r7, r3]
  34d61c:	1879      	adds	r1, r7, r1
  34d61e:	681a      	ldr	r2, [r3, #0]
  34d620:	2300      	movs	r3, #0
  34d622:	f766 fe19 	bl	2b4258 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  34d626:	6360      	str	r0, [r4, #52]
  34d628:	f766 f97e 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  34d62c:	4b45      	ldr	r3, [pc, #276]	(34d744 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x28c>)
  34d62e:	4946      	ldr	r1, [pc, #280]	(34d748 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x290>)
  34d630:	58fb      	ldr	r3, [r7, r3]
  34d632:	1879      	adds	r1, r7, r1
  34d634:	681a      	ldr	r2, [r3, #0]
  34d636:	2300      	movs	r3, #0
  34d638:	f766 fe0e 	bl	2b4258 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  34d63c:	63a0      	str	r0, [r4, #56]
  34d63e:	23fb      	movs	r3, #251
  34d640:	2201      	movs	r2, #1
  34d642:	4651      	mov	r1, sl
  34d644:	009b      	lsls	r3, r3, #2
  34d646:	54ca      	strb	r2, [r1, r3]
  34d648:	22a4      	movs	r2, #164
  34d64a:	4940      	ldr	r1, [pc, #256]	(34d74c <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x294>)
  34d64c:	0052      	lsls	r2, r2, #1
  34d64e:	18ae      	adds	r6, r5, r2
  34d650:	1879      	adds	r1, r7, r1
  34d652:	1c30      	adds	r0, r6, #0
  34d654:	f127 fcfc 	bl	475050 <_ZNK6glitch7collada16CColladaDatabase11getMaterialEPKc>
  34d658:	2800      	cmp	r0, #0
  34d65a:	d032      	beq.n	34d6c2 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x20a>
  34d65c:	6905      	ldr	r5, [r0, #16]
  34d65e:	2d00      	cmp	r5, #0
  34d660:	dd2f      	ble.n	34d6c2 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x20a>
  34d662:	6940      	ldr	r0, [r0, #20]
  34d664:	2300      	movs	r3, #0
  34d666:	2200      	movs	r2, #0
  34d668:	4684      	mov	ip, r0
  34d66a:	e003      	b.n	34d674 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1bc>
  34d66c:	3201      	adds	r2, #1
  34d66e:	3318      	adds	r3, #24
  34d670:	42aa      	cmp	r2, r5
  34d672:	da26      	bge.n	34d6c2 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x20a>
  34d674:	4660      	mov	r0, ip
  34d676:	18c1      	adds	r1, r0, r3
  34d678:	6888      	ldr	r0, [r1, #8]
  34d67a:	280b      	cmp	r0, #11
  34d67c:	d1f6      	bne.n	34d66c <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1b4>
  34d67e:	6949      	ldr	r1, [r1, #20]
  34d680:	6809      	ldr	r1, [r1, #0]
  34d682:	2900      	cmp	r1, #0
  34d684:	d0f2      	beq.n	34d66c <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1b4>
  34d686:	680b      	ldr	r3, [r1, #0]
  34d688:	691d      	ldr	r5, [r3, #16]
  34d68a:	2d00      	cmp	r5, #0
  34d68c:	d01a      	beq.n	34d6c4 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x20c>
  34d68e:	686b      	ldr	r3, [r5, #4]
  34d690:	492f      	ldr	r1, [pc, #188]	(34d750 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x298>)
  34d692:	1c30      	adds	r0, r6, #0
  34d694:	3301      	adds	r3, #1
  34d696:	606b      	str	r3, [r5, #4]
  34d698:	1879      	adds	r1, r7, r1
  34d69a:	f127 fcd9 	bl	475050 <_ZNK6glitch7collada16CColladaDatabase11getMaterialEPKc>
  34d69e:	2800      	cmp	r0, #0
  34d6a0:	d117      	bne.n	34d6d2 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x21a>
  34d6a2:	2300      	movs	r3, #0
  34d6a4:	61e5      	str	r5, [r4, #28]
  34d6a6:	6223      	str	r3, [r4, #32]
  34d6a8:	2d00      	cmp	r5, #0
  34d6aa:	d002      	beq.n	34d6b2 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1fa>
  34d6ac:	1c28      	adds	r0, r5, #0
  34d6ae:	f734 fd1d 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  34d6b2:	9803      	ldr	r0, [sp, #12]
  34d6b4:	b005      	add	sp, #20
  34d6b6:	bc3c      	pop	{r2, r3, r4, r5}
  34d6b8:	4690      	mov	r8, r2
  34d6ba:	4699      	mov	r9, r3
  34d6bc:	46a2      	mov	sl, r4
  34d6be:	46ab      	mov	fp, r5
  34d6c0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34d6c2:	2500      	movs	r5, #0
  34d6c4:	4922      	ldr	r1, [pc, #136]	(34d750 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x298>)
  34d6c6:	1c30      	adds	r0, r6, #0
  34d6c8:	1879      	adds	r1, r7, r1
  34d6ca:	f127 fcc1 	bl	475050 <_ZNK6glitch7collada16CColladaDatabase11getMaterialEPKc>
  34d6ce:	2800      	cmp	r0, #0
  34d6d0:	d0e7      	beq.n	34d6a2 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1ea>
  34d6d2:	6906      	ldr	r6, [r0, #16]
  34d6d4:	2e00      	cmp	r6, #0
  34d6d6:	dde4      	ble.n	34d6a2 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1ea>
  34d6d8:	6947      	ldr	r7, [r0, #20]
  34d6da:	2300      	movs	r3, #0
  34d6dc:	2200      	movs	r2, #0
  34d6de:	e003      	b.n	34d6e8 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x230>
  34d6e0:	3201      	adds	r2, #1
  34d6e2:	3318      	adds	r3, #24
  34d6e4:	42b2      	cmp	r2, r6
  34d6e6:	dadc      	bge.n	34d6a2 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1ea>
  34d6e8:	18f9      	adds	r1, r7, r3
  34d6ea:	6888      	ldr	r0, [r1, #8]
  34d6ec:	280b      	cmp	r0, #11
  34d6ee:	d1f7      	bne.n	34d6e0 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x228>
  34d6f0:	6949      	ldr	r1, [r1, #20]
  34d6f2:	6809      	ldr	r1, [r1, #0]
  34d6f4:	2900      	cmp	r1, #0
  34d6f6:	d0f3      	beq.n	34d6e0 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x228>
  34d6f8:	680b      	ldr	r3, [r1, #0]
  34d6fa:	6918      	ldr	r0, [r3, #16]
  34d6fc:	2800      	cmp	r0, #0
  34d6fe:	d007      	beq.n	34d710 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x258>
  34d700:	6843      	ldr	r3, [r0, #4]
  34d702:	3301      	adds	r3, #1
  34d704:	6043      	str	r3, [r0, #4]
  34d706:	61e5      	str	r5, [r4, #28]
  34d708:	6220      	str	r0, [r4, #32]
  34d70a:	f734 fcef 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  34d70e:	e7cb      	b.n	34d6a8 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1f0>
  34d710:	61e5      	str	r5, [r4, #28]
  34d712:	6220      	str	r0, [r4, #32]
  34d714:	e7c8      	b.n	34d6a8 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1f0>
  34d716:	46c0      	nop			(mov r8, r8)
  34d718:	003266a0 	.word	0x003266a0
  34d71c:	00003310 	.word	0x00003310
  34d720:	fff4ee00 	.word	0xfff4ee00
  34d724:	fff4ee1c 	.word	0xfff4ee1c
  34d728:	fff4ee38 	.word	0xfff4ee38
  34d72c:	fff4ee58 	.word	0xfff4ee58
  34d730:	fff4e33c 	.word	0xfff4e33c
  34d734:	fff498c4 	.word	0xfff498c4
  34d738:	fff4ee78 	.word	0xfff4ee78
  34d73c:	00002910 	.word	0x00002910
  34d740:	fff4ee90 	.word	0xfff4ee90
  34d744:	000025a8 	.word	0x000025a8
  34d748:	fff49864 	.word	0xfff49864
  34d74c:	fff4773c 	.word	0xfff4773c
  34d750:	fff4eea4 	.word	0xfff4eea4
