/* _ZN14ScriptCommands14VehicleDriveTo6createEP6Script
 * ScriptCommands::VehicleDriveTo::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71039
 * Address: 0x002fc4d5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71039
 * Status: analysis listing
 */

002fc4d4 <_ZN14ScriptCommands14VehicleDriveTo6createEP6Script>:
  2fc4d4:	b570      	push	{r4, r5, r6, lr}
  2fc4d6:	4b08      	ldr	r3, [pc, #32]	(2fc4f8 <_ZN14ScriptCommands14VehicleDriveTo6createEP6Script+0x24>)
  2fc4d8:	4908      	ldr	r1, [pc, #32]	(2fc4fc <_ZN14ScriptCommands14VehicleDriveTo6createEP6Script+0x28>)
  2fc4da:	1c05      	adds	r5, r0, #0
  2fc4dc:	447b      	add	r3, pc
  2fc4de:	1859      	adds	r1, r3, r1
  2fc4e0:	4a07      	ldr	r2, [pc, #28]	(2fc500 <_ZN14ScriptCommands14VehicleDriveTo6createEP6Script+0x2c>)
  2fc4e2:	2024      	movs	r0, #36
  2fc4e4:	2301      	movs	r3, #1
  2fc4e6:	f785 f81b 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc4ea:	1c29      	adds	r1, r5, #0
  2fc4ec:	1c04      	adds	r4, r0, #0
  2fc4ee:	f7ed f9c3 	bl	2e9878 <_ZN14ScriptCommands14VehicleDriveToC1EP6Script>
  2fc4f2:	1c20      	adds	r0, r4, #0
  2fc4f4:	bd70      	pop	{r4, r5, r6, pc}
  2fc4f6:	46c0      	nop			(mov r8, r8)
  2fc4f8:	003776a8 	.word	0x003776a8
  2fc4fc:	fff48c28 	.word	0xfff48c28
  2fc500:	0000092a 	.word	0x0000092a
