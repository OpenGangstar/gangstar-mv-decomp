/* _ZN13ScriptCommandIN4Data34SystemPreventSpawnInFrontOfVehicleEED0Ev
 * ScriptCommand<Data::SystemPreventSpawnInFrontOfVehicle>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68016
 * Address: 0x002f6579  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68016
 * Status: analysis listing
 */

002f6578 <_ZN13ScriptCommandIN4Data34SystemPreventSpawnInFrontOfVehicleEED0Ev>:
  2f6578:	b510      	push	{r4, lr}
  2f657a:	4b0a      	ldr	r3, [pc, #40]	(2f65a4 <_ZN13ScriptCommandIN4Data34SystemPreventSpawnInFrontOfVehicleEED0Ev+0x2c>)
  2f657c:	4a0a      	ldr	r2, [pc, #40]	(2f65a8 <_ZN13ScriptCommandIN4Data34SystemPreventSpawnInFrontOfVehicleEED0Ev+0x30>)
  2f657e:	1c04      	adds	r4, r0, #0
  2f6580:	447b      	add	r3, pc
  2f6582:	589a      	ldr	r2, [r3, r2]
  2f6584:	3208      	adds	r2, #8
  2f6586:	6002      	str	r2, [r0, #0]
  2f6588:	4a08      	ldr	r2, [pc, #32]	(2f65ac <_ZN13ScriptCommandIN4Data34SystemPreventSpawnInFrontOfVehicleEED0Ev+0x34>)
  2f658a:	589a      	ldr	r2, [r3, r2]
  2f658c:	3208      	adds	r2, #8
  2f658e:	6082      	str	r2, [r0, #8]
  2f6590:	6980      	ldr	r0, [r0, #24]
  2f6592:	2800      	cmp	r0, #0
  2f6594:	d001      	beq.n	2f659a <_ZN13ScriptCommandIN4Data34SystemPreventSpawnInFrontOfVehicleEED0Ev+0x22>
  2f6596:	f78a ff3f 	bl	281418 <_ZdaPv>
  2f659a:	1c20      	adds	r0, r4, #0
  2f659c:	f78a ff42 	bl	281424 <_ZdlPv>
  2f65a0:	1c20      	adds	r0, r4, #0
  2f65a2:	bd10      	pop	{r4, pc}
  2f65a4:	0037d604 	.word	0x0037d604
  2f65a8:	00002230 	.word	0x00002230
  2f65ac:	00000d54 	.word	0x00000d54
