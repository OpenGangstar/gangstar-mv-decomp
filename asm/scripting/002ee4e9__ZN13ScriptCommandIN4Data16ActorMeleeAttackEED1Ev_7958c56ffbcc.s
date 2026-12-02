/* _ZN13ScriptCommandIN4Data16ActorMeleeAttackEED1Ev
 * ScriptCommand<Data::ActorMeleeAttack>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67468
 * Address: 0x002ee4e9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67468
 * Status: analysis listing
 */

002ee4e8 <_ZN13ScriptCommandIN4Data16ActorMeleeAttackEED1Ev>:
  2ee4e8:	b510      	push	{r4, lr}
  2ee4ea:	4b09      	ldr	r3, [pc, #36]	(2ee510 <_ZN13ScriptCommandIN4Data16ActorMeleeAttackEED1Ev+0x28>)
  2ee4ec:	4a09      	ldr	r2, [pc, #36]	(2ee514 <_ZN13ScriptCommandIN4Data16ActorMeleeAttackEED1Ev+0x2c>)
  2ee4ee:	1c04      	adds	r4, r0, #0
  2ee4f0:	447b      	add	r3, pc
  2ee4f2:	589a      	ldr	r2, [r3, r2]
  2ee4f4:	3208      	adds	r2, #8
  2ee4f6:	6002      	str	r2, [r0, #0]
  2ee4f8:	4a07      	ldr	r2, [pc, #28]	(2ee518 <_ZN13ScriptCommandIN4Data16ActorMeleeAttackEED1Ev+0x30>)
  2ee4fa:	589a      	ldr	r2, [r3, r2]
  2ee4fc:	3208      	adds	r2, #8
  2ee4fe:	6082      	str	r2, [r0, #8]
  2ee500:	6940      	ldr	r0, [r0, #20]
  2ee502:	2800      	cmp	r0, #0
  2ee504:	d001      	beq.n	2ee50a <_ZN13ScriptCommandIN4Data16ActorMeleeAttackEED1Ev+0x22>
  2ee506:	f792 ff87 	bl	281418 <_ZdaPv>
  2ee50a:	1c20      	adds	r0, r4, #0
  2ee50c:	bd10      	pop	{r4, pc}
  2ee50e:	46c0      	nop			(mov r8, r8)
  2ee510:	00385694 	.word	0x00385694
  2ee514:	0000356c 	.word	0x0000356c
  2ee518:	0000247c 	.word	0x0000247c
