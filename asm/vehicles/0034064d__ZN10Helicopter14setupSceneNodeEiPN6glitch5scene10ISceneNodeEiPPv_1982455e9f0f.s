/* _ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv
 * Helicopter::setupSceneNode(int, glitch::scene::ISceneNode*, int, void**)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46821
 * Address: 0x0034064d  Size: 0x170
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46821
 * Status: analysis listing
 */

0034064c <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>:
  34064c:	b5f0      	push	{r4, r5, r6, r7, lr}
  34064e:	4657      	mov	r7, sl
  340650:	464e      	mov	r6, r9
  340652:	4645      	mov	r5, r8
  340654:	b4e0      	push	{r5, r6, r7}
  340656:	b082      	sub	sp, #8
  340658:	9e0a      	ldr	r6, [sp, #40]
  34065a:	1c14      	adds	r4, r2, #0
  34065c:	4d4a      	ldr	r5, [pc, #296]	(340788 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x13c>)
  34065e:	9600      	str	r6, [sp, #0]
  340660:	f00c ff2a 	bl	34d4b8 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>
  340664:	4681      	mov	r9, r0
  340666:	f741 fecf 	bl	282408 <_ZN11Application11GetInstanceEv>
  34066a:	4b48      	ldr	r3, [pc, #288]	(34078c <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x140>)
  34066c:	447d      	add	r5, pc
  34066e:	1c20      	adds	r0, r4, #0
  340670:	18e9      	adds	r1, r5, r3
  340672:	4698      	mov	r8, r3
  340674:	f0aa f83e 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  340678:	4b45      	ldr	r3, [pc, #276]	(340790 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x144>)
  34067a:	6470      	str	r0, [r6, #68]
  34067c:	1c20      	adds	r0, r4, #0
  34067e:	18e9      	adds	r1, r5, r3
  340680:	469a      	mov	sl, r3
  340682:	f0aa f837 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  340686:	4943      	ldr	r1, [pc, #268]	(340794 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x148>)
  340688:	64f0      	str	r0, [r6, #76]
  34068a:	1c20      	adds	r0, r4, #0
  34068c:	1869      	adds	r1, r5, r1
  34068e:	f0aa f831 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  340692:	4941      	ldr	r1, [pc, #260]	(340798 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x14c>)
  340694:	64b0      	str	r0, [r6, #72]
  340696:	1c20      	adds	r0, r4, #0
  340698:	1869      	adds	r1, r5, r1
  34069a:	f0aa f82b 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34069e:	493f      	ldr	r1, [pc, #252]	(34079c <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x150>)
  3406a0:	6530      	str	r0, [r6, #80]
  3406a2:	1c20      	adds	r0, r4, #0
  3406a4:	1869      	adds	r1, r5, r1
  3406a6:	f0aa f825 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3406aa:	493d      	ldr	r1, [pc, #244]	(3407a0 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x154>)
  3406ac:	65b0      	str	r0, [r6, #88]
  3406ae:	1c20      	adds	r0, r4, #0
  3406b0:	1869      	adds	r1, r5, r1
  3406b2:	f0aa f81f 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3406b6:	493b      	ldr	r1, [pc, #236]	(3407a4 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x158>)
  3406b8:	65f0      	str	r0, [r6, #92]
  3406ba:	1c20      	adds	r0, r4, #0
  3406bc:	1869      	adds	r1, r5, r1
  3406be:	f0aa f819 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3406c2:	4939      	ldr	r1, [pc, #228]	(3407a8 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x15c>)
  3406c4:	6630      	str	r0, [r6, #96]
  3406c6:	1c20      	adds	r0, r4, #0
  3406c8:	1869      	adds	r1, r5, r1
  3406ca:	f0aa f813 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3406ce:	4937      	ldr	r1, [pc, #220]	(3407ac <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x160>)
  3406d0:	6670      	str	r0, [r6, #100]
  3406d2:	1c20      	adds	r0, r4, #0
  3406d4:	1869      	adds	r1, r5, r1
  3406d6:	f0aa f80d 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3406da:	4935      	ldr	r1, [pc, #212]	(3407b0 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x164>)
  3406dc:	6570      	str	r0, [r6, #84]
  3406de:	1c20      	adds	r0, r4, #0
  3406e0:	1869      	adds	r1, r5, r1
  3406e2:	f0aa f807 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3406e6:	4f33      	ldr	r7, [pc, #204]	(3407b4 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x168>)
  3406e8:	62f0      	str	r0, [r6, #44]
  3406ea:	1c20      	adds	r0, r4, #0
  3406ec:	19ef      	adds	r7, r5, r7
  3406ee:	1c39      	adds	r1, r7, #0
  3406f0:	f0aa f800 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3406f4:	1c39      	adds	r1, r7, #0
  3406f6:	66b0      	str	r0, [r6, #104]
  3406f8:	1c20      	adds	r0, r4, #0
  3406fa:	f0a9 fffb 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3406fe:	2800      	cmp	r0, #0
  340700:	d008      	beq.n	340714 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xc8>
  340702:	1c39      	adds	r1, r7, #0
  340704:	1c20      	adds	r0, r4, #0
  340706:	f0a9 fff5 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34070a:	6802      	ldr	r2, [r0, #0]
  34070c:	23d4      	movs	r3, #212
  34070e:	2197      	movs	r1, #151
  340710:	58d3      	ldr	r3, [r2, r3]
  340712:	4798      	blx	r3
  340714:	4643      	mov	r3, r8
  340716:	18ef      	adds	r7, r5, r3
  340718:	1c20      	adds	r0, r4, #0
  34071a:	1c39      	adds	r1, r7, #0
  34071c:	f0a9 ffea 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  340720:	2800      	cmp	r0, #0
  340722:	d008      	beq.n	340736 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xea>
  340724:	1c39      	adds	r1, r7, #0
  340726:	1c20      	adds	r0, r4, #0
  340728:	f0a9 ffe4 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34072c:	6802      	ldr	r2, [r0, #0]
  34072e:	23d4      	movs	r3, #212
  340730:	2197      	movs	r1, #151
  340732:	58d3      	ldr	r3, [r2, r3]
  340734:	4798      	blx	r3
  340736:	4653      	mov	r3, sl
  340738:	18ef      	adds	r7, r5, r3
  34073a:	1c20      	adds	r0, r4, #0
  34073c:	1c39      	adds	r1, r7, #0
  34073e:	f0a9 ffd9 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  340742:	2800      	cmp	r0, #0
  340744:	d008      	beq.n	340758 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x10c>
  340746:	1c39      	adds	r1, r7, #0
  340748:	1c20      	adds	r0, r4, #0
  34074a:	f0a9 ffd3 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34074e:	6802      	ldr	r2, [r0, #0]
  340750:	23d4      	movs	r3, #212
  340752:	2197      	movs	r1, #151
  340754:	58d3      	ldr	r3, [r2, r3]
  340756:	4798      	blx	r3
  340758:	4b17      	ldr	r3, [pc, #92]	(3407b8 <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x16c>)
  34075a:	1c20      	adds	r0, r4, #0
  34075c:	18ed      	adds	r5, r5, r3
  34075e:	1c29      	adds	r1, r5, #0
  340760:	f0a9 ffc8 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  340764:	1c29      	adds	r1, r5, #0
  340766:	66f0      	str	r0, [r6, #108]
  340768:	1c20      	adds	r0, r4, #0
  34076a:	f0a9 ffc3 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34076e:	2800      	cmp	r0, #0
  340770:	d003      	beq.n	34077a <_ZN10Helicopter14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x12e>
  340772:	6803      	ldr	r3, [r0, #0]
  340774:	2100      	movs	r1, #0
  340776:	6c9b      	ldr	r3, [r3, #72]
  340778:	4798      	blx	r3
  34077a:	b002      	add	sp, #8
  34077c:	4648      	mov	r0, r9
  34077e:	bc1c      	pop	{r2, r3, r4}
  340780:	4690      	mov	r8, r2
  340782:	4699      	mov	r9, r3
  340784:	46a2      	mov	sl, r4
  340786:	bdf0      	pop	{r4, r5, r6, r7, pc}
  340788:	00333518 	.word	0x00333518
  34078c:	fff4e63c 	.word	0xfff4e63c
  340790:	fff4e64c 	.word	0xfff4e64c
  340794:	fff4e65c 	.word	0xfff4e65c
  340798:	fff4e670 	.word	0xfff4e670
  34079c:	fff4e2cc 	.word	0xfff4e2cc
  3407a0:	fff4e2e4 	.word	0xfff4e2e4
  3407a4:	fff4e2fc 	.word	0xfff4e2fc
  3407a8:	fff4e314 	.word	0xfff4e314
  3407ac:	fff4e32c 	.word	0xfff4e32c
  3407b0:	fff4dfd4 	.word	0xfff4dfd4
  3407b4:	fff4e33c 	.word	0xfff4e33c
  3407b8:	fff4e358 	.word	0xfff4e358
