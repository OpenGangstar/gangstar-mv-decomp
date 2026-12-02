/* _ZN13ScriptCommandIN4Data17ActorFollowTargetEED1Ev
 * ScriptCommand<Data::ActorFollowTarget>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58021
 * Address: 0x002ed401  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58021
 * Status: analysis listing
 */

002ed400 <_ZN13ScriptCommandIN4Data17ActorFollowTargetEED1Ev>:
  2ed400:	b510      	push	{r4, lr}
  2ed402:	4b09      	ldr	r3, [pc, #36]	(2ed428 <_ZN13ScriptCommandIN4Data17ActorFollowTargetEED1Ev+0x28>)
  2ed404:	4a09      	ldr	r2, [pc, #36]	(2ed42c <_ZN13ScriptCommandIN4Data17ActorFollowTargetEED1Ev+0x2c>)
  2ed406:	1c04      	adds	r4, r0, #0
  2ed408:	447b      	add	r3, pc
  2ed40a:	589a      	ldr	r2, [r3, r2]
  2ed40c:	3208      	adds	r2, #8
  2ed40e:	6002      	str	r2, [r0, #0]
  2ed410:	4a07      	ldr	r2, [pc, #28]	(2ed430 <_ZN13ScriptCommandIN4Data17ActorFollowTargetEED1Ev+0x30>)
  2ed412:	589a      	ldr	r2, [r3, r2]
  2ed414:	3208      	adds	r2, #8
  2ed416:	6082      	str	r2, [r0, #8]
  2ed418:	6940      	ldr	r0, [r0, #20]
  2ed41a:	2800      	cmp	r0, #0
  2ed41c:	d001      	beq.n	2ed422 <_ZN13ScriptCommandIN4Data17ActorFollowTargetEED1Ev+0x22>
  2ed41e:	f793 fffb 	bl	281418 <_ZdaPv>
  2ed422:	1c20      	adds	r0, r4, #0
  2ed424:	bd10      	pop	{r4, pc}
  2ed426:	46c0      	nop			(mov r8, r8)
  2ed428:	0038677c 	.word	0x0038677c
  2ed42c:	000025b4 	.word	0x000025b4
  2ed430:	00001708 	.word	0x00001708
