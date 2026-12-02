/* _ZN4Data26StoryWaitCheckpointVehicleD1Ev
 * Data::StoryWaitCheckpointVehicle::~StoryWaitCheckpointVehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56882
 * Address: 0x002f128d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitCheckpointVehicle
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56882
 * Status: analysis listing
 */

002f128c <_ZN4Data26StoryWaitCheckpointVehicleD1Ev>:
  2f128c:	b510      	push	{r4, lr}
  2f128e:	4b09      	ldr	r3, [pc, #36]	(2f12b4 <_ZN4Data26StoryWaitCheckpointVehicleD1Ev+0x28>)
  2f1290:	4a09      	ldr	r2, [pc, #36]	(2f12b8 <_ZN4Data26StoryWaitCheckpointVehicleD1Ev+0x2c>)
  2f1292:	1c04      	adds	r4, r0, #0
  2f1294:	447b      	add	r3, pc
  2f1296:	589a      	ldr	r2, [r3, r2]
  2f1298:	3208      	adds	r2, #8
  2f129a:	6002      	str	r2, [r0, #0]
  2f129c:	68c0      	ldr	r0, [r0, #12]
  2f129e:	2800      	cmp	r0, #0
  2f12a0:	d001      	beq.n	2f12a6 <_ZN4Data26StoryWaitCheckpointVehicleD1Ev+0x1a>
  2f12a2:	f790 f8b9 	bl	281418 <_ZdaPv>
  2f12a6:	69e0      	ldr	r0, [r4, #28]
  2f12a8:	2800      	cmp	r0, #0
  2f12aa:	d001      	beq.n	2f12b0 <_ZN4Data26StoryWaitCheckpointVehicleD1Ev+0x24>
  2f12ac:	f790 f8b4 	bl	281418 <_ZdaPv>
  2f12b0:	1c20      	adds	r0, r4, #0
  2f12b2:	bd10      	pop	{r4, pc}
  2f12b4:	003828f0 	.word	0x003828f0
  2f12b8:	000019a4 	.word	0x000019a4
