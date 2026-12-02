/* _ZN13ScriptCommandIN4Data10PropAttachEED0Ev
 * ScriptCommand<Data::PropAttach>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59849
 * Address: 0x002f64e1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59849
 * Status: analysis listing
 */

002f64e0 <_ZN13ScriptCommandIN4Data10PropAttachEED0Ev>:
  2f64e0:	b510      	push	{r4, lr}
  2f64e2:	4b0a      	ldr	r3, [pc, #40]	(2f650c <_ZN13ScriptCommandIN4Data10PropAttachEED0Ev+0x2c>)
  2f64e4:	4a0a      	ldr	r2, [pc, #40]	(2f6510 <_ZN13ScriptCommandIN4Data10PropAttachEED0Ev+0x30>)
  2f64e6:	1c04      	adds	r4, r0, #0
  2f64e8:	447b      	add	r3, pc
  2f64ea:	589a      	ldr	r2, [r3, r2]
  2f64ec:	3208      	adds	r2, #8
  2f64ee:	6002      	str	r2, [r0, #0]
  2f64f0:	4a08      	ldr	r2, [pc, #32]	(2f6514 <_ZN13ScriptCommandIN4Data10PropAttachEED0Ev+0x34>)
  2f64f2:	589a      	ldr	r2, [r3, r2]
  2f64f4:	3208      	adds	r2, #8
  2f64f6:	6082      	str	r2, [r0, #8]
  2f64f8:	6980      	ldr	r0, [r0, #24]
  2f64fa:	2800      	cmp	r0, #0
  2f64fc:	d001      	beq.n	2f6502 <_ZN13ScriptCommandIN4Data10PropAttachEED0Ev+0x22>
  2f64fe:	f78a ff8b 	bl	281418 <_ZdaPv>
  2f6502:	1c20      	adds	r0, r4, #0
  2f6504:	f78a ff8e 	bl	281424 <_ZdlPv>
  2f6508:	1c20      	adds	r0, r4, #0
  2f650a:	bd10      	pop	{r4, pc}
  2f650c:	0037d69c 	.word	0x0037d69c
  2f6510:	00001dcc 	.word	0x00001dcc
  2f6514:	00003598 	.word	0x00003598
