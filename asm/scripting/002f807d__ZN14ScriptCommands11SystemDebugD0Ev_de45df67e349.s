/* _ZN14ScriptCommands11SystemDebugD0Ev
 * ScriptCommands::SystemDebug::~SystemDebug()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60659
 * Address: 0x002f807d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60659
 * Status: analysis listing
 */

002f807c <_ZN14ScriptCommands11SystemDebugD0Ev>:
  2f807c:	b510      	push	{r4, lr}
  2f807e:	4b0a      	ldr	r3, [pc, #40]	(2f80a8 <_ZN14ScriptCommands11SystemDebugD0Ev+0x2c>)
  2f8080:	4a0a      	ldr	r2, [pc, #40]	(2f80ac <_ZN14ScriptCommands11SystemDebugD0Ev+0x30>)
  2f8082:	1c04      	adds	r4, r0, #0
  2f8084:	447b      	add	r3, pc
  2f8086:	589a      	ldr	r2, [r3, r2]
  2f8088:	3208      	adds	r2, #8
  2f808a:	6002      	str	r2, [r0, #0]
  2f808c:	4a08      	ldr	r2, [pc, #32]	(2f80b0 <_ZN14ScriptCommands11SystemDebugD0Ev+0x34>)
  2f808e:	589a      	ldr	r2, [r3, r2]
  2f8090:	3208      	adds	r2, #8
  2f8092:	6082      	str	r2, [r0, #8]
  2f8094:	6940      	ldr	r0, [r0, #20]
  2f8096:	2800      	cmp	r0, #0
  2f8098:	d001      	beq.n	2f809e <_ZN14ScriptCommands11SystemDebugD0Ev+0x22>
  2f809a:	f789 f9bd 	bl	281418 <_ZdaPv>
  2f809e:	1c20      	adds	r0, r4, #0
  2f80a0:	f789 f9c0 	bl	281424 <_ZdlPv>
  2f80a4:	1c20      	adds	r0, r4, #0
  2f80a6:	bd10      	pop	{r4, pc}
  2f80a8:	0037bb00 	.word	0x0037bb00
  2f80ac:	00000860 	.word	0x00000860
  2f80b0:	000022ec 	.word	0x000022ec
