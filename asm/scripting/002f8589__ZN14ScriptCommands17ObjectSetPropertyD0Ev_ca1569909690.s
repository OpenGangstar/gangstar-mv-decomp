/* _ZN14ScriptCommands17ObjectSetPropertyD0Ev
 * ScriptCommands::ObjectSetProperty::~ObjectSetProperty()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59570
 * Address: 0x002f8589  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59570
 * Status: analysis listing
 */

002f8588 <_ZN14ScriptCommands17ObjectSetPropertyD0Ev>:
  2f8588:	b510      	push	{r4, lr}
  2f858a:	4b0a      	ldr	r3, [pc, #40]	(2f85b4 <_ZN14ScriptCommands17ObjectSetPropertyD0Ev+0x2c>)
  2f858c:	4a0a      	ldr	r2, [pc, #40]	(2f85b8 <_ZN14ScriptCommands17ObjectSetPropertyD0Ev+0x30>)
  2f858e:	1c04      	adds	r4, r0, #0
  2f8590:	447b      	add	r3, pc
  2f8592:	589a      	ldr	r2, [r3, r2]
  2f8594:	3208      	adds	r2, #8
  2f8596:	6002      	str	r2, [r0, #0]
  2f8598:	4a08      	ldr	r2, [pc, #32]	(2f85bc <_ZN14ScriptCommands17ObjectSetPropertyD0Ev+0x34>)
  2f859a:	589a      	ldr	r2, [r3, r2]
  2f859c:	3208      	adds	r2, #8
  2f859e:	6082      	str	r2, [r0, #8]
  2f85a0:	6980      	ldr	r0, [r0, #24]
  2f85a2:	2800      	cmp	r0, #0
  2f85a4:	d001      	beq.n	2f85aa <_ZN14ScriptCommands17ObjectSetPropertyD0Ev+0x22>
  2f85a6:	f788 ff37 	bl	281418 <_ZdaPv>
  2f85aa:	1c20      	adds	r0, r4, #0
  2f85ac:	f788 ff3a 	bl	281424 <_ZdlPv>
  2f85b0:	1c20      	adds	r0, r4, #0
  2f85b2:	bd10      	pop	{r4, pc}
  2f85b4:	0037b5f4 	.word	0x0037b5f4
  2f85b8:	00001398 	.word	0x00001398
  2f85bc:	00002e94 	.word	0x00002e94
