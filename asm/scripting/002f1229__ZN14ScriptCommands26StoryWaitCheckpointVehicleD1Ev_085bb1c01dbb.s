/* _ZN14ScriptCommands26StoryWaitCheckpointVehicleD1Ev
 * ScriptCommands::StoryWaitCheckpointVehicle::~StoryWaitCheckpointVehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52058
 * Address: 0x002f1229  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52058
 * Status: analysis listing
 */

002f1228 <_ZN14ScriptCommands26StoryWaitCheckpointVehicleD1Ev>:
  2f1228:	b510      	push	{r4, lr}
  2f122a:	4b07      	ldr	r3, [pc, #28]	(2f1248 <_ZN14ScriptCommands26StoryWaitCheckpointVehicleD1Ev+0x20>)
  2f122c:	4a07      	ldr	r2, [pc, #28]	(2f124c <_ZN14ScriptCommands26StoryWaitCheckpointVehicleD1Ev+0x24>)
  2f122e:	1c04      	adds	r4, r0, #0
  2f1230:	447b      	add	r3, pc
  2f1232:	589a      	ldr	r2, [r3, r2]
  2f1234:	1c13      	adds	r3, r2, #0
  2f1236:	3308      	adds	r3, #8
  2f1238:	323c      	adds	r2, #60
  2f123a:	6003      	str	r3, [r0, #0]
  2f123c:	6082      	str	r2, [r0, #8]
  2f123e:	3008      	adds	r0, #8
  2f1240:	f7ff ffd0 	bl	2f11e4 <_ZN4Data26StoryWaitCheckpointVehicleD2Ev>
  2f1244:	1c20      	adds	r0, r4, #0
  2f1246:	bd10      	pop	{r4, pc}
  2f1248:	00382954 	.word	0x00382954
  2f124c:	000026cc 	.word	0x000026cc
