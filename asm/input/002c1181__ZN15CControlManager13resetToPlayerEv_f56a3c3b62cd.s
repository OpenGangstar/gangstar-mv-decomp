/* _ZN15CControlManager13resetToPlayerEv
 * CControlManager::resetToPlayer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47805
 * Address: 0x002c1181  Size: 0x84
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47805
 * Status: analysis listing
 */

002c1180 <_ZN15CControlManager13resetToPlayerEv>:
  2c1180:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2c1182:	4c1e      	ldr	r4, [pc, #120]	(2c11fc <_ZN15CControlManager13resetToPlayerEv+0x7c>)
  2c1184:	1c05      	adds	r5, r0, #0
  2c1186:	6840      	ldr	r0, [r0, #4]
  2c1188:	447c      	add	r4, pc
  2c118a:	2800      	cmp	r0, #0
  2c118c:	d00a      	beq.n	2c11a4 <_ZN15CControlManager13resetToPlayerEv+0x24>
  2c118e:	4a1c      	ldr	r2, [pc, #112]	(2c1200 <_ZN15CControlManager13resetToPlayerEv+0x80>)
  2c1190:	6803      	ldr	r3, [r0, #0]
  2c1192:	58a2      	ldr	r2, [r4, r2]
  2c1194:	6a5b      	ldr	r3, [r3, #36]
  2c1196:	6812      	ldr	r2, [r2, #0]
  2c1198:	1d11      	adds	r1, r2, #4
  2c119a:	1e56      	subs	r6, r2, #1
  2c119c:	41b2      	sbcs	r2, r6
  2c119e:	4252      	negs	r2, r2
  2c11a0:	4011      	ands	r1, r2
  2c11a2:	4798      	blx	r3
  2c11a4:	68ae      	ldr	r6, [r5, #8]
  2c11a6:	2e00      	cmp	r6, #0
  2c11a8:	d00a      	beq.n	2c11c0 <_ZN15CControlManager13resetToPlayerEv+0x40>
  2c11aa:	6833      	ldr	r3, [r6, #0]
  2c11ac:	6a5f      	ldr	r7, [r3, #36]
  2c11ae:	4b14      	ldr	r3, [pc, #80]	(2c1200 <_ZN15CControlManager13resetToPlayerEv+0x80>)
  2c11b0:	58e3      	ldr	r3, [r4, r3]
  2c11b2:	6818      	ldr	r0, [r3, #0]
  2c11b4:	6803      	ldr	r3, [r0, #0]
  2c11b6:	6c5b      	ldr	r3, [r3, #68]
  2c11b8:	4798      	blx	r3
  2c11ba:	1c01      	adds	r1, r0, #0
  2c11bc:	1c30      	adds	r0, r6, #0
  2c11be:	47b8      	blx	r7
  2c11c0:	68ee      	ldr	r6, [r5, #12]
  2c11c2:	2e00      	cmp	r6, #0
  2c11c4:	d00a      	beq.n	2c11dc <_ZN15CControlManager13resetToPlayerEv+0x5c>
  2c11c6:	6833      	ldr	r3, [r6, #0]
  2c11c8:	6a5f      	ldr	r7, [r3, #36]
  2c11ca:	4b0d      	ldr	r3, [pc, #52]	(2c1200 <_ZN15CControlManager13resetToPlayerEv+0x80>)
  2c11cc:	58e3      	ldr	r3, [r4, r3]
  2c11ce:	6818      	ldr	r0, [r3, #0]
  2c11d0:	6803      	ldr	r3, [r0, #0]
  2c11d2:	6c5b      	ldr	r3, [r3, #68]
  2c11d4:	4798      	blx	r3
  2c11d6:	1c01      	adds	r1, r0, #0
  2c11d8:	1c30      	adds	r0, r6, #0
  2c11da:	47b8      	blx	r7
  2c11dc:	6928      	ldr	r0, [r5, #16]
  2c11de:	2800      	cmp	r0, #0
  2c11e0:	d00a      	beq.n	2c11f8 <_ZN15CControlManager13resetToPlayerEv+0x78>
  2c11e2:	4a07      	ldr	r2, [pc, #28]	(2c1200 <_ZN15CControlManager13resetToPlayerEv+0x80>)
  2c11e4:	6803      	ldr	r3, [r0, #0]
  2c11e6:	58a2      	ldr	r2, [r4, r2]
  2c11e8:	6a5b      	ldr	r3, [r3, #36]
  2c11ea:	6812      	ldr	r2, [r2, #0]
  2c11ec:	1d11      	adds	r1, r2, #4
  2c11ee:	1e54      	subs	r4, r2, #1
  2c11f0:	41a2      	sbcs	r2, r4
  2c11f2:	4252      	negs	r2, r2
  2c11f4:	4011      	ands	r1, r2
  2c11f6:	4798      	blx	r3
  2c11f8:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2c11fa:	46c0      	nop			(mov r8, r8)
  2c11fc:	003b29fc 	.word	0x003b29fc
  2c1200:	00002844 	.word	0x00002844
