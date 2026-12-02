/* _ZNK9Character9getHealthEv
 * Character::getHealth() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54225
 * Address: 0x0030c03d  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54225
 * Status: analysis listing
 */

0030c03c <_ZNK9Character9getHealthEv>:
  30c03c:	23af      	movs	r3, #175
  30c03e:	00db      	lsls	r3, r3, #3
  30c040:	58c0      	ldr	r0, [r0, r3]
  30c042:	4770      	bx	lr
