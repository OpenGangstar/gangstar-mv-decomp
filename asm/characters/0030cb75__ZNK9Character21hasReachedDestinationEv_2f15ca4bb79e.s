/* _ZNK9Character21hasReachedDestinationEv
 * Character::hasReachedDestination() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 45965
 * Address: 0x0030cb75  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 45965
 * Status: analysis listing
 */

0030cb74 <_ZNK9Character21hasReachedDestinationEv>:
  30cb74:	23c9      	movs	r3, #201
  30cb76:	00db      	lsls	r3, r3, #3
  30cb78:	5cc0      	ldrb	r0, [r0, r3]
  30cb7a:	4770      	bx	lr
