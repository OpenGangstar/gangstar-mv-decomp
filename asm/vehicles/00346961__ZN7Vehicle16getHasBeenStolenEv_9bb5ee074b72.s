/* _ZN7Vehicle16getHasBeenStolenEv
 * Vehicle::getHasBeenStolen()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 45940
 * Address: 0x00346961  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 45940
 * Status: analysis listing
 */

00346960 <_ZN7Vehicle16getHasBeenStolenEv>:
  346960:	2387      	movs	r3, #135
  346962:	009b      	lsls	r3, r3, #2
  346964:	5cc0      	ldrb	r0, [r0, r3]
  346966:	4770      	bx	lr
