/* _ZNK9Character7getBodyEv
 * Character::getBody() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55049
 * Address: 0x0030bfed  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55049
 * Status: analysis listing
 */

0030bfec <_ZNK9Character7getBodyEv>:
  30bfec:	23aa      	movs	r3, #170
  30bfee:	00db      	lsls	r3, r3, #3
  30bff0:	58c0      	ldr	r0, [r0, r3]
  30bff2:	4770      	bx	lr
