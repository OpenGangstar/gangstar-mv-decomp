/* _ZN4Item4showEv
 * Item::show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56274
 * Address: 0x00322671  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56274
 * Status: analysis listing
 */

00322670 <_ZN4Item4showEv>:
  322670:	b570      	push	{r4, r5, r6, lr}
  322672:	6803      	ldr	r3, [r0, #0]
  322674:	1c04      	adds	r4, r0, #0
  322676:	2100      	movs	r1, #0
  322678:	681b      	ldr	r3, [r3, #0]
  32267a:	2200      	movs	r2, #0
  32267c:	4798      	blx	r3
  32267e:	88a2      	ldrh	r2, [r4, #4]
  322680:	6ce0      	ldr	r0, [r4, #76]
  322682:	2302      	movs	r3, #2
  322684:	4313      	orrs	r3, r2
  322686:	80a3      	strh	r3, [r4, #4]
  322688:	6803      	ldr	r3, [r0, #0]
  32268a:	4d0f      	ldr	r5, [pc, #60]	(3226c8 <_ZN4Item4showEv+0x58>)
  32268c:	2101      	movs	r1, #1
  32268e:	6c9b      	ldr	r3, [r3, #72]
  322690:	4798      	blx	r3
  322692:	1c20      	adds	r0, r4, #0
  322694:	447d      	add	r5, pc
  322696:	f77c ff6b 	bl	29f570 <_ZNK11LevelObject10getMapIconEv>
  32269a:	3001      	adds	r0, #1
  32269c:	d007      	beq.n	3226ae <_ZN4Item4showEv+0x3e>
  32269e:	6d23      	ldr	r3, [r4, #80]
  3226a0:	2b05      	cmp	r3, #5
  3226a2:	d004      	beq.n	3226ae <_ZN4Item4showEv+0x3e>
  3226a4:	1c20      	adds	r0, r4, #0
  3226a6:	2101      	movs	r1, #1
  3226a8:	2201      	movs	r2, #1
  3226aa:	f794 f947 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  3226ae:	6a20      	ldr	r0, [r4, #32]
  3226b0:	1c21      	adds	r1, r4, #0
  3226b2:	6803      	ldr	r3, [r0, #0]
  3226b4:	68db      	ldr	r3, [r3, #12]
  3226b6:	4798      	blx	r3
  3226b8:	4b04      	ldr	r3, [pc, #16]	(3226cc <_ZN4Item4showEv+0x5c>)
  3226ba:	1c21      	adds	r1, r4, #0
  3226bc:	2200      	movs	r2, #0
  3226be:	58eb      	ldr	r3, [r5, r3]
  3226c0:	6818      	ldr	r0, [r3, #0]
  3226c2:	f77b f9e5 	bl	29da90 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  3226c6:	bd70      	pop	{r4, r5, r6, pc}
  3226c8:	003514f0 	.word	0x003514f0
  3226cc:	000021ac 	.word	0x000021ac
