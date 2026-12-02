/* _ZN14ScriptCommands20ActorDriveRecklesslyD1Ev
 * ScriptCommands::ActorDriveRecklessly::~ActorDriveRecklessly()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53858
 * Address: 0x002ec969  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53858
 * Status: analysis listing
 */

002ec968 <_ZN14ScriptCommands20ActorDriveRecklesslyD1Ev>:
  2ec968:	b510      	push	{r4, lr}
  2ec96a:	4b09      	ldr	r3, [pc, #36]	(2ec990 <_ZN14ScriptCommands20ActorDriveRecklesslyD1Ev+0x28>)
  2ec96c:	4a09      	ldr	r2, [pc, #36]	(2ec994 <_ZN14ScriptCommands20ActorDriveRecklesslyD1Ev+0x2c>)
  2ec96e:	1c04      	adds	r4, r0, #0
  2ec970:	447b      	add	r3, pc
  2ec972:	589a      	ldr	r2, [r3, r2]
  2ec974:	3208      	adds	r2, #8
  2ec976:	6002      	str	r2, [r0, #0]
  2ec978:	4a07      	ldr	r2, [pc, #28]	(2ec998 <_ZN14ScriptCommands20ActorDriveRecklesslyD1Ev+0x30>)
  2ec97a:	589a      	ldr	r2, [r3, r2]
  2ec97c:	3208      	adds	r2, #8
  2ec97e:	6082      	str	r2, [r0, #8]
  2ec980:	6980      	ldr	r0, [r0, #24]
  2ec982:	2800      	cmp	r0, #0
  2ec984:	d001      	beq.n	2ec98a <_ZN14ScriptCommands20ActorDriveRecklesslyD1Ev+0x22>
  2ec986:	f794 fd47 	bl	281418 <_ZdaPv>
  2ec98a:	1c20      	adds	r0, r4, #0
  2ec98c:	bd10      	pop	{r4, pc}
  2ec98e:	46c0      	nop			(mov r8, r8)
  2ec990:	00387214 	.word	0x00387214
  2ec994:	00002d4c 	.word	0x00002d4c
  2ec998:	00002d54 	.word	0x00002d54
