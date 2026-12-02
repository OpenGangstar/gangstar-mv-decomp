/* _ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv
 * Car::setupSceneNode(int, glitch::scene::ISceneNode*, int, void**)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63089
 * Address: 0x0033a57d  Size: 0x1bc
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car
 * Source file candidate: Car.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63089
 * Status: analysis listing
 */

0033a57c <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>:
  33a57c:	b5f0      	push	{r4, r5, r6, r7, lr}
  33a57e:	4657      	mov	r7, sl
  33a580:	4646      	mov	r6, r8
  33a582:	b4c0      	push	{r6, r7}
  33a584:	b083      	sub	sp, #12
  33a586:	9e0a      	ldr	r6, [sp, #40]
  33a588:	1c14      	adds	r4, r2, #0
  33a58a:	4680      	mov	r8, r0
  33a58c:	9600      	str	r6, [sp, #0]
  33a58e:	f012 ff93 	bl	34d4b8 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>
  33a592:	4d59      	ldr	r5, [pc, #356]	(33a6f8 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x17c>)
  33a594:	4f59      	ldr	r7, [pc, #356]	(33a6fc <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x180>)
  33a596:	4682      	mov	sl, r0
  33a598:	447d      	add	r5, pc
  33a59a:	19ef      	adds	r7, r5, r7
  33a59c:	f747 ff34 	bl	282408 <_ZN11Application11GetInstanceEv>
  33a5a0:	1c39      	adds	r1, r7, #0
  33a5a2:	1c20      	adds	r0, r4, #0
  33a5a4:	f0b0 f8a6 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33a5a8:	1c39      	adds	r1, r7, #0
  33a5aa:	4f55      	ldr	r7, [pc, #340]	(33a700 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x184>)
  33a5ac:	6470      	str	r0, [r6, #68]
  33a5ae:	1c20      	adds	r0, r4, #0
  33a5b0:	f0b0 f8a0 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33a5b4:	19ef      	adds	r7, r5, r7
  33a5b6:	2197      	movs	r1, #151
  33a5b8:	f7ff fa62 	bl	339a80 <_Z16setupRenderLayerPN6glitch5scene10ISceneNodeEi>
  33a5bc:	1c39      	adds	r1, r7, #0
  33a5be:	1c20      	adds	r0, r4, #0
  33a5c0:	f0b0 f898 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33a5c4:	1c39      	adds	r1, r7, #0
  33a5c6:	4f4f      	ldr	r7, [pc, #316]	(33a704 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x188>)
  33a5c8:	64b0      	str	r0, [r6, #72]
  33a5ca:	1c20      	adds	r0, r4, #0
  33a5cc:	f0b0 f892 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33a5d0:	19ef      	adds	r7, r5, r7
  33a5d2:	2197      	movs	r1, #151
  33a5d4:	f7ff fa54 	bl	339a80 <_Z16setupRenderLayerPN6glitch5scene10ISceneNodeEi>
  33a5d8:	1c39      	adds	r1, r7, #0
  33a5da:	1c20      	adds	r0, r4, #0
  33a5dc:	f0b0 f88a 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33a5e0:	1c39      	adds	r1, r7, #0
  33a5e2:	4f49      	ldr	r7, [pc, #292]	(33a708 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x18c>)
  33a5e4:	64f0      	str	r0, [r6, #76]
  33a5e6:	1c20      	adds	r0, r4, #0
  33a5e8:	f0b0 f884 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33a5ec:	19ef      	adds	r7, r5, r7
  33a5ee:	2197      	movs	r1, #151
  33a5f0:	f7ff fa46 	bl	339a80 <_Z16setupRenderLayerPN6glitch5scene10ISceneNodeEi>
  33a5f4:	1c39      	adds	r1, r7, #0
  33a5f6:	1c20      	adds	r0, r4, #0
  33a5f8:	f0b0 f87c 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33a5fc:	1c39      	adds	r1, r7, #0
  33a5fe:	4f43      	ldr	r7, [pc, #268]	(33a70c <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x190>)
  33a600:	6530      	str	r0, [r6, #80]
  33a602:	1c20      	adds	r0, r4, #0
  33a604:	f0b0 f876 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33a608:	19ef      	adds	r7, r5, r7
  33a60a:	2197      	movs	r1, #151
  33a60c:	f7ff fa38 	bl	339a80 <_Z16setupRenderLayerPN6glitch5scene10ISceneNodeEi>
  33a610:	1c39      	adds	r1, r7, #0
  33a612:	1c20      	adds	r0, r4, #0
  33a614:	f0b0 f86e 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33a618:	1c39      	adds	r1, r7, #0
  33a61a:	6570      	str	r0, [r6, #84]
  33a61c:	1c20      	adds	r0, r4, #0
  33a61e:	f0b0 f869 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33a622:	2197      	movs	r1, #151
  33a624:	f7ff fa2c 	bl	339a80 <_Z16setupRenderLayerPN6glitch5scene10ISceneNodeEi>
  33a628:	4939      	ldr	r1, [pc, #228]	(33a710 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x194>)
  33a62a:	1c20      	adds	r0, r4, #0
  33a62c:	4f39      	ldr	r7, [pc, #228]	(33a714 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x198>)
  33a62e:	1869      	adds	r1, r5, r1
  33a630:	f0b0 f860 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33a634:	19ef      	adds	r7, r5, r7
  33a636:	62f0      	str	r0, [r6, #44]
  33a638:	1c39      	adds	r1, r7, #0
  33a63a:	1c20      	adds	r0, r4, #0
  33a63c:	f0b0 f85a 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33a640:	1c39      	adds	r1, r7, #0
  33a642:	65b0      	str	r0, [r6, #88]
  33a644:	1c20      	adds	r0, r4, #0
  33a646:	f0b0 f855 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33a64a:	2800      	cmp	r0, #0
  33a64c:	d008      	beq.n	33a660 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xe4>
  33a64e:	1c39      	adds	r1, r7, #0
  33a650:	1c20      	adds	r0, r4, #0
  33a652:	f0b0 f84f 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33a656:	6802      	ldr	r2, [r0, #0]
  33a658:	23d4      	movs	r3, #212
  33a65a:	2197      	movs	r1, #151
  33a65c:	58d3      	ldr	r3, [r2, r3]
  33a65e:	4798      	blx	r3
  33a660:	4f2d      	ldr	r7, [pc, #180]	(33a718 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x19c>)
  33a662:	1c20      	adds	r0, r4, #0
  33a664:	19ef      	adds	r7, r5, r7
  33a666:	1c39      	adds	r1, r7, #0
  33a668:	f0b0 f844 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33a66c:	1c39      	adds	r1, r7, #0
  33a66e:	6630      	str	r0, [r6, #96]
  33a670:	1c20      	adds	r0, r4, #0
  33a672:	f0b0 f83f 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33a676:	2800      	cmp	r0, #0
  33a678:	d003      	beq.n	33a682 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x106>
  33a67a:	6803      	ldr	r3, [r0, #0]
  33a67c:	2100      	movs	r1, #0
  33a67e:	6c9b      	ldr	r3, [r3, #72]
  33a680:	4798      	blx	r3
  33a682:	2324      	movs	r3, #36
  33a684:	4642      	mov	r2, r8
  33a686:	5cd3      	ldrb	r3, [r2, r3]
  33a688:	2b3d      	cmp	r3, #61
  33a68a:	d01c      	beq.n	33a6c6 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x14a>
  33a68c:	2b3c      	cmp	r3, #60
  33a68e:	d026      	beq.n	33a6de <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x162>
  33a690:	2b5c      	cmp	r3, #92
  33a692:	d028      	beq.n	33a6e6 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x16a>
  33a694:	3341      	adds	r3, #65
  33a696:	061b      	lsls	r3, r3, #24
  33a698:	0e1b      	lsrs	r3, r3, #24
  33a69a:	2b01      	cmp	r3, #1
  33a69c:	d927      	bls.n	33a6ee <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x172>
  33a69e:	2301      	movs	r3, #1
  33a6a0:	425b      	negs	r3, r3
  33a6a2:	6673      	str	r3, [r6, #100]
  33a6a4:	f779 f940 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  33a6a8:	4b1c      	ldr	r3, [pc, #112]	(33a71c <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1a0>)
  33a6aa:	491d      	ldr	r1, [pc, #116]	(33a720 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1a4>)
  33a6ac:	58eb      	ldr	r3, [r5, r3]
  33a6ae:	1869      	adds	r1, r5, r1
  33a6b0:	681a      	ldr	r2, [r3, #0]
  33a6b2:	2300      	movs	r3, #0
  33a6b4:	f779 fdd0 	bl	2b4258 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  33a6b8:	b003      	add	sp, #12
  33a6ba:	65f0      	str	r0, [r6, #92]
  33a6bc:	4650      	mov	r0, sl
  33a6be:	bc0c      	pop	{r2, r3}
  33a6c0:	4690      	mov	r8, r2
  33a6c2:	469a      	mov	sl, r3
  33a6c4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33a6c6:	f779 f92f 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  33a6ca:	4916      	ldr	r1, [pc, #88]	(33a724 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1a8>)
  33a6cc:	4b16      	ldr	r3, [pc, #88]	(33a728 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1ac>)
  33a6ce:	1869      	adds	r1, r5, r1
  33a6d0:	58eb      	ldr	r3, [r5, r3]
  33a6d2:	681a      	ldr	r2, [r3, #0]
  33a6d4:	2300      	movs	r3, #0
  33a6d6:	f779 fdbf 	bl	2b4258 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  33a6da:	6670      	str	r0, [r6, #100]
  33a6dc:	e7e2      	b.n	33a6a4 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x128>
  33a6de:	f779 f923 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  33a6e2:	4912      	ldr	r1, [pc, #72]	(33a72c <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1b0>)
  33a6e4:	e7f2      	b.n	33a6cc <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x150>
  33a6e6:	f779 f91f 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  33a6ea:	4911      	ldr	r1, [pc, #68]	(33a730 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1b4>)
  33a6ec:	e7ee      	b.n	33a6cc <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x150>
  33a6ee:	f779 f91b 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  33a6f2:	4910      	ldr	r1, [pc, #64]	(33a734 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1b8>)
  33a6f4:	e7ea      	b.n	33a6cc <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x150>
  33a6f6:	46c0      	nop			(mov r8, r8)
  33a6f8:	003395ec 	.word	0x003395ec
  33a6fc:	fff4e2cc 	.word	0xfff4e2cc
  33a700:	fff4e2e4 	.word	0xfff4e2e4
  33a704:	fff4e2fc 	.word	0xfff4e2fc
  33a708:	fff4e314 	.word	0xfff4e314
  33a70c:	fff4e32c 	.word	0xfff4e32c
  33a710:	fff4995c 	.word	0xfff4995c
  33a714:	fff4e33c 	.word	0xfff4e33c
  33a718:	fff4e358 	.word	0xfff4e358
  33a71c:	00002910 	.word	0x00002910
  33a720:	fff4e3dc 	.word	0xfff4e3dc
  33a724:	fff4e368 	.word	0xfff4e368
  33a728:	000025a8 	.word	0x000025a8
  33a72c:	fff4e384 	.word	0xfff4e384
  33a730:	fff4e3a4 	.word	0xfff4e3a4
  33a734:	fff4e3c0 	.word	0xfff4e3c0
