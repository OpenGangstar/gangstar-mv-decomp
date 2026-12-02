/* _ZN14ScriptCommands19ActorCutoffManeuverD0Ev
 * ScriptCommands::ActorCutoffManeuver::~ActorCutoffManeuver()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59319
 * Address: 0x002f88cd  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59319
 * Status: analysis listing
 */

002f88cc <_ZN14ScriptCommands19ActorCutoffManeuverD0Ev>:
  2f88cc:	b510      	push	{r4, lr}
  2f88ce:	4b0a      	ldr	r3, [pc, #40]	(2f88f8 <_ZN14ScriptCommands19ActorCutoffManeuverD0Ev+0x2c>)
  2f88d0:	4a0a      	ldr	r2, [pc, #40]	(2f88fc <_ZN14ScriptCommands19ActorCutoffManeuverD0Ev+0x30>)
  2f88d2:	1c04      	adds	r4, r0, #0
  2f88d4:	447b      	add	r3, pc
  2f88d6:	589a      	ldr	r2, [r3, r2]
  2f88d8:	3208      	adds	r2, #8
  2f88da:	6002      	str	r2, [r0, #0]
  2f88dc:	4a08      	ldr	r2, [pc, #32]	(2f8900 <_ZN14ScriptCommands19ActorCutoffManeuverD0Ev+0x34>)
  2f88de:	589a      	ldr	r2, [r3, r2]
  2f88e0:	3208      	adds	r2, #8
  2f88e2:	6082      	str	r2, [r0, #8]
  2f88e4:	6940      	ldr	r0, [r0, #20]
  2f88e6:	2800      	cmp	r0, #0
  2f88e8:	d001      	beq.n	2f88ee <_ZN14ScriptCommands19ActorCutoffManeuverD0Ev+0x22>
  2f88ea:	f788 fd95 	bl	281418 <_ZdaPv>
  2f88ee:	1c20      	adds	r0, r4, #0
  2f88f0:	f788 fd98 	bl	281424 <_ZdlPv>
  2f88f4:	1c20      	adds	r0, r4, #0
  2f88f6:	bd10      	pop	{r4, pc}
  2f88f8:	0037b2b0 	.word	0x0037b2b0
  2f88fc:	00002638 	.word	0x00002638
  2f8900:	00000b38 	.word	0x00000b38
