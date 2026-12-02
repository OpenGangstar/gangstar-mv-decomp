/* _ZN13ScriptCommandIN4Data36ObjectSetNearestWaterEdgeDestinationEED1Ev
 * ScriptCommand<Data::ObjectSetNearestWaterEdgeDestination>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63258
 * Address: 0x002f06d9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63258
 * Status: analysis listing
 */

002f06d8 <_ZN13ScriptCommandIN4Data36ObjectSetNearestWaterEdgeDestinationEED1Ev>:
  2f06d8:	b510      	push	{r4, lr}
  2f06da:	4b09      	ldr	r3, [pc, #36]	(2f0700 <_ZN13ScriptCommandIN4Data36ObjectSetNearestWaterEdgeDestinationEED1Ev+0x28>)
  2f06dc:	4a09      	ldr	r2, [pc, #36]	(2f0704 <_ZN13ScriptCommandIN4Data36ObjectSetNearestWaterEdgeDestinationEED1Ev+0x2c>)
  2f06de:	1c04      	adds	r4, r0, #0
  2f06e0:	447b      	add	r3, pc
  2f06e2:	589a      	ldr	r2, [r3, r2]
  2f06e4:	3208      	adds	r2, #8
  2f06e6:	6002      	str	r2, [r0, #0]
  2f06e8:	4a07      	ldr	r2, [pc, #28]	(2f0708 <_ZN13ScriptCommandIN4Data36ObjectSetNearestWaterEdgeDestinationEED1Ev+0x30>)
  2f06ea:	589a      	ldr	r2, [r3, r2]
  2f06ec:	3208      	adds	r2, #8
  2f06ee:	6082      	str	r2, [r0, #8]
  2f06f0:	6940      	ldr	r0, [r0, #20]
  2f06f2:	2800      	cmp	r0, #0
  2f06f4:	d001      	beq.n	2f06fa <_ZN13ScriptCommandIN4Data36ObjectSetNearestWaterEdgeDestinationEED1Ev+0x22>
  2f06f6:	f790 fe8f 	bl	281418 <_ZdaPv>
  2f06fa:	1c20      	adds	r0, r4, #0
  2f06fc:	bd10      	pop	{r4, pc}
  2f06fe:	46c0      	nop			(mov r8, r8)
  2f0700:	003834a4 	.word	0x003834a4
  2f0704:	000013a0 	.word	0x000013a0
  2f0708:	00000508 	.word	0x00000508
