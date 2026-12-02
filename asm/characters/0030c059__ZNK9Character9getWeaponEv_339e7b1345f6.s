/* _ZNK9Character9getWeaponEv
 * Character::getWeapon() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58201
 * Address: 0x0030c059  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58201
 * Status: analysis listing
 */

0030c058 <_ZNK9Character9getWeaponEv>:
  30c058:	23d6      	movs	r3, #214
  30c05a:	00db      	lsls	r3, r3, #3
  30c05c:	58c0      	ldr	r0, [r0, r3]
  30c05e:	4770      	bx	lr
