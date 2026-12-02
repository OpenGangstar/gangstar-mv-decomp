/* _ZN7VehicleD0Ev
 * Vehicle::~Vehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56345
 * Address: 0x0034e049  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56345
 * Status: analysis listing
 */

0034e048 <_ZN7VehicleD0Ev>:
  34e048:	b510      	push	{r4, lr}
  34e04a:	1c04      	adds	r4, r0, #0
  34e04c:	f7ff feb0 	bl	34ddb0 <_ZN7VehicleD1Ev>
  34e050:	1c20      	adds	r0, r4, #0
  34e052:	f733 f9e7 	bl	281424 <_ZdlPv>
  34e056:	1c20      	adds	r0, r4, #0
  34e058:	bd10      	pop	{r4, pc}
