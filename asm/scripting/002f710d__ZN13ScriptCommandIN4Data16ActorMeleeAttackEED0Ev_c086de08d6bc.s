/* _ZN13ScriptCommandIN4Data16ActorMeleeAttackEED0Ev
 * ScriptCommand<Data::ActorMeleeAttack>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60038
 * Address: 0x002f710d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60038
 * Status: analysis listing
 */

002f710c <_ZN13ScriptCommandIN4Data16ActorMeleeAttackEED0Ev>:
  2f710c:	b510      	push	{r4, lr}
  2f710e:	4b0a      	ldr	r3, [pc, #40]	(2f7138 <_ZN13ScriptCommandIN4Data16ActorMeleeAttackEED0Ev+0x2c>)
  2f7110:	4a0a      	ldr	r2, [pc, #40]	(2f713c <_ZN13ScriptCommandIN4Data16ActorMeleeAttackEED0Ev+0x30>)
  2f7112:	1c04      	adds	r4, r0, #0
  2f7114:	447b      	add	r3, pc
  2f7116:	589a      	ldr	r2, [r3, r2]
  2f7118:	3208      	adds	r2, #8
  2f711a:	6002      	str	r2, [r0, #0]
  2f711c:	4a08      	ldr	r2, [pc, #32]	(2f7140 <_ZN13ScriptCommandIN4Data16ActorMeleeAttackEED0Ev+0x34>)
  2f711e:	589a      	ldr	r2, [r3, r2]
  2f7120:	3208      	adds	r2, #8
  2f7122:	6082      	str	r2, [r0, #8]
  2f7124:	6940      	ldr	r0, [r0, #20]
  2f7126:	2800      	cmp	r0, #0
  2f7128:	d001      	beq.n	2f712e <_ZN13ScriptCommandIN4Data16ActorMeleeAttackEED0Ev+0x22>
  2f712a:	f78a f975 	bl	281418 <_ZdaPv>
  2f712e:	1c20      	adds	r0, r4, #0
  2f7130:	f78a f978 	bl	281424 <_ZdlPv>
  2f7134:	1c20      	adds	r0, r4, #0
  2f7136:	bd10      	pop	{r4, pc}
  2f7138:	0037ca70 	.word	0x0037ca70
  2f713c:	0000356c 	.word	0x0000356c
  2f7140:	0000247c 	.word	0x0000247c
