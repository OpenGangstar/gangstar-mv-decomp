/* _ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination6createEP6Script
 * ScriptCommands::ObjectSetNearestWaterEdgeDestination::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71026
 * Address: 0x002fbe51  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71026
 * Status: analysis listing
 */

002fbe50 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination6createEP6Script>:
  2fbe50:	b570      	push	{r4, r5, r6, lr}
  2fbe52:	4b08      	ldr	r3, [pc, #32]	(2fbe74 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination6createEP6Script+0x24>)
  2fbe54:	4908      	ldr	r1, [pc, #32]	(2fbe78 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination6createEP6Script+0x28>)
  2fbe56:	1c05      	adds	r5, r0, #0
  2fbe58:	447b      	add	r3, pc
  2fbe5a:	1859      	adds	r1, r3, r1
  2fbe5c:	4a07      	ldr	r2, [pc, #28]	(2fbe7c <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination6createEP6Script+0x2c>)
  2fbe5e:	2018      	movs	r0, #24
  2fbe60:	2301      	movs	r3, #1
  2fbe62:	f785 fb5d 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbe66:	1c29      	adds	r1, r5, #0
  2fbe68:	1c04      	adds	r4, r0, #0
  2fbe6a:	f7ee fa3d 	bl	2ea2e8 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationC1EP6Script>
  2fbe6e:	1c20      	adds	r0, r4, #0
  2fbe70:	bd70      	pop	{r4, r5, r6, pc}
  2fbe72:	46c0      	nop			(mov r8, r8)
  2fbe74:	00377d2c 	.word	0x00377d2c
  2fbe78:	fff48c28 	.word	0xfff48c28
  2fbe7c:	00000e4e 	.word	0x00000e4e
