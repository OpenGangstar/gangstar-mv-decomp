/* _ZN14ScriptCommands17VehicleStartChaseD0Ev
 * ScriptCommands::VehicleStartChase::~VehicleStartChase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71775
 * Address: 0x002f5091  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71775
 * Status: analysis listing
 */

002f5090 <_ZN14ScriptCommands17VehicleStartChaseD0Ev>:
  2f5090:	b510      	push	{r4, lr}
  2f5092:	4b09      	ldr	r3, [pc, #36]	(2f50b8 <_ZN14ScriptCommands17VehicleStartChaseD0Ev+0x28>)
  2f5094:	4a09      	ldr	r2, [pc, #36]	(2f50bc <_ZN14ScriptCommands17VehicleStartChaseD0Ev+0x2c>)
  2f5096:	1c04      	adds	r4, r0, #0
  2f5098:	447b      	add	r3, pc
  2f509a:	589a      	ldr	r2, [r3, r2]
  2f509c:	1c13      	adds	r3, r2, #0
  2f509e:	3308      	adds	r3, #8
  2f50a0:	323c      	adds	r2, #60
  2f50a2:	6003      	str	r3, [r0, #0]
  2f50a4:	6082      	str	r2, [r0, #8]
  2f50a6:	3008      	adds	r0, #8
  2f50a8:	f7fa fce8 	bl	2efa7c <_ZN4Data17VehicleStartChaseD2Ev>
  2f50ac:	1c20      	adds	r0, r4, #0
  2f50ae:	f78c f9b9 	bl	281424 <_ZdlPv>
  2f50b2:	1c20      	adds	r0, r4, #0
  2f50b4:	bd10      	pop	{r4, pc}
  2f50b6:	46c0      	nop			(mov r8, r8)
  2f50b8:	0037eaec 	.word	0x0037eaec
  2f50bc:	00002598 	.word	0x00002598
