/* _ZN13ScriptCommandIN4Data10ObjectStopEED0Ev
 * ScriptCommand<Data::ObjectStop>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48571
 * Address: 0x002f6b1d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48571
 * Status: analysis listing
 */

002f6b1c <_ZN13ScriptCommandIN4Data10ObjectStopEED0Ev>:
  2f6b1c:	b510      	push	{r4, lr}
  2f6b1e:	4b0a      	ldr	r3, [pc, #40]	(2f6b48 <_ZN13ScriptCommandIN4Data10ObjectStopEED0Ev+0x2c>)
  2f6b20:	4a0a      	ldr	r2, [pc, #40]	(2f6b4c <_ZN13ScriptCommandIN4Data10ObjectStopEED0Ev+0x30>)
  2f6b22:	1c04      	adds	r4, r0, #0
  2f6b24:	447b      	add	r3, pc
  2f6b26:	589a      	ldr	r2, [r3, r2]
  2f6b28:	3208      	adds	r2, #8
  2f6b2a:	6002      	str	r2, [r0, #0]
  2f6b2c:	4a08      	ldr	r2, [pc, #32]	(2f6b50 <_ZN13ScriptCommandIN4Data10ObjectStopEED0Ev+0x34>)
  2f6b2e:	589a      	ldr	r2, [r3, r2]
  2f6b30:	3208      	adds	r2, #8
  2f6b32:	6082      	str	r2, [r0, #8]
  2f6b34:	6940      	ldr	r0, [r0, #20]
  2f6b36:	2800      	cmp	r0, #0
  2f6b38:	d001      	beq.n	2f6b3e <_ZN13ScriptCommandIN4Data10ObjectStopEED0Ev+0x22>
  2f6b3a:	f78a fc6d 	bl	281418 <_ZdaPv>
  2f6b3e:	1c20      	adds	r0, r4, #0
  2f6b40:	f78a fc70 	bl	281424 <_ZdlPv>
  2f6b44:	1c20      	adds	r0, r4, #0
  2f6b46:	bd10      	pop	{r4, pc}
  2f6b48:	0037d060 	.word	0x0037d060
  2f6b4c:	00001b94 	.word	0x00001b94
  2f6b50:	000012c8 	.word	0x000012c8
