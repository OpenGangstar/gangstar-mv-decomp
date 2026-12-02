/* _ZN13ScriptCommandIN4Data17ActorBumpManeuverEED0Ev
 * ScriptCommand<Data::ActorBumpManeuver>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48856
 * Address: 0x002f72d5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48856
 * Status: analysis listing
 */

002f72d4 <_ZN13ScriptCommandIN4Data17ActorBumpManeuverEED0Ev>:
  2f72d4:	b510      	push	{r4, lr}
  2f72d6:	4b0a      	ldr	r3, [pc, #40]	(2f7300 <_ZN13ScriptCommandIN4Data17ActorBumpManeuverEED0Ev+0x2c>)
  2f72d8:	4a0a      	ldr	r2, [pc, #40]	(2f7304 <_ZN13ScriptCommandIN4Data17ActorBumpManeuverEED0Ev+0x30>)
  2f72da:	1c04      	adds	r4, r0, #0
  2f72dc:	447b      	add	r3, pc
  2f72de:	589a      	ldr	r2, [r3, r2]
  2f72e0:	3208      	adds	r2, #8
  2f72e2:	6002      	str	r2, [r0, #0]
  2f72e4:	4a08      	ldr	r2, [pc, #32]	(2f7308 <_ZN13ScriptCommandIN4Data17ActorBumpManeuverEED0Ev+0x34>)
  2f72e6:	589a      	ldr	r2, [r3, r2]
  2f72e8:	3208      	adds	r2, #8
  2f72ea:	6082      	str	r2, [r0, #8]
  2f72ec:	6940      	ldr	r0, [r0, #20]
  2f72ee:	2800      	cmp	r0, #0
  2f72f0:	d001      	beq.n	2f72f6 <_ZN13ScriptCommandIN4Data17ActorBumpManeuverEED0Ev+0x22>
  2f72f2:	f78a f891 	bl	281418 <_ZdaPv>
  2f72f6:	1c20      	adds	r0, r4, #0
  2f72f8:	f78a f894 	bl	281424 <_ZdlPv>
  2f72fc:	1c20      	adds	r0, r4, #0
  2f72fe:	bd10      	pop	{r4, pc}
  2f7300:	0037c8a8 	.word	0x0037c8a8
  2f7304:	0000170c 	.word	0x0000170c
  2f7308:	00001a64 	.word	0x00001a64
