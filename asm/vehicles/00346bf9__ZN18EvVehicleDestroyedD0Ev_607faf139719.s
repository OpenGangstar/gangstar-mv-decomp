/* _ZN18EvVehicleDestroyedD0Ev
 * EvVehicleDestroyed::~EvVehicleDestroyed()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56945
 * Address: 0x00346bf9  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EvVehicleDestroyed
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56945
 * Status: analysis listing
 */

00346bf8 <_ZN18EvVehicleDestroyedD0Ev>:
  346bf8:	b510      	push	{r4, lr}
  346bfa:	4b05      	ldr	r3, [pc, #20]	(346c10 <_ZN18EvVehicleDestroyedD0Ev+0x18>)
  346bfc:	4a05      	ldr	r2, [pc, #20]	(346c14 <_ZN18EvVehicleDestroyedD0Ev+0x1c>)
  346bfe:	1c04      	adds	r4, r0, #0
  346c00:	447b      	add	r3, pc
  346c02:	589a      	ldr	r2, [r3, r2]
  346c04:	3208      	adds	r2, #8
  346c06:	6002      	str	r2, [r0, #0]
  346c08:	f73a fc0c 	bl	281424 <_ZdlPv>
  346c0c:	1c20      	adds	r0, r4, #0
  346c0e:	bd10      	pop	{r4, pc}
  346c10:	0032cf84 	.word	0x0032cf84
  346c14:	0000092c 	.word	0x0000092c
