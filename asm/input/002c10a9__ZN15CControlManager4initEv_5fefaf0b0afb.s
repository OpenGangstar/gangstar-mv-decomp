/* _ZN15CControlManager4initEv
 * CControlManager::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70205
 * Address: 0x002c10a9  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70205
 * Status: analysis listing
 */

002c10a8 <_ZN15CControlManager4initEv>:
  2c10a8:	b570      	push	{r4, r5, r6, lr}
  2c10aa:	4a0e      	ldr	r2, [pc, #56]	(2c10e4 <_ZN15CControlManager4initEv+0x3c>)
  2c10ac:	490e      	ldr	r1, [pc, #56]	(2c10e8 <_ZN15CControlManager4initEv+0x40>)
  2c10ae:	1c04      	adds	r4, r0, #0
  2c10b0:	447a      	add	r2, pc
  2c10b2:	5855      	ldr	r5, [r2, r1]
  2c10b4:	6840      	ldr	r0, [r0, #4]
  2c10b6:	682a      	ldr	r2, [r5, #0]
  2c10b8:	6803      	ldr	r3, [r0, #0]
  2c10ba:	1d11      	adds	r1, r2, #4
  2c10bc:	1e56      	subs	r6, r2, #1
  2c10be:	41b2      	sbcs	r2, r6
  2c10c0:	4252      	negs	r2, r2
  2c10c2:	4011      	ands	r1, r2
  2c10c4:	6a5b      	ldr	r3, [r3, #36]
  2c10c6:	4798      	blx	r3
  2c10c8:	6920      	ldr	r0, [r4, #16]
  2c10ca:	682a      	ldr	r2, [r5, #0]
  2c10cc:	6803      	ldr	r3, [r0, #0]
  2c10ce:	1d11      	adds	r1, r2, #4
  2c10d0:	1e55      	subs	r5, r2, #1
  2c10d2:	41aa      	sbcs	r2, r5
  2c10d4:	4252      	negs	r2, r2
  2c10d6:	6a5b      	ldr	r3, [r3, #36]
  2c10d8:	4011      	ands	r1, r2
  2c10da:	4798      	blx	r3
  2c10dc:	6863      	ldr	r3, [r4, #4]
  2c10de:	6023      	str	r3, [r4, #0]
  2c10e0:	bd70      	pop	{r4, r5, r6, pc}
  2c10e2:	46c0      	nop			(mov r8, r8)
  2c10e4:	003b2ad4 	.word	0x003b2ad4
  2c10e8:	00002844 	.word	0x00002844
