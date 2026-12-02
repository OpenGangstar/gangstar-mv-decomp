/* _ZN4Data34SystemPreventSpawnInFrontOfVehicleD1Ev
 * Data::SystemPreventSpawnInFrontOfVehicle::~SystemPreventSpawnInFrontOfVehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70042
 * Address: 0x002f15d5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::SystemPreventSpawnInFrontOfVehicle
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70042
 * Status: analysis listing
 */

002f15d4 <_ZN4Data34SystemPreventSpawnInFrontOfVehicleD1Ev>:
  2f15d4:	b510      	push	{r4, lr}
  2f15d6:	4b07      	ldr	r3, [pc, #28]	(2f15f4 <_ZN4Data34SystemPreventSpawnInFrontOfVehicleD1Ev+0x20>)
  2f15d8:	4a07      	ldr	r2, [pc, #28]	(2f15f8 <_ZN4Data34SystemPreventSpawnInFrontOfVehicleD1Ev+0x24>)
  2f15da:	1c04      	adds	r4, r0, #0
  2f15dc:	447b      	add	r3, pc
  2f15de:	589a      	ldr	r2, [r3, r2]
  2f15e0:	3208      	adds	r2, #8
  2f15e2:	6002      	str	r2, [r0, #0]
  2f15e4:	6900      	ldr	r0, [r0, #16]
  2f15e6:	2800      	cmp	r0, #0
  2f15e8:	d001      	beq.n	2f15ee <_ZN4Data34SystemPreventSpawnInFrontOfVehicleD1Ev+0x1a>
  2f15ea:	f78f ff15 	bl	281418 <_ZdaPv>
  2f15ee:	1c20      	adds	r0, r4, #0
  2f15f0:	bd10      	pop	{r4, pc}
  2f15f2:	46c0      	nop			(mov r8, r8)
  2f15f4:	003825a8 	.word	0x003825a8
  2f15f8:	00000d54 	.word	0x00000d54
