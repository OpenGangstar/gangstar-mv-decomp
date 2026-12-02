/* _ZNK9Character12isKnockedOutEv
 * Character::isKnockedOut() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59420
 * Address: 0x0030c85d  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59420
 * Status: analysis listing
 */

0030c85c <_ZNK9Character12isKnockedOutEv>:
  30c85c:	23b5      	movs	r3, #181
  30c85e:	00db      	lsls	r3, r3, #3
  30c860:	5cc0      	ldrb	r0, [r0, r3]
  30c862:	4770      	bx	lr
