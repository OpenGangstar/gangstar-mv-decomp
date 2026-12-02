/* _ZN14ScriptCommands13VehicleBounce6createEP6Script
 * ScriptCommands::VehicleBounce::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52836
 * Address: 0x002fc3b5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52836
 * Status: analysis listing
 */

002fc3b4 <_ZN14ScriptCommands13VehicleBounce6createEP6Script>:
  2fc3b4:	b570      	push	{r4, r5, r6, lr}
  2fc3b6:	4b08      	ldr	r3, [pc, #32]	(2fc3d8 <_ZN14ScriptCommands13VehicleBounce6createEP6Script+0x24>)
  2fc3b8:	4908      	ldr	r1, [pc, #32]	(2fc3dc <_ZN14ScriptCommands13VehicleBounce6createEP6Script+0x28>)
  2fc3ba:	1c05      	adds	r5, r0, #0
  2fc3bc:	447b      	add	r3, pc
  2fc3be:	1859      	adds	r1, r3, r1
  2fc3c0:	4a07      	ldr	r2, [pc, #28]	(2fc3e0 <_ZN14ScriptCommands13VehicleBounce6createEP6Script+0x2c>)
  2fc3c2:	2020      	movs	r0, #32
  2fc3c4:	2301      	movs	r3, #1
  2fc3c6:	f785 f8ab 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc3ca:	1c29      	adds	r1, r5, #0
  2fc3cc:	1c04      	adds	r4, r0, #0
  2fc3ce:	f7ed fb3b 	bl	2e9a48 <_ZN14ScriptCommands13VehicleBounceC1EP6Script>
  2fc3d2:	1c20      	adds	r0, r4, #0
  2fc3d4:	bd70      	pop	{r4, r5, r6, pc}
  2fc3d6:	46c0      	nop			(mov r8, r8)
  2fc3d8:	003777c8 	.word	0x003777c8
  2fc3dc:	fff48c28 	.word	0xfff48c28
  2fc3e0:	000009d1 	.word	0x000009d1
