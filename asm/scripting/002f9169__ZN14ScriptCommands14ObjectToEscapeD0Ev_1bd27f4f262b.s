/* _ZN14ScriptCommands14ObjectToEscapeD0Ev
 * ScriptCommands::ObjectToEscape::~ObjectToEscape()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67625
 * Address: 0x002f9169  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67625
 * Status: analysis listing
 */

002f9168 <_ZN14ScriptCommands14ObjectToEscapeD0Ev>:
  2f9168:	b510      	push	{r4, lr}
  2f916a:	4b0a      	ldr	r3, [pc, #40]	(2f9194 <_ZN14ScriptCommands14ObjectToEscapeD0Ev+0x2c>)
  2f916c:	4a0a      	ldr	r2, [pc, #40]	(2f9198 <_ZN14ScriptCommands14ObjectToEscapeD0Ev+0x30>)
  2f916e:	1c04      	adds	r4, r0, #0
  2f9170:	447b      	add	r3, pc
  2f9172:	589a      	ldr	r2, [r3, r2]
  2f9174:	3208      	adds	r2, #8
  2f9176:	6002      	str	r2, [r0, #0]
  2f9178:	4a08      	ldr	r2, [pc, #32]	(2f919c <_ZN14ScriptCommands14ObjectToEscapeD0Ev+0x34>)
  2f917a:	589a      	ldr	r2, [r3, r2]
  2f917c:	3208      	adds	r2, #8
  2f917e:	6082      	str	r2, [r0, #8]
  2f9180:	69c0      	ldr	r0, [r0, #28]
  2f9182:	2800      	cmp	r0, #0
  2f9184:	d001      	beq.n	2f918a <_ZN14ScriptCommands14ObjectToEscapeD0Ev+0x22>
  2f9186:	f788 f947 	bl	281418 <_ZdaPv>
  2f918a:	1c20      	adds	r0, r4, #0
  2f918c:	f788 f94a 	bl	281424 <_ZdlPv>
  2f9190:	1c20      	adds	r0, r4, #0
  2f9192:	bd10      	pop	{r4, pc}
  2f9194:	0037aa14 	.word	0x0037aa14
  2f9198:	000025c0 	.word	0x000025c0
  2f919c:	00001848 	.word	0x00001848
