/* _ZN14ScriptCommands16VehicleStopChaseD0Ev
 * ScriptCommands::VehicleStopChase::~VehicleStopChase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53186
 * Address: 0x002f9299  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53186
 * Status: analysis listing
 */

002f9298 <_ZN14ScriptCommands16VehicleStopChaseD0Ev>:
  2f9298:	b510      	push	{r4, lr}
  2f929a:	4b0a      	ldr	r3, [pc, #40]	(2f92c4 <_ZN14ScriptCommands16VehicleStopChaseD0Ev+0x2c>)
  2f929c:	4a0a      	ldr	r2, [pc, #40]	(2f92c8 <_ZN14ScriptCommands16VehicleStopChaseD0Ev+0x30>)
  2f929e:	1c04      	adds	r4, r0, #0
  2f92a0:	447b      	add	r3, pc
  2f92a2:	589a      	ldr	r2, [r3, r2]
  2f92a4:	3208      	adds	r2, #8
  2f92a6:	6002      	str	r2, [r0, #0]
  2f92a8:	4a08      	ldr	r2, [pc, #32]	(2f92cc <_ZN14ScriptCommands16VehicleStopChaseD0Ev+0x34>)
  2f92aa:	589a      	ldr	r2, [r3, r2]
  2f92ac:	3208      	adds	r2, #8
  2f92ae:	6082      	str	r2, [r0, #8]
  2f92b0:	6940      	ldr	r0, [r0, #20]
  2f92b2:	2800      	cmp	r0, #0
  2f92b4:	d001      	beq.n	2f92ba <_ZN14ScriptCommands16VehicleStopChaseD0Ev+0x22>
  2f92b6:	f788 f8af 	bl	281418 <_ZdaPv>
  2f92ba:	1c20      	adds	r0, r4, #0
  2f92bc:	f788 f8b2 	bl	281424 <_ZdlPv>
  2f92c0:	1c20      	adds	r0, r4, #0
  2f92c2:	bd10      	pop	{r4, pc}
  2f92c4:	0037a8e4 	.word	0x0037a8e4
  2f92c8:	00001fe0 	.word	0x00001fe0
  2f92cc:	000026b0 	.word	0x000026b0
