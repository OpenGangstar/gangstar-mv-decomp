/* _ZN14ScriptCommands16ActorMeleeAttackD0Ev
 * ScriptCommands::ActorMeleeAttack::~ActorMeleeAttack()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69813
 * Address: 0x002f983d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69813
 * Status: analysis listing
 */

002f983c <_ZN14ScriptCommands16ActorMeleeAttackD0Ev>:
  2f983c:	b510      	push	{r4, lr}
  2f983e:	4b0a      	ldr	r3, [pc, #40]	(2f9868 <_ZN14ScriptCommands16ActorMeleeAttackD0Ev+0x2c>)
  2f9840:	4a0a      	ldr	r2, [pc, #40]	(2f986c <_ZN14ScriptCommands16ActorMeleeAttackD0Ev+0x30>)
  2f9842:	1c04      	adds	r4, r0, #0
  2f9844:	447b      	add	r3, pc
  2f9846:	589a      	ldr	r2, [r3, r2]
  2f9848:	3208      	adds	r2, #8
  2f984a:	6002      	str	r2, [r0, #0]
  2f984c:	4a08      	ldr	r2, [pc, #32]	(2f9870 <_ZN14ScriptCommands16ActorMeleeAttackD0Ev+0x34>)
  2f984e:	589a      	ldr	r2, [r3, r2]
  2f9850:	3208      	adds	r2, #8
  2f9852:	6082      	str	r2, [r0, #8]
  2f9854:	6940      	ldr	r0, [r0, #20]
  2f9856:	2800      	cmp	r0, #0
  2f9858:	d001      	beq.n	2f985e <_ZN14ScriptCommands16ActorMeleeAttackD0Ev+0x22>
  2f985a:	f787 fddd 	bl	281418 <_ZdaPv>
  2f985e:	1c20      	adds	r0, r4, #0
  2f9860:	f787 fde0 	bl	281424 <_ZdlPv>
  2f9864:	1c20      	adds	r0, r4, #0
  2f9866:	bd10      	pop	{r4, pc}
  2f9868:	0037a340 	.word	0x0037a340
  2f986c:	0000356c 	.word	0x0000356c
  2f9870:	0000247c 	.word	0x0000247c
