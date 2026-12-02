/* _ZN14ScriptCommands26ActorWaitCurrentAnimAndSetD0Ev
 * ScriptCommands::ActorWaitCurrentAnimAndSet::~ActorWaitCurrentAnimAndSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54579
 * Address: 0x002f8b79  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54579
 * Status: analysis listing
 */

002f8b78 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetD0Ev>:
  2f8b78:	b510      	push	{r4, lr}
  2f8b7a:	4b0a      	ldr	r3, [pc, #40]	(2f8ba4 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetD0Ev+0x2c>)
  2f8b7c:	4a0a      	ldr	r2, [pc, #40]	(2f8ba8 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetD0Ev+0x30>)
  2f8b7e:	1c04      	adds	r4, r0, #0
  2f8b80:	447b      	add	r3, pc
  2f8b82:	589a      	ldr	r2, [r3, r2]
  2f8b84:	3208      	adds	r2, #8
  2f8b86:	6002      	str	r2, [r0, #0]
  2f8b88:	4a08      	ldr	r2, [pc, #32]	(2f8bac <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetD0Ev+0x34>)
  2f8b8a:	589a      	ldr	r2, [r3, r2]
  2f8b8c:	3208      	adds	r2, #8
  2f8b8e:	6082      	str	r2, [r0, #8]
  2f8b90:	69c0      	ldr	r0, [r0, #28]
  2f8b92:	2800      	cmp	r0, #0
  2f8b94:	d001      	beq.n	2f8b9a <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetD0Ev+0x22>
  2f8b96:	f788 fc3f 	bl	281418 <_ZdaPv>
  2f8b9a:	1c20      	adds	r0, r4, #0
  2f8b9c:	f788 fc42 	bl	281424 <_ZdlPv>
  2f8ba0:	1c20      	adds	r0, r4, #0
  2f8ba2:	bd10      	pop	{r4, pc}
  2f8ba4:	0037b004 	.word	0x0037b004
  2f8ba8:	000036a8 	.word	0x000036a8
  2f8bac:	000016a8 	.word	0x000016a8
