/* _ZN4Data26StoryWaitCheckpointVehicleD2Ev
 * Data::StoryWaitCheckpointVehicle::~StoryWaitCheckpointVehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65148
 * Address: 0x002f11e5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitCheckpointVehicle
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65148
 * Status: analysis listing
 */

002f11e4 <_ZN4Data26StoryWaitCheckpointVehicleD2Ev>:
  2f11e4:	b510      	push	{r4, lr}
  2f11e6:	4b09      	ldr	r3, [pc, #36]	(2f120c <_ZN4Data26StoryWaitCheckpointVehicleD2Ev+0x28>)
  2f11e8:	4a09      	ldr	r2, [pc, #36]	(2f1210 <_ZN4Data26StoryWaitCheckpointVehicleD2Ev+0x2c>)
  2f11ea:	1c04      	adds	r4, r0, #0
  2f11ec:	447b      	add	r3, pc
  2f11ee:	589a      	ldr	r2, [r3, r2]
  2f11f0:	3208      	adds	r2, #8
  2f11f2:	6002      	str	r2, [r0, #0]
  2f11f4:	68c0      	ldr	r0, [r0, #12]
  2f11f6:	2800      	cmp	r0, #0
  2f11f8:	d001      	beq.n	2f11fe <_ZN4Data26StoryWaitCheckpointVehicleD2Ev+0x1a>
  2f11fa:	f790 f90d 	bl	281418 <_ZdaPv>
  2f11fe:	69e0      	ldr	r0, [r4, #28]
  2f1200:	2800      	cmp	r0, #0
  2f1202:	d001      	beq.n	2f1208 <_ZN4Data26StoryWaitCheckpointVehicleD2Ev+0x24>
  2f1204:	f790 f908 	bl	281418 <_ZdaPv>
  2f1208:	1c20      	adds	r0, r4, #0
  2f120a:	bd10      	pop	{r4, pc}
  2f120c:	00382998 	.word	0x00382998
  2f1210:	000019a4 	.word	0x000019a4
