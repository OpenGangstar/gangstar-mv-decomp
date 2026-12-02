/* _ZN20EvVehicleDeactivatedD1Ev
 * EvVehicleDeactivated::~EvVehicleDeactivated()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49143
 * Address: 0x003459ed  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EvVehicleDeactivated
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49143
 * Status: analysis listing
 */

003459ec <_ZN20EvVehicleDeactivatedD1Ev>:
  3459ec:	4b03      	ldr	r3, [pc, #12]	(3459fc <_ZN20EvVehicleDeactivatedD1Ev+0x10>)
  3459ee:	4a04      	ldr	r2, [pc, #16]	(345a00 <_ZN20EvVehicleDeactivatedD1Ev+0x14>)
  3459f0:	447b      	add	r3, pc
  3459f2:	589a      	ldr	r2, [r3, r2]
  3459f4:	3208      	adds	r2, #8
  3459f6:	6002      	str	r2, [r0, #0]
  3459f8:	4770      	bx	lr
  3459fa:	46c0      	nop			(mov r8, r8)
  3459fc:	0032e194 	.word	0x0032e194
  345a00:	0000092c 	.word	0x0000092c
