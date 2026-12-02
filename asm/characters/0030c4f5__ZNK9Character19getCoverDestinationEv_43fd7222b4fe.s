/* _ZNK9Character19getCoverDestinationEv
 * Character::getCoverDestination() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65782
 * Address: 0x0030c4f5  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65782
 * Status: analysis listing
 */

0030c4f4 <_ZNK9Character19getCoverDestinationEv>:
  30c4f4:	23fa      	movs	r3, #250
  30c4f6:	009b      	lsls	r3, r3, #2
  30c4f8:	58cb      	ldr	r3, [r1, r3]
  30c4fa:	6003      	str	r3, [r0, #0]
  30c4fc:	23fb      	movs	r3, #251
  30c4fe:	009b      	lsls	r3, r3, #2
  30c500:	58cb      	ldr	r3, [r1, r3]
  30c502:	6043      	str	r3, [r0, #4]
  30c504:	23fc      	movs	r3, #252
  30c506:	009b      	lsls	r3, r3, #2
  30c508:	58cb      	ldr	r3, [r1, r3]
  30c50a:	6083      	str	r3, [r0, #8]
  30c50c:	4770      	bx	lr
