/* _ZNK6Weapon12isProjectileEv
 * Weapon::isProjectile() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56946
 * Address: 0x002c55e1  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56946
 * Status: analysis listing
 */

002c55e0 <_ZNK6Weapon12isProjectileEv>:
  2c55e0:	6b80      	ldr	r0, [r0, #56]
  2c55e2:	2202      	movs	r2, #2
  2c55e4:	2300      	movs	r3, #0
  2c55e6:	380b      	subs	r0, #11
  2c55e8:	4282      	cmp	r2, r0
  2c55ea:	415b      	adcs	r3, r3
  2c55ec:	1c18      	adds	r0, r3, #0
  2c55ee:	4770      	bx	lr
