/* _ZN13ScriptCommandIN4Data11SystemDebugEED0Ev
 * ScriptCommand<Data::SystemDebug>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52622
 * Address: 0x002f65c5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52622
 * Status: analysis listing
 */

002f65c4 <_ZN13ScriptCommandIN4Data11SystemDebugEED0Ev>:
  2f65c4:	b510      	push	{r4, lr}
  2f65c6:	4b0a      	ldr	r3, [pc, #40]	(2f65f0 <_ZN13ScriptCommandIN4Data11SystemDebugEED0Ev+0x2c>)
  2f65c8:	4a0a      	ldr	r2, [pc, #40]	(2f65f4 <_ZN13ScriptCommandIN4Data11SystemDebugEED0Ev+0x30>)
  2f65ca:	1c04      	adds	r4, r0, #0
  2f65cc:	447b      	add	r3, pc
  2f65ce:	589a      	ldr	r2, [r3, r2]
  2f65d0:	3208      	adds	r2, #8
  2f65d2:	6002      	str	r2, [r0, #0]
  2f65d4:	4a08      	ldr	r2, [pc, #32]	(2f65f8 <_ZN13ScriptCommandIN4Data11SystemDebugEED0Ev+0x34>)
  2f65d6:	589a      	ldr	r2, [r3, r2]
  2f65d8:	3208      	adds	r2, #8
  2f65da:	6082      	str	r2, [r0, #8]
  2f65dc:	6940      	ldr	r0, [r0, #20]
  2f65de:	2800      	cmp	r0, #0
  2f65e0:	d001      	beq.n	2f65e6 <_ZN13ScriptCommandIN4Data11SystemDebugEED0Ev+0x22>
  2f65e2:	f78a ff19 	bl	281418 <_ZdaPv>
  2f65e6:	1c20      	adds	r0, r4, #0
  2f65e8:	f78a ff1c 	bl	281424 <_ZdlPv>
  2f65ec:	1c20      	adds	r0, r4, #0
  2f65ee:	bd10      	pop	{r4, pc}
  2f65f0:	0037d5b8 	.word	0x0037d5b8
  2f65f4:	00000860 	.word	0x00000860
  2f65f8:	000022ec 	.word	0x000022ec
