/* _ZN9Character10onAttackedEv
 * Character::onAttacked()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52872
 * Address: 0x0030d609  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52872
 * Status: analysis listing
 */

0030d608 <_ZN9Character10onAttackedEv>:
  30d608:	b570      	push	{r4, r5, r6, lr}
  30d60a:	1c05      	adds	r5, r0, #0
  30d60c:	f774 fefc 	bl	282408 <_ZN11Application11GetInstanceEv>
  30d610:	4b0b      	ldr	r3, [pc, #44]	(30d640 <_ZN9Character10onAttackedEv+0x38>)
  30d612:	24d4      	movs	r4, #212
  30d614:	00e4      	lsls	r4, r4, #3
  30d616:	58c3      	ldr	r3, [r0, r3]
  30d618:	6a18      	ldr	r0, [r3, #32]
  30d61a:	6803      	ldr	r3, [r0, #0]
  30d61c:	691b      	ldr	r3, [r3, #16]
  30d61e:	4798      	blx	r3
  30d620:	592b      	ldr	r3, [r5, r4]
  30d622:	4a08      	ldr	r2, [pc, #32]	(30d644 <_ZN9Character10onAttackedEv+0x3c>)
  30d624:	1c06      	adds	r6, r0, #0
  30d626:	189b      	adds	r3, r3, r2
  30d628:	4298      	cmp	r0, r3
  30d62a:	d200      	bcs.n	30d62e <_ZN9Character10onAttackedEv+0x26>
  30d62c:	bd70      	pop	{r4, r5, r6, pc}
  30d62e:	1c28      	adds	r0, r5, #0
  30d630:	2106      	movs	r1, #6
  30d632:	f7ff ffbd 	bl	30d5b0 <_ZN9Character5shoutEi>
  30d636:	2800      	cmp	r0, #0
  30d638:	d0f8      	beq.n	30d62c <_ZN9Character10onAttackedEv+0x24>
  30d63a:	512e      	str	r6, [r5, r4]
  30d63c:	e7f6      	b.n	30d62c <_ZN9Character10onAttackedEv+0x24>
  30d63e:	46c0      	nop			(mov r8, r8)
  30d640:	000179bc 	.word	0x000179bc
  30d644:	00002710 	.word	0x00002710
