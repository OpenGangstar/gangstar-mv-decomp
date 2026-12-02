/* _ZN13ScriptCommandIN4Data17ActorBumpManeuverEED1Ev
 * ScriptCommand<Data::ActorBumpManeuver>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52352
 * Address: 0x002ed101  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52352
 * Status: analysis listing
 */

002ed100 <_ZN13ScriptCommandIN4Data17ActorBumpManeuverEED1Ev>:
  2ed100:	b510      	push	{r4, lr}
  2ed102:	4b09      	ldr	r3, [pc, #36]	(2ed128 <_ZN13ScriptCommandIN4Data17ActorBumpManeuverEED1Ev+0x28>)
  2ed104:	4a09      	ldr	r2, [pc, #36]	(2ed12c <_ZN13ScriptCommandIN4Data17ActorBumpManeuverEED1Ev+0x2c>)
  2ed106:	1c04      	adds	r4, r0, #0
  2ed108:	447b      	add	r3, pc
  2ed10a:	589a      	ldr	r2, [r3, r2]
  2ed10c:	3208      	adds	r2, #8
  2ed10e:	6002      	str	r2, [r0, #0]
  2ed110:	4a07      	ldr	r2, [pc, #28]	(2ed130 <_ZN13ScriptCommandIN4Data17ActorBumpManeuverEED1Ev+0x30>)
  2ed112:	589a      	ldr	r2, [r3, r2]
  2ed114:	3208      	adds	r2, #8
  2ed116:	6082      	str	r2, [r0, #8]
  2ed118:	6940      	ldr	r0, [r0, #20]
  2ed11a:	2800      	cmp	r0, #0
  2ed11c:	d001      	beq.n	2ed122 <_ZN13ScriptCommandIN4Data17ActorBumpManeuverEED1Ev+0x22>
  2ed11e:	f794 f97b 	bl	281418 <_ZdaPv>
  2ed122:	1c20      	adds	r0, r4, #0
  2ed124:	bd10      	pop	{r4, pc}
  2ed126:	46c0      	nop			(mov r8, r8)
  2ed128:	00386a7c 	.word	0x00386a7c
  2ed12c:	0000170c 	.word	0x0000170c
  2ed130:	00001a64 	.word	0x00001a64
