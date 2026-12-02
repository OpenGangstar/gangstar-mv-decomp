/* _ZN13ScriptCommandIN4Data14ActorExitClimbEED1Ev
 * ScriptCommand<Data::ActorExitClimb>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64083
 * Address: 0x002ec6b1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64083
 * Status: analysis listing
 */

002ec6b0 <_ZN13ScriptCommandIN4Data14ActorExitClimbEED1Ev>:
  2ec6b0:	b510      	push	{r4, lr}
  2ec6b2:	4b09      	ldr	r3, [pc, #36]	(2ec6d8 <_ZN13ScriptCommandIN4Data14ActorExitClimbEED1Ev+0x28>)
  2ec6b4:	4a09      	ldr	r2, [pc, #36]	(2ec6dc <_ZN13ScriptCommandIN4Data14ActorExitClimbEED1Ev+0x2c>)
  2ec6b6:	1c04      	adds	r4, r0, #0
  2ec6b8:	447b      	add	r3, pc
  2ec6ba:	589a      	ldr	r2, [r3, r2]
  2ec6bc:	3208      	adds	r2, #8
  2ec6be:	6002      	str	r2, [r0, #0]
  2ec6c0:	4a07      	ldr	r2, [pc, #28]	(2ec6e0 <_ZN13ScriptCommandIN4Data14ActorExitClimbEED1Ev+0x30>)
  2ec6c2:	589a      	ldr	r2, [r3, r2]
  2ec6c4:	3208      	adds	r2, #8
  2ec6c6:	6082      	str	r2, [r0, #8]
  2ec6c8:	6940      	ldr	r0, [r0, #20]
  2ec6ca:	2800      	cmp	r0, #0
  2ec6cc:	d001      	beq.n	2ec6d2 <_ZN13ScriptCommandIN4Data14ActorExitClimbEED1Ev+0x22>
  2ec6ce:	f794 fea3 	bl	281418 <_ZdaPv>
  2ec6d2:	1c20      	adds	r0, r4, #0
  2ec6d4:	bd10      	pop	{r4, pc}
  2ec6d6:	46c0      	nop			(mov r8, r8)
  2ec6d8:	003874cc 	.word	0x003874cc
  2ec6dc:	0000130c 	.word	0x0000130c
  2ec6e0:	00000530 	.word	0x00000530
