/* _ZNK9Character15isCurrentPlayerEv
 * Character::isCurrentPlayer() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53806
 * Address: 0x0030c471  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53806
 * Status: analysis listing
 */

0030c470 <_ZNK9Character15isCurrentPlayerEv>:
  30c470:	4b06      	ldr	r3, [pc, #24]	(30c48c <_ZNK9Character15isCurrentPlayerEv+0x1c>)
  30c472:	4a07      	ldr	r2, [pc, #28]	(30c490 <_ZNK9Character15isCurrentPlayerEv+0x20>)
  30c474:	447b      	add	r3, pc
  30c476:	589b      	ldr	r3, [r3, r2]
  30c478:	681a      	ldr	r2, [r3, #0]
  30c47a:	1d13      	adds	r3, r2, #4
  30c47c:	1e51      	subs	r1, r2, #1
  30c47e:	418a      	sbcs	r2, r1
  30c480:	4252      	negs	r2, r2
  30c482:	4013      	ands	r3, r2
  30c484:	1a18      	subs	r0, r3, r0
  30c486:	4243      	negs	r3, r0
  30c488:	4158      	adcs	r0, r3
  30c48a:	4770      	bx	lr
  30c48c:	00367710 	.word	0x00367710
  30c490:	00002844 	.word	0x00002844
