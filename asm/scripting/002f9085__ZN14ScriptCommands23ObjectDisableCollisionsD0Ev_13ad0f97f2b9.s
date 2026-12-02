/* _ZN14ScriptCommands23ObjectDisableCollisionsD0Ev
 * ScriptCommands::ObjectDisableCollisions::~ObjectDisableCollisions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58871
 * Address: 0x002f9085  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58871
 * Status: analysis listing
 */

002f9084 <_ZN14ScriptCommands23ObjectDisableCollisionsD0Ev>:
  2f9084:	b510      	push	{r4, lr}
  2f9086:	4b0a      	ldr	r3, [pc, #40]	(2f90b0 <_ZN14ScriptCommands23ObjectDisableCollisionsD0Ev+0x2c>)
  2f9088:	4a0a      	ldr	r2, [pc, #40]	(2f90b4 <_ZN14ScriptCommands23ObjectDisableCollisionsD0Ev+0x30>)
  2f908a:	1c04      	adds	r4, r0, #0
  2f908c:	447b      	add	r3, pc
  2f908e:	589a      	ldr	r2, [r3, r2]
  2f9090:	3208      	adds	r2, #8
  2f9092:	6002      	str	r2, [r0, #0]
  2f9094:	4a08      	ldr	r2, [pc, #32]	(2f90b8 <_ZN14ScriptCommands23ObjectDisableCollisionsD0Ev+0x34>)
  2f9096:	589a      	ldr	r2, [r3, r2]
  2f9098:	3208      	adds	r2, #8
  2f909a:	6082      	str	r2, [r0, #8]
  2f909c:	6940      	ldr	r0, [r0, #20]
  2f909e:	2800      	cmp	r0, #0
  2f90a0:	d001      	beq.n	2f90a6 <_ZN14ScriptCommands23ObjectDisableCollisionsD0Ev+0x22>
  2f90a2:	f788 f9b9 	bl	281418 <_ZdaPv>
  2f90a6:	1c20      	adds	r0, r4, #0
  2f90a8:	f788 f9bc 	bl	281424 <_ZdlPv>
  2f90ac:	1c20      	adds	r0, r4, #0
  2f90ae:	bd10      	pop	{r4, pc}
  2f90b0:	0037aaf8 	.word	0x0037aaf8
  2f90b4:	00001f34 	.word	0x00001f34
  2f90b8:	00003270 	.word	0x00003270
