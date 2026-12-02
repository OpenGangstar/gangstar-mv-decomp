/* _ZN13ScriptCommandIN4Data9ActorMoveEED0Ev
 * ScriptCommand<Data::ActorMove>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51618
 * Address: 0x002f7b71  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51618
 * Status: analysis listing
 */

002f7b70 <_ZN13ScriptCommandIN4Data9ActorMoveEED0Ev>:
  2f7b70:	b510      	push	{r4, lr}
  2f7b72:	4b0a      	ldr	r3, [pc, #40]	(2f7b9c <_ZN13ScriptCommandIN4Data9ActorMoveEED0Ev+0x2c>)
  2f7b74:	4a0a      	ldr	r2, [pc, #40]	(2f7ba0 <_ZN13ScriptCommandIN4Data9ActorMoveEED0Ev+0x30>)
  2f7b76:	1c04      	adds	r4, r0, #0
  2f7b78:	447b      	add	r3, pc
  2f7b7a:	589a      	ldr	r2, [r3, r2]
  2f7b7c:	3208      	adds	r2, #8
  2f7b7e:	6002      	str	r2, [r0, #0]
  2f7b80:	4a08      	ldr	r2, [pc, #32]	(2f7ba4 <_ZN13ScriptCommandIN4Data9ActorMoveEED0Ev+0x34>)
  2f7b82:	589a      	ldr	r2, [r3, r2]
  2f7b84:	3208      	adds	r2, #8
  2f7b86:	6082      	str	r2, [r0, #8]
  2f7b88:	69c0      	ldr	r0, [r0, #28]
  2f7b8a:	2800      	cmp	r0, #0
  2f7b8c:	d001      	beq.n	2f7b92 <_ZN13ScriptCommandIN4Data9ActorMoveEED0Ev+0x22>
  2f7b8e:	f789 fc43 	bl	281418 <_ZdaPv>
  2f7b92:	1c20      	adds	r0, r4, #0
  2f7b94:	f789 fc46 	bl	281424 <_ZdlPv>
  2f7b98:	1c20      	adds	r0, r4, #0
  2f7b9a:	bd10      	pop	{r4, pc}
  2f7b9c:	0037c00c 	.word	0x0037c00c
  2f7ba0:	000008b4 	.word	0x000008b4
  2f7ba4:	00000cec 	.word	0x00000cec
