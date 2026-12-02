/* _ZN13ScriptCommandIN4Data26StoryWaitCheckpointVehicleEED0Ev
 * ScriptCommand<Data::StoryWaitCheckpointVehicle>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71509
 * Address: 0x002f4da5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71509
 * Status: analysis listing
 */

002f4da4 <_ZN13ScriptCommandIN4Data26StoryWaitCheckpointVehicleEED0Ev>:
  2f4da4:	b510      	push	{r4, lr}
  2f4da6:	4b09      	ldr	r3, [pc, #36]	(2f4dcc <_ZN13ScriptCommandIN4Data26StoryWaitCheckpointVehicleEED0Ev+0x28>)
  2f4da8:	4a09      	ldr	r2, [pc, #36]	(2f4dd0 <_ZN13ScriptCommandIN4Data26StoryWaitCheckpointVehicleEED0Ev+0x2c>)
  2f4daa:	1c04      	adds	r4, r0, #0
  2f4dac:	447b      	add	r3, pc
  2f4dae:	589a      	ldr	r2, [r3, r2]
  2f4db0:	1c13      	adds	r3, r2, #0
  2f4db2:	3308      	adds	r3, #8
  2f4db4:	323c      	adds	r2, #60
  2f4db6:	6003      	str	r3, [r0, #0]
  2f4db8:	6082      	str	r2, [r0, #8]
  2f4dba:	3008      	adds	r0, #8
  2f4dbc:	f7fc fa12 	bl	2f11e4 <_ZN4Data26StoryWaitCheckpointVehicleD2Ev>
  2f4dc0:	1c20      	adds	r0, r4, #0
  2f4dc2:	f78c fb2f 	bl	281424 <_ZdlPv>
  2f4dc6:	1c20      	adds	r0, r4, #0
  2f4dc8:	bd10      	pop	{r4, pc}
  2f4dca:	46c0      	nop			(mov r8, r8)
  2f4dcc:	0037edd8 	.word	0x0037edd8
  2f4dd0:	000026cc 	.word	0x000026cc
