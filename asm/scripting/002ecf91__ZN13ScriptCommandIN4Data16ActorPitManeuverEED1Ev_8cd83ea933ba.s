/* _ZN13ScriptCommandIN4Data16ActorPitManeuverEED1Ev
 * ScriptCommand<Data::ActorPitManeuver>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67403
 * Address: 0x002ecf91  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67403
 * Status: analysis listing
 */

002ecf90 <_ZN13ScriptCommandIN4Data16ActorPitManeuverEED1Ev>:
  2ecf90:	b510      	push	{r4, lr}
  2ecf92:	4b09      	ldr	r3, [pc, #36]	(2ecfb8 <_ZN13ScriptCommandIN4Data16ActorPitManeuverEED1Ev+0x28>)
  2ecf94:	4a09      	ldr	r2, [pc, #36]	(2ecfbc <_ZN13ScriptCommandIN4Data16ActorPitManeuverEED1Ev+0x2c>)
  2ecf96:	1c04      	adds	r4, r0, #0
  2ecf98:	447b      	add	r3, pc
  2ecf9a:	589a      	ldr	r2, [r3, r2]
  2ecf9c:	3208      	adds	r2, #8
  2ecf9e:	6002      	str	r2, [r0, #0]
  2ecfa0:	4a07      	ldr	r2, [pc, #28]	(2ecfc0 <_ZN13ScriptCommandIN4Data16ActorPitManeuverEED1Ev+0x30>)
  2ecfa2:	589a      	ldr	r2, [r3, r2]
  2ecfa4:	3208      	adds	r2, #8
  2ecfa6:	6082      	str	r2, [r0, #8]
  2ecfa8:	6940      	ldr	r0, [r0, #20]
  2ecfaa:	2800      	cmp	r0, #0
  2ecfac:	d001      	beq.n	2ecfb2 <_ZN13ScriptCommandIN4Data16ActorPitManeuverEED1Ev+0x22>
  2ecfae:	f794 fa33 	bl	281418 <_ZdaPv>
  2ecfb2:	1c20      	adds	r0, r4, #0
  2ecfb4:	bd10      	pop	{r4, pc}
  2ecfb6:	46c0      	nop			(mov r8, r8)
  2ecfb8:	00386bec 	.word	0x00386bec
  2ecfbc:	00001300 	.word	0x00001300
  2ecfc0:	00001c0c 	.word	0x00001c0c
