/* _ZN13ScriptCommandIN4Data16VehicleStopChaseEED1Ev
 * ScriptCommand<Data::VehicleStopChase>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46460
 * Address: 0x002efbb1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46460
 * Status: analysis listing
 */

002efbb0 <_ZN13ScriptCommandIN4Data16VehicleStopChaseEED1Ev>:
  2efbb0:	b510      	push	{r4, lr}
  2efbb2:	4b09      	ldr	r3, [pc, #36]	(2efbd8 <_ZN13ScriptCommandIN4Data16VehicleStopChaseEED1Ev+0x28>)
  2efbb4:	4a09      	ldr	r2, [pc, #36]	(2efbdc <_ZN13ScriptCommandIN4Data16VehicleStopChaseEED1Ev+0x2c>)
  2efbb6:	1c04      	adds	r4, r0, #0
  2efbb8:	447b      	add	r3, pc
  2efbba:	589a      	ldr	r2, [r3, r2]
  2efbbc:	3208      	adds	r2, #8
  2efbbe:	6002      	str	r2, [r0, #0]
  2efbc0:	4a07      	ldr	r2, [pc, #28]	(2efbe0 <_ZN13ScriptCommandIN4Data16VehicleStopChaseEED1Ev+0x30>)
  2efbc2:	589a      	ldr	r2, [r3, r2]
  2efbc4:	3208      	adds	r2, #8
  2efbc6:	6082      	str	r2, [r0, #8]
  2efbc8:	6940      	ldr	r0, [r0, #20]
  2efbca:	2800      	cmp	r0, #0
  2efbcc:	d001      	beq.n	2efbd2 <_ZN13ScriptCommandIN4Data16VehicleStopChaseEED1Ev+0x22>
  2efbce:	f791 fc23 	bl	281418 <_ZdaPv>
  2efbd2:	1c20      	adds	r0, r4, #0
  2efbd4:	bd10      	pop	{r4, pc}
  2efbd6:	46c0      	nop			(mov r8, r8)
  2efbd8:	00383fcc 	.word	0x00383fcc
  2efbdc:	00001fe0 	.word	0x00001fe0
  2efbe0:	000026b0 	.word	0x000026b0
