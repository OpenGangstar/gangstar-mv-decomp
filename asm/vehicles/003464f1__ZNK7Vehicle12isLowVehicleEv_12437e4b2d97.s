/* _ZNK7Vehicle12isLowVehicleEv
 * Vehicle::isLowVehicle() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63047
 * Address: 0x003464f1  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63047
 * Status: analysis listing
 */

003464f0 <_ZNK7Vehicle12isLowVehicleEv>:
  3464f0:	2393      	movs	r3, #147
  3464f2:	005b      	lsls	r3, r3, #1
  3464f4:	5cc0      	ldrb	r0, [r0, r3]
  3464f6:	4770      	bx	lr
