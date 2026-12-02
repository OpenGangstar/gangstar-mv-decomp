/* _ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleD1Ev
 * ScriptCommands::SystemPreventSpawnInFrontOfVehicle::~SystemPreventSpawnInFrontOfVehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46969
 * Address: 0x002f1559  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46969
 * Status: analysis listing
 */

002f1558 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleD1Ev>:
  2f1558:	b510      	push	{r4, lr}
  2f155a:	4b09      	ldr	r3, [pc, #36]	(2f1580 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleD1Ev+0x28>)
  2f155c:	4a09      	ldr	r2, [pc, #36]	(2f1584 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleD1Ev+0x2c>)
  2f155e:	1c04      	adds	r4, r0, #0
  2f1560:	447b      	add	r3, pc
  2f1562:	589a      	ldr	r2, [r3, r2]
  2f1564:	3208      	adds	r2, #8
  2f1566:	6002      	str	r2, [r0, #0]
  2f1568:	4a07      	ldr	r2, [pc, #28]	(2f1588 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleD1Ev+0x30>)
  2f156a:	589a      	ldr	r2, [r3, r2]
  2f156c:	3208      	adds	r2, #8
  2f156e:	6082      	str	r2, [r0, #8]
  2f1570:	6980      	ldr	r0, [r0, #24]
  2f1572:	2800      	cmp	r0, #0
  2f1574:	d001      	beq.n	2f157a <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleD1Ev+0x22>
  2f1576:	f78f ff4f 	bl	281418 <_ZdaPv>
  2f157a:	1c20      	adds	r0, r4, #0
  2f157c:	bd10      	pop	{r4, pc}
  2f157e:	46c0      	nop			(mov r8, r8)
  2f1580:	00382624 	.word	0x00382624
  2f1584:	00002230 	.word	0x00002230
  2f1588:	00000d54 	.word	0x00000d54
