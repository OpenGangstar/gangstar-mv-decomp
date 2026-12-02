/* _ZN9Character11hasAttackedEj
 * Character::hasAttacked(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67745
 * Address: 0x0030d6b9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67745
 * Status: analysis listing
 */

0030d6b8 <_ZN9Character11hasAttackedEj>:
  30d6b8:	b570      	push	{r4, r5, r6, lr}
  30d6ba:	1c05      	adds	r5, r0, #0
  30d6bc:	1c0c      	adds	r4, r1, #0
  30d6be:	f774 fea3 	bl	282408 <_ZN11Application11GetInstanceEv>
  30d6c2:	4b07      	ldr	r3, [pc, #28]	(30d6e0 <_ZN9Character11hasAttackedEj+0x28>)
  30d6c4:	58c3      	ldr	r3, [r0, r3]
  30d6c6:	6a18      	ldr	r0, [r3, #32]
  30d6c8:	6803      	ldr	r3, [r0, #0]
  30d6ca:	691b      	ldr	r3, [r3, #16]
  30d6cc:	4798      	blx	r3
  30d6ce:	23d1      	movs	r3, #209
  30d6d0:	00db      	lsls	r3, r3, #3
  30d6d2:	58eb      	ldr	r3, [r5, r3]
  30d6d4:	1ac0      	subs	r0, r0, r3
  30d6d6:	2300      	movs	r3, #0
  30d6d8:	4284      	cmp	r4, r0
  30d6da:	415b      	adcs	r3, r3
  30d6dc:	1c18      	adds	r0, r3, #0
  30d6de:	bd70      	pop	{r4, r5, r6, pc}
  30d6e0:	000179bc 	.word	0x000179bc
