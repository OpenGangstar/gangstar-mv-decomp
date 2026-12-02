/* _ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv
 * Boat::setupSceneNode(int, glitch::scene::ISceneNode*, int, void**)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65853
 * Address: 0x00336631  Size: 0xf0
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65853
 * Status: analysis listing
 */

00336630 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>:
  336630:	b5f0      	push	{r4, r5, r6, r7, lr}
  336632:	4647      	mov	r7, r8
  336634:	b480      	push	{r7}
  336636:	b082      	sub	sp, #8
  336638:	9d08      	ldr	r5, [sp, #32]
  33663a:	1c16      	adds	r6, r2, #0
  33663c:	1c07      	adds	r7, r0, #0
  33663e:	9500      	str	r5, [sp, #0]
  336640:	f016 ff3a 	bl	34d4b8 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>
  336644:	4c2b      	ldr	r4, [pc, #172]	(3366f4 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xc4>)
  336646:	4680      	mov	r8, r0
  336648:	f74b fede 	bl	282408 <_ZN11Application11GetInstanceEv>
  33664c:	492a      	ldr	r1, [pc, #168]	(3366f8 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xc8>)
  33664e:	447c      	add	r4, pc
  336650:	1c30      	adds	r0, r6, #0
  336652:	1861      	adds	r1, r4, r1
  336654:	f0b4 f84e 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  336658:	4928      	ldr	r1, [pc, #160]	(3366fc <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xcc>)
  33665a:	6468      	str	r0, [r5, #68]
  33665c:	1c30      	adds	r0, r6, #0
  33665e:	1861      	adds	r1, r4, r1
  336660:	f0b4 f848 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  336664:	4926      	ldr	r1, [pc, #152]	(336700 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xd0>)
  336666:	64a8      	str	r0, [r5, #72]
  336668:	1c30      	adds	r0, r6, #0
  33666a:	1861      	adds	r1, r4, r1
  33666c:	f0b4 f842 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  336670:	4924      	ldr	r1, [pc, #144]	(336704 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xd4>)
  336672:	62e8      	str	r0, [r5, #44]
  336674:	1c30      	adds	r0, r6, #0
  336676:	1861      	adds	r1, r4, r1
  336678:	f0b4 f83c 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33667c:	4922      	ldr	r1, [pc, #136]	(336708 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xd8>)
  33667e:	64e8      	str	r0, [r5, #76]
  336680:	1c30      	adds	r0, r6, #0
  336682:	1861      	adds	r1, r4, r1
  336684:	f0b4 f836 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  336688:	4920      	ldr	r1, [pc, #128]	(33670c <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xdc>)
  33668a:	6568      	str	r0, [r5, #84]
  33668c:	1c30      	adds	r0, r6, #0
  33668e:	1861      	adds	r1, r4, r1
  336690:	f0b4 f830 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  336694:	491e      	ldr	r1, [pc, #120]	(336710 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xe0>)
  336696:	6528      	str	r0, [r5, #80]
  336698:	1c30      	adds	r0, r6, #0
  33669a:	1861      	adds	r1, r4, r1
  33669c:	f0b4 f82a 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3366a0:	491c      	ldr	r1, [pc, #112]	(336714 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xe4>)
  3366a2:	65a8      	str	r0, [r5, #88]
  3366a4:	1c30      	adds	r0, r6, #0
  3366a6:	1861      	adds	r1, r4, r1
  3366a8:	f0b4 f824 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3366ac:	6dab      	ldr	r3, [r5, #88]
  3366ae:	65e8      	str	r0, [r5, #92]
  3366b0:	2b00      	cmp	r3, #0
  3366b2:	d01b      	beq.n	3366ec <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xbc>
  3366b4:	f77d f938 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  3366b8:	4917      	ldr	r1, [pc, #92]	(336718 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xe8>)
  3366ba:	2220      	movs	r2, #32
  3366bc:	2300      	movs	r3, #0
  3366be:	1861      	adds	r1, r4, r1
  3366c0:	f77d fdca 	bl	2b4258 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  3366c4:	6628      	str	r0, [r5, #96]
  3366c6:	1c38      	adds	r0, r7, #0
  3366c8:	f767 ff5a 	bl	29e580 <_ZN17GameObjectManager5isCopEP11LevelObject>
  3366cc:	2800      	cmp	r0, #0
  3366ce:	d008      	beq.n	3366e2 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xb2>
  3366d0:	f77d f92a 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  3366d4:	4911      	ldr	r1, [pc, #68]	(33671c <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xec>)
  3366d6:	2208      	movs	r2, #8
  3366d8:	2300      	movs	r3, #0
  3366da:	1861      	adds	r1, r4, r1
  3366dc:	f77d fdbc 	bl	2b4258 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  3366e0:	6668      	str	r0, [r5, #100]
  3366e2:	b002      	add	sp, #8
  3366e4:	4640      	mov	r0, r8
  3366e6:	bc04      	pop	{r2}
  3366e8:	4690      	mov	r8, r2
  3366ea:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3366ec:	2800      	cmp	r0, #0
  3366ee:	d1e1      	bne.n	3366b4 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x84>
  3366f0:	e7e9      	b.n	3366c6 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x96>
  3366f2:	46c0      	nop			(mov r8, r8)
  3366f4:	0033d536 	.word	0x0033d536
  3366f8:	fff4df98 	.word	0xfff4df98
  3366fc:	fff4dfac 	.word	0xfff4dfac
  336700:	fff4dfbc 	.word	0xfff4dfbc
  336704:	fff4dfd4 	.word	0xfff4dfd4
  336708:	fff4dfe4 	.word	0xfff4dfe4
  33670c:	fff4dff4 	.word	0xfff4dff4
  336710:	fff4e008 	.word	0xfff4e008
  336714:	fff4e024 	.word	0xfff4e024
  336718:	fff4e040 	.word	0xfff4e040
  33671c:	fff4e078 	.word	0xfff4e078
