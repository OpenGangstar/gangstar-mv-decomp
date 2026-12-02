/* _ZN14ScriptCommands26StoryWaitCheckpointVehicle6createEP6Script
 * ScriptCommands::StoryWaitCheckpointVehicle::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46909
 * Address: 0x002fb8bd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46909
 * Status: analysis listing
 */

002fb8bc <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6createEP6Script>:
  2fb8bc:	b570      	push	{r4, r5, r6, lr}
  2fb8be:	4b08      	ldr	r3, [pc, #32]	(2fb8e0 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6createEP6Script+0x24>)
  2fb8c0:	4908      	ldr	r1, [pc, #32]	(2fb8e4 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6createEP6Script+0x28>)
  2fb8c2:	1c05      	adds	r5, r0, #0
  2fb8c4:	447b      	add	r3, pc
  2fb8c6:	1859      	adds	r1, r3, r1
  2fb8c8:	4a07      	ldr	r2, [pc, #28]	(2fb8e8 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6createEP6Script+0x2c>)
  2fb8ca:	202c      	movs	r0, #44
  2fb8cc:	2301      	movs	r3, #1
  2fb8ce:	f785 fe27 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb8d2:	1c29      	adds	r1, r5, #0
  2fb8d4:	1c04      	adds	r4, r0, #0
  2fb8d6:	f7ef f96b 	bl	2eabb0 <_ZN14ScriptCommands26StoryWaitCheckpointVehicleC1EP6Script>
  2fb8da:	1c20      	adds	r0, r4, #0
  2fb8dc:	bd70      	pop	{r4, r5, r6, pc}
  2fb8de:	46c0      	nop			(mov r8, r8)
  2fb8e0:	003782c0 	.word	0x003782c0
  2fb8e4:	fff48c28 	.word	0xfff48c28
  2fb8e8:	00001216 	.word	0x00001216
