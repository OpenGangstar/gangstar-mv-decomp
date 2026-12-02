/* _ZN13ScriptCommandIN4Data26ActorWaitCurrentAnimAndSetEED1Ev
 * ScriptCommand<Data::ActorWaitCurrentAnimAndSet>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68412
 * Address: 0x002edce1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68412
 * Status: analysis listing
 */

002edce0 <_ZN13ScriptCommandIN4Data26ActorWaitCurrentAnimAndSetEED1Ev>:
  2edce0:	b510      	push	{r4, lr}
  2edce2:	4b09      	ldr	r3, [pc, #36]	(2edd08 <_ZN13ScriptCommandIN4Data26ActorWaitCurrentAnimAndSetEED1Ev+0x28>)
  2edce4:	4a09      	ldr	r2, [pc, #36]	(2edd0c <_ZN13ScriptCommandIN4Data26ActorWaitCurrentAnimAndSetEED1Ev+0x2c>)
  2edce6:	1c04      	adds	r4, r0, #0
  2edce8:	447b      	add	r3, pc
  2edcea:	589a      	ldr	r2, [r3, r2]
  2edcec:	3208      	adds	r2, #8
  2edcee:	6002      	str	r2, [r0, #0]
  2edcf0:	4a07      	ldr	r2, [pc, #28]	(2edd10 <_ZN13ScriptCommandIN4Data26ActorWaitCurrentAnimAndSetEED1Ev+0x30>)
  2edcf2:	589a      	ldr	r2, [r3, r2]
  2edcf4:	3208      	adds	r2, #8
  2edcf6:	6082      	str	r2, [r0, #8]
  2edcf8:	69c0      	ldr	r0, [r0, #28]
  2edcfa:	2800      	cmp	r0, #0
  2edcfc:	d001      	beq.n	2edd02 <_ZN13ScriptCommandIN4Data26ActorWaitCurrentAnimAndSetEED1Ev+0x22>
  2edcfe:	f793 fb8b 	bl	281418 <_ZdaPv>
  2edd02:	1c20      	adds	r0, r4, #0
  2edd04:	bd10      	pop	{r4, pc}
  2edd06:	46c0      	nop			(mov r8, r8)
  2edd08:	00385e9c 	.word	0x00385e9c
  2edd0c:	000036a8 	.word	0x000036a8
  2edd10:	000016a8 	.word	0x000016a8
