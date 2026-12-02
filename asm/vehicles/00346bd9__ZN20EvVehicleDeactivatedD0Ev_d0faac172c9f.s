/* _ZN20EvVehicleDeactivatedD0Ev
 * EvVehicleDeactivated::~EvVehicleDeactivated()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67070
 * Address: 0x00346bd9  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EvVehicleDeactivated
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67070
 * Status: analysis listing
 */

00346bd8 <_ZN20EvVehicleDeactivatedD0Ev>:
  346bd8:	b510      	push	{r4, lr}
  346bda:	4b05      	ldr	r3, [pc, #20]	(346bf0 <_ZN20EvVehicleDeactivatedD0Ev+0x18>)
  346bdc:	4a05      	ldr	r2, [pc, #20]	(346bf4 <_ZN20EvVehicleDeactivatedD0Ev+0x1c>)
  346bde:	1c04      	adds	r4, r0, #0
  346be0:	447b      	add	r3, pc
  346be2:	589a      	ldr	r2, [r3, r2]
  346be4:	3208      	adds	r2, #8
  346be6:	6002      	str	r2, [r0, #0]
  346be8:	f73a fc1c 	bl	281424 <_ZdlPv>
  346bec:	1c20      	adds	r0, r4, #0
  346bee:	bd10      	pop	{r4, pc}
  346bf0:	0032cfa4 	.word	0x0032cfa4
  346bf4:	0000092c 	.word	0x0000092c
