/* _ZN13ScriptCommandIN4Data12ActorCopStopEED1Ev
 * ScriptCommand<Data::ActorCopStop>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72453
 * Address: 0x002ed1b9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72453
 * Status: analysis listing
 */

002ed1b8 <_ZN13ScriptCommandIN4Data12ActorCopStopEED1Ev>:
  2ed1b8:	b510      	push	{r4, lr}
  2ed1ba:	4b09      	ldr	r3, [pc, #36]	(2ed1e0 <_ZN13ScriptCommandIN4Data12ActorCopStopEED1Ev+0x28>)
  2ed1bc:	4a09      	ldr	r2, [pc, #36]	(2ed1e4 <_ZN13ScriptCommandIN4Data12ActorCopStopEED1Ev+0x2c>)
  2ed1be:	1c04      	adds	r4, r0, #0
  2ed1c0:	447b      	add	r3, pc
  2ed1c2:	589a      	ldr	r2, [r3, r2]
  2ed1c4:	3208      	adds	r2, #8
  2ed1c6:	6002      	str	r2, [r0, #0]
  2ed1c8:	4a07      	ldr	r2, [pc, #28]	(2ed1e8 <_ZN13ScriptCommandIN4Data12ActorCopStopEED1Ev+0x30>)
  2ed1ca:	589a      	ldr	r2, [r3, r2]
  2ed1cc:	3208      	adds	r2, #8
  2ed1ce:	6082      	str	r2, [r0, #8]
  2ed1d0:	6940      	ldr	r0, [r0, #20]
  2ed1d2:	2800      	cmp	r0, #0
  2ed1d4:	d001      	beq.n	2ed1da <_ZN13ScriptCommandIN4Data12ActorCopStopEED1Ev+0x22>
  2ed1d6:	f794 f91f 	bl	281418 <_ZdaPv>
  2ed1da:	1c20      	adds	r0, r4, #0
  2ed1dc:	bd10      	pop	{r4, pc}
  2ed1de:	46c0      	nop			(mov r8, r8)
  2ed1e0:	003869c4 	.word	0x003869c4
  2ed1e4:	00001b50 	.word	0x00001b50
  2ed1e8:	00002ce0 	.word	0x00002ce0
