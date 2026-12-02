/* _ZN7Vehicle9setDriverEP9Character
 * Vehicle::setDriver(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72288
 * Address: 0x00346699  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72288
 * Status: analysis listing
 */

00346698 <_ZN7Vehicle9setDriverEP9Character>:
  346698:	23a0      	movs	r3, #160
  34669a:	009b      	lsls	r3, r3, #2
  34669c:	50c1      	str	r1, [r0, r3]
  34669e:	4770      	bx	lr
