/* _ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicle6createEP6Script
 * ScriptCommands::SystemPreventSpawnInFrontOfVehicle::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59054
 * Address: 0x002fb6ad  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59054
 * Status: analysis listing
 */

002fb6ac <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicle6createEP6Script>:
  2fb6ac:	b570      	push	{r4, r5, r6, lr}
  2fb6ae:	4b08      	ldr	r3, [pc, #32]	(2fb6d0 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicle6createEP6Script+0x24>)
  2fb6b0:	4908      	ldr	r1, [pc, #32]	(2fb6d4 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicle6createEP6Script+0x28>)
  2fb6b2:	1c05      	adds	r5, r0, #0
  2fb6b4:	447b      	add	r3, pc
  2fb6b6:	1859      	adds	r1, r3, r1
  2fb6b8:	4a07      	ldr	r2, [pc, #28]	(2fb6d8 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicle6createEP6Script+0x2c>)
  2fb6ba:	201c      	movs	r0, #28
  2fb6bc:	2301      	movs	r3, #1
  2fb6be:	f785 ff2f 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb6c2:	1c29      	adds	r1, r5, #0
  2fb6c4:	1c04      	adds	r4, r0, #0
  2fb6c6:	f7ef fc15 	bl	2eaef4 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicleC1EP6Script>
  2fb6ca:	1c20      	adds	r0, r4, #0
  2fb6cc:	bd70      	pop	{r4, r5, r6, pc}
  2fb6ce:	46c0      	nop			(mov r8, r8)
  2fb6d0:	003784d0 	.word	0x003784d0
  2fb6d4:	fff48c28 	.word	0xfff48c28
  2fb6d8:	000013d2 	.word	0x000013d2
