/* _ZNK12StateMachine11recurseDrawEv
 * StateMachine::recurseDraw() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64495
 * Address: 0x0028e09d  Size: 0x42
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: StateMachine.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64495
 * Status: analysis listing
 */

0028e09c <_ZNK12StateMachine11recurseDrawEv>:
  28e09c:	b570      	push	{r4, r5, r6, lr}
  28e09e:	2324      	movs	r3, #36
  28e0a0:	5cc3      	ldrb	r3, [r0, r3]
  28e0a2:	1c04      	adds	r4, r0, #0
  28e0a4:	2b00      	cmp	r3, #0
  28e0a6:	d006      	beq.n	28e0b6 <_ZNK12StateMachine11recurseDrawEv+0x1a>
  28e0a8:	6a05      	ldr	r5, [r0, #32]
  28e0aa:	1c2b      	adds	r3, r5, #0
  28e0ac:	1c6a      	adds	r2, r5, #1
  28e0ae:	d00d      	beq.n	28e0cc <_ZNK12StateMachine11recurseDrawEv+0x30>
  28e0b0:	2b00      	cmp	r3, #0
  28e0b2:	d101      	bne.n	28e0b8 <_ZNK12StateMachine11recurseDrawEv+0x1c>
  28e0b4:	6225      	str	r5, [r4, #32]
  28e0b6:	bd70      	pop	{r4, r5, r6, pc}
  28e0b8:	68e2      	ldr	r2, [r4, #12]
  28e0ba:	3b01      	subs	r3, #1
  28e0bc:	6223      	str	r3, [r4, #32]
  28e0be:	009b      	lsls	r3, r3, #2
  28e0c0:	5898      	ldr	r0, [r3, r2]
  28e0c2:	1c21      	adds	r1, r4, #0
  28e0c4:	6803      	ldr	r3, [r0, #0]
  28e0c6:	69db      	ldr	r3, [r3, #28]
  28e0c8:	4798      	blx	r3
  28e0ca:	e7f3      	b.n	28e0b4 <_ZNK12StateMachine11recurseDrawEv+0x18>
  28e0cc:	6902      	ldr	r2, [r0, #16]
  28e0ce:	68c3      	ldr	r3, [r0, #12]
  28e0d0:	1ad3      	subs	r3, r2, r3
  28e0d2:	109b      	asrs	r3, r3, #2
  28e0d4:	3b01      	subs	r3, #1
  28e0d6:	6203      	str	r3, [r0, #32]
  28e0d8:	2b00      	cmp	r3, #0
  28e0da:	d0eb      	beq.n	28e0b4 <_ZNK12StateMachine11recurseDrawEv+0x18>
  28e0dc:	e7ec      	b.n	28e0b8 <_ZNK12StateMachine11recurseDrawEv+0x1c>
