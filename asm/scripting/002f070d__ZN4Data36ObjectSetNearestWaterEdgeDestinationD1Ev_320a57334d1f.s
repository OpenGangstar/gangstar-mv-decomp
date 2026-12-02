/* _ZN4Data36ObjectSetNearestWaterEdgeDestinationD1Ev
 * Data::ObjectSetNearestWaterEdgeDestination::~ObjectSetNearestWaterEdgeDestination()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55154
 * Address: 0x002f070d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectSetNearestWaterEdgeDestination
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55154
 * Status: analysis listing
 */

002f070c <_ZN4Data36ObjectSetNearestWaterEdgeDestinationD1Ev>:
  2f070c:	b510      	push	{r4, lr}
  2f070e:	4b07      	ldr	r3, [pc, #28]	(2f072c <_ZN4Data36ObjectSetNearestWaterEdgeDestinationD1Ev+0x20>)
  2f0710:	4a07      	ldr	r2, [pc, #28]	(2f0730 <_ZN4Data36ObjectSetNearestWaterEdgeDestinationD1Ev+0x24>)
  2f0712:	1c04      	adds	r4, r0, #0
  2f0714:	447b      	add	r3, pc
  2f0716:	589a      	ldr	r2, [r3, r2]
  2f0718:	3208      	adds	r2, #8
  2f071a:	6002      	str	r2, [r0, #0]
  2f071c:	68c0      	ldr	r0, [r0, #12]
  2f071e:	2800      	cmp	r0, #0
  2f0720:	d001      	beq.n	2f0726 <_ZN4Data36ObjectSetNearestWaterEdgeDestinationD1Ev+0x1a>
  2f0722:	f790 fe79 	bl	281418 <_ZdaPv>
  2f0726:	1c20      	adds	r0, r4, #0
  2f0728:	bd10      	pop	{r4, pc}
  2f072a:	46c0      	nop			(mov r8, r8)
  2f072c:	00383470 	.word	0x00383470
  2f0730:	00000508 	.word	0x00000508
