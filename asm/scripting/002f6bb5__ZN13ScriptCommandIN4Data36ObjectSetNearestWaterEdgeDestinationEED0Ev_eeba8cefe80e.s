/* _ZN13ScriptCommandIN4Data36ObjectSetNearestWaterEdgeDestinationEED0Ev
 * ScriptCommand<Data::ObjectSetNearestWaterEdgeDestination>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54257
 * Address: 0x002f6bb5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54257
 * Status: analysis listing
 */

002f6bb4 <_ZN13ScriptCommandIN4Data36ObjectSetNearestWaterEdgeDestinationEED0Ev>:
  2f6bb4:	b510      	push	{r4, lr}
  2f6bb6:	4b0a      	ldr	r3, [pc, #40]	(2f6be0 <_ZN13ScriptCommandIN4Data36ObjectSetNearestWaterEdgeDestinationEED0Ev+0x2c>)
  2f6bb8:	4a0a      	ldr	r2, [pc, #40]	(2f6be4 <_ZN13ScriptCommandIN4Data36ObjectSetNearestWaterEdgeDestinationEED0Ev+0x30>)
  2f6bba:	1c04      	adds	r4, r0, #0
  2f6bbc:	447b      	add	r3, pc
  2f6bbe:	589a      	ldr	r2, [r3, r2]
  2f6bc0:	3208      	adds	r2, #8
  2f6bc2:	6002      	str	r2, [r0, #0]
  2f6bc4:	4a08      	ldr	r2, [pc, #32]	(2f6be8 <_ZN13ScriptCommandIN4Data36ObjectSetNearestWaterEdgeDestinationEED0Ev+0x34>)
  2f6bc6:	589a      	ldr	r2, [r3, r2]
  2f6bc8:	3208      	adds	r2, #8
  2f6bca:	6082      	str	r2, [r0, #8]
  2f6bcc:	6940      	ldr	r0, [r0, #20]
  2f6bce:	2800      	cmp	r0, #0
  2f6bd0:	d001      	beq.n	2f6bd6 <_ZN13ScriptCommandIN4Data36ObjectSetNearestWaterEdgeDestinationEED0Ev+0x22>
  2f6bd2:	f78a fc21 	bl	281418 <_ZdaPv>
  2f6bd6:	1c20      	adds	r0, r4, #0
  2f6bd8:	f78a fc24 	bl	281424 <_ZdlPv>
  2f6bdc:	1c20      	adds	r0, r4, #0
  2f6bde:	bd10      	pop	{r4, pc}
  2f6be0:	0037cfc8 	.word	0x0037cfc8
  2f6be4:	000013a0 	.word	0x000013a0
  2f6be8:	00000508 	.word	0x00000508
