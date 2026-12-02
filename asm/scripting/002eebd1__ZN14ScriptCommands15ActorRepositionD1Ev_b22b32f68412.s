/* _ZN14ScriptCommands15ActorRepositionD1Ev
 * ScriptCommands::ActorReposition::~ActorReposition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60844
 * Address: 0x002eebd1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60844
 * Status: analysis listing
 */

002eebd0 <_ZN14ScriptCommands15ActorRepositionD1Ev>:
  2eebd0:	b510      	push	{r4, lr}
  2eebd2:	4b09      	ldr	r3, [pc, #36]	(2eebf8 <_ZN14ScriptCommands15ActorRepositionD1Ev+0x28>)
  2eebd4:	4a09      	ldr	r2, [pc, #36]	(2eebfc <_ZN14ScriptCommands15ActorRepositionD1Ev+0x2c>)
  2eebd6:	1c04      	adds	r4, r0, #0
  2eebd8:	447b      	add	r3, pc
  2eebda:	589a      	ldr	r2, [r3, r2]
  2eebdc:	3208      	adds	r2, #8
  2eebde:	6002      	str	r2, [r0, #0]
  2eebe0:	4a07      	ldr	r2, [pc, #28]	(2eec00 <_ZN14ScriptCommands15ActorRepositionD1Ev+0x30>)
  2eebe2:	589a      	ldr	r2, [r3, r2]
  2eebe4:	3208      	adds	r2, #8
  2eebe6:	6082      	str	r2, [r0, #8]
  2eebe8:	6940      	ldr	r0, [r0, #20]
  2eebea:	2800      	cmp	r0, #0
  2eebec:	d001      	beq.n	2eebf2 <_ZN14ScriptCommands15ActorRepositionD1Ev+0x22>
  2eebee:	f792 fc13 	bl	281418 <_ZdaPv>
  2eebf2:	1c20      	adds	r0, r4, #0
  2eebf4:	bd10      	pop	{r4, pc}
  2eebf6:	46c0      	nop			(mov r8, r8)
  2eebf8:	00384fac 	.word	0x00384fac
  2eebfc:	00002d94 	.word	0x00002d94
  2eec00:	000035b8 	.word	0x000035b8
