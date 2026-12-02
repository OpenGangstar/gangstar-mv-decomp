/* _ZNK6Weapon11isTwoHandedEv
 * Weapon::isTwoHanded() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58809
 * Address: 0x002c5589  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58809
 * Status: analysis listing
 */

002c5588 <_ZNK6Weapon11isTwoHandedEv>:
  2c5588:	6e40      	ldr	r0, [r0, #100]
  2c558a:	0740      	lsls	r0, r0, #29
  2c558c:	0fc0      	lsrs	r0, r0, #31
  2c558e:	4770      	bx	lr
