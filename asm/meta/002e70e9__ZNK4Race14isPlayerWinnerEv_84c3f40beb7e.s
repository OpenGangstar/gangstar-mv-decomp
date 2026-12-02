/* _ZNK4Race14isPlayerWinnerEv
 * Race::isPlayerWinner() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50744
 * Address: 0x002e70e9  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Race
 * Source file candidate: Race.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50744
 * Status: analysis listing
 */

002e70e8 <_ZNK4Race14isPlayerWinnerEv>:
  2e70e8:	6900      	ldr	r0, [r0, #16]
  2e70ea:	3801      	subs	r0, #1
  2e70ec:	4243      	negs	r3, r0
  2e70ee:	4158      	adcs	r0, r3
  2e70f0:	4770      	bx	lr
