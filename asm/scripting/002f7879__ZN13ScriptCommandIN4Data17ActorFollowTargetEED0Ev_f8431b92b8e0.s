/* _ZN13ScriptCommandIN4Data17ActorFollowTargetEED0Ev
 * ScriptCommand<Data::ActorFollowTarget>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63953
 * Address: 0x002f7879  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63953
 * Status: analysis listing
 */

002f7878 <_ZN13ScriptCommandIN4Data17ActorFollowTargetEED0Ev>:
  2f7878:	b510      	push	{r4, lr}
  2f787a:	4b0a      	ldr	r3, [pc, #40]	(2f78a4 <_ZN13ScriptCommandIN4Data17ActorFollowTargetEED0Ev+0x2c>)
  2f787c:	4a0a      	ldr	r2, [pc, #40]	(2f78a8 <_ZN13ScriptCommandIN4Data17ActorFollowTargetEED0Ev+0x30>)
  2f787e:	1c04      	adds	r4, r0, #0
  2f7880:	447b      	add	r3, pc
  2f7882:	589a      	ldr	r2, [r3, r2]
  2f7884:	3208      	adds	r2, #8
  2f7886:	6002      	str	r2, [r0, #0]
  2f7888:	4a08      	ldr	r2, [pc, #32]	(2f78ac <_ZN13ScriptCommandIN4Data17ActorFollowTargetEED0Ev+0x34>)
  2f788a:	589a      	ldr	r2, [r3, r2]
  2f788c:	3208      	adds	r2, #8
  2f788e:	6082      	str	r2, [r0, #8]
  2f7890:	6940      	ldr	r0, [r0, #20]
  2f7892:	2800      	cmp	r0, #0
  2f7894:	d001      	beq.n	2f789a <_ZN13ScriptCommandIN4Data17ActorFollowTargetEED0Ev+0x22>
  2f7896:	f789 fdbf 	bl	281418 <_ZdaPv>
  2f789a:	1c20      	adds	r0, r4, #0
  2f789c:	f789 fdc2 	bl	281424 <_ZdlPv>
  2f78a0:	1c20      	adds	r0, r4, #0
  2f78a2:	bd10      	pop	{r4, pc}
  2f78a4:	0037c304 	.word	0x0037c304
  2f78a8:	000025b4 	.word	0x000025b4
  2f78ac:	00001708 	.word	0x00001708
