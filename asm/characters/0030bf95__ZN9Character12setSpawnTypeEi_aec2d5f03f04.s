/* _ZN9Character12setSpawnTypeEi
 * Character::setSpawnType(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66613
 * Address: 0x0030bf95  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66613
 * Status: analysis listing
 */

0030bf94 <_ZN9Character12setSpawnTypeEi>:
  30bf94:	23ca      	movs	r3, #202
  30bf96:	00db      	lsls	r3, r3, #3
  30bf98:	50c1      	str	r1, [r0, r3]
  30bf9a:	4770      	bx	lr
