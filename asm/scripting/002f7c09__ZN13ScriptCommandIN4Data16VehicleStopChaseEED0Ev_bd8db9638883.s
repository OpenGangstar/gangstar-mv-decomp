/* _ZN13ScriptCommandIN4Data16VehicleStopChaseEED0Ev
 * ScriptCommand<Data::VehicleStopChase>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70902
 * Address: 0x002f7c09  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70902
 * Status: analysis listing
 */

002f7c08 <_ZN13ScriptCommandIN4Data16VehicleStopChaseEED0Ev>:
  2f7c08:	b510      	push	{r4, lr}
  2f7c0a:	4b0a      	ldr	r3, [pc, #40]	(2f7c34 <_ZN13ScriptCommandIN4Data16VehicleStopChaseEED0Ev+0x2c>)
  2f7c0c:	4a0a      	ldr	r2, [pc, #40]	(2f7c38 <_ZN13ScriptCommandIN4Data16VehicleStopChaseEED0Ev+0x30>)
  2f7c0e:	1c04      	adds	r4, r0, #0
  2f7c10:	447b      	add	r3, pc
  2f7c12:	589a      	ldr	r2, [r3, r2]
  2f7c14:	3208      	adds	r2, #8
  2f7c16:	6002      	str	r2, [r0, #0]
  2f7c18:	4a08      	ldr	r2, [pc, #32]	(2f7c3c <_ZN13ScriptCommandIN4Data16VehicleStopChaseEED0Ev+0x34>)
  2f7c1a:	589a      	ldr	r2, [r3, r2]
  2f7c1c:	3208      	adds	r2, #8
  2f7c1e:	6082      	str	r2, [r0, #8]
  2f7c20:	6940      	ldr	r0, [r0, #20]
  2f7c22:	2800      	cmp	r0, #0
  2f7c24:	d001      	beq.n	2f7c2a <_ZN13ScriptCommandIN4Data16VehicleStopChaseEED0Ev+0x22>
  2f7c26:	f789 fbf7 	bl	281418 <_ZdaPv>
  2f7c2a:	1c20      	adds	r0, r4, #0
  2f7c2c:	f789 fbfa 	bl	281424 <_ZdlPv>
  2f7c30:	1c20      	adds	r0, r4, #0
  2f7c32:	bd10      	pop	{r4, pc}
  2f7c34:	0037bf74 	.word	0x0037bf74
  2f7c38:	00001fe0 	.word	0x00001fe0
  2f7c3c:	000026b0 	.word	0x000026b0
