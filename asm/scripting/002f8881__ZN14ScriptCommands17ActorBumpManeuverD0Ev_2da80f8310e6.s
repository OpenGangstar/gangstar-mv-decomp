/* _ZN14ScriptCommands17ActorBumpManeuverD0Ev
 * ScriptCommands::ActorBumpManeuver::~ActorBumpManeuver()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68324
 * Address: 0x002f8881  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68324
 * Status: analysis listing
 */

002f8880 <_ZN14ScriptCommands17ActorBumpManeuverD0Ev>:
  2f8880:	b510      	push	{r4, lr}
  2f8882:	4b0a      	ldr	r3, [pc, #40]	(2f88ac <_ZN14ScriptCommands17ActorBumpManeuverD0Ev+0x2c>)
  2f8884:	4a0a      	ldr	r2, [pc, #40]	(2f88b0 <_ZN14ScriptCommands17ActorBumpManeuverD0Ev+0x30>)
  2f8886:	1c04      	adds	r4, r0, #0
  2f8888:	447b      	add	r3, pc
  2f888a:	589a      	ldr	r2, [r3, r2]
  2f888c:	3208      	adds	r2, #8
  2f888e:	6002      	str	r2, [r0, #0]
  2f8890:	4a08      	ldr	r2, [pc, #32]	(2f88b4 <_ZN14ScriptCommands17ActorBumpManeuverD0Ev+0x34>)
  2f8892:	589a      	ldr	r2, [r3, r2]
  2f8894:	3208      	adds	r2, #8
  2f8896:	6082      	str	r2, [r0, #8]
  2f8898:	6940      	ldr	r0, [r0, #20]
  2f889a:	2800      	cmp	r0, #0
  2f889c:	d001      	beq.n	2f88a2 <_ZN14ScriptCommands17ActorBumpManeuverD0Ev+0x22>
  2f889e:	f788 fdbb 	bl	281418 <_ZdaPv>
  2f88a2:	1c20      	adds	r0, r4, #0
  2f88a4:	f788 fdbe 	bl	281424 <_ZdlPv>
  2f88a8:	1c20      	adds	r0, r4, #0
  2f88aa:	bd10      	pop	{r4, pc}
  2f88ac:	0037b2fc 	.word	0x0037b2fc
  2f88b0:	0000170c 	.word	0x0000170c
  2f88b4:	00001a64 	.word	0x00001a64
