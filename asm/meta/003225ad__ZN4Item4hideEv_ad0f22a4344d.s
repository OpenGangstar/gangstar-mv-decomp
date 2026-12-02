/* _ZN4Item4hideEv
 * Item::hide()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46168
 * Address: 0x003225ad  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46168
 * Status: analysis listing
 */

003225ac <_ZN4Item4hideEv>:
  3225ac:	b570      	push	{r4, r5, r6, lr}
  3225ae:	6803      	ldr	r3, [r0, #0]
  3225b0:	1c04      	adds	r4, r0, #0
  3225b2:	4d11      	ldr	r5, [pc, #68]	(3225f8 <_ZN4Item4hideEv+0x4c>)
  3225b4:	685b      	ldr	r3, [r3, #4]
  3225b6:	4798      	blx	r3
  3225b8:	88a3      	ldrh	r3, [r4, #4]
  3225ba:	2202      	movs	r2, #2
  3225bc:	1c20      	adds	r0, r4, #0
  3225be:	4393      	bics	r3, r2
  3225c0:	80a3      	strh	r3, [r4, #4]
  3225c2:	447d      	add	r5, pc
  3225c4:	f77c ffd4 	bl	29f570 <_ZNK11LevelObject10getMapIconEv>
  3225c8:	3001      	adds	r0, #1
  3225ca:	d007      	beq.n	3225dc <_ZN4Item4hideEv+0x30>
  3225cc:	6d23      	ldr	r3, [r4, #80]
  3225ce:	2b05      	cmp	r3, #5
  3225d0:	d004      	beq.n	3225dc <_ZN4Item4hideEv+0x30>
  3225d2:	1c20      	adds	r0, r4, #0
  3225d4:	2100      	movs	r1, #0
  3225d6:	2201      	movs	r2, #1
  3225d8:	f794 f9b0 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  3225dc:	6a20      	ldr	r0, [r4, #32]
  3225de:	1c21      	adds	r1, r4, #0
  3225e0:	6803      	ldr	r3, [r0, #0]
  3225e2:	68db      	ldr	r3, [r3, #12]
  3225e4:	4798      	blx	r3
  3225e6:	4b05      	ldr	r3, [pc, #20]	(3225fc <_ZN4Item4hideEv+0x50>)
  3225e8:	1c21      	adds	r1, r4, #0
  3225ea:	2201      	movs	r2, #1
  3225ec:	58eb      	ldr	r3, [r5, r3]
  3225ee:	6818      	ldr	r0, [r3, #0]
  3225f0:	f77b fa4e 	bl	29da90 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  3225f4:	bd70      	pop	{r4, r5, r6, pc}
  3225f6:	46c0      	nop			(mov r8, r8)
  3225f8:	003515c2 	.word	0x003515c2
  3225fc:	000021ac 	.word	0x000021ac
