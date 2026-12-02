/* _ZNK9Character9isCoveredEv
 * Character::isCovered() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61844
 * Address: 0x0030c4e5  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61844
 * Status: analysis listing
 */

0030c4e4 <_ZNK9Character9isCoveredEv>:
  30c4e4:	4b02      	ldr	r3, [pc, #8]	(30c4f0 <_ZNK9Character9isCoveredEv+0xc>)
  30c4e6:	58c0      	ldr	r0, [r0, r3]
  30c4e8:	3802      	subs	r0, #2
  30c4ea:	4243      	negs	r3, r0
  30c4ec:	4158      	adcs	r0, r3
  30c4ee:	4770      	bx	lr
  30c4f0:	00000484 	.word	0x00000484
