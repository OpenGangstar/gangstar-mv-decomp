/* _ZN14ScriptCommands6DialogD0Ev
 * ScriptCommands::Dialog::~Dialog()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65506
 * Address: 0x002f82dd  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65506
 * Status: analysis listing
 */

002f82dc <_ZN14ScriptCommands6DialogD0Ev>:
  2f82dc:	b510      	push	{r4, lr}
  2f82de:	4b0a      	ldr	r3, [pc, #40]	(2f8308 <_ZN14ScriptCommands6DialogD0Ev+0x2c>)
  2f82e0:	4a0a      	ldr	r2, [pc, #40]	(2f830c <_ZN14ScriptCommands6DialogD0Ev+0x30>)
  2f82e2:	1c04      	adds	r4, r0, #0
  2f82e4:	447b      	add	r3, pc
  2f82e6:	589a      	ldr	r2, [r3, r2]
  2f82e8:	3208      	adds	r2, #8
  2f82ea:	6002      	str	r2, [r0, #0]
  2f82ec:	4a08      	ldr	r2, [pc, #32]	(2f8310 <_ZN14ScriptCommands6DialogD0Ev+0x34>)
  2f82ee:	589a      	ldr	r2, [r3, r2]
  2f82f0:	3208      	adds	r2, #8
  2f82f2:	6082      	str	r2, [r0, #8]
  2f82f4:	69c0      	ldr	r0, [r0, #28]
  2f82f6:	2800      	cmp	r0, #0
  2f82f8:	d001      	beq.n	2f82fe <_ZN14ScriptCommands6DialogD0Ev+0x22>
  2f82fa:	f789 f88d 	bl	281418 <_ZdaPv>
  2f82fe:	1c20      	adds	r0, r4, #0
  2f8300:	f789 f890 	bl	281424 <_ZdlPv>
  2f8304:	1c20      	adds	r0, r4, #0
  2f8306:	bd10      	pop	{r4, pc}
  2f8308:	0037b8a0 	.word	0x0037b8a0
  2f830c:	000008d0 	.word	0x000008d0
  2f8310:	00001ec0 	.word	0x00001ec0
