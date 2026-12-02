/* _ZNK7Vehicle11isHiVehicleEv
 * Vehicle::isHiVehicle() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71261
 * Address: 0x003464f9  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71261
 * Status: analysis listing
 */

003464f8 <_ZNK7Vehicle11isHiVehicleEv>:
  3464f8:	b510      	push	{r4, lr}
  3464fa:	f7ff fff9 	bl	3464f0 <_ZNK7Vehicle12isLowVehicleEv>
  3464fe:	2301      	movs	r3, #1
  346500:	4058      	eors	r0, r3
  346502:	0600      	lsls	r0, r0, #24
  346504:	0e00      	lsrs	r0, r0, #24
  346506:	bd10      	pop	{r4, pc}
