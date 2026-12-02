/* _ZN4Data36ObjectSetNearestWaterEdgeDestination8finalizeEv
 * Data::ObjectSetNearestWaterEdgeDestination::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67347
 * Address: 0x002ebefd  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectSetNearestWaterEdgeDestination
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67347
 * Status: analysis listing
 */

002ebefc <_ZN4Data36ObjectSetNearestWaterEdgeDestination8finalizeEv>:
  2ebefc:	b510      	push	{r4, lr}
  2ebefe:	1c04      	adds	r4, r0, #0
  2ebf00:	68c0      	ldr	r0, [r0, #12]
  2ebf02:	2800      	cmp	r0, #0
  2ebf04:	d004      	beq.n	2ebf10 <_ZN4Data36ObjectSetNearestWaterEdgeDestination8finalizeEv+0x14>
  2ebf06:	f795 fa87 	bl	281418 <_ZdaPv>
  2ebf0a:	2300      	movs	r3, #0
  2ebf0c:	60e3      	str	r3, [r4, #12]
  2ebf0e:	60a3      	str	r3, [r4, #8]
  2ebf10:	bd10      	pop	{r4, pc}
