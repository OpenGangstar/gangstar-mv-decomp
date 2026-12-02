/* _ZN13ScriptCommandIN4Data13ActorWaitStopEED1Ev
 * ScriptCommand<Data::ActorWaitStop>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57754
 * Address: 0x002ef421  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57754
 * Status: analysis listing
 */

002ef420 <_ZN13ScriptCommandIN4Data13ActorWaitStopEED1Ev>:
  2ef420:	b510      	push	{r4, lr}
  2ef422:	4b09      	ldr	r3, [pc, #36]	(2ef448 <_ZN13ScriptCommandIN4Data13ActorWaitStopEED1Ev+0x28>)
  2ef424:	4a09      	ldr	r2, [pc, #36]	(2ef44c <_ZN13ScriptCommandIN4Data13ActorWaitStopEED1Ev+0x2c>)
  2ef426:	1c04      	adds	r4, r0, #0
  2ef428:	447b      	add	r3, pc
  2ef42a:	589a      	ldr	r2, [r3, r2]
  2ef42c:	3208      	adds	r2, #8
  2ef42e:	6002      	str	r2, [r0, #0]
  2ef430:	4a07      	ldr	r2, [pc, #28]	(2ef450 <_ZN13ScriptCommandIN4Data13ActorWaitStopEED1Ev+0x30>)
  2ef432:	589a      	ldr	r2, [r3, r2]
  2ef434:	3208      	adds	r2, #8
  2ef436:	6082      	str	r2, [r0, #8]
  2ef438:	6940      	ldr	r0, [r0, #20]
  2ef43a:	2800      	cmp	r0, #0
  2ef43c:	d001      	beq.n	2ef442 <_ZN13ScriptCommandIN4Data13ActorWaitStopEED1Ev+0x22>
  2ef43e:	f791 ffeb 	bl	281418 <_ZdaPv>
  2ef442:	1c20      	adds	r0, r4, #0
  2ef444:	bd10      	pop	{r4, pc}
  2ef446:	46c0      	nop			(mov r8, r8)
  2ef448:	0038475c 	.word	0x0038475c
  2ef44c:	000027d0 	.word	0x000027d0
  2ef450:	00003058 	.word	0x00003058
