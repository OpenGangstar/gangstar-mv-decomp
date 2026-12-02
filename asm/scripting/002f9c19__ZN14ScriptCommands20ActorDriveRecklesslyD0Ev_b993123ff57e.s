/* _ZN14ScriptCommands20ActorDriveRecklesslyD0Ev
 * ScriptCommands::ActorDriveRecklessly::~ActorDriveRecklessly()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51242
 * Address: 0x002f9c19  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51242
 * Status: analysis listing
 */

002f9c18 <_ZN14ScriptCommands20ActorDriveRecklesslyD0Ev>:
  2f9c18:	b510      	push	{r4, lr}
  2f9c1a:	4b0a      	ldr	r3, [pc, #40]	(2f9c44 <_ZN14ScriptCommands20ActorDriveRecklesslyD0Ev+0x2c>)
  2f9c1c:	4a0a      	ldr	r2, [pc, #40]	(2f9c48 <_ZN14ScriptCommands20ActorDriveRecklesslyD0Ev+0x30>)
  2f9c1e:	1c04      	adds	r4, r0, #0
  2f9c20:	447b      	add	r3, pc
  2f9c22:	589a      	ldr	r2, [r3, r2]
  2f9c24:	3208      	adds	r2, #8
  2f9c26:	6002      	str	r2, [r0, #0]
  2f9c28:	4a08      	ldr	r2, [pc, #32]	(2f9c4c <_ZN14ScriptCommands20ActorDriveRecklesslyD0Ev+0x34>)
  2f9c2a:	589a      	ldr	r2, [r3, r2]
  2f9c2c:	3208      	adds	r2, #8
  2f9c2e:	6082      	str	r2, [r0, #8]
  2f9c30:	6980      	ldr	r0, [r0, #24]
  2f9c32:	2800      	cmp	r0, #0
  2f9c34:	d001      	beq.n	2f9c3a <_ZN14ScriptCommands20ActorDriveRecklesslyD0Ev+0x22>
  2f9c36:	f787 fbef 	bl	281418 <_ZdaPv>
  2f9c3a:	1c20      	adds	r0, r4, #0
  2f9c3c:	f787 fbf2 	bl	281424 <_ZdlPv>
  2f9c40:	1c20      	adds	r0, r4, #0
  2f9c42:	bd10      	pop	{r4, pc}
  2f9c44:	00379f64 	.word	0x00379f64
  2f9c48:	00002d4c 	.word	0x00002d4c
  2f9c4c:	00002d54 	.word	0x00002d54
