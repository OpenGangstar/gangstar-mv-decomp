/* _ZN13ScriptCommandIN4Data17ObjectSetPropertyEED0Ev
 * ScriptCommand<Data::ObjectSetProperty>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61538
 * Address: 0x002f69a1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61538
 * Status: analysis listing
 */

002f69a0 <_ZN13ScriptCommandIN4Data17ObjectSetPropertyEED0Ev>:
  2f69a0:	b510      	push	{r4, lr}
  2f69a2:	4b0a      	ldr	r3, [pc, #40]	(2f69cc <_ZN13ScriptCommandIN4Data17ObjectSetPropertyEED0Ev+0x2c>)
  2f69a4:	4a0a      	ldr	r2, [pc, #40]	(2f69d0 <_ZN13ScriptCommandIN4Data17ObjectSetPropertyEED0Ev+0x30>)
  2f69a6:	1c04      	adds	r4, r0, #0
  2f69a8:	447b      	add	r3, pc
  2f69aa:	589a      	ldr	r2, [r3, r2]
  2f69ac:	3208      	adds	r2, #8
  2f69ae:	6002      	str	r2, [r0, #0]
  2f69b0:	4a08      	ldr	r2, [pc, #32]	(2f69d4 <_ZN13ScriptCommandIN4Data17ObjectSetPropertyEED0Ev+0x34>)
  2f69b2:	589a      	ldr	r2, [r3, r2]
  2f69b4:	3208      	adds	r2, #8
  2f69b6:	6082      	str	r2, [r0, #8]
  2f69b8:	6980      	ldr	r0, [r0, #24]
  2f69ba:	2800      	cmp	r0, #0
  2f69bc:	d001      	beq.n	2f69c2 <_ZN13ScriptCommandIN4Data17ObjectSetPropertyEED0Ev+0x22>
  2f69be:	f78a fd2b 	bl	281418 <_ZdaPv>
  2f69c2:	1c20      	adds	r0, r4, #0
  2f69c4:	f78a fd2e 	bl	281424 <_ZdlPv>
  2f69c8:	1c20      	adds	r0, r4, #0
  2f69ca:	bd10      	pop	{r4, pc}
  2f69cc:	0037d1dc 	.word	0x0037d1dc
  2f69d0:	00001398 	.word	0x00001398
  2f69d4:	00002e94 	.word	0x00002e94
