/* _ZN14ScriptCommands16ActorPitManeuverD0Ev
 * ScriptCommands::ActorPitManeuver::~ActorPitManeuver()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47653
 * Address: 0x002f8919  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47653
 * Status: analysis listing
 */

002f8918 <_ZN14ScriptCommands16ActorPitManeuverD0Ev>:
  2f8918:	b510      	push	{r4, lr}
  2f891a:	4b0a      	ldr	r3, [pc, #40]	(2f8944 <_ZN14ScriptCommands16ActorPitManeuverD0Ev+0x2c>)
  2f891c:	4a0a      	ldr	r2, [pc, #40]	(2f8948 <_ZN14ScriptCommands16ActorPitManeuverD0Ev+0x30>)
  2f891e:	1c04      	adds	r4, r0, #0
  2f8920:	447b      	add	r3, pc
  2f8922:	589a      	ldr	r2, [r3, r2]
  2f8924:	3208      	adds	r2, #8
  2f8926:	6002      	str	r2, [r0, #0]
  2f8928:	4a08      	ldr	r2, [pc, #32]	(2f894c <_ZN14ScriptCommands16ActorPitManeuverD0Ev+0x34>)
  2f892a:	589a      	ldr	r2, [r3, r2]
  2f892c:	3208      	adds	r2, #8
  2f892e:	6082      	str	r2, [r0, #8]
  2f8930:	6940      	ldr	r0, [r0, #20]
  2f8932:	2800      	cmp	r0, #0
  2f8934:	d001      	beq.n	2f893a <_ZN14ScriptCommands16ActorPitManeuverD0Ev+0x22>
  2f8936:	f788 fd6f 	bl	281418 <_ZdaPv>
  2f893a:	1c20      	adds	r0, r4, #0
  2f893c:	f788 fd72 	bl	281424 <_ZdlPv>
  2f8940:	1c20      	adds	r0, r4, #0
  2f8942:	bd10      	pop	{r4, pc}
  2f8944:	0037b264 	.word	0x0037b264
  2f8948:	00001300 	.word	0x00001300
  2f894c:	00001c0c 	.word	0x00001c0c
