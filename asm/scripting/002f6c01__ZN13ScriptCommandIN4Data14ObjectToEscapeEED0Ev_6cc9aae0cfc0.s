/* _ZN13ScriptCommandIN4Data14ObjectToEscapeEED0Ev
 * ScriptCommand<Data::ObjectToEscape>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61194
 * Address: 0x002f6c01  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61194
 * Status: analysis listing
 */

002f6c00 <_ZN13ScriptCommandIN4Data14ObjectToEscapeEED0Ev>:
  2f6c00:	b510      	push	{r4, lr}
  2f6c02:	4b0a      	ldr	r3, [pc, #40]	(2f6c2c <_ZN13ScriptCommandIN4Data14ObjectToEscapeEED0Ev+0x2c>)
  2f6c04:	4a0a      	ldr	r2, [pc, #40]	(2f6c30 <_ZN13ScriptCommandIN4Data14ObjectToEscapeEED0Ev+0x30>)
  2f6c06:	1c04      	adds	r4, r0, #0
  2f6c08:	447b      	add	r3, pc
  2f6c0a:	589a      	ldr	r2, [r3, r2]
  2f6c0c:	3208      	adds	r2, #8
  2f6c0e:	6002      	str	r2, [r0, #0]
  2f6c10:	4a08      	ldr	r2, [pc, #32]	(2f6c34 <_ZN13ScriptCommandIN4Data14ObjectToEscapeEED0Ev+0x34>)
  2f6c12:	589a      	ldr	r2, [r3, r2]
  2f6c14:	3208      	adds	r2, #8
  2f6c16:	6082      	str	r2, [r0, #8]
  2f6c18:	69c0      	ldr	r0, [r0, #28]
  2f6c1a:	2800      	cmp	r0, #0
  2f6c1c:	d001      	beq.n	2f6c22 <_ZN13ScriptCommandIN4Data14ObjectToEscapeEED0Ev+0x22>
  2f6c1e:	f78a fbfb 	bl	281418 <_ZdaPv>
  2f6c22:	1c20      	adds	r0, r4, #0
  2f6c24:	f78a fbfe 	bl	281424 <_ZdlPv>
  2f6c28:	1c20      	adds	r0, r4, #0
  2f6c2a:	bd10      	pop	{r4, pc}
  2f6c2c:	0037cf7c 	.word	0x0037cf7c
  2f6c30:	000025c0 	.word	0x000025c0
  2f6c34:	00001848 	.word	0x00001848
