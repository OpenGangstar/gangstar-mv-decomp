/* _ZNK9Character11aiGetTargetEv
 * Character::aiGetTarget() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51237
 * Address: 0x0030bf71  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51237
 * Status: analysis listing
 */

0030bf70 <_ZNK9Character11aiGetTargetEv>:
  30bf70:	239b      	movs	r3, #155
  30bf72:	00db      	lsls	r3, r3, #3
  30bf74:	58c0      	ldr	r0, [r0, r3]
  30bf76:	4770      	bx	lr
