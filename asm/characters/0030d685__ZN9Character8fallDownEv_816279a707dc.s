/* _ZN9Character8fallDownEv
 * Character::fallDown()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59040
 * Address: 0x0030d685  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59040
 * Status: analysis listing
 */

0030d684 <_ZN9Character8fallDownEv>:
  30d684:	b570      	push	{r4, r5, r6, lr}
  30d686:	4d09      	ldr	r5, [pc, #36]	(30d6ac <_ZN9Character8fallDownEv+0x28>)
  30d688:	1c04      	adds	r4, r0, #0
  30d68a:	5943      	ldr	r3, [r0, r5]
  30d68c:	2b00      	cmp	r3, #0
  30d68e:	d10b      	bne.n	30d6a8 <_ZN9Character8fallDownEv+0x24>
  30d690:	f774 feba 	bl	282408 <_ZN11Application11GetInstanceEv>
  30d694:	4b06      	ldr	r3, [pc, #24]	(30d6b0 <_ZN9Character8fallDownEv+0x2c>)
  30d696:	58c3      	ldr	r3, [r0, r3]
  30d698:	6a18      	ldr	r0, [r3, #32]
  30d69a:	6803      	ldr	r3, [r0, #0]
  30d69c:	691b      	ldr	r3, [r3, #16]
  30d69e:	4798      	blx	r3
  30d6a0:	4b04      	ldr	r3, [pc, #16]	(30d6b4 <_ZN9Character8fallDownEv+0x30>)
  30d6a2:	2201      	movs	r2, #1
  30d6a4:	5160      	str	r0, [r4, r5]
  30d6a6:	54e2      	strb	r2, [r4, r3]
  30d6a8:	bd70      	pop	{r4, r5, r6, pc}
  30d6aa:	46c0      	nop			(mov r8, r8)
  30d6ac:	000005ac 	.word	0x000005ac
  30d6b0:	000179bc 	.word	0x000179bc
  30d6b4:	000005a6 	.word	0x000005a6
