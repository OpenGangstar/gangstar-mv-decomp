/* _ZNK6Weapon7isMeleeEv
 * Weapon::isMelee() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50447
 * Address: 0x002c55f1  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50447
 * Status: analysis listing
 */

002c55f0 <_ZNK6Weapon7isMeleeEv>:
  2c55f0:	6b80      	ldr	r0, [r0, #56]
  2c55f2:	2201      	movs	r2, #1
  2c55f4:	2300      	movs	r3, #0
  2c55f6:	3801      	subs	r0, #1
  2c55f8:	4282      	cmp	r2, r0
  2c55fa:	415b      	adcs	r3, r3
  2c55fc:	1c18      	adds	r0, r3, #0
  2c55fe:	4770      	bx	lr
