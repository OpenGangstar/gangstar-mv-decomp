/* _ZN13ScriptCommandIN4Data18ActorStopForObjectEED0Ev
 * ScriptCommand<Data::ActorStopForObject>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68158
 * Address: 0x002f73b9  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68158
 * Status: analysis listing
 */

002f73b8 <_ZN13ScriptCommandIN4Data18ActorStopForObjectEED0Ev>:
  2f73b8:	b510      	push	{r4, lr}
  2f73ba:	4b0a      	ldr	r3, [pc, #40]	(2f73e4 <_ZN13ScriptCommandIN4Data18ActorStopForObjectEED0Ev+0x2c>)
  2f73bc:	4a0a      	ldr	r2, [pc, #40]	(2f73e8 <_ZN13ScriptCommandIN4Data18ActorStopForObjectEED0Ev+0x30>)
  2f73be:	1c04      	adds	r4, r0, #0
  2f73c0:	447b      	add	r3, pc
  2f73c2:	589a      	ldr	r2, [r3, r2]
  2f73c4:	3208      	adds	r2, #8
  2f73c6:	6002      	str	r2, [r0, #0]
  2f73c8:	4a08      	ldr	r2, [pc, #32]	(2f73ec <_ZN13ScriptCommandIN4Data18ActorStopForObjectEED0Ev+0x34>)
  2f73ca:	589a      	ldr	r2, [r3, r2]
  2f73cc:	3208      	adds	r2, #8
  2f73ce:	6082      	str	r2, [r0, #8]
  2f73d0:	6940      	ldr	r0, [r0, #20]
  2f73d2:	2800      	cmp	r0, #0
  2f73d4:	d001      	beq.n	2f73da <_ZN13ScriptCommandIN4Data18ActorStopForObjectEED0Ev+0x22>
  2f73d6:	f78a f81f 	bl	281418 <_ZdaPv>
  2f73da:	1c20      	adds	r0, r4, #0
  2f73dc:	f78a f822 	bl	281424 <_ZdlPv>
  2f73e0:	1c20      	adds	r0, r4, #0
  2f73e2:	bd10      	pop	{r4, pc}
  2f73e4:	0037c7c4 	.word	0x0037c7c4
  2f73e8:	00001cb0 	.word	0x00001cb0
  2f73ec:	00002fd8 	.word	0x00002fd8
