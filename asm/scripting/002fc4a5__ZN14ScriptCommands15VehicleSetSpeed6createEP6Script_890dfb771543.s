/* _ZN14ScriptCommands15VehicleSetSpeed6createEP6Script
 * ScriptCommands::VehicleSetSpeed::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68532
 * Address: 0x002fc4a5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68532
 * Status: analysis listing
 */

002fc4a4 <_ZN14ScriptCommands15VehicleSetSpeed6createEP6Script>:
  2fc4a4:	b570      	push	{r4, r5, r6, lr}
  2fc4a6:	4b08      	ldr	r3, [pc, #32]	(2fc4c8 <_ZN14ScriptCommands15VehicleSetSpeed6createEP6Script+0x24>)
  2fc4a8:	4908      	ldr	r1, [pc, #32]	(2fc4cc <_ZN14ScriptCommands15VehicleSetSpeed6createEP6Script+0x28>)
  2fc4aa:	1c05      	adds	r5, r0, #0
  2fc4ac:	447b      	add	r3, pc
  2fc4ae:	1859      	adds	r1, r3, r1
  2fc4b0:	4a07      	ldr	r2, [pc, #28]	(2fc4d0 <_ZN14ScriptCommands15VehicleSetSpeed6createEP6Script+0x2c>)
  2fc4b2:	201c      	movs	r0, #28
  2fc4b4:	2301      	movs	r3, #1
  2fc4b6:	f785 f833 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc4ba:	1c29      	adds	r1, r5, #0
  2fc4bc:	1c04      	adds	r4, r0, #0
  2fc4be:	f7ed fa0f 	bl	2e98e0 <_ZN14ScriptCommands15VehicleSetSpeedC1EP6Script>
  2fc4c2:	1c20      	adds	r0, r4, #0
  2fc4c4:	bd70      	pop	{r4, r5, r6, pc}
  2fc4c6:	46c0      	nop			(mov r8, r8)
  2fc4c8:	003776d8 	.word	0x003776d8
  2fc4cc:	fff48c28 	.word	0xfff48c28
  2fc4d0:	00000952 	.word	0x00000952
