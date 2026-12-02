/* _ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationD0Ev
 * ScriptCommands::ObjectSetNearestWaterEdgeDestination::~ObjectSetNearestWaterEdgeDestination()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56983
 * Address: 0x002f84a5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56983
 * Status: analysis listing
 */

002f84a4 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationD0Ev>:
  2f84a4:	b510      	push	{r4, lr}
  2f84a6:	4b0a      	ldr	r3, [pc, #40]	(2f84d0 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationD0Ev+0x2c>)
  2f84a8:	4a0a      	ldr	r2, [pc, #40]	(2f84d4 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationD0Ev+0x30>)
  2f84aa:	1c04      	adds	r4, r0, #0
  2f84ac:	447b      	add	r3, pc
  2f84ae:	589a      	ldr	r2, [r3, r2]
  2f84b0:	3208      	adds	r2, #8
  2f84b2:	6002      	str	r2, [r0, #0]
  2f84b4:	4a08      	ldr	r2, [pc, #32]	(2f84d8 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationD0Ev+0x34>)
  2f84b6:	589a      	ldr	r2, [r3, r2]
  2f84b8:	3208      	adds	r2, #8
  2f84ba:	6082      	str	r2, [r0, #8]
  2f84bc:	6940      	ldr	r0, [r0, #20]
  2f84be:	2800      	cmp	r0, #0
  2f84c0:	d001      	beq.n	2f84c6 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationD0Ev+0x22>
  2f84c2:	f788 ffa9 	bl	281418 <_ZdaPv>
  2f84c6:	1c20      	adds	r0, r4, #0
  2f84c8:	f788 ffac 	bl	281424 <_ZdlPv>
  2f84cc:	1c20      	adds	r0, r4, #0
  2f84ce:	bd10      	pop	{r4, pc}
  2f84d0:	0037b6d8 	.word	0x0037b6d8
  2f84d4:	000013a0 	.word	0x000013a0
  2f84d8:	00000508 	.word	0x00000508
