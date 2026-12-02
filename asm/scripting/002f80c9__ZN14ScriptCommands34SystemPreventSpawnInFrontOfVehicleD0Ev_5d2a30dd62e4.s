/* _ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleD0Ev
 * ScriptCommands::SystemPreventSpawnInFrontOfVehicle::~SystemPreventSpawnInFrontOfVehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62152
 * Address: 0x002f80c9  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62152
 * Status: analysis listing
 */

002f80c8 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleD0Ev>:
  2f80c8:	b510      	push	{r4, lr}
  2f80ca:	4b0a      	ldr	r3, [pc, #40]	(2f80f4 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleD0Ev+0x2c>)
  2f80cc:	4a0a      	ldr	r2, [pc, #40]	(2f80f8 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleD0Ev+0x30>)
  2f80ce:	1c04      	adds	r4, r0, #0
  2f80d0:	447b      	add	r3, pc
  2f80d2:	589a      	ldr	r2, [r3, r2]
  2f80d4:	3208      	adds	r2, #8
  2f80d6:	6002      	str	r2, [r0, #0]
  2f80d8:	4a08      	ldr	r2, [pc, #32]	(2f80fc <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleD0Ev+0x34>)
  2f80da:	589a      	ldr	r2, [r3, r2]
  2f80dc:	3208      	adds	r2, #8
  2f80de:	6082      	str	r2, [r0, #8]
  2f80e0:	6980      	ldr	r0, [r0, #24]
  2f80e2:	2800      	cmp	r0, #0
  2f80e4:	d001      	beq.n	2f80ea <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleD0Ev+0x22>
  2f80e6:	f789 f997 	bl	281418 <_ZdaPv>
  2f80ea:	1c20      	adds	r0, r4, #0
  2f80ec:	f789 f99a 	bl	281424 <_ZdlPv>
  2f80f0:	1c20      	adds	r0, r4, #0
  2f80f2:	bd10      	pop	{r4, pc}
  2f80f4:	0037bab4 	.word	0x0037bab4
  2f80f8:	00002230 	.word	0x00002230
  2f80fc:	00000d54 	.word	0x00000d54
