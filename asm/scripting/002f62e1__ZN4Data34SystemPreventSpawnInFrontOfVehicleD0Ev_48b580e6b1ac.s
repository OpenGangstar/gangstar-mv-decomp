/* _ZN4Data34SystemPreventSpawnInFrontOfVehicleD0Ev
 * Data::SystemPreventSpawnInFrontOfVehicle::~SystemPreventSpawnInFrontOfVehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52728
 * Address: 0x002f62e1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::SystemPreventSpawnInFrontOfVehicle
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52728
 * Status: analysis listing
 */

002f62e0 <_ZN4Data34SystemPreventSpawnInFrontOfVehicleD0Ev>:
  2f62e0:	b510      	push	{r4, lr}
  2f62e2:	4b08      	ldr	r3, [pc, #32]	(2f6304 <_ZN4Data34SystemPreventSpawnInFrontOfVehicleD0Ev+0x24>)
  2f62e4:	4a08      	ldr	r2, [pc, #32]	(2f6308 <_ZN4Data34SystemPreventSpawnInFrontOfVehicleD0Ev+0x28>)
  2f62e6:	1c04      	adds	r4, r0, #0
  2f62e8:	447b      	add	r3, pc
  2f62ea:	589a      	ldr	r2, [r3, r2]
  2f62ec:	3208      	adds	r2, #8
  2f62ee:	6002      	str	r2, [r0, #0]
  2f62f0:	6900      	ldr	r0, [r0, #16]
  2f62f2:	2800      	cmp	r0, #0
  2f62f4:	d001      	beq.n	2f62fa <_ZN4Data34SystemPreventSpawnInFrontOfVehicleD0Ev+0x1a>
  2f62f6:	f78b f88f 	bl	281418 <_ZdaPv>
  2f62fa:	1c20      	adds	r0, r4, #0
  2f62fc:	f78b f892 	bl	281424 <_ZdlPv>
  2f6300:	1c20      	adds	r0, r4, #0
  2f6302:	bd10      	pop	{r4, pc}
  2f6304:	0037d89c 	.word	0x0037d89c
  2f6308:	00000d54 	.word	0x00000d54
