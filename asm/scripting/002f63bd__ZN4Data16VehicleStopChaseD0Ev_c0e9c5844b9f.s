/* _ZN4Data16VehicleStopChaseD0Ev
 * Data::VehicleStopChase::~VehicleStopChase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57464
 * Address: 0x002f63bd  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleStopChase
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57464
 * Status: analysis listing
 */

002f63bc <_ZN4Data16VehicleStopChaseD0Ev>:
  2f63bc:	b510      	push	{r4, lr}
  2f63be:	4b08      	ldr	r3, [pc, #32]	(2f63e0 <_ZN4Data16VehicleStopChaseD0Ev+0x24>)
  2f63c0:	4a08      	ldr	r2, [pc, #32]	(2f63e4 <_ZN4Data16VehicleStopChaseD0Ev+0x28>)
  2f63c2:	1c04      	adds	r4, r0, #0
  2f63c4:	447b      	add	r3, pc
  2f63c6:	589a      	ldr	r2, [r3, r2]
  2f63c8:	3208      	adds	r2, #8
  2f63ca:	6002      	str	r2, [r0, #0]
  2f63cc:	68c0      	ldr	r0, [r0, #12]
  2f63ce:	2800      	cmp	r0, #0
  2f63d0:	d001      	beq.n	2f63d6 <_ZN4Data16VehicleStopChaseD0Ev+0x1a>
  2f63d2:	f78b f821 	bl	281418 <_ZdaPv>
  2f63d6:	1c20      	adds	r0, r4, #0
  2f63d8:	f78b f824 	bl	281424 <_ZdlPv>
  2f63dc:	1c20      	adds	r0, r4, #0
  2f63de:	bd10      	pop	{r4, pc}
  2f63e0:	0037d7c0 	.word	0x0037d7c0
  2f63e4:	000026b0 	.word	0x000026b0
