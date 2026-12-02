/* _ZN14ScriptCommands13ObjectDisableD1Ev
 * ScriptCommands::ObjectDisable::~ObjectDisable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52936
 * Address: 0x002f0091  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52936
 * Status: analysis listing
 */

002f0090 <_ZN14ScriptCommands13ObjectDisableD1Ev>:
  2f0090:	b510      	push	{r4, lr}
  2f0092:	4b09      	ldr	r3, [pc, #36]	(2f00b8 <_ZN14ScriptCommands13ObjectDisableD1Ev+0x28>)
  2f0094:	4a09      	ldr	r2, [pc, #36]	(2f00bc <_ZN14ScriptCommands13ObjectDisableD1Ev+0x2c>)
  2f0096:	1c04      	adds	r4, r0, #0
  2f0098:	447b      	add	r3, pc
  2f009a:	589a      	ldr	r2, [r3, r2]
  2f009c:	3208      	adds	r2, #8
  2f009e:	6002      	str	r2, [r0, #0]
  2f00a0:	4a07      	ldr	r2, [pc, #28]	(2f00c0 <_ZN14ScriptCommands13ObjectDisableD1Ev+0x30>)
  2f00a2:	589a      	ldr	r2, [r3, r2]
  2f00a4:	3208      	adds	r2, #8
  2f00a6:	6082      	str	r2, [r0, #8]
  2f00a8:	6940      	ldr	r0, [r0, #20]
  2f00aa:	2800      	cmp	r0, #0
  2f00ac:	d001      	beq.n	2f00b2 <_ZN14ScriptCommands13ObjectDisableD1Ev+0x22>
  2f00ae:	f791 f9b3 	bl	281418 <_ZdaPv>
  2f00b2:	1c20      	adds	r0, r4, #0
  2f00b4:	bd10      	pop	{r4, pc}
  2f00b6:	46c0      	nop			(mov r8, r8)
  2f00b8:	00383aec 	.word	0x00383aec
  2f00bc:	000019d0 	.word	0x000019d0
  2f00c0:	00002b44 	.word	0x00002b44
