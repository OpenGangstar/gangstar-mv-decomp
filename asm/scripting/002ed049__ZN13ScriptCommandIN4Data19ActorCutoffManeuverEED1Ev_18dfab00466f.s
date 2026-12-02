/* _ZN13ScriptCommandIN4Data19ActorCutoffManeuverEED1Ev
 * ScriptCommand<Data::ActorCutoffManeuver>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56843
 * Address: 0x002ed049  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56843
 * Status: analysis listing
 */

002ed048 <_ZN13ScriptCommandIN4Data19ActorCutoffManeuverEED1Ev>:
  2ed048:	b510      	push	{r4, lr}
  2ed04a:	4b09      	ldr	r3, [pc, #36]	(2ed070 <_ZN13ScriptCommandIN4Data19ActorCutoffManeuverEED1Ev+0x28>)
  2ed04c:	4a09      	ldr	r2, [pc, #36]	(2ed074 <_ZN13ScriptCommandIN4Data19ActorCutoffManeuverEED1Ev+0x2c>)
  2ed04e:	1c04      	adds	r4, r0, #0
  2ed050:	447b      	add	r3, pc
  2ed052:	589a      	ldr	r2, [r3, r2]
  2ed054:	3208      	adds	r2, #8
  2ed056:	6002      	str	r2, [r0, #0]
  2ed058:	4a07      	ldr	r2, [pc, #28]	(2ed078 <_ZN13ScriptCommandIN4Data19ActorCutoffManeuverEED1Ev+0x30>)
  2ed05a:	589a      	ldr	r2, [r3, r2]
  2ed05c:	3208      	adds	r2, #8
  2ed05e:	6082      	str	r2, [r0, #8]
  2ed060:	6940      	ldr	r0, [r0, #20]
  2ed062:	2800      	cmp	r0, #0
  2ed064:	d001      	beq.n	2ed06a <_ZN13ScriptCommandIN4Data19ActorCutoffManeuverEED1Ev+0x22>
  2ed066:	f794 f9d7 	bl	281418 <_ZdaPv>
  2ed06a:	1c20      	adds	r0, r4, #0
  2ed06c:	bd10      	pop	{r4, pc}
  2ed06e:	46c0      	nop			(mov r8, r8)
  2ed070:	00386b34 	.word	0x00386b34
  2ed074:	00002638 	.word	0x00002638
  2ed078:	00000b38 	.word	0x00000b38
