/* _ZNK6Weapon10getRangeSQEv
 * Weapon::getRangeSQ() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58850
 * Address: 0x002c553d  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58850
 * Status: analysis listing
 */

002c553c <_ZNK6Weapon10getRangeSQEv>:
  2c553c:	6c80      	ldr	r0, [r0, #72]
  2c553e:	1c03      	adds	r3, r0, #0
  2c5540:	4358      	muls	r0, r3
  2c5542:	4770      	bx	lr
