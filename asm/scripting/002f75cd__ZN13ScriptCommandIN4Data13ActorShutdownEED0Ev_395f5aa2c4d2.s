/* _ZN13ScriptCommandIN4Data13ActorShutdownEED0Ev
 * ScriptCommand<Data::ActorShutdown>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49003
 * Address: 0x002f75cd  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49003
 * Status: analysis listing
 */

002f75cc <_ZN13ScriptCommandIN4Data13ActorShutdownEED0Ev>:
  2f75cc:	b510      	push	{r4, lr}
  2f75ce:	4b0a      	ldr	r3, [pc, #40]	(2f75f8 <_ZN13ScriptCommandIN4Data13ActorShutdownEED0Ev+0x2c>)
  2f75d0:	4a0a      	ldr	r2, [pc, #40]	(2f75fc <_ZN13ScriptCommandIN4Data13ActorShutdownEED0Ev+0x30>)
  2f75d2:	1c04      	adds	r4, r0, #0
  2f75d4:	447b      	add	r3, pc
  2f75d6:	589a      	ldr	r2, [r3, r2]
  2f75d8:	3208      	adds	r2, #8
  2f75da:	6002      	str	r2, [r0, #0]
  2f75dc:	4a08      	ldr	r2, [pc, #32]	(2f7600 <_ZN13ScriptCommandIN4Data13ActorShutdownEED0Ev+0x34>)
  2f75de:	589a      	ldr	r2, [r3, r2]
  2f75e0:	3208      	adds	r2, #8
  2f75e2:	6082      	str	r2, [r0, #8]
  2f75e4:	6940      	ldr	r0, [r0, #20]
  2f75e6:	2800      	cmp	r0, #0
  2f75e8:	d001      	beq.n	2f75ee <_ZN13ScriptCommandIN4Data13ActorShutdownEED0Ev+0x22>
  2f75ea:	f789 ff15 	bl	281418 <_ZdaPv>
  2f75ee:	1c20      	adds	r0, r4, #0
  2f75f0:	f789 ff18 	bl	281424 <_ZdlPv>
  2f75f4:	1c20      	adds	r0, r4, #0
  2f75f6:	bd10      	pop	{r4, pc}
  2f75f8:	0037c5b0 	.word	0x0037c5b0
  2f75fc:	000034d0 	.word	0x000034d0
  2f7600:	000029ac 	.word	0x000029ac
