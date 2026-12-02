/* _ZNK7Vehicle10isLeftDoorEi
 * Vehicle::isLeftDoor(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67301
 * Address: 0x00346351  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67301
 * Status: analysis listing
 */

00346350 <_ZNK7Vehicle10isLeftDoorEi>:
  346350:	1e48      	subs	r0, r1, #1
  346352:	4243      	negs	r3, r0
  346354:	4158      	adcs	r0, r3
  346356:	4770      	bx	lr
