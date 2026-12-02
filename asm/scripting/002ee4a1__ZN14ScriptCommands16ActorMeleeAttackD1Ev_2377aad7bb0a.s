/* _ZN14ScriptCommands16ActorMeleeAttackD1Ev
 * ScriptCommands::ActorMeleeAttack::~ActorMeleeAttack()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71543
 * Address: 0x002ee4a1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71543
 * Status: analysis listing
 */

002ee4a0 <_ZN14ScriptCommands16ActorMeleeAttackD1Ev>:
  2ee4a0:	b510      	push	{r4, lr}
  2ee4a2:	4b09      	ldr	r3, [pc, #36]	(2ee4c8 <_ZN14ScriptCommands16ActorMeleeAttackD1Ev+0x28>)
  2ee4a4:	4a09      	ldr	r2, [pc, #36]	(2ee4cc <_ZN14ScriptCommands16ActorMeleeAttackD1Ev+0x2c>)
  2ee4a6:	1c04      	adds	r4, r0, #0
  2ee4a8:	447b      	add	r3, pc
  2ee4aa:	589a      	ldr	r2, [r3, r2]
  2ee4ac:	3208      	adds	r2, #8
  2ee4ae:	6002      	str	r2, [r0, #0]
  2ee4b0:	4a07      	ldr	r2, [pc, #28]	(2ee4d0 <_ZN14ScriptCommands16ActorMeleeAttackD1Ev+0x30>)
  2ee4b2:	589a      	ldr	r2, [r3, r2]
  2ee4b4:	3208      	adds	r2, #8
  2ee4b6:	6082      	str	r2, [r0, #8]
  2ee4b8:	6940      	ldr	r0, [r0, #20]
  2ee4ba:	2800      	cmp	r0, #0
  2ee4bc:	d001      	beq.n	2ee4c2 <_ZN14ScriptCommands16ActorMeleeAttackD1Ev+0x22>
  2ee4be:	f792 ffab 	bl	281418 <_ZdaPv>
  2ee4c2:	1c20      	adds	r0, r4, #0
  2ee4c4:	bd10      	pop	{r4, pc}
  2ee4c6:	46c0      	nop			(mov r8, r8)
  2ee4c8:	003856dc 	.word	0x003856dc
  2ee4cc:	0000356c 	.word	0x0000356c
  2ee4d0:	0000247c 	.word	0x0000247c
