/* _ZN14ScriptCommands26StoryWaitCheckpointVehicleD0Ev
 * ScriptCommands::StoryWaitCheckpointVehicle::~StoryWaitCheckpointVehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70537
 * Address: 0x002f4eb5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70537
 * Status: analysis listing
 */

002f4eb4 <_ZN14ScriptCommands26StoryWaitCheckpointVehicleD0Ev>:
  2f4eb4:	b510      	push	{r4, lr}
  2f4eb6:	4b09      	ldr	r3, [pc, #36]	(2f4edc <_ZN14ScriptCommands26StoryWaitCheckpointVehicleD0Ev+0x28>)
  2f4eb8:	4a09      	ldr	r2, [pc, #36]	(2f4ee0 <_ZN14ScriptCommands26StoryWaitCheckpointVehicleD0Ev+0x2c>)
  2f4eba:	1c04      	adds	r4, r0, #0
  2f4ebc:	447b      	add	r3, pc
  2f4ebe:	589a      	ldr	r2, [r3, r2]
  2f4ec0:	1c13      	adds	r3, r2, #0
  2f4ec2:	3308      	adds	r3, #8
  2f4ec4:	323c      	adds	r2, #60
  2f4ec6:	6003      	str	r3, [r0, #0]
  2f4ec8:	6082      	str	r2, [r0, #8]
  2f4eca:	3008      	adds	r0, #8
  2f4ecc:	f7fc f98a 	bl	2f11e4 <_ZN4Data26StoryWaitCheckpointVehicleD2Ev>
  2f4ed0:	1c20      	adds	r0, r4, #0
  2f4ed2:	f78c faa7 	bl	281424 <_ZdlPv>
  2f4ed6:	1c20      	adds	r0, r4, #0
  2f4ed8:	bd10      	pop	{r4, pc}
  2f4eda:	46c0      	nop			(mov r8, r8)
  2f4edc:	0037ecc8 	.word	0x0037ecc8
  2f4ee0:	000026cc 	.word	0x000026cc
