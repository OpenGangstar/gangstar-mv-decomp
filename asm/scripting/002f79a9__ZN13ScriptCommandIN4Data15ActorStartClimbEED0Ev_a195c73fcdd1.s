/* _ZN13ScriptCommandIN4Data15ActorStartClimbEED0Ev
 * ScriptCommand<Data::ActorStartClimb>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65133
 * Address: 0x002f79a9  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65133
 * Status: analysis listing
 */

002f79a8 <_ZN13ScriptCommandIN4Data15ActorStartClimbEED0Ev>:
  2f79a8:	b510      	push	{r4, lr}
  2f79aa:	4b0a      	ldr	r3, [pc, #40]	(2f79d4 <_ZN13ScriptCommandIN4Data15ActorStartClimbEED0Ev+0x2c>)
  2f79ac:	4a0a      	ldr	r2, [pc, #40]	(2f79d8 <_ZN13ScriptCommandIN4Data15ActorStartClimbEED0Ev+0x30>)
  2f79ae:	1c04      	adds	r4, r0, #0
  2f79b0:	447b      	add	r3, pc
  2f79b2:	589a      	ldr	r2, [r3, r2]
  2f79b4:	3208      	adds	r2, #8
  2f79b6:	6002      	str	r2, [r0, #0]
  2f79b8:	4a08      	ldr	r2, [pc, #32]	(2f79dc <_ZN13ScriptCommandIN4Data15ActorStartClimbEED0Ev+0x34>)
  2f79ba:	589a      	ldr	r2, [r3, r2]
  2f79bc:	3208      	adds	r2, #8
  2f79be:	6082      	str	r2, [r0, #8]
  2f79c0:	6940      	ldr	r0, [r0, #20]
  2f79c2:	2800      	cmp	r0, #0
  2f79c4:	d001      	beq.n	2f79ca <_ZN13ScriptCommandIN4Data15ActorStartClimbEED0Ev+0x22>
  2f79c6:	f789 fd27 	bl	281418 <_ZdaPv>
  2f79ca:	1c20      	adds	r0, r4, #0
  2f79cc:	f789 fd2a 	bl	281424 <_ZdlPv>
  2f79d0:	1c20      	adds	r0, r4, #0
  2f79d2:	bd10      	pop	{r4, pc}
  2f79d4:	0037c1d4 	.word	0x0037c1d4
  2f79d8:	00002fc4 	.word	0x00002fc4
  2f79dc:	00000a68 	.word	0x00000a68
