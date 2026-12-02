/* _ZN14ScriptCommands14VehicleDriveToD0Ev
 * ScriptCommands::VehicleDriveTo::~VehicleDriveTo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65598
 * Address: 0x002f5119  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65598
 * Status: analysis listing
 */

002f5118 <_ZN14ScriptCommands14VehicleDriveToD0Ev>:
  2f5118:	b510      	push	{r4, lr}
  2f511a:	4b09      	ldr	r3, [pc, #36]	(2f5140 <_ZN14ScriptCommands14VehicleDriveToD0Ev+0x28>)
  2f511c:	4a09      	ldr	r2, [pc, #36]	(2f5144 <_ZN14ScriptCommands14VehicleDriveToD0Ev+0x2c>)
  2f511e:	1c04      	adds	r4, r0, #0
  2f5120:	447b      	add	r3, pc
  2f5122:	589a      	ldr	r2, [r3, r2]
  2f5124:	1c13      	adds	r3, r2, #0
  2f5126:	3308      	adds	r3, #8
  2f5128:	323c      	adds	r2, #60
  2f512a:	6003      	str	r3, [r0, #0]
  2f512c:	6082      	str	r2, [r0, #8]
  2f512e:	3008      	adds	r0, #8
  2f5130:	f7fa fb70 	bl	2ef814 <_ZN4Data14VehicleDriveToD2Ev>
  2f5134:	1c20      	adds	r0, r4, #0
  2f5136:	f78c f975 	bl	281424 <_ZdlPv>
  2f513a:	1c20      	adds	r0, r4, #0
  2f513c:	bd10      	pop	{r4, pc}
  2f513e:	46c0      	nop			(mov r8, r8)
  2f5140:	0037ea64 	.word	0x0037ea64
  2f5144:	00002b4c 	.word	0x00002b4c
