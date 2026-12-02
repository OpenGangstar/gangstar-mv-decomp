/* _ZN14ScriptCommands16ActorPitManeuverD1Ev
 * ScriptCommands::ActorPitManeuver::~ActorPitManeuver()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69245
 * Address: 0x002ecf49  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69245
 * Status: analysis listing
 */

002ecf48 <_ZN14ScriptCommands16ActorPitManeuverD1Ev>:
  2ecf48:	b510      	push	{r4, lr}
  2ecf4a:	4b09      	ldr	r3, [pc, #36]	(2ecf70 <_ZN14ScriptCommands16ActorPitManeuverD1Ev+0x28>)
  2ecf4c:	4a09      	ldr	r2, [pc, #36]	(2ecf74 <_ZN14ScriptCommands16ActorPitManeuverD1Ev+0x2c>)
  2ecf4e:	1c04      	adds	r4, r0, #0
  2ecf50:	447b      	add	r3, pc
  2ecf52:	589a      	ldr	r2, [r3, r2]
  2ecf54:	3208      	adds	r2, #8
  2ecf56:	6002      	str	r2, [r0, #0]
  2ecf58:	4a07      	ldr	r2, [pc, #28]	(2ecf78 <_ZN14ScriptCommands16ActorPitManeuverD1Ev+0x30>)
  2ecf5a:	589a      	ldr	r2, [r3, r2]
  2ecf5c:	3208      	adds	r2, #8
  2ecf5e:	6082      	str	r2, [r0, #8]
  2ecf60:	6940      	ldr	r0, [r0, #20]
  2ecf62:	2800      	cmp	r0, #0
  2ecf64:	d001      	beq.n	2ecf6a <_ZN14ScriptCommands16ActorPitManeuverD1Ev+0x22>
  2ecf66:	f794 fa57 	bl	281418 <_ZdaPv>
  2ecf6a:	1c20      	adds	r0, r4, #0
  2ecf6c:	bd10      	pop	{r4, pc}
  2ecf6e:	46c0      	nop			(mov r8, r8)
  2ecf70:	00386c34 	.word	0x00386c34
  2ecf74:	00001300 	.word	0x00001300
  2ecf78:	00001c0c 	.word	0x00001c0c
