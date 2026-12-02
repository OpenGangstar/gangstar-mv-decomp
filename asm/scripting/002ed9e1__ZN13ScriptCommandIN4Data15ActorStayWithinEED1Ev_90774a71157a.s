/* _ZN13ScriptCommandIN4Data15ActorStayWithinEED1Ev
 * ScriptCommand<Data::ActorStayWithin>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61204
 * Address: 0x002ed9e1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61204
 * Status: analysis listing
 */

002ed9e0 <_ZN13ScriptCommandIN4Data15ActorStayWithinEED1Ev>:
  2ed9e0:	b510      	push	{r4, lr}
  2ed9e2:	4b09      	ldr	r3, [pc, #36]	(2eda08 <_ZN13ScriptCommandIN4Data15ActorStayWithinEED1Ev+0x28>)
  2ed9e4:	4a09      	ldr	r2, [pc, #36]	(2eda0c <_ZN13ScriptCommandIN4Data15ActorStayWithinEED1Ev+0x2c>)
  2ed9e6:	1c04      	adds	r4, r0, #0
  2ed9e8:	447b      	add	r3, pc
  2ed9ea:	589a      	ldr	r2, [r3, r2]
  2ed9ec:	3208      	adds	r2, #8
  2ed9ee:	6002      	str	r2, [r0, #0]
  2ed9f0:	4a07      	ldr	r2, [pc, #28]	(2eda10 <_ZN13ScriptCommandIN4Data15ActorStayWithinEED1Ev+0x30>)
  2ed9f2:	589a      	ldr	r2, [r3, r2]
  2ed9f4:	3208      	adds	r2, #8
  2ed9f6:	6082      	str	r2, [r0, #8]
  2ed9f8:	69c0      	ldr	r0, [r0, #28]
  2ed9fa:	2800      	cmp	r0, #0
  2ed9fc:	d001      	beq.n	2eda02 <_ZN13ScriptCommandIN4Data15ActorStayWithinEED1Ev+0x22>
  2ed9fe:	f793 fd0b 	bl	281418 <_ZdaPv>
  2eda02:	1c20      	adds	r0, r4, #0
  2eda04:	bd10      	pop	{r4, pc}
  2eda06:	46c0      	nop			(mov r8, r8)
  2eda08:	0038619c 	.word	0x0038619c
  2eda0c:	00000b04 	.word	0x00000b04
  2eda10:	0000289c 	.word	0x0000289c
