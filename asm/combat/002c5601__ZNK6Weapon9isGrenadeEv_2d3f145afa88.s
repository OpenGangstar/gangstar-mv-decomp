/* _ZNK6Weapon9isGrenadeEv
 * Weapon::isGrenade() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68515
 * Address: 0x002c5601  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68515
 * Status: analysis listing
 */

002c5600 <_ZNK6Weapon9isGrenadeEv>:
  2c5600:	6b80      	ldr	r0, [r0, #56]
  2c5602:	2201      	movs	r2, #1
  2c5604:	2300      	movs	r3, #0
  2c5606:	380c      	subs	r0, #12
  2c5608:	4282      	cmp	r2, r0
  2c560a:	415b      	adcs	r3, r3
  2c560c:	1c18      	adds	r0, r3, #0
  2c560e:	4770      	bx	lr
