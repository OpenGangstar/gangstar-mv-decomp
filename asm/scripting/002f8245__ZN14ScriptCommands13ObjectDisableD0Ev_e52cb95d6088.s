/* _ZN14ScriptCommands13ObjectDisableD0Ev
 * ScriptCommands::ObjectDisable::~ObjectDisable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61192
 * Address: 0x002f8245  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61192
 * Status: analysis listing
 */

002f8244 <_ZN14ScriptCommands13ObjectDisableD0Ev>:
  2f8244:	b510      	push	{r4, lr}
  2f8246:	4b0a      	ldr	r3, [pc, #40]	(2f8270 <_ZN14ScriptCommands13ObjectDisableD0Ev+0x2c>)
  2f8248:	4a0a      	ldr	r2, [pc, #40]	(2f8274 <_ZN14ScriptCommands13ObjectDisableD0Ev+0x30>)
  2f824a:	1c04      	adds	r4, r0, #0
  2f824c:	447b      	add	r3, pc
  2f824e:	589a      	ldr	r2, [r3, r2]
  2f8250:	3208      	adds	r2, #8
  2f8252:	6002      	str	r2, [r0, #0]
  2f8254:	4a08      	ldr	r2, [pc, #32]	(2f8278 <_ZN14ScriptCommands13ObjectDisableD0Ev+0x34>)
  2f8256:	589a      	ldr	r2, [r3, r2]
  2f8258:	3208      	adds	r2, #8
  2f825a:	6082      	str	r2, [r0, #8]
  2f825c:	6940      	ldr	r0, [r0, #20]
  2f825e:	2800      	cmp	r0, #0
  2f8260:	d001      	beq.n	2f8266 <_ZN14ScriptCommands13ObjectDisableD0Ev+0x22>
  2f8262:	f789 f8d9 	bl	281418 <_ZdaPv>
  2f8266:	1c20      	adds	r0, r4, #0
  2f8268:	f789 f8dc 	bl	281424 <_ZdlPv>
  2f826c:	1c20      	adds	r0, r4, #0
  2f826e:	bd10      	pop	{r4, pc}
  2f8270:	0037b938 	.word	0x0037b938
  2f8274:	000019d0 	.word	0x000019d0
  2f8278:	00002b44 	.word	0x00002b44
