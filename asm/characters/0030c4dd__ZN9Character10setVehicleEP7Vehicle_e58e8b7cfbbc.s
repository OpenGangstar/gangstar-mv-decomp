/* _ZN9Character10setVehicleEP7Vehicle
 * Character::setVehicle(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50591
 * Address: 0x0030c4dd  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50591
 * Status: analysis listing
 */

0030c4dc <_ZN9Character10setVehicleEP7Vehicle>:
  30c4dc:	23ab      	movs	r3, #171
  30c4de:	00db      	lsls	r3, r3, #3
  30c4e0:	50c1      	str	r1, [r0, r3]
  30c4e2:	4770      	bx	lr
