/* _ZN4Data36ObjectSetNearestWaterEdgeDestinationD0Ev
 * Data::ObjectSetNearestWaterEdgeDestination::~ObjectSetNearestWaterEdgeDestination()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63667
 * Address: 0x002f6079  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectSetNearestWaterEdgeDestination
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63667
 * Status: analysis listing
 */

002f6078 <_ZN4Data36ObjectSetNearestWaterEdgeDestinationD0Ev>:
  2f6078:	b510      	push	{r4, lr}
  2f607a:	4b08      	ldr	r3, [pc, #32]	(2f609c <_ZN4Data36ObjectSetNearestWaterEdgeDestinationD0Ev+0x24>)
  2f607c:	4a08      	ldr	r2, [pc, #32]	(2f60a0 <_ZN4Data36ObjectSetNearestWaterEdgeDestinationD0Ev+0x28>)
  2f607e:	1c04      	adds	r4, r0, #0
  2f6080:	447b      	add	r3, pc
  2f6082:	589a      	ldr	r2, [r3, r2]
  2f6084:	3208      	adds	r2, #8
  2f6086:	6002      	str	r2, [r0, #0]
  2f6088:	68c0      	ldr	r0, [r0, #12]
  2f608a:	2800      	cmp	r0, #0
  2f608c:	d001      	beq.n	2f6092 <_ZN4Data36ObjectSetNearestWaterEdgeDestinationD0Ev+0x1a>
  2f608e:	f78b f9c3 	bl	281418 <_ZdaPv>
  2f6092:	1c20      	adds	r0, r4, #0
  2f6094:	f78b f9c6 	bl	281424 <_ZdlPv>
  2f6098:	1c20      	adds	r0, r4, #0
  2f609a:	bd10      	pop	{r4, pc}
  2f609c:	0037db04 	.word	0x0037db04
  2f60a0:	00000508 	.word	0x00000508
