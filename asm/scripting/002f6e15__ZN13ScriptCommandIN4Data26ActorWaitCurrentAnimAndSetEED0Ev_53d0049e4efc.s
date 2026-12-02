/* _ZN13ScriptCommandIN4Data26ActorWaitCurrentAnimAndSetEED0Ev
 * ScriptCommand<Data::ActorWaitCurrentAnimAndSet>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60328
 * Address: 0x002f6e15  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60328
 * Status: analysis listing
 */

002f6e14 <_ZN13ScriptCommandIN4Data26ActorWaitCurrentAnimAndSetEED0Ev>:
  2f6e14:	b510      	push	{r4, lr}
  2f6e16:	4b0a      	ldr	r3, [pc, #40]	(2f6e40 <_ZN13ScriptCommandIN4Data26ActorWaitCurrentAnimAndSetEED0Ev+0x2c>)
  2f6e18:	4a0a      	ldr	r2, [pc, #40]	(2f6e44 <_ZN13ScriptCommandIN4Data26ActorWaitCurrentAnimAndSetEED0Ev+0x30>)
  2f6e1a:	1c04      	adds	r4, r0, #0
  2f6e1c:	447b      	add	r3, pc
  2f6e1e:	589a      	ldr	r2, [r3, r2]
  2f6e20:	3208      	adds	r2, #8
  2f6e22:	6002      	str	r2, [r0, #0]
  2f6e24:	4a08      	ldr	r2, [pc, #32]	(2f6e48 <_ZN13ScriptCommandIN4Data26ActorWaitCurrentAnimAndSetEED0Ev+0x34>)
  2f6e26:	589a      	ldr	r2, [r3, r2]
  2f6e28:	3208      	adds	r2, #8
  2f6e2a:	6082      	str	r2, [r0, #8]
  2f6e2c:	69c0      	ldr	r0, [r0, #28]
  2f6e2e:	2800      	cmp	r0, #0
  2f6e30:	d001      	beq.n	2f6e36 <_ZN13ScriptCommandIN4Data26ActorWaitCurrentAnimAndSetEED0Ev+0x22>
  2f6e32:	f78a faf1 	bl	281418 <_ZdaPv>
  2f6e36:	1c20      	adds	r0, r4, #0
  2f6e38:	f78a faf4 	bl	281424 <_ZdlPv>
  2f6e3c:	1c20      	adds	r0, r4, #0
  2f6e3e:	bd10      	pop	{r4, pc}
  2f6e40:	0037cd68 	.word	0x0037cd68
  2f6e44:	000036a8 	.word	0x000036a8
  2f6e48:	000016a8 	.word	0x000016a8
