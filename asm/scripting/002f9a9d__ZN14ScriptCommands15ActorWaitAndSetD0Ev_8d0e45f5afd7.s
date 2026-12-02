/* _ZN14ScriptCommands15ActorWaitAndSetD0Ev
 * ScriptCommands::ActorWaitAndSet::~ActorWaitAndSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53665
 * Address: 0x002f9a9d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53665
 * Status: analysis listing
 */

002f9a9c <_ZN14ScriptCommands15ActorWaitAndSetD0Ev>:
  2f9a9c:	b510      	push	{r4, lr}
  2f9a9e:	4b0a      	ldr	r3, [pc, #40]	(2f9ac8 <_ZN14ScriptCommands15ActorWaitAndSetD0Ev+0x2c>)
  2f9aa0:	4a0a      	ldr	r2, [pc, #40]	(2f9acc <_ZN14ScriptCommands15ActorWaitAndSetD0Ev+0x30>)
  2f9aa2:	1c04      	adds	r4, r0, #0
  2f9aa4:	447b      	add	r3, pc
  2f9aa6:	589a      	ldr	r2, [r3, r2]
  2f9aa8:	3208      	adds	r2, #8
  2f9aaa:	6002      	str	r2, [r0, #0]
  2f9aac:	4a08      	ldr	r2, [pc, #32]	(2f9ad0 <_ZN14ScriptCommands15ActorWaitAndSetD0Ev+0x34>)
  2f9aae:	589a      	ldr	r2, [r3, r2]
  2f9ab0:	3208      	adds	r2, #8
  2f9ab2:	6082      	str	r2, [r0, #8]
  2f9ab4:	6980      	ldr	r0, [r0, #24]
  2f9ab6:	2800      	cmp	r0, #0
  2f9ab8:	d001      	beq.n	2f9abe <_ZN14ScriptCommands15ActorWaitAndSetD0Ev+0x22>
  2f9aba:	f787 fcad 	bl	281418 <_ZdaPv>
  2f9abe:	1c20      	adds	r0, r4, #0
  2f9ac0:	f787 fcb0 	bl	281424 <_ZdlPv>
  2f9ac4:	1c20      	adds	r0, r4, #0
  2f9ac6:	bd10      	pop	{r4, pc}
  2f9ac8:	0037a0e0 	.word	0x0037a0e0
  2f9acc:	00000b6c 	.word	0x00000b6c
  2f9ad0:	00000ed0 	.word	0x00000ed0
