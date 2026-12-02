/* _ZN13ScriptCommandIN4Data26StoryWaitCheckpointVehicleEED1Ev
 * ScriptCommand<Data::StoryWaitCheckpointVehicle>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48773
 * Address: 0x002f1265  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48773
 * Status: analysis listing
 */

002f1264 <_ZN13ScriptCommandIN4Data26StoryWaitCheckpointVehicleEED1Ev>:
  2f1264:	b510      	push	{r4, lr}
  2f1266:	4b07      	ldr	r3, [pc, #28]	(2f1284 <_ZN13ScriptCommandIN4Data26StoryWaitCheckpointVehicleEED1Ev+0x20>)
  2f1268:	4a07      	ldr	r2, [pc, #28]	(2f1288 <_ZN13ScriptCommandIN4Data26StoryWaitCheckpointVehicleEED1Ev+0x24>)
  2f126a:	1c04      	adds	r4, r0, #0
  2f126c:	447b      	add	r3, pc
  2f126e:	589a      	ldr	r2, [r3, r2]
  2f1270:	1c13      	adds	r3, r2, #0
  2f1272:	3308      	adds	r3, #8
  2f1274:	323c      	adds	r2, #60
  2f1276:	6003      	str	r3, [r0, #0]
  2f1278:	6082      	str	r2, [r0, #8]
  2f127a:	3008      	adds	r0, #8
  2f127c:	f7ff ffb2 	bl	2f11e4 <_ZN4Data26StoryWaitCheckpointVehicleD2Ev>
  2f1280:	1c20      	adds	r0, r4, #0
  2f1282:	bd10      	pop	{r4, pc}
  2f1284:	00382918 	.word	0x00382918
  2f1288:	000026cc 	.word	0x000026cc
