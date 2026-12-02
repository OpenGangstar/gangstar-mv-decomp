/* _ZN4Boat13dropSceneNodeEv
 * Boat::dropSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48540
 * Address: 0x00336721  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48540
 * Status: analysis listing
 */

00336720 <_ZN4Boat13dropSceneNodeEv>:
  336720:	b570      	push	{r4, r5, r6, lr}
  336722:	1c04      	adds	r4, r0, #0
  336724:	f015 fa1a 	bl	34bb5c <_ZN7Vehicle13dropSceneNodeEv>
  336728:	4a1e      	ldr	r2, [pc, #120]	(3367a4 <_ZN4Boat13dropSceneNodeEv+0x84>)
  33672a:	2300      	movs	r3, #0
  33672c:	50a3      	str	r3, [r4, r2]
  33672e:	2284      	movs	r2, #132
  336730:	00d2      	lsls	r2, r2, #3
  336732:	50a3      	str	r3, [r4, r2]
  336734:	4a1c      	ldr	r2, [pc, #112]	(3367a8 <_ZN4Boat13dropSceneNodeEv+0x88>)
  336736:	50a3      	str	r3, [r4, r2]
  336738:	f77d f8f6 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  33673c:	2385      	movs	r3, #133
  33673e:	00db      	lsls	r3, r3, #3
  336740:	58e3      	ldr	r3, [r4, r3]
  336742:	1c05      	adds	r5, r0, #0
  336744:	2b00      	cmp	r3, #0
  336746:	d007      	beq.n	336758 <_ZN4Boat13dropSceneNodeEv+0x38>
  336748:	2387      	movs	r3, #135
  33674a:	00db      	lsls	r3, r3, #3
  33674c:	58e1      	ldr	r1, [r4, r3]
  33674e:	2386      	movs	r3, #134
  336750:	00db      	lsls	r3, r3, #3
  336752:	58e2      	ldr	r2, [r4, r3]
  336754:	f77c fe7c 	bl	2b3450 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  336758:	4b14      	ldr	r3, [pc, #80]	(3367ac <_ZN4Boat13dropSceneNodeEv+0x8c>)
  33675a:	58e3      	ldr	r3, [r4, r3]
  33675c:	2b00      	cmp	r3, #0
  33675e:	d007      	beq.n	336770 <_ZN4Boat13dropSceneNodeEv+0x50>
  336760:	2387      	movs	r3, #135
  336762:	00db      	lsls	r3, r3, #3
  336764:	58e1      	ldr	r1, [r4, r3]
  336766:	4b12      	ldr	r3, [pc, #72]	(3367b0 <_ZN4Boat13dropSceneNodeEv+0x90>)
  336768:	1c28      	adds	r0, r5, #0
  33676a:	58e2      	ldr	r2, [r4, r3]
  33676c:	f77c fe70 	bl	2b3450 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  336770:	239f      	movs	r3, #159
  336772:	009b      	lsls	r3, r3, #2
  336774:	58e2      	ldr	r2, [r4, r3]
  336776:	2a00      	cmp	r2, #0
  336778:	d004      	beq.n	336784 <_ZN4Boat13dropSceneNodeEv+0x64>
  33677a:	4b0e      	ldr	r3, [pc, #56]	(3367b4 <_ZN4Boat13dropSceneNodeEv+0x94>)
  33677c:	1c28      	adds	r0, r5, #0
  33677e:	58e1      	ldr	r1, [r4, r3]
  336780:	f77c fe66 	bl	2b3450 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  336784:	2285      	movs	r2, #133
  336786:	2300      	movs	r3, #0
  336788:	00d2      	lsls	r2, r2, #3
  33678a:	50a3      	str	r3, [r4, r2]
  33678c:	4a07      	ldr	r2, [pc, #28]	(3367ac <_ZN4Boat13dropSceneNodeEv+0x8c>)
  33678e:	50a3      	str	r3, [r4, r2]
  336790:	229f      	movs	r2, #159
  336792:	0092      	lsls	r2, r2, #2
  336794:	50a3      	str	r3, [r4, r2]
  336796:	2286      	movs	r2, #134
  336798:	00d2      	lsls	r2, r2, #3
  33679a:	50a3      	str	r3, [r4, r2]
  33679c:	4a04      	ldr	r2, [pc, #16]	(3367b0 <_ZN4Boat13dropSceneNodeEv+0x90>)
  33679e:	50a3      	str	r3, [r4, r2]
  3367a0:	bd70      	pop	{r4, r5, r6, pc}
  3367a2:	46c0      	nop			(mov r8, r8)
  3367a4:	0000041c 	.word	0x0000041c
  3367a8:	00000424 	.word	0x00000424
  3367ac:	0000042c 	.word	0x0000042c
  3367b0:	00000434 	.word	0x00000434
  3367b4:	00000454 	.word	0x00000454
