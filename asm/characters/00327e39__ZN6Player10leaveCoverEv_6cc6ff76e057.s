/* _ZN6Player10leaveCoverEv
 * Player::leaveCover()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65260
 * Address: 0x00327e39  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65260
 * Status: analysis listing
 */

00327e38 <_ZN6Player10leaveCoverEv>:
  327e38:	b570      	push	{r4, r5, r6, lr}
  327e3a:	1d05      	adds	r5, r0, #4
  327e3c:	1c04      	adds	r4, r0, #0
  327e3e:	1c28      	adds	r0, r5, #0
  327e40:	f7e4 fb16 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  327e44:	2800      	cmp	r0, #0
  327e46:	d002      	beq.n	327e4e <_ZN6Player10leaveCoverEv+0x16>
  327e48:	4b07      	ldr	r3, [pc, #28]	(327e68 <_ZN6Player10leaveCoverEv+0x30>)
  327e4a:	2204      	movs	r2, #4
  327e4c:	50e2      	str	r2, [r4, r3]
  327e4e:	2391      	movs	r3, #145
  327e50:	00db      	lsls	r3, r3, #3
  327e52:	58e3      	ldr	r3, [r4, r3]
  327e54:	2b00      	cmp	r3, #0
  327e56:	d003      	beq.n	327e60 <_ZN6Player10leaveCoverEv+0x28>
  327e58:	1c20      	adds	r0, r4, #0
  327e5a:	4904      	ldr	r1, [pc, #16]	(327e6c <_ZN6Player10leaveCoverEv+0x34>)
  327e5c:	f7ff fd84 	bl	327968 <_ZN6Player16setCollisionMaskEi>
  327e60:	1c28      	adds	r0, r5, #0
  327e62:	f7eb fe1d 	bl	313aa0 <_ZN9Character10leaveCoverEv>
  327e66:	bd70      	pop	{r4, r5, r6, pc}
  327e68:	0000079c 	.word	0x0000079c
  327e6c:	0000ffff 	.word	0x0000ffff
