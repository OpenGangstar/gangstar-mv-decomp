/* _ZN4Item6WarmUpEv
 * Item::WarmUp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59148
 * Address: 0x003227f5  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59148
 * Status: analysis listing
 */

003227f4 <_ZN4Item6WarmUpEv>:
  3227f4:	b570      	push	{r4, r5, r6, lr}
  3227f6:	4c0a      	ldr	r4, [pc, #40]	(322820 <_ZN4Item6WarmUpEv+0x2c>)
  3227f8:	1c05      	adds	r5, r0, #0
  3227fa:	f77c ff33 	bl	29f664 <_ZN11LevelObject6WarmUpEv>
  3227fe:	4b09      	ldr	r3, [pc, #36]	(322824 <_ZN4Item6WarmUpEv+0x30>)
  322800:	447c      	add	r4, pc
  322802:	2624      	movs	r6, #36
  322804:	58e4      	ldr	r4, [r4, r3]
  322806:	5dab      	ldrb	r3, [r5, r6]
  322808:	5ce3      	ldrb	r3, [r4, r3]
  32280a:	2bff      	cmp	r3, #255
  32280c:	d007      	beq.n	32281e <_ZN4Item6WarmUpEv+0x2a>
  32280e:	f791 f88b 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  322812:	5dab      	ldrb	r3, [r5, r6]
  322814:	1c2a      	adds	r2, r5, #0
  322816:	5ce1      	ldrb	r1, [r4, r3]
  322818:	2302      	movs	r3, #2
  32281a:	f790 ffb1 	bl	2b3780 <_ZN16SceneNodeManager6manageEiP11LevelObjecti>
  32281e:	bd70      	pop	{r4, r5, r6, pc}
  322820:	00351384 	.word	0x00351384
  322824:	00001e74 	.word	0x00001e74
