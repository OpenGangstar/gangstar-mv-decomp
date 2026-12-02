/* _ZN4Data14VehicleDriveToD1Ev
 * Data::VehicleDriveTo::~VehicleDriveTo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65678
 * Address: 0x002ef8bd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleDriveTo
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65678
 * Status: analysis listing
 */

002ef8bc <_ZN4Data14VehicleDriveToD1Ev>:
  2ef8bc:	b510      	push	{r4, lr}
  2ef8be:	4b09      	ldr	r3, [pc, #36]	(2ef8e4 <_ZN4Data14VehicleDriveToD1Ev+0x28>)
  2ef8c0:	4a09      	ldr	r2, [pc, #36]	(2ef8e8 <_ZN4Data14VehicleDriveToD1Ev+0x2c>)
  2ef8c2:	1c04      	adds	r4, r0, #0
  2ef8c4:	447b      	add	r3, pc
  2ef8c6:	589a      	ldr	r2, [r3, r2]
  2ef8c8:	3208      	adds	r2, #8
  2ef8ca:	6002      	str	r2, [r0, #0]
  2ef8cc:	68c0      	ldr	r0, [r0, #12]
  2ef8ce:	2800      	cmp	r0, #0
  2ef8d0:	d001      	beq.n	2ef8d6 <_ZN4Data14VehicleDriveToD1Ev+0x1a>
  2ef8d2:	f791 fda1 	bl	281418 <_ZdaPv>
  2ef8d6:	69a0      	ldr	r0, [r4, #24]
  2ef8d8:	2800      	cmp	r0, #0
  2ef8da:	d001      	beq.n	2ef8e0 <_ZN4Data14VehicleDriveToD1Ev+0x24>
  2ef8dc:	f791 fd9c 	bl	281418 <_ZdaPv>
  2ef8e0:	1c20      	adds	r0, r4, #0
  2ef8e2:	bd10      	pop	{r4, pc}
  2ef8e4:	003842c0 	.word	0x003842c0
  2ef8e8:	00002bf8 	.word	0x00002bf8
