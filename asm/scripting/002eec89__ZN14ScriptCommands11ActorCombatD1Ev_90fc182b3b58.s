/* _ZN14ScriptCommands11ActorCombatD1Ev
 * ScriptCommands::ActorCombat::~ActorCombat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65796
 * Address: 0x002eec89  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65796
 * Status: analysis listing
 */

002eec88 <_ZN14ScriptCommands11ActorCombatD1Ev>:
  2eec88:	b510      	push	{r4, lr}
  2eec8a:	4b09      	ldr	r3, [pc, #36]	(2eecb0 <_ZN14ScriptCommands11ActorCombatD1Ev+0x28>)
  2eec8c:	4a09      	ldr	r2, [pc, #36]	(2eecb4 <_ZN14ScriptCommands11ActorCombatD1Ev+0x2c>)
  2eec8e:	1c04      	adds	r4, r0, #0
  2eec90:	447b      	add	r3, pc
  2eec92:	589a      	ldr	r2, [r3, r2]
  2eec94:	3208      	adds	r2, #8
  2eec96:	6002      	str	r2, [r0, #0]
  2eec98:	4a07      	ldr	r2, [pc, #28]	(2eecb8 <_ZN14ScriptCommands11ActorCombatD1Ev+0x30>)
  2eec9a:	589a      	ldr	r2, [r3, r2]
  2eec9c:	3208      	adds	r2, #8
  2eec9e:	6082      	str	r2, [r0, #8]
  2eeca0:	6940      	ldr	r0, [r0, #20]
  2eeca2:	2800      	cmp	r0, #0
  2eeca4:	d001      	beq.n	2eecaa <_ZN14ScriptCommands11ActorCombatD1Ev+0x22>
  2eeca6:	f792 fbb7 	bl	281418 <_ZdaPv>
  2eecaa:	1c20      	adds	r0, r4, #0
  2eecac:	bd10      	pop	{r4, pc}
  2eecae:	46c0      	nop			(mov r8, r8)
  2eecb0:	00384ef4 	.word	0x00384ef4
  2eecb4:	00000dec 	.word	0x00000dec
  2eecb8:	00000e38 	.word	0x00000e38
