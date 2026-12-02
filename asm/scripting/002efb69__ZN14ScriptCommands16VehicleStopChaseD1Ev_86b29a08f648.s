/* _ZN14ScriptCommands16VehicleStopChaseD1Ev
 * ScriptCommands::VehicleStopChase::~VehicleStopChase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60860
 * Address: 0x002efb69  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60860
 * Status: analysis listing
 */

002efb68 <_ZN14ScriptCommands16VehicleStopChaseD1Ev>:
  2efb68:	b510      	push	{r4, lr}
  2efb6a:	4b09      	ldr	r3, [pc, #36]	(2efb90 <_ZN14ScriptCommands16VehicleStopChaseD1Ev+0x28>)
  2efb6c:	4a09      	ldr	r2, [pc, #36]	(2efb94 <_ZN14ScriptCommands16VehicleStopChaseD1Ev+0x2c>)
  2efb6e:	1c04      	adds	r4, r0, #0
  2efb70:	447b      	add	r3, pc
  2efb72:	589a      	ldr	r2, [r3, r2]
  2efb74:	3208      	adds	r2, #8
  2efb76:	6002      	str	r2, [r0, #0]
  2efb78:	4a07      	ldr	r2, [pc, #28]	(2efb98 <_ZN14ScriptCommands16VehicleStopChaseD1Ev+0x30>)
  2efb7a:	589a      	ldr	r2, [r3, r2]
  2efb7c:	3208      	adds	r2, #8
  2efb7e:	6082      	str	r2, [r0, #8]
  2efb80:	6940      	ldr	r0, [r0, #20]
  2efb82:	2800      	cmp	r0, #0
  2efb84:	d001      	beq.n	2efb8a <_ZN14ScriptCommands16VehicleStopChaseD1Ev+0x22>
  2efb86:	f791 fc47 	bl	281418 <_ZdaPv>
  2efb8a:	1c20      	adds	r0, r4, #0
  2efb8c:	bd10      	pop	{r4, pc}
  2efb8e:	46c0      	nop			(mov r8, r8)
  2efb90:	00384014 	.word	0x00384014
  2efb94:	00001fe0 	.word	0x00001fe0
  2efb98:	000026b0 	.word	0x000026b0
