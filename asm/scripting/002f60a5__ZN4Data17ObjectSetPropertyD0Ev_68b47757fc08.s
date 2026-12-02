/* _ZN4Data17ObjectSetPropertyD0Ev
 * Data::ObjectSetProperty::~ObjectSetProperty()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66860
 * Address: 0x002f60a5  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectSetProperty
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66860
 * Status: analysis listing
 */

002f60a4 <_ZN4Data17ObjectSetPropertyD0Ev>:
  2f60a4:	b510      	push	{r4, lr}
  2f60a6:	4b08      	ldr	r3, [pc, #32]	(2f60c8 <_ZN4Data17ObjectSetPropertyD0Ev+0x24>)
  2f60a8:	4a08      	ldr	r2, [pc, #32]	(2f60cc <_ZN4Data17ObjectSetPropertyD0Ev+0x28>)
  2f60aa:	1c04      	adds	r4, r0, #0
  2f60ac:	447b      	add	r3, pc
  2f60ae:	589a      	ldr	r2, [r3, r2]
  2f60b0:	3208      	adds	r2, #8
  2f60b2:	6002      	str	r2, [r0, #0]
  2f60b4:	6900      	ldr	r0, [r0, #16]
  2f60b6:	2800      	cmp	r0, #0
  2f60b8:	d001      	beq.n	2f60be <_ZN4Data17ObjectSetPropertyD0Ev+0x1a>
  2f60ba:	f78b f9ad 	bl	281418 <_ZdaPv>
  2f60be:	1c20      	adds	r0, r4, #0
  2f60c0:	f78b f9b0 	bl	281424 <_ZdlPv>
  2f60c4:	1c20      	adds	r0, r4, #0
  2f60c6:	bd10      	pop	{r4, pc}
  2f60c8:	0037dad8 	.word	0x0037dad8
  2f60cc:	00002e94 	.word	0x00002e94
