/* _ZN13ScriptCommandIN4Data16ActorPitManeuverEED0Ev
 * ScriptCommand<Data::ActorPitManeuver>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71273
 * Address: 0x002f7405  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71273
 * Status: analysis listing
 */

002f7404 <_ZN13ScriptCommandIN4Data16ActorPitManeuverEED0Ev>:
  2f7404:	b510      	push	{r4, lr}
  2f7406:	4b0a      	ldr	r3, [pc, #40]	(2f7430 <_ZN13ScriptCommandIN4Data16ActorPitManeuverEED0Ev+0x2c>)
  2f7408:	4a0a      	ldr	r2, [pc, #40]	(2f7434 <_ZN13ScriptCommandIN4Data16ActorPitManeuverEED0Ev+0x30>)
  2f740a:	1c04      	adds	r4, r0, #0
  2f740c:	447b      	add	r3, pc
  2f740e:	589a      	ldr	r2, [r3, r2]
  2f7410:	3208      	adds	r2, #8
  2f7412:	6002      	str	r2, [r0, #0]
  2f7414:	4a08      	ldr	r2, [pc, #32]	(2f7438 <_ZN13ScriptCommandIN4Data16ActorPitManeuverEED0Ev+0x34>)
  2f7416:	589a      	ldr	r2, [r3, r2]
  2f7418:	3208      	adds	r2, #8
  2f741a:	6082      	str	r2, [r0, #8]
  2f741c:	6940      	ldr	r0, [r0, #20]
  2f741e:	2800      	cmp	r0, #0
  2f7420:	d001      	beq.n	2f7426 <_ZN13ScriptCommandIN4Data16ActorPitManeuverEED0Ev+0x22>
  2f7422:	f789 fff9 	bl	281418 <_ZdaPv>
  2f7426:	1c20      	adds	r0, r4, #0
  2f7428:	f789 fffc 	bl	281424 <_ZdlPv>
  2f742c:	1c20      	adds	r0, r4, #0
  2f742e:	bd10      	pop	{r4, pc}
  2f7430:	0037c778 	.word	0x0037c778
  2f7434:	00001300 	.word	0x00001300
  2f7438:	00001c0c 	.word	0x00001c0c
