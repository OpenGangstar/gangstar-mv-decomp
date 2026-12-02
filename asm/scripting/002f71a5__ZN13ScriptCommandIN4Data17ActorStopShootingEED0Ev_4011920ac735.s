/* _ZN13ScriptCommandIN4Data17ActorStopShootingEED0Ev
 * ScriptCommand<Data::ActorStopShooting>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53439
 * Address: 0x002f71a5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53439
 * Status: analysis listing
 */

002f71a4 <_ZN13ScriptCommandIN4Data17ActorStopShootingEED0Ev>:
  2f71a4:	b510      	push	{r4, lr}
  2f71a6:	4b0a      	ldr	r3, [pc, #40]	(2f71d0 <_ZN13ScriptCommandIN4Data17ActorStopShootingEED0Ev+0x2c>)
  2f71a8:	4a0a      	ldr	r2, [pc, #40]	(2f71d4 <_ZN13ScriptCommandIN4Data17ActorStopShootingEED0Ev+0x30>)
  2f71aa:	1c04      	adds	r4, r0, #0
  2f71ac:	447b      	add	r3, pc
  2f71ae:	589a      	ldr	r2, [r3, r2]
  2f71b0:	3208      	adds	r2, #8
  2f71b2:	6002      	str	r2, [r0, #0]
  2f71b4:	4a08      	ldr	r2, [pc, #32]	(2f71d8 <_ZN13ScriptCommandIN4Data17ActorStopShootingEED0Ev+0x34>)
  2f71b6:	589a      	ldr	r2, [r3, r2]
  2f71b8:	3208      	adds	r2, #8
  2f71ba:	6082      	str	r2, [r0, #8]
  2f71bc:	6940      	ldr	r0, [r0, #20]
  2f71be:	2800      	cmp	r0, #0
  2f71c0:	d001      	beq.n	2f71c6 <_ZN13ScriptCommandIN4Data17ActorStopShootingEED0Ev+0x22>
  2f71c2:	f78a f929 	bl	281418 <_ZdaPv>
  2f71c6:	1c20      	adds	r0, r4, #0
  2f71c8:	f78a f92c 	bl	281424 <_ZdlPv>
  2f71cc:	1c20      	adds	r0, r4, #0
  2f71ce:	bd10      	pop	{r4, pc}
  2f71d0:	0037c9d8 	.word	0x0037c9d8
  2f71d4:	00000f90 	.word	0x00000f90
  2f71d8:	000014a4 	.word	0x000014a4
