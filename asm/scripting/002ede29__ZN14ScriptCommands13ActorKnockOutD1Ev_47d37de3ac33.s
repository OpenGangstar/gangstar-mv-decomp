/* _ZN14ScriptCommands13ActorKnockOutD1Ev
 * ScriptCommands::ActorKnockOut::~ActorKnockOut()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66925
 * Address: 0x002ede29  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66925
 * Status: analysis listing
 */

002ede28 <_ZN14ScriptCommands13ActorKnockOutD1Ev>:
  2ede28:	b510      	push	{r4, lr}
  2ede2a:	4b09      	ldr	r3, [pc, #36]	(2ede50 <_ZN14ScriptCommands13ActorKnockOutD1Ev+0x28>)
  2ede2c:	4a09      	ldr	r2, [pc, #36]	(2ede54 <_ZN14ScriptCommands13ActorKnockOutD1Ev+0x2c>)
  2ede2e:	1c04      	adds	r4, r0, #0
  2ede30:	447b      	add	r3, pc
  2ede32:	589a      	ldr	r2, [r3, r2]
  2ede34:	3208      	adds	r2, #8
  2ede36:	6002      	str	r2, [r0, #0]
  2ede38:	4a07      	ldr	r2, [pc, #28]	(2ede58 <_ZN14ScriptCommands13ActorKnockOutD1Ev+0x30>)
  2ede3a:	589a      	ldr	r2, [r3, r2]
  2ede3c:	3208      	adds	r2, #8
  2ede3e:	6082      	str	r2, [r0, #8]
  2ede40:	6940      	ldr	r0, [r0, #20]
  2ede42:	2800      	cmp	r0, #0
  2ede44:	d001      	beq.n	2ede4a <_ZN14ScriptCommands13ActorKnockOutD1Ev+0x22>
  2ede46:	f793 fae7 	bl	281418 <_ZdaPv>
  2ede4a:	1c20      	adds	r0, r4, #0
  2ede4c:	bd10      	pop	{r4, pc}
  2ede4e:	46c0      	nop			(mov r8, r8)
  2ede50:	00385d54 	.word	0x00385d54
  2ede54:	00001d14 	.word	0x00001d14
  2ede58:	00001ce0 	.word	0x00001ce0
