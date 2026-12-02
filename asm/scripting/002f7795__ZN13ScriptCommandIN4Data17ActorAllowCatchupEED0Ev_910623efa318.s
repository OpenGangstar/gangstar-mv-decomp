/* _ZN13ScriptCommandIN4Data17ActorAllowCatchupEED0Ev
 * ScriptCommand<Data::ActorAllowCatchup>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55660
 * Address: 0x002f7795  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55660
 * Status: analysis listing
 */

002f7794 <_ZN13ScriptCommandIN4Data17ActorAllowCatchupEED0Ev>:
  2f7794:	b510      	push	{r4, lr}
  2f7796:	4b0a      	ldr	r3, [pc, #40]	(2f77c0 <_ZN13ScriptCommandIN4Data17ActorAllowCatchupEED0Ev+0x2c>)
  2f7798:	4a0a      	ldr	r2, [pc, #40]	(2f77c4 <_ZN13ScriptCommandIN4Data17ActorAllowCatchupEED0Ev+0x30>)
  2f779a:	1c04      	adds	r4, r0, #0
  2f779c:	447b      	add	r3, pc
  2f779e:	589a      	ldr	r2, [r3, r2]
  2f77a0:	3208      	adds	r2, #8
  2f77a2:	6002      	str	r2, [r0, #0]
  2f77a4:	4a08      	ldr	r2, [pc, #32]	(2f77c8 <_ZN13ScriptCommandIN4Data17ActorAllowCatchupEED0Ev+0x34>)
  2f77a6:	589a      	ldr	r2, [r3, r2]
  2f77a8:	3208      	adds	r2, #8
  2f77aa:	6082      	str	r2, [r0, #8]
  2f77ac:	6940      	ldr	r0, [r0, #20]
  2f77ae:	2800      	cmp	r0, #0
  2f77b0:	d001      	beq.n	2f77b6 <_ZN13ScriptCommandIN4Data17ActorAllowCatchupEED0Ev+0x22>
  2f77b2:	f789 fe31 	bl	281418 <_ZdaPv>
  2f77b6:	1c20      	adds	r0, r4, #0
  2f77b8:	f789 fe34 	bl	281424 <_ZdlPv>
  2f77bc:	1c20      	adds	r0, r4, #0
  2f77be:	bd10      	pop	{r4, pc}
  2f77c0:	0037c3e8 	.word	0x0037c3e8
  2f77c4:	000024b4 	.word	0x000024b4
  2f77c8:	00002fbc 	.word	0x00002fbc
