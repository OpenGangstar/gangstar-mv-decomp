/* _ZN3NPC13grabSceneNodeEiPPPv
 * NPC::grabSceneNode(int, void***)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62963
 * Address: 0x00326845  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62963
 * Status: analysis listing
 */

00326844 <_ZN3NPC13grabSceneNodeEiPPPv>:
  326844:	b570      	push	{r4, r5, r6, lr}
  326846:	b082      	sub	sp, #8
  326848:	aa01      	add	r2, sp, #4
  32684a:	2109      	movs	r1, #9
  32684c:	1c04      	adds	r4, r0, #0
  32684e:	f77b f943 	bl	2a1ad8 <_ZN11LevelObject13grabSceneNodeEiPPPv>
  326852:	9b01      	ldr	r3, [sp, #4]
  326854:	22ba      	movs	r2, #186
  326856:	0092      	lsls	r2, r2, #2
  326858:	6819      	ldr	r1, [r3, #0]
  32685a:	1c06      	adds	r6, r0, #0
  32685c:	25bc      	movs	r5, #188
  32685e:	50a1      	str	r1, [r4, r2]
  326860:	6859      	ldr	r1, [r3, #4]
  326862:	22bb      	movs	r2, #187
  326864:	0092      	lsls	r2, r2, #2
  326866:	50a1      	str	r1, [r4, r2]
  326868:	6898      	ldr	r0, [r3, #8]
  32686a:	00ad      	lsls	r5, r5, #2
  32686c:	22bd      	movs	r2, #189
  32686e:	5160      	str	r0, [r4, r5]
  326870:	68d9      	ldr	r1, [r3, #12]
  326872:	0092      	lsls	r2, r2, #2
  326874:	50a1      	str	r1, [r4, r2]
  326876:	6959      	ldr	r1, [r3, #20]
  326878:	22bf      	movs	r2, #191
  32687a:	0092      	lsls	r2, r2, #2
  32687c:	50a1      	str	r1, [r4, r2]
  32687e:	699b      	ldr	r3, [r3, #24]
  326880:	22c0      	movs	r2, #192
  326882:	0092      	lsls	r2, r2, #2
  326884:	50a3      	str	r3, [r4, r2]
  326886:	6803      	ldr	r3, [r0, #0]
  326888:	2101      	movs	r1, #1
  32688a:	6c9b      	ldr	r3, [r3, #72]
  32688c:	4798      	blx	r3
  32688e:	9a01      	ldr	r2, [sp, #4]
  326890:	4b09      	ldr	r3, [pc, #36]	(3268b8 <_ZN3NPC13grabSceneNodeEiPPPv+0x74>)
  326892:	69d1      	ldr	r1, [r2, #28]
  326894:	50e1      	str	r1, [r4, r3]
  326896:	6a12      	ldr	r2, [r2, #32]
  326898:	23df      	movs	r3, #223
  32689a:	00db      	lsls	r3, r3, #3
  32689c:	50e2      	str	r2, [r4, r3]
  32689e:	f75b fdb3 	bl	282408 <_ZN11Application11GetInstanceEv>
  3268a2:	4b06      	ldr	r3, [pc, #24]	(3268bc <_ZN3NPC13grabSceneNodeEiPPPv+0x78>)
  3268a4:	5961      	ldr	r1, [r4, r5]
  3268a6:	58c3      	ldr	r3, [r0, r3]
  3268a8:	69db      	ldr	r3, [r3, #28]
  3268aa:	6858      	ldr	r0, [r3, #4]
  3268ac:	6803      	ldr	r3, [r0, #0]
  3268ae:	6ddb      	ldr	r3, [r3, #92]
  3268b0:	4798      	blx	r3
  3268b2:	b002      	add	sp, #8
  3268b4:	1c30      	adds	r0, r6, #0
  3268b6:	bd70      	pop	{r4, r5, r6, pc}
  3268b8:	000006f4 	.word	0x000006f4
  3268bc:	000179bc 	.word	0x000179bc
