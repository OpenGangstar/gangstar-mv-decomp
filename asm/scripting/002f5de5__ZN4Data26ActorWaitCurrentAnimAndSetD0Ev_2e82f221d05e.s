/* _ZN4Data26ActorWaitCurrentAnimAndSetD0Ev
 * Data::ActorWaitCurrentAnimAndSet::~ActorWaitCurrentAnimAndSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63776
 * Address: 0x002f5de5  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWaitCurrentAnimAndSet
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63776
 * Status: analysis listing
 */

002f5de4 <_ZN4Data26ActorWaitCurrentAnimAndSetD0Ev>:
  2f5de4:	b510      	push	{r4, lr}
  2f5de6:	4b08      	ldr	r3, [pc, #32]	(2f5e08 <_ZN4Data26ActorWaitCurrentAnimAndSetD0Ev+0x24>)
  2f5de8:	4a08      	ldr	r2, [pc, #32]	(2f5e0c <_ZN4Data26ActorWaitCurrentAnimAndSetD0Ev+0x28>)
  2f5dea:	1c04      	adds	r4, r0, #0
  2f5dec:	447b      	add	r3, pc
  2f5dee:	589a      	ldr	r2, [r3, r2]
  2f5df0:	3208      	adds	r2, #8
  2f5df2:	6002      	str	r2, [r0, #0]
  2f5df4:	6940      	ldr	r0, [r0, #20]
  2f5df6:	2800      	cmp	r0, #0
  2f5df8:	d001      	beq.n	2f5dfe <_ZN4Data26ActorWaitCurrentAnimAndSetD0Ev+0x1a>
  2f5dfa:	f78b fb0d 	bl	281418 <_ZdaPv>
  2f5dfe:	1c20      	adds	r0, r4, #0
  2f5e00:	f78b fb10 	bl	281424 <_ZdlPv>
  2f5e04:	1c20      	adds	r0, r4, #0
  2f5e06:	bd10      	pop	{r4, pc}
  2f5e08:	0037dd98 	.word	0x0037dd98
  2f5e0c:	000016a8 	.word	0x000016a8
