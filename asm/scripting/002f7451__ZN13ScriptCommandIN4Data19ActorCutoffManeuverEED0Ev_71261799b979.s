/* _ZN13ScriptCommandIN4Data19ActorCutoffManeuverEED0Ev
 * ScriptCommand<Data::ActorCutoffManeuver>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48442
 * Address: 0x002f7451  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48442
 * Status: analysis listing
 */

002f7450 <_ZN13ScriptCommandIN4Data19ActorCutoffManeuverEED0Ev>:
  2f7450:	b510      	push	{r4, lr}
  2f7452:	4b0a      	ldr	r3, [pc, #40]	(2f747c <_ZN13ScriptCommandIN4Data19ActorCutoffManeuverEED0Ev+0x2c>)
  2f7454:	4a0a      	ldr	r2, [pc, #40]	(2f7480 <_ZN13ScriptCommandIN4Data19ActorCutoffManeuverEED0Ev+0x30>)
  2f7456:	1c04      	adds	r4, r0, #0
  2f7458:	447b      	add	r3, pc
  2f745a:	589a      	ldr	r2, [r3, r2]
  2f745c:	3208      	adds	r2, #8
  2f745e:	6002      	str	r2, [r0, #0]
  2f7460:	4a08      	ldr	r2, [pc, #32]	(2f7484 <_ZN13ScriptCommandIN4Data19ActorCutoffManeuverEED0Ev+0x34>)
  2f7462:	589a      	ldr	r2, [r3, r2]
  2f7464:	3208      	adds	r2, #8
  2f7466:	6082      	str	r2, [r0, #8]
  2f7468:	6940      	ldr	r0, [r0, #20]
  2f746a:	2800      	cmp	r0, #0
  2f746c:	d001      	beq.n	2f7472 <_ZN13ScriptCommandIN4Data19ActorCutoffManeuverEED0Ev+0x22>
  2f746e:	f789 ffd3 	bl	281418 <_ZdaPv>
  2f7472:	1c20      	adds	r0, r4, #0
  2f7474:	f789 ffd6 	bl	281424 <_ZdlPv>
  2f7478:	1c20      	adds	r0, r4, #0
  2f747a:	bd10      	pop	{r4, pc}
  2f747c:	0037c72c 	.word	0x0037c72c
  2f7480:	00002638 	.word	0x00002638
  2f7484:	00000b38 	.word	0x00000b38
