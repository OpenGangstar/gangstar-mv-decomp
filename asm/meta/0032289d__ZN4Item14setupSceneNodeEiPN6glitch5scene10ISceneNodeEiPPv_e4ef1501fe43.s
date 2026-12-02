/* _ZN4Item14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv
 * Item::setupSceneNode(int, glitch::scene::ISceneNode*, int, void**)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65246
 * Address: 0x0032289d  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65246
 * Status: analysis listing
 */

0032289c <_ZN4Item14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>:
  32289c:	b5f0      	push	{r4, r5, r6, r7, lr}
  32289e:	4647      	mov	r7, r8
  3228a0:	b480      	push	{r7}
  3228a2:	b082      	sub	sp, #8
  3228a4:	9d08      	ldr	r5, [sp, #32]
  3228a6:	1c16      	adds	r6, r2, #0
  3228a8:	1c07      	adds	r7, r0, #0
  3228aa:	9500      	str	r5, [sp, #0]
  3228ac:	f77c ff3e 	bl	29f72c <_ZN11LevelObject14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>
  3228b0:	4c19      	ldr	r4, [pc, #100]	(322918 <_ZN4Item14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x7c>)
  3228b2:	491a      	ldr	r1, [pc, #104]	(32291c <_ZN4Item14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x80>)
  3228b4:	4680      	mov	r8, r0
  3228b6:	447c      	add	r4, pc
  3228b8:	1861      	adds	r1, r4, r1
  3228ba:	1c30      	adds	r0, r6, #0
  3228bc:	f0c7 ff1a 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3228c0:	6028      	str	r0, [r5, #0]
  3228c2:	2800      	cmp	r0, #0
  3228c4:	d013      	beq.n	3228ee <_ZN4Item14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x52>
  3228c6:	f791 f82f 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  3228ca:	4b15      	ldr	r3, [pc, #84]	(322920 <_ZN4Item14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x84>)
  3228cc:	4915      	ldr	r1, [pc, #84]	(322924 <_ZN4Item14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x88>)
  3228ce:	58e2      	ldr	r2, [r4, r3]
  3228d0:	2324      	movs	r3, #36
  3228d2:	5cfb      	ldrb	r3, [r7, r3]
  3228d4:	1861      	adds	r1, r4, r1
  3228d6:	5cd2      	ldrb	r2, [r2, r3]
  3228d8:	4b13      	ldr	r3, [pc, #76]	(322928 <_ZN4Item14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x8c>)
  3228da:	0052      	lsls	r2, r2, #1
  3228dc:	18e3      	adds	r3, r4, r3
  3228de:	f791 fcbb 	bl	2b4258 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  3228e2:	6068      	str	r0, [r5, #4]
  3228e4:	b002      	add	sp, #8
  3228e6:	4640      	mov	r0, r8
  3228e8:	bc04      	pop	{r2}
  3228ea:	4690      	mov	r8, r2
  3228ec:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3228ee:	490f      	ldr	r1, [pc, #60]	(32292c <_ZN4Item14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x90>)
  3228f0:	1c30      	adds	r0, r6, #0
  3228f2:	1861      	adds	r1, r4, r1
  3228f4:	f0c7 fefe 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3228f8:	6028      	str	r0, [r5, #0]
  3228fa:	f791 f815 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  3228fe:	4b08      	ldr	r3, [pc, #32]	(322920 <_ZN4Item14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x84>)
  322900:	490b      	ldr	r1, [pc, #44]	(322930 <_ZN4Item14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x94>)
  322902:	58e2      	ldr	r2, [r4, r3]
  322904:	2324      	movs	r3, #36
  322906:	5cfb      	ldrb	r3, [r7, r3]
  322908:	1861      	adds	r1, r4, r1
  32290a:	5cd2      	ldrb	r2, [r2, r3]
  32290c:	4b06      	ldr	r3, [pc, #24]	(322928 <_ZN4Item14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x8c>)
  32290e:	18e3      	adds	r3, r4, r3
  322910:	f791 fca2 	bl	2b4258 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  322914:	6068      	str	r0, [r5, #4]
  322916:	e7e5      	b.n	3228e4 <_ZN4Item14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x48>
  322918:	003512ce 	.word	0x003512ce
  32291c:	fff49f88 	.word	0xfff49f88
  322920:	00002c78 	.word	0x00002c78
  322924:	fff49fd4 	.word	0xfff49fd4
  322928:	00432814 	.word	0x00432814
  32292c:	fff49fa4 	.word	0xfff49fa4
  322930:	fff49fbc 	.word	0xfff49fbc
