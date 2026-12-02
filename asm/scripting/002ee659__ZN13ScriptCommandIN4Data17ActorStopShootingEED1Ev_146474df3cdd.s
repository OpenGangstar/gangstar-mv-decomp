/* _ZN13ScriptCommandIN4Data17ActorStopShootingEED1Ev
 * ScriptCommand<Data::ActorStopShooting>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51155
 * Address: 0x002ee659  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51155
 * Status: analysis listing
 */

002ee658 <_ZN13ScriptCommandIN4Data17ActorStopShootingEED1Ev>:
  2ee658:	b510      	push	{r4, lr}
  2ee65a:	4b09      	ldr	r3, [pc, #36]	(2ee680 <_ZN13ScriptCommandIN4Data17ActorStopShootingEED1Ev+0x28>)
  2ee65c:	4a09      	ldr	r2, [pc, #36]	(2ee684 <_ZN13ScriptCommandIN4Data17ActorStopShootingEED1Ev+0x2c>)
  2ee65e:	1c04      	adds	r4, r0, #0
  2ee660:	447b      	add	r3, pc
  2ee662:	589a      	ldr	r2, [r3, r2]
  2ee664:	3208      	adds	r2, #8
  2ee666:	6002      	str	r2, [r0, #0]
  2ee668:	4a07      	ldr	r2, [pc, #28]	(2ee688 <_ZN13ScriptCommandIN4Data17ActorStopShootingEED1Ev+0x30>)
  2ee66a:	589a      	ldr	r2, [r3, r2]
  2ee66c:	3208      	adds	r2, #8
  2ee66e:	6082      	str	r2, [r0, #8]
  2ee670:	6940      	ldr	r0, [r0, #20]
  2ee672:	2800      	cmp	r0, #0
  2ee674:	d001      	beq.n	2ee67a <_ZN13ScriptCommandIN4Data17ActorStopShootingEED1Ev+0x22>
  2ee676:	f792 fecf 	bl	281418 <_ZdaPv>
  2ee67a:	1c20      	adds	r0, r4, #0
  2ee67c:	bd10      	pop	{r4, pc}
  2ee67e:	46c0      	nop			(mov r8, r8)
  2ee680:	00385524 	.word	0x00385524
  2ee684:	00000f90 	.word	0x00000f90
  2ee688:	000014a4 	.word	0x000014a4
