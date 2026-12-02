/* _ZN14ScriptCommands26ActorWaitCurrentAnimAndSetD1Ev
 * ScriptCommands::ActorWaitCurrentAnimAndSet::~ActorWaitCurrentAnimAndSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49721
 * Address: 0x002edc99  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49721
 * Status: analysis listing
 */

002edc98 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetD1Ev>:
  2edc98:	b510      	push	{r4, lr}
  2edc9a:	4b09      	ldr	r3, [pc, #36]	(2edcc0 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetD1Ev+0x28>)
  2edc9c:	4a09      	ldr	r2, [pc, #36]	(2edcc4 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetD1Ev+0x2c>)
  2edc9e:	1c04      	adds	r4, r0, #0
  2edca0:	447b      	add	r3, pc
  2edca2:	589a      	ldr	r2, [r3, r2]
  2edca4:	3208      	adds	r2, #8
  2edca6:	6002      	str	r2, [r0, #0]
  2edca8:	4a07      	ldr	r2, [pc, #28]	(2edcc8 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetD1Ev+0x30>)
  2edcaa:	589a      	ldr	r2, [r3, r2]
  2edcac:	3208      	adds	r2, #8
  2edcae:	6082      	str	r2, [r0, #8]
  2edcb0:	69c0      	ldr	r0, [r0, #28]
  2edcb2:	2800      	cmp	r0, #0
  2edcb4:	d001      	beq.n	2edcba <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetD1Ev+0x22>
  2edcb6:	f793 fbaf 	bl	281418 <_ZdaPv>
  2edcba:	1c20      	adds	r0, r4, #0
  2edcbc:	bd10      	pop	{r4, pc}
  2edcbe:	46c0      	nop			(mov r8, r8)
  2edcc0:	00385ee4 	.word	0x00385ee4
  2edcc4:	000036a8 	.word	0x000036a8
  2edcc8:	000016a8 	.word	0x000016a8
