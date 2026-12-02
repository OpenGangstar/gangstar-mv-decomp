/* _ZN18EvVehicleDestroyedD1Ev
 * EvVehicleDestroyed::~EvVehicleDestroyed()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67919
 * Address: 0x003459d5  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EvVehicleDestroyed
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67919
 * Status: analysis listing
 */

003459d4 <_ZN18EvVehicleDestroyedD1Ev>:
  3459d4:	4b03      	ldr	r3, [pc, #12]	(3459e4 <_ZN18EvVehicleDestroyedD1Ev+0x10>)
  3459d6:	4a04      	ldr	r2, [pc, #16]	(3459e8 <_ZN18EvVehicleDestroyedD1Ev+0x14>)
  3459d8:	447b      	add	r3, pc
  3459da:	589a      	ldr	r2, [r3, r2]
  3459dc:	3208      	adds	r2, #8
  3459de:	6002      	str	r2, [r0, #0]
  3459e0:	4770      	bx	lr
  3459e2:	46c0      	nop			(mov r8, r8)
  3459e4:	0032e1ac 	.word	0x0032e1ac
  3459e8:	0000092c 	.word	0x0000092c
