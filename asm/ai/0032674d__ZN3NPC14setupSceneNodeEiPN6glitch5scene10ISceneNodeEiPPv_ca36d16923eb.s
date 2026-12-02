/* _ZN3NPC14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv
 * NPC::setupSceneNode(int, glitch::scene::ISceneNode*, int, void**)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54386
 * Address: 0x0032674d  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54386
 * Status: analysis listing
 */

0032674c <_ZN3NPC14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>:
  32674c:	b5f0      	push	{r4, r5, r6, r7, lr}
  32674e:	4647      	mov	r7, r8
  326750:	b480      	push	{r7}
  326752:	b08a      	sub	sp, #40
  326754:	9d10      	ldr	r5, [sp, #64]
  326756:	ac02      	add	r4, sp, #8
  326758:	1c17      	adds	r7, r2, #0
  32675a:	4680      	mov	r8, r0
  32675c:	9500      	str	r5, [sp, #0]
  32675e:	f778 ffe5 	bl	29f72c <_ZN11LevelObject14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>
  326762:	2300      	movs	r3, #0
  326764:	4640      	mov	r0, r8
  326766:	1c3a      	adds	r2, r7, #0
  326768:	1c21      	adds	r1, r4, #0
  32676a:	9302      	str	r3, [sp, #8]
  32676c:	6063      	str	r3, [r4, #4]
  32676e:	60a3      	str	r3, [r4, #8]
  326770:	6163      	str	r3, [r4, #20]
  326772:	61a3      	str	r3, [r4, #24]
  326774:	f7ea fcde 	bl	311134 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb>
  326778:	ab09      	add	r3, sp, #36
  32677a:	223f      	movs	r2, #63
  32677c:	701a      	strb	r2, [r3, #0]
  32677e:	705a      	strb	r2, [r3, #1]
  326780:	709a      	strb	r2, [r3, #2]
  326782:	2201      	movs	r2, #1
  326784:	4252      	negs	r2, r2
  326786:	70da      	strb	r2, [r3, #3]
  326788:	1c38      	adds	r0, r7, #0
  32678a:	2203      	movs	r2, #3
  32678c:	9909      	ldr	r1, [sp, #36]
  32678e:	f768 f877 	bl	28e880 <_ZN9GS3DStuff8SetColorEPN6glitch5scene10ISceneNodeENS0_5video6SColorENS_10eColorTypeE>
  326792:	9b02      	ldr	r3, [sp, #8]
  326794:	4e0f      	ldr	r6, [pc, #60]	(3267d4 <_ZN3NPC14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x88>)
  326796:	4910      	ldr	r1, [pc, #64]	(3267d8 <_ZN3NPC14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x8c>)
  326798:	602b      	str	r3, [r5, #0]
  32679a:	6863      	ldr	r3, [r4, #4]
  32679c:	447e      	add	r6, pc
  32679e:	1871      	adds	r1, r6, r1
  3267a0:	606b      	str	r3, [r5, #4]
  3267a2:	68a3      	ldr	r3, [r4, #8]
  3267a4:	1c38      	adds	r0, r7, #0
  3267a6:	60ab      	str	r3, [r5, #8]
  3267a8:	68e3      	ldr	r3, [r4, #12]
  3267aa:	60eb      	str	r3, [r5, #12]
  3267ac:	6963      	ldr	r3, [r4, #20]
  3267ae:	616b      	str	r3, [r5, #20]
  3267b0:	69a3      	ldr	r3, [r4, #24]
  3267b2:	61ab      	str	r3, [r5, #24]
  3267b4:	f0c3 ff9e 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3267b8:	4908      	ldr	r1, [pc, #32]	(3267dc <_ZN3NPC14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x90>)
  3267ba:	61e8      	str	r0, [r5, #28]
  3267bc:	1c38      	adds	r0, r7, #0
  3267be:	1871      	adds	r1, r6, r1
  3267c0:	f0c3 ff98 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3267c4:	4b06      	ldr	r3, [pc, #24]	(3267e0 <_ZN3NPC14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x94>)
  3267c6:	b00a      	add	sp, #40
  3267c8:	6228      	str	r0, [r5, #32]
  3267ca:	58f0      	ldr	r0, [r6, r3]
  3267cc:	bc04      	pop	{r2}
  3267ce:	4690      	mov	r8, r2
  3267d0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3267d2:	46c0      	nop			(mov r8, r8)
  3267d4:	0034d3e8 	.word	0x0034d3e8
  3267d8:	fff46bdc 	.word	0xfff46bdc
  3267dc:	fff46bec 	.word	0xfff46bec
  3267e0:	00001b34 	.word	0x00001b34
