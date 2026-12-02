/* _ZN3NPC13dropSceneNodeEv
 * NPC::dropSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62347
 * Address: 0x003267e5  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62347
 * Status: analysis listing
 */

003267e4 <_ZN3NPC13dropSceneNodeEv>:
  3267e4:	b570      	push	{r4, r5, r6, lr}
  3267e6:	1c04      	adds	r4, r0, #0
  3267e8:	6900      	ldr	r0, [r0, #16]
  3267ea:	25bc      	movs	r5, #188
  3267ec:	00ad      	lsls	r5, r5, #2
  3267ee:	6803      	ldr	r3, [r0, #0]
  3267f0:	5961      	ldr	r1, [r4, r5]
  3267f2:	6ddb      	ldr	r3, [r3, #92]
  3267f4:	4798      	blx	r3
  3267f6:	1c20      	adds	r0, r4, #0
  3267f8:	f77b fafc 	bl	2a1df4 <_ZN11LevelObject13dropSceneNodeEv>
  3267fc:	23ba      	movs	r3, #186
  3267fe:	009b      	lsls	r3, r3, #2
  326800:	2200      	movs	r2, #0
  326802:	5960      	ldr	r0, [r4, r5]
  326804:	50e2      	str	r2, [r4, r3]
  326806:	23bb      	movs	r3, #187
  326808:	009b      	lsls	r3, r3, #2
  32680a:	50e2      	str	r2, [r4, r3]
  32680c:	2800      	cmp	r0, #0
  32680e:	d003      	beq.n	326818 <_ZN3NPC13dropSceneNodeEv+0x34>
  326810:	6803      	ldr	r3, [r0, #0]
  326812:	2100      	movs	r1, #0
  326814:	6c9b      	ldr	r3, [r3, #72]
  326816:	4798      	blx	r3
  326818:	22bc      	movs	r2, #188
  32681a:	2300      	movs	r3, #0
  32681c:	0092      	lsls	r2, r2, #2
  32681e:	50a3      	str	r3, [r4, r2]
  326820:	22bd      	movs	r2, #189
  326822:	0092      	lsls	r2, r2, #2
  326824:	50a3      	str	r3, [r4, r2]
  326826:	22bf      	movs	r2, #191
  326828:	0092      	lsls	r2, r2, #2
  32682a:	50a3      	str	r3, [r4, r2]
  32682c:	22c0      	movs	r2, #192
  32682e:	0092      	lsls	r2, r2, #2
  326830:	50a3      	str	r3, [r4, r2]
  326832:	22df      	movs	r2, #223
  326834:	00d2      	lsls	r2, r2, #3
  326836:	50a3      	str	r3, [r4, r2]
  326838:	4a01      	ldr	r2, [pc, #4]	(326840 <_ZN3NPC13dropSceneNodeEv+0x5c>)
  32683a:	50a3      	str	r3, [r4, r2]
  32683c:	bd70      	pop	{r4, r5, r6, pc}
  32683e:	46c0      	nop			(mov r8, r8)
  326840:	000006f4 	.word	0x000006f4
