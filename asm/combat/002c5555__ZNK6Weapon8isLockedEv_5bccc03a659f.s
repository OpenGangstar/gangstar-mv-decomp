/* _ZNK6Weapon8isLockedEv
 * Weapon::isLocked() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60851
 * Address: 0x002c5555  Size: 0x6
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60851
 * Status: analysis listing
 */

002c5554 <_ZNK6Weapon8isLockedEv>:
  2c5554:	23a1      	movs	r3, #161
  2c5556:	5cc0      	ldrb	r0, [r0, r3]
  2c5558:	4770      	bx	lr
