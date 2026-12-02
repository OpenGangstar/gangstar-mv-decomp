/* _ZN13ScriptCommandIN4Data15ActorStartClimbEED1Ev
 * ScriptCommand<Data::ActorStartClimb>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69228
 * Address: 0x002ec5f9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69228
 * Status: analysis listing
 */

002ec5f8 <_ZN13ScriptCommandIN4Data15ActorStartClimbEED1Ev>:
  2ec5f8:	b510      	push	{r4, lr}
  2ec5fa:	4b09      	ldr	r3, [pc, #36]	(2ec620 <_ZN13ScriptCommandIN4Data15ActorStartClimbEED1Ev+0x28>)
  2ec5fc:	4a09      	ldr	r2, [pc, #36]	(2ec624 <_ZN13ScriptCommandIN4Data15ActorStartClimbEED1Ev+0x2c>)
  2ec5fe:	1c04      	adds	r4, r0, #0
  2ec600:	447b      	add	r3, pc
  2ec602:	589a      	ldr	r2, [r3, r2]
  2ec604:	3208      	adds	r2, #8
  2ec606:	6002      	str	r2, [r0, #0]
  2ec608:	4a07      	ldr	r2, [pc, #28]	(2ec628 <_ZN13ScriptCommandIN4Data15ActorStartClimbEED1Ev+0x30>)
  2ec60a:	589a      	ldr	r2, [r3, r2]
  2ec60c:	3208      	adds	r2, #8
  2ec60e:	6082      	str	r2, [r0, #8]
  2ec610:	6940      	ldr	r0, [r0, #20]
  2ec612:	2800      	cmp	r0, #0
  2ec614:	d001      	beq.n	2ec61a <_ZN13ScriptCommandIN4Data15ActorStartClimbEED1Ev+0x22>
  2ec616:	f794 feff 	bl	281418 <_ZdaPv>
  2ec61a:	1c20      	adds	r0, r4, #0
  2ec61c:	bd10      	pop	{r4, pc}
  2ec61e:	46c0      	nop			(mov r8, r8)
  2ec620:	00387584 	.word	0x00387584
  2ec624:	00002fc4 	.word	0x00002fc4
  2ec628:	00000a68 	.word	0x00000a68
