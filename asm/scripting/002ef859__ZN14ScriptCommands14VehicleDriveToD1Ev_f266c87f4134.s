/* _ZN14ScriptCommands14VehicleDriveToD1Ev
 * ScriptCommands::VehicleDriveTo::~VehicleDriveTo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51197
 * Address: 0x002ef859  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51197
 * Status: analysis listing
 */

002ef858 <_ZN14ScriptCommands14VehicleDriveToD1Ev>:
  2ef858:	b510      	push	{r4, lr}
  2ef85a:	4b07      	ldr	r3, [pc, #28]	(2ef878 <_ZN14ScriptCommands14VehicleDriveToD1Ev+0x20>)
  2ef85c:	4a07      	ldr	r2, [pc, #28]	(2ef87c <_ZN14ScriptCommands14VehicleDriveToD1Ev+0x24>)
  2ef85e:	1c04      	adds	r4, r0, #0
  2ef860:	447b      	add	r3, pc
  2ef862:	589a      	ldr	r2, [r3, r2]
  2ef864:	1c13      	adds	r3, r2, #0
  2ef866:	3308      	adds	r3, #8
  2ef868:	323c      	adds	r2, #60
  2ef86a:	6003      	str	r3, [r0, #0]
  2ef86c:	6082      	str	r2, [r0, #8]
  2ef86e:	3008      	adds	r0, #8
  2ef870:	f7ff ffd0 	bl	2ef814 <_ZN4Data14VehicleDriveToD2Ev>
  2ef874:	1c20      	adds	r0, r4, #0
  2ef876:	bd10      	pop	{r4, pc}
  2ef878:	00384324 	.word	0x00384324
  2ef87c:	00002b4c 	.word	0x00002b4c
