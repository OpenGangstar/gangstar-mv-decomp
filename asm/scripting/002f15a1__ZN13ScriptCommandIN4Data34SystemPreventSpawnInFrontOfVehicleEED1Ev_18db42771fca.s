/* _ZN13ScriptCommandIN4Data34SystemPreventSpawnInFrontOfVehicleEED1Ev
 * ScriptCommand<Data::SystemPreventSpawnInFrontOfVehicle>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46671
 * Address: 0x002f15a1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46671
 * Status: analysis listing
 */

002f15a0 <_ZN13ScriptCommandIN4Data34SystemPreventSpawnInFrontOfVehicleEED1Ev>:
  2f15a0:	b510      	push	{r4, lr}
  2f15a2:	4b09      	ldr	r3, [pc, #36]	(2f15c8 <_ZN13ScriptCommandIN4Data34SystemPreventSpawnInFrontOfVehicleEED1Ev+0x28>)
  2f15a4:	4a09      	ldr	r2, [pc, #36]	(2f15cc <_ZN13ScriptCommandIN4Data34SystemPreventSpawnInFrontOfVehicleEED1Ev+0x2c>)
  2f15a6:	1c04      	adds	r4, r0, #0
  2f15a8:	447b      	add	r3, pc
  2f15aa:	589a      	ldr	r2, [r3, r2]
  2f15ac:	3208      	adds	r2, #8
  2f15ae:	6002      	str	r2, [r0, #0]
  2f15b0:	4a07      	ldr	r2, [pc, #28]	(2f15d0 <_ZN13ScriptCommandIN4Data34SystemPreventSpawnInFrontOfVehicleEED1Ev+0x30>)
  2f15b2:	589a      	ldr	r2, [r3, r2]
  2f15b4:	3208      	adds	r2, #8
  2f15b6:	6082      	str	r2, [r0, #8]
  2f15b8:	6980      	ldr	r0, [r0, #24]
  2f15ba:	2800      	cmp	r0, #0
  2f15bc:	d001      	beq.n	2f15c2 <_ZN13ScriptCommandIN4Data34SystemPreventSpawnInFrontOfVehicleEED1Ev+0x22>
  2f15be:	f78f ff2b 	bl	281418 <_ZdaPv>
  2f15c2:	1c20      	adds	r0, r4, #0
  2f15c4:	bd10      	pop	{r4, pc}
  2f15c6:	46c0      	nop			(mov r8, r8)
  2f15c8:	003825dc 	.word	0x003825dc
  2f15cc:	00002230 	.word	0x00002230
  2f15d0:	00000d54 	.word	0x00000d54
