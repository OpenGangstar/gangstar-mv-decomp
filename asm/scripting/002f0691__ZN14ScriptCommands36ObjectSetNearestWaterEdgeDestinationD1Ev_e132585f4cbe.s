/* _ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationD1Ev
 * ScriptCommands::ObjectSetNearestWaterEdgeDestination::~ObjectSetNearestWaterEdgeDestination()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56438
 * Address: 0x002f0691  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56438
 * Status: analysis listing
 */

002f0690 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationD1Ev>:
  2f0690:	b510      	push	{r4, lr}
  2f0692:	4b09      	ldr	r3, [pc, #36]	(2f06b8 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationD1Ev+0x28>)
  2f0694:	4a09      	ldr	r2, [pc, #36]	(2f06bc <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationD1Ev+0x2c>)
  2f0696:	1c04      	adds	r4, r0, #0
  2f0698:	447b      	add	r3, pc
  2f069a:	589a      	ldr	r2, [r3, r2]
  2f069c:	3208      	adds	r2, #8
  2f069e:	6002      	str	r2, [r0, #0]
  2f06a0:	4a07      	ldr	r2, [pc, #28]	(2f06c0 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationD1Ev+0x30>)
  2f06a2:	589a      	ldr	r2, [r3, r2]
  2f06a4:	3208      	adds	r2, #8
  2f06a6:	6082      	str	r2, [r0, #8]
  2f06a8:	6940      	ldr	r0, [r0, #20]
  2f06aa:	2800      	cmp	r0, #0
  2f06ac:	d001      	beq.n	2f06b2 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestinationD1Ev+0x22>
  2f06ae:	f790 feb3 	bl	281418 <_ZdaPv>
  2f06b2:	1c20      	adds	r0, r4, #0
  2f06b4:	bd10      	pop	{r4, pc}
  2f06b6:	46c0      	nop			(mov r8, r8)
  2f06b8:	003834ec 	.word	0x003834ec
  2f06bc:	000013a0 	.word	0x000013a0
  2f06c0:	00000508 	.word	0x00000508
