/* _ZN13ScriptCommandIN4Data14ObjectToEscapeEED1Ev
 * ScriptCommand<Data::ObjectToEscape>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60076
 * Address: 0x002f0791  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60076
 * Status: analysis listing
 */

002f0790 <_ZN13ScriptCommandIN4Data14ObjectToEscapeEED1Ev>:
  2f0790:	b510      	push	{r4, lr}
  2f0792:	4b09      	ldr	r3, [pc, #36]	(2f07b8 <_ZN13ScriptCommandIN4Data14ObjectToEscapeEED1Ev+0x28>)
  2f0794:	4a09      	ldr	r2, [pc, #36]	(2f07bc <_ZN13ScriptCommandIN4Data14ObjectToEscapeEED1Ev+0x2c>)
  2f0796:	1c04      	adds	r4, r0, #0
  2f0798:	447b      	add	r3, pc
  2f079a:	589a      	ldr	r2, [r3, r2]
  2f079c:	3208      	adds	r2, #8
  2f079e:	6002      	str	r2, [r0, #0]
  2f07a0:	4a07      	ldr	r2, [pc, #28]	(2f07c0 <_ZN13ScriptCommandIN4Data14ObjectToEscapeEED1Ev+0x30>)
  2f07a2:	589a      	ldr	r2, [r3, r2]
  2f07a4:	3208      	adds	r2, #8
  2f07a6:	6082      	str	r2, [r0, #8]
  2f07a8:	69c0      	ldr	r0, [r0, #28]
  2f07aa:	2800      	cmp	r0, #0
  2f07ac:	d001      	beq.n	2f07b2 <_ZN13ScriptCommandIN4Data14ObjectToEscapeEED1Ev+0x22>
  2f07ae:	f790 fe33 	bl	281418 <_ZdaPv>
  2f07b2:	1c20      	adds	r0, r4, #0
  2f07b4:	bd10      	pop	{r4, pc}
  2f07b6:	46c0      	nop			(mov r8, r8)
  2f07b8:	003833ec 	.word	0x003833ec
  2f07bc:	000025c0 	.word	0x000025c0
  2f07c0:	00001848 	.word	0x00001848
